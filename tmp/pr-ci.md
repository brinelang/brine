The Intel macOS CI job was slow (about 9.5 minutes against 3.5 elsewhere) and timed out on `main` after the 0.6.0 release. macOS has no native backend yet, so every dev build goes through clang, and the Intel runner is about 3x slower than the others. Two places hurt:

- **The self-build test built the compiler three times through clang** (stage 1, stage 2, and the "other backend" build, which on macOS is C too) and ran past its 5-minute limit. Objects were cached per output file, so the same C was compiled again for each output. An object's name is already a hash of its C, the C compiler, the flags and the brine version, so a build now copies a matching object from another output's cache folder instead of compiling it again.
- **The seed build spent about 2 minutes in clang -O2** on `bootstrap/brinec.c`, a single large file. The compiler it produces is only used to build `./brine` once, so it is now built at -O1. The packaged compiler is unchanged (-O2).

Proof (Windows, gcc, 32 cores): the full integration suite passes (59 tests, with WebAssembly). A second `BRINE_BACKEND=c brine build compiler/main.br -o other.exe` takes 0.97s instead of 6.94s because every object is reused. The seed compiles in 17.9s at -O1 instead of 30.6s at -O2, and the result builds the compiler just as fast (3.9s vs 3.7s). `sh scripts/dist.sh bootstrap` passes in 19s. The macOS timings will come from this PR's CI run.

Reviewed with sol-loop: 1 round with GPT 6.1 Sol. Sol verdict: approved

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
