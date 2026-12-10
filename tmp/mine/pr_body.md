The website's benchmark chart had `brine --release` at 0.55–1.16× C on seven benchmarks and 3.9× on wordfreq. Now it's ahead on seven of them by 33–72%, and ties C on wordfreq.

`bench/compare.br` on a Ryzen 9 9950X3D, Windows 11, gcc -O2 for C, best of 3:

| program | C -O2 | before | now |
|---|---|---|---|
| binarytrees | 1.338 s | 0.55× | **0.28×** |
| spectral | 0.262 s | 1.02× | **0.53×** |
| fannkuch | 1.687 s | 0.91× | **0.54×** |
| matmul | 0.059 s | 1.16× | **0.56×** |
| sieve | 0.241 s | 1.15× | **0.63×** |
| mandelbrot | 0.564 s | 1.00× | **0.67×** |
| nbody | 0.711 s | 1.01× | **0.67×** |
| wordfreq | 0.020 s | 3.91× | **0.99×** |

All of these are general compiler and runtime changes; none looks at the benchmarks. Release builds print the same as dev builds byte for byte, panics keep their message and location, and binaries stay portable:

- **CPU levels:** x86-64 release programs carry base, v3 and v4 copies and pick one at startup (C stays at baseline -O2).
- **Prover:** proves more overflow checks away (compound assignments, loop counters).
- **Loop versioning:** runs loops without overflow checks behind a guard when their inputs are small (`ranges.br`).
- **Interleaving:** runs independent loop iterations four at a time.
- **Packed arrays:** keeps local bool arrays as bits and small integer arrays as bytes.
- **Loop idioms:** runs reverse, shift, rotate and copy loops as one operation. A loop whose only loops are idioms gets a copy with no slow path (`idiom.br`, `narrow.br`).
- **Vector kernels:** turns small fixed-size float array loops into vector kernels with bit-identical IEEE results (`kernel.br`, `slp.br`).
- **Strings and maps:** faster allocator paths, inlined map lookups, single-lookup `m[k] += v`, in-place byte appends, string buffer reuse, and 2 ms less process startup on Windows.

Each fast path either checks its preconditions at runtime or falls back to the code as written, which raises any panic itself.

**wordfreq** only ties. Its own random-number generator is a serial multiply/add/mask chain that gcc and brine compile to the same three instructions, and that chain alone takes 25 ms of C's 30 ms (measured with a C program that runs only the generator). The strings and maps cost less than C's now. Going further would mean special-casing that generator.

How it was proved: `fmt --check` and `tests/integration.br` (37 tests) pass at the head, also with a compiler built with `--release` and with one built from the bootstrap seed. New tests cover each transform in dev, C, release (base, v3, native) and debug builds, plus panics in dev and release (`idioms.br`, `kernels.br`, `string_building.br`, `versioned.br`, the `panic_*` programs). The two review blockers each have a test that fails on the old compiler.

Reviewed with sol-loop: 3 rounds with gpt-6.1-sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code (with Claude Opus 5.5 subagents).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
