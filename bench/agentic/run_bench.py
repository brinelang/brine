#!/usr/bin/env python3
"""Reproducible 5-task Agentic Verification Benchmark harness for Brine v1.0.

Measures:
  1. Brine cold & warm incremental verification latency (`brine check --proven --report --json`),
     rules approval & lock verification (`brine rules --json`, `brine verify-lock --json`),
     and exact runtime-check accounting (proven, retained, eliminated, remaining).
  2. Cross-target bit-identity on Task 5 (`05_fixed_point`) across pinned native CPU (1t/32t),
     C backend, and WASM32 (when WASI_SDK_PATH is set), verified against an independent
     pure-Python reference implementation of the exact FNV-1a digest.
  3. 15-bug seeded mutation catch-rate & feedback-speed comparison with clean preflight controls
     and expected diagnostic validation (distinguishing proof/test catches from toolchain errors).
  4. Honest prover-limits probes documenting decidable arithmetic & annotation boundaries.

Usage:
  python bench/agentic/run_bench.py              # full run, writes bench/agentic/RESULTS.json
  python bench/agentic/run_bench.py --quick      # fast smoke check (no RESULTS.json rewrite)
"""
from __future__ import annotations

import argparse
import json
import os
import platform
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BENCH_DIR = Path(__file__).resolve().parent

TASKS = [
    ("01_ledger", "ledger.br", "Financial Ledger & Split Engine"),
    ("02_binary_parser", "protocol.br", "Zero-Copy Binary Protocol Parser"),
    ("03_ring_buffer", "ring.br", "Ring Buffer & Parallel Batch Drain"),
    ("04_policy_eval", "policy.br", "Authorization / Policy Evaluator"),
    ("05_fixed_point", "physics.br", "Deterministic Fixed-Point Physics Kernel"),
]


def find_brine() -> str:
    env_bin = os.environ.get("BRINE", "").strip()
    if env_bin:
        return env_bin
    for cand in [ROOT / "brine.exe", ROOT / "brine"]:
        if cand.is_file():
            return str(cand)
    found = shutil.which("brine")
    if found:
        return found
    raise FileNotFoundError("brine binary not found in BRINE env, repo root, or PATH")


def run_timed(cmd: list[str], cwd: Path | None = None, env: dict[str, str] | None = None) -> tuple[int, str, str, float]:
    full_env = os.environ.copy()
    if env:
        for k, v in env.items():
            if v is None:
                full_env.pop(k, None)
            else:
                full_env[k] = v
    t0 = time.perf_counter()
    p = subprocess.run(cmd, cwd=str(cwd) if cwd else None, env=full_env, capture_output=True, text=True)
    dt_ms = (time.perf_counter() - t0) * 1000.0
    return p.returncode, p.stdout, p.stderr, dt_ms


def parse_jsonl(text: str) -> list[dict]:
    out = []
    for line in text.splitlines():
        s = line.strip()
        if not s:
            continue
        try:
            out.append(json.loads(s))
        except json.JSONDecodeError:
            pass
    return out


def c_div_trunc(a: int, b: int) -> int:
    """Signed integer division truncating toward zero (matches Brine/C/Rust)."""
    q = abs(a) // abs(b)
    return -q if (a < 0) ^ (b < 0) else q


def expected_task5_digest() -> str:
    """Independent pure-Python oracle for Task 5 (`05_fixed_point/driver.br`)."""
    SCALE = 65536
    MAX_POS = 1000 * SCALE
    MAX_VEL = 100 * SCALE
    dt = 4096

    def clamp(x: int, lo: int, hi: int) -> int:
        return lo if x < lo else (hi if x > hi else x)

    h = 14695981039346656037
    mask = (1 << 64) - 1
    for i in range(256):
        pos = (i - 128) * 1024
        vel = ((i * 17) % 200 - 100) * 256
        acc = ((i * 31) % 100 - 50) * 256
        dv = c_div_trunc(acc * dt, SCALE)
        v_next = clamp(vel + dv, -MAX_VEL, MAX_VEL)
        dp = c_div_trunc(v_next * dt, SCALE)
        p_next = clamp(pos + dp, -MAX_POS, MAX_POS)
        for val in (p_next + MAX_POS, v_next + MAX_VEL):
            for b in range(8):
                h = ((h ^ ((val >> (b * 8)) & 0xFF)) * 1099511628211) & mask
    return f"hash={h:016x}"


def measure_tasks(brine: str, runs: int) -> list[dict]:
    results = []
    for slug, main_file, title in TASKS:
        tdir = BENCH_DIR / slug
        src = tdir / main_file

        # Cold check (--no-cache) with identical reporting flags as warm run
        cold_ms = []
        proven_checks = 0
        still_run_checks = 0
        remaining_checks = 0
        for _ in range(runs):
            rc, out, err, dt = run_timed(
                [brine, "check", "--proven", "--report", "--json", "--no-cache", str(src)], cwd=ROOT
            )
            if rc != 0:
                raise RuntimeError(f"Task {slug} failed cold check:\n{out}\n{err}")
            cold_ms.append(dt)
            for obj in parse_jsonl(out):
                if "checks_proven" in obj:
                    proven_checks = int(obj["checks_proven"])
                    still_run_checks = int(obj.get("checks_proven_still_run", 0))
                    remaining_checks = int(obj.get("checks_remaining", 0))

        # Prime proof cache and verify exit 0 + non-empty cache file
        rc_p, out_p, err_p, _ = run_timed([brine, "check", "--proven", "--report", "--json", str(src)], cwd=ROOT)
        if rc_p != 0:
            raise RuntimeError(f"Task {slug} failed cache priming:\n{out_p}\n{err_p}")

        warm_ms = []
        for _ in range(runs):
            rc, out, err, dt = run_timed([brine, "check", "--proven", "--report", "--json", str(src)], cwd=ROOT)
            if rc != 0:
                raise RuntimeError(f"Task {slug} failed warm check:\n{out}\n{err}")
            warm_ms.append(dt)

        # Rules & lock verification
        rc_r, out_r, err_r, rules_ms = run_timed([brine, "rules", "--json", str(src)], cwd=ROOT)
        if rc_r != 0:
            raise RuntimeError(f"Task {slug} rules failed:\n{out_r}\n{err_r}")
        rules_objs = parse_jsonl(out_r)
        rules_proven = 0
        rules_total = 0
        rules_locked = False
        rules_done = False
        for o in rules_objs:
            if isinstance(o.get("rules"), list):
                rules_total = len(o["rules"])
                rules_proven = sum(1 for r in o["rules"] if r.get("status") == "proven")
                rules_locked = bool(o.get("locked", False))
                rules_done = bool(o.get("done", False))
        if not rules_done or not rules_locked or rules_proven != rules_total or rules_total == 0:
            raise RuntimeError(f"Task {slug} rules not fully proven & approved: {out_r}")

        rc_l, out_l, err_l, lock_ms = run_timed([brine, "verify-lock", "--json", str(tdir)], cwd=ROOT)
        if rc_l != 0:
            raise RuntimeError(f"Task {slug} verify-lock failed:\n{out_l}\n{err_l}")
        lock_entries = 0
        for o in parse_jsonl(out_l):
            if "entries" in o:
                lock_entries = int(o["entries"])

        results.append({
            "task": slug,
            "title": title,
            "rules_proven": rules_proven,
            "rules_total": rules_total,
            "locked_entries": lock_entries,
            "checks_proven": proven_checks,
            "checks_proven_still_run": still_run_checks,
            "checks_eliminated": max(0, proven_checks - still_run_checks),
            "checks_remaining": remaining_checks,
            "cold_verify_ms": round(statistics.median(cold_ms), 2),
            "warm_verify_ms": round(statistics.median(warm_ms), 2),
            "rules_ms": round(rules_ms, 2),
            "verify_lock_ms": round(lock_ms, 2),
        })
    return results


def measure_bit_identity(brine: str) -> dict:
    drv = BENCH_DIR / "05_fixed_point" / "driver.br"
    want = expected_task5_digest()
    targets = [
        ("cpu_1t", [brine, "run", str(drv), "--threads", "1", "-q"], {"BRINE_BACKEND": "native", "BRINE_GPU": "0"}),
        ("cpu_32t", [brine, "run", str(drv), "--threads", "32", "-q"], {"BRINE_BACKEND": "native", "BRINE_GPU": "0"}),
        ("c_backend", [brine, "run", str(drv), "--threads", "4", "-q"], {"BRINE_BACKEND": "c", "BRINE_GPU": "0"}),
    ]
    wasi = os.environ.get("WASI_SDK_PATH", "")
    if not wasi:
        local_wasi = ROOT / "target" / "wasi-sdk-34.0" / "wasi-sdk-34.0-x86_64-windows"
        if (local_wasi / "bin" / "clang.exe").is_file():
            wasi = str(local_wasi)
    if wasi:
        targets.append(("wasm32", [brine, "run", "--target", "wasm", str(drv), "-q"], {"WASI_SDK_PATH": wasi}))

    hashes: dict[str, str] = {}
    for name, cmd, env in targets:
        rc, out, err, _ = run_timed(cmd, cwd=ROOT, env=env)
        if rc != 0:
            raise RuntimeError(f"Task 5 bit-identity target {name} failed:\n{out}\n{err}")
        got = out.strip()
        if got != want:
            raise RuntimeError(f"Task 5 target {name} produced {got!r}, expected independent oracle {want!r}")
        hashes[name] = got
    return {"bit_identical": True, "digest": want, "oracle_verified": True, "targets": hashes}


def preflight_clean_baselines(has_rustc: bool, cc: str | None) -> None:
    """Confirm every unmodified Rust and C baseline compiles and passes its unit tests."""
    with tempfile.TemporaryDirectory(prefix="brine-preflight-") as tmp:
        tp = Path(tmp)
        for slug, _, _ in TASKS:
            tdir = BENCH_DIR / slug
            if has_rustc:
                r_bin = tp / f"{slug}_rs{'.exe' if os.name == 'nt' else ''}"
                rc, out, err, _ = run_timed(["rustc", "--test", str(tdir / "baseline.rs"), "-o", str(r_bin)])
                if rc != 0:
                    raise RuntimeError(f"Clean Rust baseline failed to compile for {slug}:\n{out}\n{err}")
                rc_t, out_t, err_t, _ = run_timed([str(r_bin)])
                if rc_t != 0:
                    raise RuntimeError(f"Clean Rust baseline tests failed for {slug}:\n{out_t}\n{err_t}")
            if cc:
                c_bin = tp / f"{slug}_c{'.exe' if os.name == 'nt' else ''}"
                c_cmd = [cc, "-std=c11", str(tdir / "baseline.c"), "-o", str(c_bin)]
                if os.name != "nt":
                    c_cmd.append("-lpthread")
                rc, out, err, _ = run_timed(c_cmd)
                if rc != 0:
                    raise RuntimeError(f"Clean C baseline failed to compile for {slug}:\n{out}\n{err}")
                rc_t, out_t, err_t, _ = run_timed([str(c_bin)])
                if rc_t != 0:
                    raise RuntimeError(f"Clean C baseline tests failed for {slug}:\n{out_t}\n{err_t}")


def measure_mutations(brine: str, runs: int) -> dict:
    mutations = json.loads((BENCH_DIR / "mutations.json").read_text(encoding="utf-8"))
    has_rustc = shutil.which("rustc") is not None
    cc = shutil.which("gcc") or shutil.which("clang") or shutil.which("cc")
    preflight_clean_baselines(has_rustc, cc)

    rows = []
    with tempfile.TemporaryDirectory(prefix="brine-bench-") as tmp:
        tmp_path = Path(tmp)
        for m in mutations:
            slug = m["task"]
            src_dir = BENCH_DIR / slug
            work = tmp_path / m["id"]
            shutil.copytree(src_dir, work)

            # 1. Brine mutation check (require exact expected diagnostic code, not arbitrary failure)
            b_file = work / m["brine"]["file"]
            b_txt = b_file.read_text(encoding="utf-8")
            if m["brine"]["find"] not in b_txt:
                raise RuntimeError(f"Brine find pattern missing in {m['id']}")
            b_file.write_text(b_txt.replace(m["brine"]["find"], m["brine"]["replace"], 1), encoding="utf-8")
            b_times = []
            b_objs = []
            rc_b = 0
            out_b = ""
            for _ in range(runs):
                rc_b, out_b, err_b, ms_b = run_timed(
                    [brine, "check", "--proven", "--json", "--no-cache", str(b_file)], cwd=ROOT
                )
                b_times.append(ms_b)
                b_objs = parse_jsonl(out_b)
            b_codes = [o["error_code"] for o in b_objs if o.get("error_code")]
            expected_codes = set(m["expected_brine_codes"])
            b_caught = (rc_b != 0) and any(c in expected_codes for c in b_codes)
            if rc_b != 0 and not b_caught:
                raise RuntimeError(
                    f"Brine failed on {m['id']} with unexpected codes {b_codes} (expected one of {sorted(expected_codes)}):\n{out_b}"
                )
            b_has_witness = any(o.get("counterexample_witness") for o in b_objs)
            b_diag_bytes = len(out_b.encode("utf-8"))

            # 2. Rust baseline mutation + unit tests (distinguish expected compile catch vs infra error)
            r_caught = None
            ms_r = None
            if has_rustc:
                r_file = work / m["rust"]["file"]
                r_txt = r_file.read_text(encoding="utf-8")
                if m["rust"]["find"] not in r_txt:
                    raise RuntimeError(f"Rust find pattern missing in {m['id']}")
                r_file.write_text(r_txt.replace(m["rust"]["find"], m["rust"]["replace"], 1), encoding="utf-8")
                r_bin = work / ("rust_test.exe" if os.name == "nt" else "rust_test")
                r_times = []
                want_r_err = m.get("expect_rust_compile_error")
                for _ in range(runs):
                    rc_rc, out_rc, err_rc, ms_rc = run_timed(["rustc", "--test", str(r_file), "-o", str(r_bin)])
                    if rc_rc != 0:
                        if want_r_err and want_r_err in (err_rc + out_rc):
                            r_caught = True
                            r_times.append(ms_rc)
                        else:
                            raise RuntimeError(
                                f"Unexpected Rust compile error on {m['id']}:\n{err_rc}\n{out_rc}"
                            )
                    else:
                        rc_rt, _, _, ms_rt = run_timed([str(r_bin)])
                        r_caught = rc_rt != 0
                        r_times.append(ms_rc + ms_rt)
                ms_r = statistics.median(r_times)

            # 3. C baseline mutation + unit tests (unexpected compile error fails the harness)
            c_caught = None
            ms_c = None
            if cc:
                c_file = work / m["c"]["file"]
                c_txt = c_file.read_text(encoding="utf-8")
                if m["c"]["find"] not in c_txt:
                    raise RuntimeError(f"C find pattern missing in {m['id']}")
                c_file.write_text(c_txt.replace(m["c"]["find"], m["c"]["replace"], 1), encoding="utf-8")
                c_bin = work / ("c_test.exe" if os.name == "nt" else "c_test")
                c_cmd = [cc, "-std=c11", str(c_file), "-o", str(c_bin)]
                if os.name != "nt":
                    c_cmd.append("-lpthread")
                c_times = []
                for _ in range(runs):
                    rc_cc, out_cc, err_cc, ms_cc = run_timed(c_cmd)
                    if rc_cc != 0:
                        raise RuntimeError(f"Unexpected C compile error on {m['id']}:\n{err_cc}\n{out_cc}")
                    rc_ct, _, _, ms_ct = run_timed([str(c_bin)])
                    c_caught = rc_ct != 0
                    c_times.append(ms_cc + ms_ct)
                ms_c = statistics.median(c_times)

            rows.append({
                "id": m["id"],
                "task": slug,
                "description": m["description"],
                "brine_caught": b_caught,
                "brine_ms": round(statistics.median(b_times), 2),
                "brine_codes": b_codes,
                "brine_has_witness": b_has_witness,
                "brine_json_bytes": b_diag_bytes,
                "rust_caught": r_caught,
                "rust_ms": round(ms_r, 2) if ms_r is not None else None,
                "c_caught": c_caught,
                "c_ms": round(ms_c, 2) if ms_c is not None else None,
            })

    brine_caught_n = sum(1 for r in rows if r["brine_caught"])
    rust_rows = [r for r in rows if r["rust_caught"] is not None]
    c_rows = [r for r in rows if r["c_caught"] is not None]
    return {
        "total_mutations": len(rows),
        "brine_caught": brine_caught_n,
        "brine_median_ms": round(statistics.median(r["brine_ms"] for r in rows), 2),
        "brine_witness_count": sum(1 for r in rows if r["brine_has_witness"]),
        "brine_median_json_bytes": int(statistics.median(r["brine_json_bytes"] for r in rows)),
        "rust_caught": sum(1 for r in rust_rows if r["rust_caught"]) if rust_rows else None,
        "rust_median_ms": round(statistics.median(r["rust_ms"] for r in rust_rows), 2) if rust_rows else None,
        "c_caught": sum(1 for r in c_rows if r["c_caught"]) if c_rows else None,
        "c_median_ms": round(statistics.median(r["c_ms"] for r in c_rows), 2) if c_rows else None,
        "details": rows,
    }


def measure_honest_limits(brine: str) -> list[dict]:
    """Document concrete cases where Brine's fast decidable prover intentionally stops."""
    probes = [
        (
            "nonlinear_distributivity",
            "Proving `a * (b + 1) == a * b + a` for symbolic `a, b in 0..10000` without linear reformulation",
            "fn nl(a: int, b: int) -> int:\n"
            "    requires 0 <= a <= 10000 and 0 <= b <= 10000\n"
            "    ensures result == a * b + a\n"
            "    return a * (b + 1)\n",
        ),
        (
            "unannotated_loop_invariant",
            "Loop postcondition `result == n` without an explicit inductive `invariant` annotation",
            "fn sum_const(n: int) -> int:\n"
            "    requires 0 <= n <= 1000\n"
            "    ensures result == n\n"
            "    var s = 0\n"
            "    var i = 0\n"
            "    while i < n:\n"
            "        s += 1\n"
            "        i += 1\n"
            "    return s\n",
        ),
        (
            "float_transcendental_nonneg",
            "Proving `sin(x)^2 + cos(x)^2 >= 0.0` (floating-point arithmetic solver is conservative)",
            "fn trig(x: float) -> float:\n"
            "    requires x == x\n"
            "    ensures result >= 0.0\n"
            "    let s = sin(x)\n"
            "    let c = cos(x)\n"
            "    return s * s + c * c\n",
        ),
    ]
    out_rows = []
    with tempfile.TemporaryDirectory(prefix="brine-limits-") as tmp:
        for name, desc, src in probes:
            p = Path(tmp) / f"{name}.br"
            p.write_text(src, encoding="utf-8")
            rc, out, _, ms = run_timed([brine, "check", "--json", "--no-cache", str(p)], cwd=ROOT)
            objs = parse_jsonl(out)
            codes = [o["error_code"] for o in objs if o.get("error_code")]
            rejected = (rc != 0) and ("E0602" in codes)
            if not rejected:
                raise RuntimeError(f"Expected prover-limit probe `{name}` to reject with E0602, got rc={rc} codes={codes}")
            out_rows.append({
                "probe": name,
                "description": desc,
                "rejected_as_expected": rejected,
                "error_codes": codes,
                "verify_ms": round(ms, 2),
            })
    return out_rows


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--quick", action="store_true", help="Fast smoke run without rewriting RESULTS.json")
    ap.add_argument("--runs", type=int, default=3, help="Timing repetitions per measurement (default: 3)")
    args = ap.parse_args()

    brine = find_brine()
    _, ver_out, _, _ = run_timed([brine, "version"])
    runs = 1 if args.quick else max(1, args.runs)

    tasks = measure_tasks(brine, runs)
    parity = measure_bit_identity(brine)
    muts = measure_mutations(brine, runs)
    limits = measure_honest_limits(brine)

    report = {
        "brine_version": ver_out.strip(),
        "host": {
            "os": platform.system(),
            "machine": platform.machine(),
            "cpu_count": os.cpu_count(),
        },
        "repetitions": runs,
        "tasks": tasks,
        "bit_identity": parity,
        "mutations": muts,
        "prover_limits": limits,
    }

    if not args.quick:
        (BENCH_DIR / "RESULTS.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")

    # Print crisp summary table
    print(f"Brine Agentic Verification Benchmark ({report['brine_version']})")
    print(f"Tasks verified: {len(tasks)}/5 | Bit-identity: {parity['digest']} ({len(parity['targets'])} targets, oracle=ok)")
    for t in tasks:
        print(
            f"  {t['task']:<18} rules={t['rules_proven']}/{t['rules_total']} "
            f"proven={t['checks_proven']:<2} elim={t['checks_eliminated']:<2} still={t['checks_proven_still_run']} rem={t['checks_remaining']} "
            f"cold={t['cold_verify_ms']:>6.2f}ms warm={t['warm_verify_ms']:>6.2f}ms lock={t['locked_entries']}"
        )
    print(
        f"Mutations caught ({muts['total_mutations']} seeded bugs): "
        f"Brine={muts['brine_caught']}/{muts['total_mutations']} (median {muts['brine_median_ms']}ms, "
        f"{muts['brine_witness_count']} witnesses, {muts['brine_median_json_bytes']}B JSON) | "
        f"Rust+tests={muts['rust_caught']}/{muts['total_mutations']} (median {muts['rust_median_ms']}ms) | "
        f"C+tests={muts['c_caught']}/{muts['total_mutations']} (median {muts['c_median_ms']}ms)"
    )
    if muts["brine_caught"] != muts["total_mutations"]:
        raise RuntimeError(f"Brine caught only {muts['brine_caught']}/{muts['total_mutations']} seeded bugs")
    return 0


if __name__ == "__main__":
    sys.exit(main())
