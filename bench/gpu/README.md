# Benchmarks: par on the CPU and on a GPU

`sh bench/gpu/run.sh [path/to/brine]` builds each program with `--release` and runs
it three times: `BRINE_GPU=off` (the thread pool), `on` (the GPU whenever it
can) and `auto` (the default: the runtime picks). All three must print the same
checksum. The times are those of the construct alone, in milliseconds. *Cold* is
the first run in the process; for the GPU that includes getting the device
ready and compiling the PTX (0.1-0.15 s on Windows, about 0.4 s on Linux).
*Warm* is the best of the later runs.

| Program | What | Footprint |
|---|---|---|
| `vecmap.br` | `par [poly(x) for x in xs]`, 16M floats, 16 multiply-adds and divisions each | 268 MB |
| `nbody.br` | accelerations of 16384 bodies, all pairs (268M interactions), f64 and f32 | 0.5-0.9 MB |
| `mandelbrot.br` | 4096 x 4096 pixels, up to 512 iterations, f64 | 67 MB out |
| `sum.br` | `par sum` of 64M floats, of 64M f32s, and of a computed series of 256M terms | 537 / 268 / 0 MB |
| `examples/find_signal.br` | 32-satellite GPS C/A acquisition: 32 `par [...]` + `par sum(...)` passes over shared signal buffer | ~16 MB shared |

## Results (with persistent GPU device residency)

Windows 11, Ryzen 9 9950X3D (16 cores, 32 threads), RTX 4090. Arrays stay
resident in VRAM across `par` constructs via brine's bounded LRU device cache
(default 1024 MiB, configurable with `BRINE_GPU_CACHE_MB`), and any CPU mutation
invalidates the entry automatically through copy-on-write refcounts.

| Benchmark | CPU warm (32T) | GPU warm (cached) | auto warm | Speedup (GPU vs 32T CPU) |
|---|---:|---:|---:|---:|
| `sum of [float]` (64M) | 7.1 ms | **0.9–1.0 ms** | **1.0 ms** (GPU) | **7.1x** |
| `sum of [f32]` (64M) | 3.6 ms | **0.41–0.5 ms** | **0.5 ms** (GPU) | **7.2–8.8x** |
| `nbody f32` (16384) | 32.6 ms | **3.6 ms** | **3.6 ms** (GPU) | **9.1x** |
| `nbody f64` (16384) | 39.3 ms | **32.3 ms** | 39.3 ms (CPU) | **1.2x** |
| `find_signal.br` (end-to-end) | 984 ms | **167 ms** (`on`) | **248 ms** (`auto`) | **4.0x (`auto`) / 5.9x (`on`)** |

Earlier baseline (before device residency, every construct re-copied inputs over
PCIe): `sum of [float]` warm GPU was 43-47 ms (now **0.9-1.0 ms** — a **45x**
reduction in warm GPU latency!), and `sum of [f32]` was 21-26 ms (now
**0.41-0.5 ms**). In `examples/find_signal.br`, the shared signal array is
uploaded once and reused across all 32 satellites, and the output of `par [...]`
feeds directly into `par sum(...)` on the device (`0.0 MB copied, 1 cached`).

What the numbers say:
* **Residency transforms memory-bound workloads.** A single cold pass over a
  537 MB array is still bounded by PCIe transfer, so `auto` runs the first pass
  on the CPU if it can't amortize transfer; once an array is resident on the
  device (either reused across iterations or produced by an earlier `par [...]`
  kernel), `auto` counts its upload cost as 0 bytes and immediately uses the
  RTX 4090's ~1 TB/s VRAM bandwidth (7-9x faster than 32-thread CPU).
* **Work per byte still decides on one-shot transfers.** `nbody f32` moves
  0.5 MB and executes 268M interactions (~9x faster on GPU even cold).
* **f64 is 1/64 rate on GeForce cards.** Mandelbrot f64 still gains 1.6-2.3x;
  `nbody f64` drops copy time from 1.24 ms to 0.066 ms with 4 cached input
  arrays and runs ~1.2x faster warm on GPU.
* **Exact rounding costs a little, guarantees bit-exactness.** Kernels use IEEE
  `div.rn` and `sqrt.rn` and no fused multiply-adds, so every benchmark prints
  the exact same bits on CPU, GPU, and WebAssembly.

## Apple silicon (Metal)

Mac mini, M1 (4 performance and 4 efficiency cores, 8-core GPU), macOS 15. Apple
GPUs have no f64, so only the f32 constructs can run there; the others stay on
the CPU whatever the mode. (Metal also uses the LRU device buffer cache.)

| Benchmark | CPU warm | GPU cold | GPU warm | auto warm |
|---|---:|---:|---:|---|
| nbody f32 | 58 | 149 | 63 | 58 (CPU) |
| sum of [f32] | 7.2 | 228 | 31 | 7.4 (CPU) |

The base M1's GPU is small next to its CPU, and exactness costs more there than
on NVIDIA: `sqrt` and `/` use Metal's precise versions, and since Apple GPUs
flush subnormal f32 values to zero, kernels check for a flushed value (once per
loop iteration) and rerun the construct on the CPU if they find one. Without
those, the n-body step takes 24 ms. Memory is shared with the CPU, so copies run
at memcpy speed; GPUs with more cores (M1 Pro and up) see larger speedups.
