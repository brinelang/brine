# Brine v1.0.0 Launch Notes (Show HN & X Drafts)

## Show HN Draft

**Title:** Show HN: Brine 1.0 – Spec-locked systems language with 15ms proofs and drop-in C/Rust/Python/WASM interop

**Body:**
Hi HN,

I've been working on Brine, a self-hosted compiled systems language with Python-like syntax, deterministic `par` parallelism (CPU + CUDA/Metal + WASM), and a built-in prover that checks `RULES.br` specifications on every build. Today I'm shipping **v1.0.0**, focused on a specific problem: making AI coding agents safe to use on high-stakes systems boundaries.

The core workflow:
1. Humans own a concise `RULES.br` spec (and `# @locked` contracts), cryptographically tracked with `brine lock` / `brine verify-lock` and enforced in CI so an agent can't quietly weaken the spec to make a proof pass.
2. Coding agents iterate against `brine check --proven --json --fail-fast` in ~10–20ms per edit, reading flat JSONL diagnostics with concrete counterexample witnesses.
3. Once proven, you don't have to rewrite your app in Brine: `brine build --lib --proven --emit-c-header --emit-rust --emit-ts` (or `--static`, or `--target wasm --emit-ts`) compiles the verified module into a native library or standalone WASM reactor with automatic FFI-edge validation of every `requires` and `struct invariant` clause.

To test whether this actually catches bugs faster than standard unit tests, I checked in a reproducible 5-task benchmark (`bench/agentic/`: financial ledger, binary protocol parser, parallel ring buffer, RBAC policy evaluator, deterministic fixed-point physics kernel) with 15 realistic seeded boundary/concurrency defects:
- **Brine (`check --proven --json`):** 15/15 caught, 14.7 ms median single-file check, 13/15 with structured witnesses, ~1.6 KB JSON payload.
- **Rust (`rustc --test`):** 1/15 caught (borrow checker caught the concurrent thread data race), 166.0 ms median.
- **C (`gcc -std=c11` + tests):** 0/15 caught, 126.2 ms median.
- Task 5's parallel fixed-point kernel produced the exact same 64-bit digest (`69ef33a5dad2f065`) on 1-thread CPU, 32-thread CPU, C backend, and WASM32.

The technical report (`docs/BENCHMARK_REPORT.md`) and Trusted Computing Base audit (`docs/TCB.md`) are also honest about where Brine's fast decidable prover stops (e.g. symbolic nonlinear distributivity, unannotated loops, and transcendental float bounds fail fast in ~8–11 ms rather than timing out).

- Repo: https://github.com/brinelang/brine
- Site & live browser playground: https://brinelang.org
- Benchmark report: `docs/BENCHMARK_REPORT.md` | TCB audit: `docs/TCB.md` | Stability guarantee: `docs/STABILITY.md`

Happy to answer questions on the prover, self-hosted native codegen (x86-64/ARM64 with no C compiler needed), or the benchmark methodology.

---

## X / Social Thread Draft

**1/4** Brine v1.0.0 is out.

A spec-locked, natively parallel systems language built for human rules and agentic code:
- Humans own `RULES.br` + `brine.lock` (SHA-256)
- Agents iterate on `--json` counterexamples in ~15 ms
- Drop verified modules straight into C, Rust, Python, TypeScript/Bun, or WASM

https://brinelang.org

**2/4** On our reproducible 5-task boundary benchmark (ledger, binary parser, parallel ring buffer, RBAC policy, fixed-point physics) with 15 realistic seeded bugs:
- Brine: **15/15 caught** (14.7 ms median, 13/15 structured witnesses)
- Rust + unit tests: **1/15** (borrow checker caught thread race, 166.0 ms)
- C + unit tests: **0/15** (126.2 ms)

Reproduce it yourself: `python bench/agentic/run_bench.py`

**3/4** Zero-boilerplate drop-in verification for existing codebases:
```
brine build --lib --proven --emit-c-header --emit-rust --emit-ts ledger.br
brine build --target wasm --proven --emit-ts ledger.br
```
Untrusted host inputs are checked against `requires` and `struct` invariants at the FFI door; everything inside is statically proven.

**4/4** v1.0.0 freezes `RULES.br`, core contracts, `--json` v1 schema, `brine.lock` v1, and the C ABI — backed by a documented TCB audit (`docs/TCB.md`), honest prover-limits report (`docs/BENCHMARK_REPORT.md`), and Apache-2.0 license.

Try the interactive "Break the Rule" playground in your browser at https://brinelang.org
