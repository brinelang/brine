# Brine Agentic Verification Benchmark — Technical Report

> **Reproduce all numbers in this report:**
> ```sh
> python bench/agentic/run_bench.py
> ```
> Raw machine-readable output: [`bench/agentic/RESULTS.json`](../bench/agentic/RESULTS.json)

---

## 1. Executive Summary

When AI coding agents write high-stakes systems boundaries (financial ledgers, binary protocol parsers, concurrent ring buffers, authorization engines, deterministic math kernels), two bottlenecks dominate reliability and iteration cost:

1. **Unit-test blind spots:** Modest example-based unit tests leave off-by-one boundaries, overflow ceilings, effect leaks, and privilege-monotonicity bugs undetected.
2. **Feedback latency & diagnostic friction:** Heavyweight proof assistants often require multi-second solver/tactic rounds and specialized proof scripts, while unstructured compiler text wastes agent turns and tokens.

On a reproducible **5-task systems-boundary benchmark** ([`bench/agentic/`](../bench/agentic/)) executed on Windows x86-64 (32 threads, `brine 1.0.0`, `rustc`, `gcc`, `wasi-sdk-34.0`; 3 repetitions median for cold/warm checks and `--no-cache` mutation checks; single invocation for `rules`, `verify-lock`, and prover-limit probes):

- **14 / 14 locked `RULES.br` rules proven** across all 5 tasks in **12.03–15.92 ms cold** (**10.62–13.45 ms warm incremental** using identical `--proven --report --json` flags), with **39 locked specification entries** verified by `brine verify-lock` in **7.29–8.68 ms**.
- **80 runtime safety checks proven safe** across the 5 modules: **70 eliminated** from generated code, **10 proven safe but still retained in codegen** (e.g. inside `par` lowering sites), and **0 unproven** checks remaining.
- **15 / 15 seeded subtle boundary bugs caught (100%)** by Brine 1.0.0 with exact expected diagnostic codes at a **14.68 ms median** per single-file check invocation (**13 / 15** with structured `counterexample_witness` models; the other 2 are static effect-leak `E0612` and static data-race `E0501` errors) in **1,623 bytes median** (~406 tokens) of flat `--json` v1 output.
- On the same 15 seeded bugs (after clean-baseline preflight checks confirming all 10 unmodified Rust and C baselines compile and pass their unit tests), **Rust + unit tests caught 1 / 15** (`rustc` caught the concurrent thread data race with `E0382`; single-file median **165.96 ms**), and **C + unit tests caught 0 / 15** (single-file median **126.17 ms**, including a real multi-threaded OS-thread race that compiled and passed its test).
- **Cross-target bit-identity:** Task 5's parallel fixed-point physics kernel produced the exact digest `hash=69ef33a5dad2f065` across pinned native x86-64 (1t and 32t), pinned C backend, and WASM32, verified against an independent pure-Python oracle.

We also explicitly measure and document **where Brine's prover intentionally stops** (§5): symbolic nonlinear distributivity, unannotated loop invariants, and float transcendental bounds fail fast (~8–11 ms) rather than timing out.

---

## 2. Benchmark Tasks & Verification Performance

Each task lives in [`bench/agentic/`](../bench/agentic/) with a human-owned `RULES.br`, approved `RULES.lock`, SHA-256 `brine.lock`, verified Brine implementation + behavioral `test` suite, and idiomatic Rust (`baseline.rs`) and C (`baseline.c`) baselines with unit tests.

| # | Task | Rules Proven | Checks Proven (Elim / Retained / Unproven) | Locked Spec Entries | Cold `check --proven --report --json` | Warm Incremental | `brine verify-lock` |
|---|---|---|---|---|---|---|---|
| 1 | [`01_ledger`](../bench/agentic/01_ledger/) — Financial Ledger & Split Engine | 3 / 3 | 16 (14 / 2 / 0) | 8 | 13.96 ms | 11.64 ms | 7.32 ms |
| 2 | [`02_binary_parser`](../bench/agentic/02_binary_parser/) — Zero-Copy Binary Protocol Parser | 2 / 2 | 15 (15 / 0 / 0) | 6 | 12.03 ms | 11.19 ms | 7.29 ms |
| 3 | [`03_ring_buffer`](../bench/agentic/03_ring_buffer/) — Ring Buffer & Parallel Batch Drain | 3 / 3 | 17 (12 / 5 / 0) | 9 | 14.61 ms | 13.45 ms | 8.68 ms |
| 4 | [`04_policy_eval`](../bench/agentic/04_policy_eval/) — Authorization / Policy Evaluator | 4 / 4 | 1 (1 / 0 / 0) | 8 | 15.63 ms | 10.62 ms | 8.35 ms |
| 5 | [`05_fixed_point`](../bench/agentic/05_fixed_point/) — Deterministic Fixed-Point Physics Kernel | 2 / 2 | 31 (28 / 3 / 0) | 8 | 15.92 ms | 12.64 ms | 8.06 ms |
| **Total / Median** | **5 tasks** | **14 / 14** | **80 (70 / 10 / 0)** | **39** | **14.61 ms** | **11.64 ms** | **8.06 ms** |

### Cross-Target Bit-Identity (Task 5: `05_fixed_point/driver.br`)

Every target below was pinned explicitly via environment variables and compared against an independent pure-Python reference implementation (`expected_task5_digest()` in [`run_bench.py`](../bench/agentic/run_bench.py)):

| Target | Configuration | Output Digest | Matches Independent Oracle |
|---|---|---|---|
| Native x86-64 (1 thread) | `BRINE_BACKEND=native`, `--threads 1`, `BRINE_GPU=0` | `hash=69ef33a5dad2f065` | Yes |
| Native x86-64 (32 threads) | `BRINE_BACKEND=native`, `--threads 32`, `BRINE_GPU=0` | `hash=69ef33a5dad2f065` | Yes |
| C backend (4 threads) | `BRINE_BACKEND=c`, `--threads 4`, `BRINE_GPU=0` | `hash=69ef33a5dad2f065` | Yes |
| WebAssembly (WASI) | `--target wasm` (`wasi-sdk-34.0`) | `hash=69ef33a5dad2f065` | Yes |

---

## 3. Seeded Bug-Injection Study (15 Boundary & Concurrency Defects)

[`bench/agentic/mutations.json`](../bench/agentic/mutations.json) injects **3 boundary/concurrency bugs per task (15 total)** across Brine, Rust, and C. Before any mutation runs, the harness verifies that every unmodified Rust and C baseline compiles and passes its unit tests. Every Brine catch is validated against its expected diagnostic code(s) (`expected_brine_codes`), and unexpected Rust/C compiler failures fail the harness rather than counting as detections.

### Summary Comparison (Single-File Invocation Medians on Windows x86-64, 3 Repetitions)

| Metric | Brine (`check --proven --json`) | Rust (`rustc --test`) | C (`gcc -std=c11` + tests) |
|---|---|---|---|
| **Seeded bugs caught** | **15 / 15 (100%)** | **1 / 15 (6.7%)** | **0 / 15 (0%)** |
| **Median single-file invocation time** | **14.68 ms** | 165.96 ms | 126.17 ms |
| **Structured witness attached** | **13 / 15** *(other 2: `E0612`, `E0501`)* | 0 / 15 | 0 / 15 |
| **Median `--json` payload size** | **1,623 bytes (~406 tokens)** | N/A (unstructured text) | N/A (unstructured text) |

### Per-Mutation Breakdown

| Mutation ID | Defect Injected | Brine | Brine Code(s) | Witness | Brine (ms) | Rust + Tests | C + Tests |
|---|---|---|---|---|---|---|---|
| `ledger_01_drop_recipient_cap` | Drop recipient ceiling check (`> 1e12`) | Caught | `E0609` | Yes | 15.14 | Missed | Missed |
| `ledger_02_off_by_one_overdraft` | Overdraft allows `from_bal + 1` | Caught | `E0609` | Yes | 16.13 | Missed | Missed |
| `ledger_03_console_effect_leak` | Hidden `print` inside pure function | Caught | `E0612` | N/A (effect) | 16.49 | Missed | Missed |
| `parser_01_header_len_off_by_one` | Header length check `< 5` vs `< 6` | Caught | `E0607` | Yes | 12.11 | Missed | Missed |
| `parser_02_payload_off_by_one` | Payload guard `len - 5 < plen` | Caught | `E0602` | Yes | 12.89 | Missed | Missed |
| `parser_03_checksum_missing_mod` | Omit `% 65536` in checksum loop | Caught | `E0604` | Yes | 12.47 | Missed | Missed |
| `ring_01_full_check_strict_gt` | `count > cap` instead of `count >= cap` | Caught | `E0609` | Yes | 14.68 | Missed | Missed |
| `ring_02_pop_missing_wrap` | Omit `% cap` on `head + 1` | Caught | `E0609` | Yes | 14.67 | Missed | Missed |
| `ring_03_par_shared_mutation_race` | Unsynchronized shared write across workers | Caught | `E0501` | N/A (race) | 7.71 | **Caught** (`E0382`) | Missed |
| `policy_01_admin_bypass_suspended` | Suspended guard skipped for `action == 3` | Caught | `E0602`, `E0605` | Yes | 14.70 | Missed | Missed |
| `policy_02_cross_tenant_read_internal` | Cross-tenant check `action > 1` vs `> 0` | Caught | `E0602`, `E0605` | Yes | 14.63 | Missed | Missed |
| `policy_03_break_monotonicity` | Exact `role == 1` breaks monotonicity | Caught | `E0602`, `E0605` | Yes | 14.97 | Missed | Missed |
| `physics_01_drop_vel_clamp` | Drop velocity clamp in `step_body` | Caught | `E0609` | Yes | 15.05 | Missed | Missed |
| `physics_02_drop_pos_clamp` | Drop position clamp in `step_body` | Caught | `E0609` | Yes | 14.88 | Missed | Missed |
| `physics_03_wrong_clamp_upper` | `clamp_i64` returns `x` instead of `hi` | Caught | `E0602` | Yes | 14.66 | Missed | Missed |

### Methodological Caveats & Fairness Notes

- **Baseline test scope:** `baseline.rs` and `baseline.c` contain modest example-based unit tests (comparable to what is written in a first pass without fuzzing or property tests). Adding `proptest`/`quickcheck` or sanitizers (`TSan`, `ASan`, `cargo-fuzz`) to Rust/C would catch many value-boundary and C data-race mutations at higher CI cost, though unit/fuzz testing cannot prove absence of bugs across full `i64` domains or enforce `effects: none`.
- **Timing scope:** The latency figures above compare single-file `brine check` (typecheck + proof, no linking) against single-file `rustc --test` and `gcc` (full native compilation + linking + running the test binary) on one Windows x86-64 workstation. They measure the edit-feedback turnaround of each workflow, not equivalent compilation phases.
- **Witness granularity:** Brine's `counterexample_witness` emits the solver's symbolic countermodel for the failing proof obligation; for multi-variable contracts this can be a partial witness (e.g., showing the unconstrained variables directly involved in the failing check) rather than a full end-to-end reconstructed call input.

---

## 4. Architectural Positioning vs. Heavyweight Proof Assistants

We did not run external proof assistants (Verus, Dafny, Lean 4, Coq/Rocq) in this harness and do not cite unmeasured numbers for them. Structurally:

- **Brine's focus (decidable systems boundaries):** Zero external solver dependencies, ~10–25 ms edit-verify loops, flat JSONL counterexamples for coding agents, SHA-256 `RULES.br` / `brine.lock` governance, and direct compilation to native static/shared libraries and WASM with automatic FFI boundary validation.
- **Where heavyweight proof assistants win:** Full higher-order logic, interactive tactic proofs, inductive algebraic data structure theorems, nonlinear polynomial algebra, and formally verified compiler backends (e.g., CompCert/CakeML).

---

## 5. Honest Prover Limits & Failure Modes

Brine's prover is intentionally bounded and decidable so agentic loops stay fast rather than stalling on SMT timeouts. The harness empirically verifies three concrete limits ([`bench/agentic/RESULTS.json`](../bench/agentic/RESULTS.json) → `prover_limits`):

| Limit Probe | What Fails | Error Code | Fail-Fast Time | Recommended Workaround |
|---|---|---|---|---|
| `nonlinear_distributivity` | Proving `a * (b + 1) == a * b + a` for symbolic `a, b in 0..10000` without linear reformulation | `E0602` | 11.08 ms | Reformulate invariants linearly (as in Task 1's `distributed + remaining == total`) |
| `unannotated_loop_invariant` | Loop postcondition `result == n` without an explicit inductive `invariant` annotation | `E0602` | 8.13 ms | Add explicit `invariant` and `decreases` clauses (taught in [`skills/brine-implementer/`](../skills/brine-implementer/)) |
| `float_transcendental_nonneg` | Proving `sin(x)^2 + cos(x)^2 >= 0.0` (floating-point arithmetic solver is conservative) | `E0602` | 8.41 ms | Use fixed-point integer arithmetic for proven physics/financial kernels, or runtime guards at float boundaries |

Additionally, Brine bounds the per-function solver work budget (`compiler/verify.br`, reporting `W0005` when exhausted), leaving unproven checks at runtime until complex functions are split into smaller verified helpers. See [`docs/TCB.md`](TCB.md) for the exact Trusted Computing Base boundary.

---

## 6. Reproducing & Running Live Agent Evaluations

```sh
# Full benchmark (3 repetitions; updates bench/agentic/RESULTS.json)
python bench/agentic/run_bench.py

# Fast smoke run (used in CI integration tests)
python bench/agentic/run_bench.py --quick
```

To evaluate a live coding agent against the locked specs without permitting spec tampering:
1. Keep the trusted baseline `RULES.br`, `RULES.lock`, `brine.lock`, and behavioral oracle tests **outside the agent's writable workspace** (or compare against a protected git base commit via CI `CODEOWNERS` + [`.github/actions/verify-spec-lock`](../.github/actions/verify-spec-lock/action.yml)). Never trust an agent-regenerated lockfile on its own.
2. Give the agent [`skills/brine-implementer/SKILL.md`](../skills/brine-implementer/SKILL.md) plus the locked signatures/contracts (with function bodies stripped).
3. Instruct the agent to iterate against `brine check --proven --json --fail-fast` until exit 0.
4. After the agent finishes, restore/compare the trusted `RULES.br`, `RULES.lock`, and `brine.lock`, then run `brine verify-lock`, `brine rules --json`, `brine check --proven`, and the behavioral oracle tests.
