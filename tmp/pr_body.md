I built twelve larger programs in brine (a JSON parser, a Scheme interpreter, a SAT solver, a SQL engine, a ray tracer, a neural net, a chess engine, a compressor, a bignum library, a VM, a verified-code suite and an MPI-style `world` simulation) to see where the language breaks. They turned up 115 issues: crashes, unsound proofs and deadlock checks, missing builtins, slow code paths and confusing errors. This PR fixes them (96 fully, 9 partly; the rest are deferred or kept on purpose) ahead of 0.6.0.

Highlights:
- **Soundness:** the prover no longer accepts several false claims, the `world` deadlock checker rejects programs that could hang, and a `par` body can't reach file or process effects through calls. These reject some programs 0.5 accepted; the 0.6.0 changelog will say how to migrate.
- **Language and library:** `input()`, `to_int()`/`to_float()` returning `Option`, more math and integer methods, ordering on tuples, structs and enums, const arrays, multi-line strings, tuple assignment, `first(...)`/`par first(...)`, `main -> Result`, and more.
- **Speed:** small enums stored in place instead of boxed, fewer copies, bounds checks hoisted out of release loops (ikj matmul 31 → 74 GFLOP/s), faster x86-64 dev code (a ray tracer: 113 → 45 s), log2-round `world` collectives.
- **Diagnostics and tools:** clearer crashes and panics in `run`/`test`, a `--timeout` for tests, `# fmt: off`, `--help` everywhere.

Proof: `brine test tests/integration.br` (59 tests, including the prover and diagnostics unit tests and the self-rebuild fixed point) and `fmt --check` pass on a compiler built from the 0.5.1 seed. The 12 lab projects compile and pass their own tests on this branch with no source changes, and 0.5.1-vs-0.6.0 benchmarks show no slowdowns. Every fixed issue has a regression test or a lab repro.

Reviewed with sol-loop: 5 rounds with gpt-6.1-sol. Sol verdict: approved. (Two later perf commits fix a slowdown the lab re-run found; they put float `min`/`max` back to 0.5.1's code and skip loop versioning for loops with calls, and Sol hasn't reviewed them.)

Created with Claude Opus 5.5 in Claude Code (T3 Code), with parts written by Claude Opus 5.5 subagents and reviewed by GPT 6.1 Sol.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
