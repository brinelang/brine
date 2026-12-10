Part of dropping C: the native backend has to be as fast as the C release build before the C backend can go. This closes more of the gap on fannkuch and fixes an SSA bug found along the way.

- **fannkuch is 14% faster in native code** (1536 → 1330 ms). Reversing, rotating and copying up to 16 bytes, the loop idioms on byte arrays, now run inline instead of through a runtime call. The reverse uses only scratch registers, so the loop's values stay in registers around it. The rotate is branchless, which helps because its length changes from call to call.
- **Twin loops keep their loop variables in registers.** The second copy's `p = mov q` no longer counts as a second definition of the slot.
- **No more false dependencies on `cvtsi2sd`, `cvtss2sd` and `sqrtsd`.** These keep the upper bits of their destination, so each one waited on whatever last wrote that register. An `xorps` first breaks the dependency, as compilers do.
- **SSA fix.** When constant propagation turns a phi into a constant, it now moves it after the block's other phis. Before, the preheader pass stopped at it and skipped the remaining phis, which broke `labels()` in `idioms.br` once twin-slot promotion was in.

Release native, against a compiler built from `main` (Windows, best of 3, two runs each):

| program | main | this PR |
|---|---|---|
| fannkuch | 1536 / 1536 ms | 1332 / 1327 ms |
| sieve | 264 / 257 | 248 / 249 |
| mandelbrot | 745 / 693 | 684 / 686 |
| spectral | 323 / 299 | 310 / 303 |
| matmul | 143 / 143 | 140 / 141 |
| nbody | 782 / 783 | 786 / 795 |
| binarytrees | 644 / 647 | 640 / 641 |
| wordfreq | 59 / 60 | 59 / 61 |

The new test, `tests/programs/byte_idioms.br`, hashes rev, rotl and copy over lengths 1–40 and several offsets. It covers both sides of the 8- and 16-byte boundaries and the slow paths.

How I checked it: `fmt --check`, plus the integration tests with and without `BRINE_SSA=1`, on Windows and on WSL Ubuntu (System V registers). The seed build compiles the compiler, and `BRINE_TEST_WASM=1` passes.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
