Part of dropping C: the native backend has to be as fast as the C release build. Every signed `/` and `%` in native code was a call into the runtime, since brine rounds down like Python. That made division-heavy code about 2.5x slower than the C build.

Now the native backend divides inline:
- **Constant divisors** become a multiplication by the reciprocal. For signed values, it divides `~a` when `a` is negative, since `floor(a / c) = ~(~a / c)`. Unsigned division by a constant gets the same treatment, and powers of two become a shift or a mask.
- **Other divisors** are an `idiv` followed by a branchless fix for the rounding. A divisor of -1 takes a short side path, because `idiv` faults on the smallest integer.
- **Checked division** (a divisor the prover can't show is nonzero) runs the same inline code, and calls the runtime only to panic.

A small benchmark that divides by digits, constants and variables runs **593 → 253 ms** in native code (the C build takes 239 ms). The standard benchmarks don't change (fannkuch 1331/1330 ms, sieve 275/273, the rest within 1%).

Along the way: inline code that can fall back to its runtime call reads the arguments twice, so their stores are no longer dropped by the read-once optimization. `panic_kernels.br` caught this, as a wrong "division by zero" panic.

`tests/programs/int_div.br` covers `/` and `%` at 8, 16, 32 and 64 bits, signed and unsigned. It includes divisors near the edge for the reciprocal (2^61 - 1, 2^63 - 1, 4294967311), negative constants, -1 with MIN, and checked division. Its expected output comes from the C backend.

How I checked it: `fmt --check`, plus the integration tests with and without `BRINE_SSA=1`, on Windows and on WSL Ubuntu, and with `BRINE_TEST_WASM=1`. The seed builds the compiler. I compared the panics for division by zero and overflow in dev and release, in the C and native backends.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
