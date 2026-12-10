# Goal: brine --release clearly faster than C (gcc -O2) on every benchmark

Repo: C:\Users\konar\code\brine (branch perf/beat-c). Read AGENTS.md, docs/DESIGN.md §3 (backends).
brine is a verified systems language with Python syntax; `--release` lowers to brine's IR
(compiler/ir.br, built by compiler/lower.br) and then to C (compiler/ir_c.br), compiled by
gcc 16.2 (MinGW, Windows 11, Ryzen 9 9950X3D = Zen 5 with AVX-512) at
`-std=c11 -fno-strict-aliasing -w -O3`. The runtime is runtime/brine_rt.{h,c}.

Benchmarks: bench/<name>.br and bench/<name>.c (same algorithm). Current times (best of 3):

| name        | C -O2  | brine --release |
|-------------|--------|-----------------|
| nbody       | 0.715s | 0.718s (1.00x)  |
| spectral    | 0.264s | 0.270s (1.02x)  |
| fannkuch    | 1.673s | 1.489s (0.89x)  |
| mandelbrot  | 0.564s | 0.567s (1.01x)  |
| sieve       | 0.245s | 0.280s (1.14x)  |
| binarytrees | 1.349s | 0.730s (0.54x)  |
| wordfreq    | 0.020s | 0.087s (4.27x)  |
| matmul      | 0.060s | 0.063s (1.05x)  |

Target: every brine --release time at or below ~0.7x of C -O2, by legitimate means.

## Tools
- Compiler: `./brine2.exe` (built from the branch). Do NOT rebuild or overwrite brine*.exe in the repo
  root; if you change the compiler, build into tmp/ (e.g. `./brine2.exe build compiler/main.br -o tmp/x/brinex`).
- Generated release C for each benchmark: tmp/rel/<name>.c (`./brine2.exe emit-c --release bench/<name>.br -o out.c`).
- `tmp/try.sh <name> <cflags...>` compiles tmp/rel/<name>.c with the runtime and times it (best of 3).
- C reference: `gcc -O2 bench/<name>.c -o x -lm`.
- Timing: bash `TIMEFORMAT=%R; time ./prog >/dev/null`, take the best of 3.
- Work in your own folder under tmp/proto/<yourname>/ only.

## Rules for what counts as legitimate
- The output must be byte-identical to the C program's (floats bit-identical: no fast-math, no FMA
  contraction (-std=c11 keeps -ffp-contract=off), no reassociation of float math).
- The speedup must come from something the brine compiler/runtime could do automatically for any
  program, given brine's semantics, not from rewriting the benchmark. Brine semantics that C lacks:
  arrays/strings/maps are refcounted values with copy-on-write (distinct variables never alias,
  `ref` params can't alias other args), integer overflow panics (checked), indexing is
  bounds-checked (panics), no errno, no observable FP exception flags, whole program known.
  A panic must still happen (same message) whenever the original program would panic.
- Release builds may carry extra code paths for newer x86 CPUs (x86-64-v3 / AVX2, x86-64-v4 / AVX-512)
  selected at startup by CPUID, so binaries stay portable. So report timings for: baseline x86-64,
  -march=x86-64-v3 and -march=x86-64-v4 (or native).
- Changing the runtime's data structures (maps, strings, allocator) is fine if all programs keep working.
