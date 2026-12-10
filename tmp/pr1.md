First step toward dropping C: native code has to match what gcc gives release builds before release can stop using C. The native backend kept most values in stack slots, so dev builds ran up to 7x slower than release.

This PR adds the optimizer and register allocator that native release builds will use:

- **ssa.br**, an SSA optimizer: SCCP, simplification, copy propagation, GVN with load reuse, LICM (which also splits `a[x + j]` so the invariant part leaves the loop), constant field offsets folded into loads and stores, and loops laid out with the test at the bottom.
- **ra.br**, a liveness-based register allocator: interference graph, loop-weighted priority coloring biased toward copy partners, caller-saved registers for values not live across calls, and exact float saves around calls on System V.
- The backend folds `elem` into memory operands (`[a + i*8 + d]`) and writes `elem`/`sqrt` straight into the destination register.

Release builds still use C, and SSA runs only with `BRINE_BACKEND=native --release` (it adds about 0.4 s to a self-build). Dev builds get the new allocator. Also: `brine emit-ir` (hidden) dumps the IR, and `bench/compare.br` gets a "release native" column.

Windows, seconds (dev native, before → after): nbody 1.26 → 0.84, fannkuch 2.00 → 1.78, binarytrees 0.69 → 0.63, matmul 0.40 → 0.19. The others are unchanged. Native release, before → after: matmul 0.40 → 0.12, mandelbrot 1.42 → 0.65, nbody 1.27 → 0.74. Linux shows the same picture.

Tested: the integration tests pass on Windows, on WSL Linux and with `BRINE_TEST_WASM=1`, and the seed builds the compiler. A new test runs every language-feature program as a native release build, and the backend unit tests also run through ssa.br.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
