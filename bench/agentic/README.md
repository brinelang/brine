# Brine Agentic Verification Benchmark Suite (`bench/agentic`)

Five locked, real-world systems-boundary tasks with:
- Human-owned `RULES.br`, approved `RULES.lock`, and SHA-256 `brine.lock`
- Verified Brine reference implementations (`*.br`)
- Idiomatic Rust (`baseline.rs`) and C (`baseline.c`) baselines with unit tests
- 15 realistic seeded boundary bugs ([`mutations.json`](mutations.json))

## Tasks
1. [`01_ledger/`](01_ledger/) — Financial Ledger & Split Engine
2. [`02_binary_parser/`](02_binary_parser/) — Zero-Copy Binary Protocol Parser
3. [`03_ring_buffer/`](03_ring_buffer/) — Ring Buffer State Machine & Parallel Batch Drain
4. [`04_policy_eval/`](04_policy_eval/) — Authorization / Policy Evaluator
5. [`05_fixed_point/`](05_fixed_point/) — Deterministic Fixed-Point Physics Kernel

## Run

```sh
# Full benchmark (updates RESULTS.json)
python bench/agentic/run_bench.py

# Quick smoke validation
python bench/agentic/run_bench.py --quick
```

See [`docs/BENCHMARK_REPORT.md`](../../docs/BENCHMARK_REPORT.md) for the full technical report and honest prover-limits analysis.
