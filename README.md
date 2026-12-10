<div align="center">

<img alt="brine" src="docs/assets/banner.png" width="100%">

**Write the rules once. Let humans or AI write the code. Ship a verified, bit-exact,
parallel native core — standalone or directly into Python, C, Rust, and WebAssembly.**

[![CI](https://github.com/brinelang/brine/actions/workflows/ci.yml/badge.svg)](https://github.com/brinelang/brine/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/brinelang/brine?include_prereleases&sort=semver)](https://github.com/brinelang/brine/releases)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue)](LICENSE)
![Platforms](https://img.shields.io/badge/platforms-Linux%20%7C%20macOS%20%7C%20Windows-lightgrey)

[Website](https://brinelang.org) · [Docs](https://docs.brinelang.org) · [Install](#installation) · [Drop into Python & C](#drop-into-python-c-or-rust-brine-build---lib) · [Tour](#a-quick-tour) · [Language reference](docs/QUICKREF.md) · [Design](docs/DESIGN.md) · [Examples](examples/)

</div>

---

AI coding agents can write thousands of lines of code in minutes — and subtly
game tests, weaken assertions, introduce edge-case panics, infinite loops, data
races, or unintended side effects.

**brine** is a verified, natively parallel language for provably safe logic and
compute cores, built for the age of AI-written code. You write code that reads
like Python and state what must always be true in a locked `RULES.br` file. The
compiler **mathematically proves** your rules (including `forall`/`exists` over
arrays, `old(x)` state transitions, panic-freedom, effect isolation, and total
termination), then compiles to native code that runs across every CPU core, an
NVIDIA or Apple GPU, or a cluster — with **bit-exact results everywhere**.

You don't have to rewrite your stack to adopt it. With `export fn` and
`brine build --lib`, a verified brine module compiles in one command into a
self-contained shared library, a C11 header, and a zero-dependency typed Python 3
module — complete with zero-copy array views and runtime boundary checks for
untrusted callers.

```python
fn is_sorted(xs: [int]) -> bool:
    return forall i in 0..len(xs): forall j in i..len(xs): xs[i] <= xs[j]

export fn binary_search(xs: [int], target: int) -> int:
    requires is_sorted(xs)
    ensures -1 <= result < len(xs)
    ensures result >= 0 or forall k in 0..len(xs): xs[k] != target
    ensures result < 0 or xs[result] == target
    var lo = 0
    var hi = len(xs)
    while lo < hi:
        invariant 0 <= lo <= hi <= len(xs)
        invariant forall k in 0..lo: xs[k] < target
        invariant forall k in hi..len(xs): xs[k] > target
        decreases hi - lo                      # proven to terminate
        let mid = lo + (hi - lo) / 2
        if xs[mid] == target:                  # bounds check proven away
            return mid
        if xs[mid] < target:
            lo = mid + 1
        else:
            hi = mid
    return -1

export fn safe_roots(xs: [float]) -> [float]:
    requires forall x in xs: x.is_finite() and x >= 0.0
    ensures len(result) == len(xs)
    ensures forall y in result: y.is_finite() and y >= 0.0
    return par [sqrt(x) for x in xs]           # all cores / GPU, NaN-free & race-free
```

```sh
brine build --lib --release core.br -o build/core
# Proven 7 rules from RULES.br; the 9 functions they cover can't stop the program
# Output build/core.dll  |  Header build/core.h  |  Python build/core.py
```

```python
import array, core
roots = core.safe_roots(array.array("d", [0.0, 4.0, 9.0]))  # -> BrineArray([0.0, 2.0, 3.0]), zero-copy!
mv = memoryview(roots)                                      # PEP 688 / __array_interface__
core.binary_search([2, 5, 11, 23], 11)                      # -> 2 (proven exact & terminating)
core.binary_search([9, 1, 5], 1)                            # -> ValueError: precondition failed: is_sorted(xs)
```

## Why brine

<table>
<tr><td>📜 <b>Locked rules agents can't game</b></td><td><code>RULES.br</code> + <code>RULES.lock</code> separate human specification from implementation. Every build proves every rule — pure spec predicates, panic-freedom, effect isolation, <code>forall</code>/<code>exists</code> array properties, <code>old(x)</code> transitions, IEEE-754 float finiteness/NaN-freedom, and total termination (<code>decreases</code>) — or nothing builds. Changing an approved rule stops the build (<code>E0613</code>); <code>brine rules --explain</code> renders every rule in plain English.</td></tr>
<tr><td>🔌 <b>Embeddable verified cores</b></td><td><code>export fn</code> + <code>brine build --lib</code> emits a self-contained <code>.dll</code>/<code>.so</code>/<code>.dylib</code>, C11 header (<code>.h</code>), and typed zero-dependency Python 3 module (<code>.py</code>). Supports scalars, strings, flat structs with automatic runtime <code>invariant</code> boundary guards, zero-copy input views and zero-copy <code>BrineArray</code> buffer-protocol returns (<code>memoryview</code> / <code>numpy.asarray</code>), automatic boundary enforcement of <code>requires</code>, and isolated panic capture.</td></tr>
<tr><td>⚡ <b>Natively parallel, bit-exact everywhere</b></td><td><code>par for</code>, <code>par [...]</code>, <code>par sum(...)</code> and <code>par(a, b)</code> are data-race free at compile time. Deterministic tree reductions produce the exact same IEEE-754 bits on 1 thread, 32 threads, NVIDIA CUDA, Apple Metal, and WebAssembly. Hot arrays stay resident on the GPU between constructs.</td></tr>
<tr><td>🔒 <b>No <code>unsafe</code>, no unchecked mode</b></td><td>Overflow, out-of-bounds indexing, and division by zero always trap unless the compiler proved they cannot happen — then the check is removed. In <code>--proven</code> or <code>RULES.br</code>-covered code, zero runtime checks may remain.</td></tr>
<tr><td>🧠 <b>Built-in LSP &amp; developer toolchain</b></td><td><code>brine lsp</code> ships a zero-dependency Language Server over stdio JSON-RPC with live diagnostics and SMT counterexamples on unsaved buffers, hover (types, contracts, <code>RULES.br</code> badges), go-to-definition, canonical <code>brine fmt</code> formatting, quick-fix code actions, and document symbols.</td></tr>
<tr><td>🐍 <b>Python-like, self-hosted, zero deps</b></td><td>Python-like syntax with static types, structs with invariants, enums with exhaustive <code>match</code>, generics, <code>Option</code>/<code>Result</code> with <code>?</code>, <code>world</code> multi-process collectives, and WebAssembly (<code>--target wasm</code> / <code>web</code>). The compiler is written in brine, proves its own lexer panic-free and terminating under <code>compiler/RULES.br</code>, and requires only a C compiler.</td></tr>
</table>

## What brine proves — and what it doesn't

Formal verification claims should be exact and honest:

| Verified at compile time | Outside the proof |
|---|---|
| Array & string bounds, integer overflow, division/shift traps (eliminated when proven, trapped otherwise; 0 remaining in `RULES.br` / `--proven`) | Out-of-memory and stack exhaustion (runtime stops cleanly with a stack-overflow panic) |
| `requires`, `ensures`, `invariant`, `prove`, pure helper functions & predicates (`fn is_sorted`), `old(x)` transitions, and `forall`/`exists` over ranges, arrays, writes, pushes, sorts, and `par [...]` | Arbitrary nonlinear integer identities and floating-point rounding/algebraic identities (floats prove NaN-freedom, finiteness, and sign soundness, and are guaranteed bit-exact IEEE-754 across targets) |
| IEEE-754 float finiteness, NaN-freedom, and sign (`x.is_finite()`, `x.is_nan()`, `x.is_inf()`, `sqrt`, `abs`, `min`/`max`, arithmetic, interval bounds, and `par [...]` float maps) | Unchecked host-language callers (protected instead by automatic runtime `invariant` and `requires` boundary checks on every `export fn`) |
| Total termination via `decreases` (loops, recursion, mutual recursion, lexicographic tuples) — required automatically in all `RULES.br`-covered code (`E0614`) | `extern fn` C code (trusted; listed explicitly in `brine rules --receipt` and forbidden under `effects m: none`) |
| Data-race freedom (`par`), deadlock freedom (`world`), and call-graph effect isolation (`effects m: none`) | Hardware faults / OS kernel bugs |

## Drop into Python, C, or Rust (`brine build --lib`)

Mark any top-level functions with `export fn` and build with `--lib` (or `--target lib`):

```sh
brine build --lib --release examples/verified_core/core.br -o examples/verified_core/build/core
python3 examples/verified_core/demo.py
```

* **Zero external dependencies:** the emitted `.dll`/`.so`/`.dylib` links only OS system libraries; the emitted `.py` uses only Python's standard `ctypes` and `array`.
* **Zero-copy in AND out:** contiguous Python `array.array`, `memoryview`, `bytes`, and NumPy arrays pass straight into brine's parallel CPU/GPU kernels without copying (CoW protects the caller's buffer). Returned arrays come back as zero-copy `BrineArray` buffers supporting PEP 688 `memoryview(arr)`, zero-copy `numpy.asarray(arr)` via `__array_interface__`, `with arr:` deterministic cleanup, and Python `Sequence` equality with `list`/`tuple`. On 8M floats: **0.82 ms vs 187 ms (228x faster)** on reductions, and **15.3 ms** for a full 64 MB-in / 64 MB-out parallel verified map round-trip.
* **Flat structs with runtime invariant guards:** export flat structs (`Order`) and struct arrays (`[Order]`) directly as C11 `typedef struct`s (verified at compile time with `_Static_assert`s) and Python `ctypes.Structure` classes. Every `struct invariant` and `requires` clause — including pure predicates and `forall` quantifiers — is enforced automatically at the boundary so untrusted C/Python callers cannot smuggle invalid data into verified brine code.
* **Host-safe error & panic handling:** `Result[T, str]` maps cleanly to `ValueError` in Python (`BRINE_ERR` + `brine_lib_last_error()` in C), and even an unverified `assert` failure is caught cleanly without crashing the host interpreter.

See [examples/verified_core/](examples/verified_core/) for the complete runnable example.

## Installation

### Quick install

**Linux and macOS**

```sh
curl -fsSL https://raw.githubusercontent.com/brinelang/brine/main/install.sh | sh
```

**Windows** (PowerShell)

```powershell
irm https://raw.githubusercontent.com/brinelang/brine/main/install.ps1 | iex
```

The installer puts `brine` in `~/.brine/bin` and adds it to your `PATH`. Run it
again to upgrade.

| Variable | Effect |
|---|---|
| `BRINE_VERSION=0.4.0` | install a given version (default: the latest release) |
| `BRINE_INSTALL=~/.brine` | where to install (the binary goes in `$BRINE_INSTALL/bin`) |
| `BRINE_NO_MODIFY_PATH=1` | don't add brine to your `PATH` |

Prebuilt archives are also on the [releases page](https://github.com/brinelang/brine/releases).
To uninstall, delete `~/.brine` and the `PATH` line the installer added.

### Requirements

brine needs a C compiler on your machine: `gcc` or `clang`, or MinGW on Windows.
It uses it to build the runtime, to link, and for `--release` and `--lib` builds. Check
your setup with:

```sh
brine doctor
```

WebAssembly builds (`--target wasm` or `web`) also need
[wasi-sdk](https://github.com/WebAssembly/wasi-sdk/releases): unpack it and set
`WASI_SDK_PATH` to its folder. `brine run --target wasm` runs the result with
Node.js.

GPU offload needs nothing extra at build time. If an NVIDIA driver or Apple
silicon is present when the program runs, brine uses it; otherwise everything
runs on the CPU.

### Supported platforms

| Platform | Prebuilt | Native dev builds | Shared lib (`--lib`) | GPU |
|---|:---:|:---:|:---:|---|
| Linux x86-64 | ✅ | ✅ | `.so` + `.h` + `.py` | NVIDIA (CUDA) |
| Linux ARM64 | ✅ | ✅ | `.so` + `.h` + `.py` | NVIDIA (CUDA) |
| Windows x86-64 | ✅ | ✅ | `.dll` + `.h` + `.py` | NVIDIA (CUDA) |
| macOS Apple silicon | ✅ | via C | `.dylib` + `.h` + `.py` | Apple GPU (Metal) |
| macOS Intel | ✅ | via C | `.dylib` + `.h` + `.py` | – |

"Native dev builds" means the compiler writes machine code itself. Everywhere
else, and for `--release` and `--lib` builds, it goes through C. Every platform
can also build WebAssembly (`--target wasm` and `--target web`).

### Your first project

```sh
brine new hello
cd hello
brine run
```

```text
     Built hello v0.1.0 [dev] in 2.03s
   Running target/dev/hello
Hello, brine!
[0, 1, 4, 9, 16, 25, 36, 49, 64, 81]
```

### Build from source

The compiler is written in brine, so the first build starts from its own
generated C, the bootstrap seed (see [bootstrap/README.md](bootstrap/README.md)):

```sh
git clone https://github.com/brinelang/brine && cd brine
# Windows: brine.exe and -lws2_32 -lshell32 instead of -lm -lpthread -ldl
cc -std=c11 -O2 -fno-strict-aliasing -w -Iruntime bootstrap/brinec.c runtime/brine_rt.c -o brine -lm -lpthread -ldl
./brine build compiler/main.br -o brine    # brine rebuilding itself
```

## A quick tour

### Parallel loops, maps and reductions

```python
fn collatz_len(n: int) -> int:
    var x = n
    var steps = 0
    while x != 1:
        x = x / 2 if x % 2 == 0 else 3 * x + 1
        steps += 1
    return steps

fn main():
    let n = 1_000_000
    let lens = par [collatz_len(i) for i in 1..=n]       # parallel map
    let total = par sum(float(l) for l in lens)          # parallel reduction
    let longest = par max(l for l in lens)
    print(f"average steps: {total / float(n):.2f}, longest: {longest}")

    var out = [0.0] * 8
    par for i in 0..8:                                   # parallel loop
        out[i] = sqrt(float(i))

    let (a, b) = par(collatz_len(27), collatz_len(97))   # fork-join
```

| Construct | Meaning |
|---|---|
| `par for i in lo..hi:` | data-parallel loop over a thread pool or GPU |
| `par [e for i in lo..hi]` | parallel map |
| `par sum(e for ...)` | parallel reduction: `sum`, `product`, `min`, `max`, `any`, `all` |
| `par(f(a), g(b))` | fork-join of independent expressions, returns a tuple |

Threads default to all cores; `--threads n` or `BRINE_THREADS=n` changes that.

### Data races are compile errors

Inside a `par` body, outer variables are read-only, except that a `par for` may
write its own element of an outer array (`out[i]`). Break that rule and the
program doesn't compile:

```python
fn main():
    let xs = [1, 2, 3, 4]
    var total = 0
    par for i in 0..len(xs):
        total += xs[i]
    print(total)
```

```text
error[E0501]: cannot assign to `total` inside a `par` body
 --> race.br:5:9
  |
5 |         total += xs[i]
  |         ^^^^^ would be a data race
  |
  = note: `total` is shared by all parallel iterations
  = help: a `par for` may only write `total[i]` (its own element); to combine values use `par sum(...)`, `par [...]`, or a sequential loop
```

### Same bits on every machine

Reductions combine elements in one fixed order that depends only on how many
there are, never on how many threads run. `par sum` over floats gives the same
result on 1 thread, 32 threads, a GPU, or WebAssembly, and it is usually more
accurate than a left-to-right sum. Integer reductions still trap on overflow.

### GPUs, with no code changes — and persistent VRAM residency

A `par for`, `par [...]` or `par` reduction can run on an NVIDIA GPU (CUDA) or an
Apple GPU (Metal). There is nothing to annotate and nothing to install beyond the
driver:

* **The compiler decides what can run there.** Bodies that use numeric code,
  loops, structs and array reads and writes become GPU kernels.
* **Arrays stay resident on the GPU.** A bounded LRU device cache keeps hot
  arrays in VRAM between `par` constructs (e.g., a `par [...]` map feeding a
  `par sum(...)`, or repeated passes over a signal buffer) and invalidates them
  automatically on any CPU write via brine's copy-on-write refcount (`BRINE_GPU_CACHE_MB`
  tunes the cap, default 1024 MiB).
* **The runtime decides when.** It measures each construct on the CPU, counts
  already-cached arrays as zero upload bytes, and offloads when the GPU wins.
* **The results don't change.** Kernels follow the CPU's floating-point rules
  exactly (no fused multiply-adds, exactly rounded `/` and `sqrt`). If a check
  fails on the GPU (overflow, bounds, a contract), the construct reruns on the CPU
  and panics with the usual message.

```sh
brine run examples/find_signal.br --release                 # GPU when it pays off
BRINE_GPU=off brine run examples/find_signal.br --release   # CPU only
BRINE_GPU_LOG=1 brine run examples/find_signal.br --release # where each `par` ran, and why
```

On an RTX 4090 vs a 32-thread Ryzen 9 9950X3D, warm cached GPU execution runs
**7–9x faster** on 64M-element reductions and f32 n-body, and **4–6x faster**
end-to-end on GPS signal acquisition ([examples/find_signal.br](examples/find_signal.br)).
See [bench/gpu](bench/gpu/README.md) for full measurements.

### WebAssembly and the web

The same programs compile to WebAssembly, with the same checks and the same
results:

```sh
brine run --target wasm examples/parallel.br           # a .wasm module, run with Node.js
brine build --target wasm examples/parallel.br         # parallel.wasm, for any WASI runtime
brine build --target web examples/parallel.br -o demo  # demo/: index.html, brine.js, program.wasm
python3 -m http.server -d demo                         # then open http://localhost:8000
```

A web build is a folder you can put on any static host. `index.html` shows what
the program prints; replace it with your own page (rebuilding keeps it) and call
`runInWorker` from `brine.js`:

```js
import { runInWorker } from "./brine.js";
const code = await runInWorker("program.wasm", { args: ["10"], stdout: (text) => show(text) });
```

### Many processes, no deadlocks

The `world` module gives every program MPI-style ranks and collectives:

```python
fn main():
    let rank = world.rank()
    let size = world.size()

    var local = 0
    for i in 0..1_000_000:
        if i % size == rank:
            local += i
    let total = world.sum(local)                 # every rank gets the total

    let all = world.gather_all(rank * rank)      # everyone gets everyone's value
    if rank == 0:
        print(f"{size} ranks, total = {total}, squares = {all}")
```

```text
$ brine run world.br --ranks 4
4 ranks, total = 499999500000, squares = [0, 1, 4, 9]
```

Every communication is collective, and the compiler checks that all ranks make
the same calls in the same order, so a brine program can't hang waiting for a
message that never comes (`E0510`).

### Contracts, quantifiers, `old()`, and termination

```python
struct Counter:
    val: int
    invariant self.val >= 0

    fn inc(ref self, by: int):
        requires 0 < by <= 1_000_000 and self.val <= 1_000_000
        ensures self.val == old(self.val) + by   # relates post-state to entry state
        self.val += by

fn gcd(a: int, b: int) -> int:
    requires a >= 0 and b >= 0
    decreases b                                  # proven to terminate (lexicographic tuples too)
    if b == 0:
        return a
    return gcd(b, a % b)

fn fill_nonneg(n: int) -> [int]:
    requires 0 <= n <= 1000
    ensures len(result) == n
    ensures forall k in 0..len(result): result[k] >= 0
    var out = [0] * n
    for i in 0..n:
        invariant len(out) == n
        invariant forall k in 0..i: out[k] >= 0
        out[i] = i
    return out
```

`brine check --report` lists every runtime check the prover couldn't remove. With
`proven = true` under `[check]` in `brine.toml` (or `--proven`), every remaining
runtime check or `assert` is an error (`E0607`). Failed proofs show the known facts,
the goal, and counterexample values the prover couldn't rule out.

### RULES.br: the locked specification layer

Contracts say what each function does. `RULES.br` says what the whole program or
library must do, in a file its owner approves and every build proves. When an AI
agent writes the implementation:

* Every rule in `RULES.br` is proven on every `build`, `check`, `run`, and `test`,
  or nothing is built.
* Everything a rule covers is proven **panic-free** (no remaining runtime checks,
  `assert`, `panic`, `exit`, or `unwrap()` — `E0607`, `E0611`) **and totally
  terminating** (`E0614`: every `while` loop and recursive cycle must be proven to
  finish).
* `effects m: none` enforces call-graph purity (`E0612`).
* `brine rules approve` locks the rules and `rules/` vocabulary into `RULES.lock`
  (protected by `CODEOWNERS`). If anyone — human or agent — edits a rule, the
  build stops (`E0613`) until the owner approves it again.
* `brine rules --explain` renders every rule in plain English for human review.

```python
# examples/verified_core/RULES.br
import core

rule "core has no hidden side effects":
    effects core: none

rule "clamped scores always stay in bounds" for xs: [int], lo: int, hi: int:
    requires lo <= hi
    let ys = core.clamp_scores(xs, lo, hi)
    prove len(ys) == len(xs)
    prove forall i in 0..len(ys): lo <= ys[i] <= hi

rule "binary search is exact, panic-free, and terminates" for xs: [int], target: int:
    requires forall i in 0..len(xs): forall j in i..len(xs): xs[i] <= xs[j]
    let idx = core.binary_search(xs, target)
    prove -1 <= idx < len(xs)
    prove idx >= 0 or forall k in 0..len(xs): xs[k] != target
    prove idx < 0 or xs[idx] == target
```

```text
$ brine rules examples/verified_core/core.br
RULES.br: 5 rules, 5 proven
  ✓ proven      core has no hidden side effects
  ✓ proven      clamped scores always stay in bounds
  ✓ proven      binary search is exact, panic-free, and terminates
  ✓ proven      withdraw never overdraws or overflows
  ✓ proven      sum_squares is panic-free and terminating
done: yes, every rule is proven
```

brine's own compiler uses `compiler/RULES.br` to prove its 1,280-line self-hosted
lexer, register allocator, IR optimizer, and solver predicates pure, panic-free,
and terminating on every build.

### Structs, enums and errors as values

```python
struct Point:
    x: float
    y: float

    fn dist(self, other: Point) -> float:
        let dx = self.x - other.x
        let dy = self.y - other.y
        return sqrt(dx * dx + dy * dy)

enum Shape:
    Circle(radius: float)
    Square(side: float)
    Dot

    fn area(self) -> float:
        match self:                    # must cover every case
            case Shape.Circle(r):
                return 3.14159 * r * r
            case Shape.Square(s):
                return s * s
            case Shape.Dot:
                return 0.0

fn parse_bit(s: str) -> Result[int, str]:
    if s == "0":
        return Ok(0)
    if s == "1":
        return Ok(1)
    return Err(f"not a bit: {s}")

fn load(path: str) -> Result[int, str]:
    let text = read_file(path)?        # an Err goes back to the caller
    return parse_bit(text.strip())
```

### Tests are part of the language

```python
test "clamp stays in range":
    assert clamp(15, 0, 10) == 10
    assert clamp(-5, 0, 10) == 0
```

```text
$ brine test examples/contracts.br
test clamp stays in range ... ok
test binary search finds every element ... ok

test result: ok. 2 passed; 0 failed; finished in 0.03s
```

## The `brine` command

| Command | What it does |
|---|---|
| `brine new <name>` / `brine init` | create a project (with starter `RULES.br` and `AGENTS.md`) |
| `brine run [file] [-- args]` | build and run (`--release`, `--threads N`, `--ranks N`, `--target wasm`) |
| `brine build` | build a binary or library (`--lib`, `--release`, `--debug`, `-o`, `--emit-c`, `--target host\|lib\|wasm\|web`) |
| `brine check` | type-check and prove without building (`--report` lists remaining runtime checks) |
| `brine test [filter]` | run `test "...":` blocks in parallel |
| `brine fmt` | format sources (`--check`) |
| `brine rules` | which rules in `RULES.br` are proven and approved (`approve`, `--explain`, `--receipt`) |
| `brine spec-diff` | which specs got weaker since a git revision (`--base main`) |
| `brine debug` | debug build, then launch `gdb` or `lldb` |
| `brine explain E0614` | explain an error code |
| `brine guide` | the whole language on one page |
| `brine doctor` | check your toolchain |

Building, checking and testing take `--json` for machine-readable output, one
JSON object per line.

## Examples

| Example | What it shows |
|---|---|
| [verified_core/](examples/verified_core/) | locked `RULES.br` (`forall`, `decreases`, `effects: none`) + `brine build --lib` imported directly from Python 3 |
| [find_signal.br](examples/find_signal.br) | finding GPS satellites in noise: proofs and persistent GPU execution together |
| [contracts.br](examples/contracts.br) | `requires`, `ensures`, `invariant`, and a binary with zero runtime checks left |
| [parallel.br](examples/parallel.br) | `par` maps, reductions, loops and fork-join |
| [world.br](examples/world.br) | multi-process: collectives, ring messages, all-to-all |
| [shapes/](examples/shapes/) | structs, enums, methods, `match` and modules |
| [hello.br](examples/hello.br) | the smallest program |

## Documentation

* [brinelang.org](https://brinelang.org): the brine website
* [docs.brinelang.org](https://docs.brinelang.org): the documentation online
* [docs/QUICKREF.md](docs/QUICKREF.md): the whole language on one page (also `brine guide`)
* [docs/DESIGN.md](docs/DESIGN.md): philosophy, architecture, roadmap and open decisions
* [CHANGELOG.md](CHANGELOG.md): what changed in each release

## Status

brine is young (v0.x): the language and tools still change between minor
releases. It runs on Linux, macOS and Windows, and its self-hosted compiler
builds itself to a bit-exact fixed point on every CI run.

Next on the [roadmap](docs/DESIGN.md#5-roadmap): Mach-O output for native dev
builds on Apple silicon, a built-in linker so builds don't need a C toolchain,
AMD and Intel GPUs through Vulkan, an LSP server, and a package manager.

## Contributing

Contributions are welcome. [AGENTS.md](AGENTS.md) explains how the repository is
laid out, how to build and test the compiler, and the commit conventions;
[docs/RELEASING.md](docs/RELEASING.md) covers pull requests and releases. The
full test suite runs with:

```sh
./brine test tests/integration.br
```

## License

brine is licensed under the [Apache License 2.0](LICENSE).
