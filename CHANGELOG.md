# Changelog

All notable changes to brine. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and the project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html) (see `AGENTS.md`).

## [Unreleased]

## [1.0.0] - 2026-12-21
First stable release: frozen `RULES.br` & contract semantics, flat `--json` v1 diagnostics with millisecond incremental proof caching, cryptographic `brine.lock` spec governance & official agent skills, hardened prover soundness & TCB audit, drop-in C/Rust/Python/TypeScript/WASM interop, and a reproducible 5-task agentic verification benchmark.

### Added
- **Machine-readable `--json` v1 diagnostic schema** (`schema_version: 1`): flat `error_code`, `file`, `line`, `col`, `rule_id`, `obligation_kind` (`requires`/`ensures`/`invariant`/`prove`/`safety`/`effect`/`race`/`control_flow`/`deadlock`/`termination`/`spec`), `counterexample_witness`, and `suggested_fix` across `brine check`, `brine build`, `brine test`, `brine verify-lock`, `brine explain <CODE> --json`, and `brine check --report --json` (100% backward compatible with existing JSON fields).
- **Incremental per-function proof cache** (`compiler/proofcache.br` v2) keyed by resolved typed AST, canonical module-qualified type identities, folded constants/arrays, `embed()` payloads, defaults, and `RULES.br` hash with SHA-256 integrity and AST check-site validation, plus `need_rt = false` fast frontend checking (~10 ms edit-verify loops).
- **Agentic loop controls:** `--fail-fast`, `--max-errors <N>`, and `--no-cache` on `check`, `build`, `run`, and `test`.
- **Cryptographic specification locking (`E0616`):** `brine lock` and `brine verify-lock` hash `RULES.br`, each rule, `rules/**/*.br` vocabulary, `# @locked` contract surfaces (allowing body edits), and `# @locked-start`..`# @locked-end` blocks via pure-Brine FIPS 180-4 SHA-256 (`compiler/sha256.br`) into a tamper-evident `brine.lock` manifest using Brine's lexer and parser.
- **First-party agent skills & CI governance:** [`skills/brine-implementer/`](skills/brine-implementer/) and [`skills/brine-spec-author/`](skills/brine-spec-author/), composite GitHub Action [`.github/actions/verify-spec-lock/`](.github/actions/verify-spec-lock/action.yml), staged-index pre-commit hook [`scripts/pre-commit-spec-lock.sh`](scripts/pre-commit-spec-lock.sh), `.pre-commit-hooks.yaml`, and `templates/CODEOWNERS.example`.
- **Trusted Computing Base audit & cross-target bit-identity matrix:** [`docs/TCB.md`](docs/TCB.md), 33-case adversarial soundness test gauntlet, and `tests/programs/bit_identity.br` verifying bytewise 64-bit FNV-1a bit-identity across 1t/4t/32t CPU, C backend, CUDA/Metal GPU, and WASM32.
- **Production interop (C ABI v1 + WASM reactor):** static library archives (`brine build --lib --static` → `.a`), Windows `.lib` COFF import libraries, `--emit-c-header`, safe Rust edition-2024 bindings (`--emit-rust`), typed TypeScript/Bun FFI bindings (`--emit-ts` with `--lib`, with strict range checking and pointer-ABI struct trampolines `__brine_ptr_*`), standalone WebAssembly reactor + TypeScript loader (`brine build --target wasm --emit-ts`), and multi-language [`examples/interop/`](examples/interop/).
- **5-task agentic verification benchmark & technical report:** [`bench/agentic/`](bench/agentic/) (financial ledger, binary protocol parser, parallel ring buffer, RBAC policy evaluator, deterministic fixed-point physics kernel), reproducible harness [`bench/agentic/run_bench.py`](bench/agentic/run_bench.py), [`bench/agentic/RESULTS.json`](bench/agentic/RESULTS.json), and [`docs/BENCHMARK_REPORT.md`](docs/BENCHMARK_REPORT.md).
- **v1.0.0 Stability & Compatibility Guarantee:** [`docs/STABILITY.md`](docs/STABILITY.md) freezing `RULES.br`, core contract semantics, `--json` v1 schema, `brine.lock` v1, and C ABI v1.

### Fixed
- Blocked direct and mutually recursive circular postconditions from assuming contracts currently being established (`compute_spec_sccs` + `ensures_stack` in `compiler/verify.br`).
- Preserved callee pre-state (`old_env`) inside quantified facts (`QFact`) so `old()` in `forall`/`exists` postconditions evaluates in the callee's entry state.
- Evaluated `while` loop `decreases` measures before mutating loop guards and disabled unsound automatic measure inference when a guard mutates loop variables.
- Required proven callee preconditions before unfolding or applying congruence to specification calls in `eval_pure_call`.
- Isolated panics inside parallel `par` / `par(...)` worker threads under `--lib` (`runtime/brine_rt.c`) so worker panics propagate cleanly to the calling FFI thread instead of crashing the host process.
- Fixed WASM32 return/error pointer-slot marshalling (`brine_pslot` + `BR_LDP`), preserved embedded NUL bytes in `brine_lib_last_error_len()`, guarded `brine_lib_alloc` against `n < 0` and `n > SIZE_MAX`, and conditioned `brine rules --receipt` termination claims on passing verification.

## [0.11.0] - 2026-12-10
Embeddable verified shared libraries for C and Python, a built-in zero-dependency LSP server, and major prover upgrades with adversarial soundness hardening.

### Added
- Embeddable verified shared libraries (`export fn` + `brine build --lib` / `--target lib`, error `E0710`): compiles verified modules into native `.so`/`.dylib`/`.dll` shared libraries alongside a C11 header (`.h`) and zero-dependency typed Python 3 bindings (`.py`). Supports scalars, `str`, flat scalar structs (with C11 `_Static_assert` layout verification and Python `ctypes.Structure` classes), flat arrays, `()`, and `Result[T, str]`. Automatically enforces every struct `invariant` and `requires` clause at the untrusted FFI boundary, uses zero-copy copy-on-write input views, returns zero-copy `BrineArray` buffers (PEP 688 `__buffer__` and `__array_interface__`), and isolates panics/OOM via thread-local `setjmp`/`longjmp`.
- Built-in Language Server (`brine lsp`) over stdio JSON-RPC with live type and proof diagnostics (including counterexamples), hover, go-to-definition, document formatting, quick-fix code actions, and document symbols.
- Termination proofs with `decreases` clauses on `while` loops and recursive (including mutually recursive) functions (`E0615`), automatically enforced for `RULES.br`-covered code and functions called from specifications.
- `old(expr)` in `ensures` postconditions to refer to parameter values (including `ref self`) at function entry.
- Bounded `forall` and `exists` quantifiers over ranges and arrays in contracts, `prove`, `RULES.br`, and runtime `assert`s, with prover tracking through array writes, `.push()`, `[v] * n`, `.sort()`, and `[...]` / `par [...]` comprehensions.
- Pure user functions and predicates in specifications (unfolded or reasoned about via contracts and congruence), with transitive purity checking (`E0606`) and strict totality enforcement.
- Float predicates (`x.is_finite()`, `x.is_nan()`, `x.is_inf()`) and sound IEEE-754 finiteness, NaN-freedom, and sign reasoning through arithmetic, `sqrt`, `abs`, `min`/`max`, intervals, and `par [...]`.
- Symbolic `Option` and `Result` reasoning across `match`, `?`, `is_some`/`is_none`/`is_ok`/`is_err`, `unwrap`/`unwrap_err`/`unwrap_or`, and `ok`/`err`/`ok_or`.
- Flagship end-to-end example in `examples/verified_core/` (`core.br`, `RULES.br`, `RULES.lock`, `demo.py`) demonstrating a rules-proven Python/C library core.

### Fixed
- Hardened prover soundness against adversarial edge cases: payload-aware congruence keys for floats (including `-0.0` vs `+0.0`) and enums, strict totality enforcement for spec-called functions (preventing `ensures false` smuggling via infinite loops, `assert`, `unwrap()`, division by zero, or overflow), exact `f32` constant rounding, and sound `f64`/`u128` to `f32` narrowing (including negative underflow to `-0.0` and overflow).
- Added FFI `int64_t` byte-size overflow guards and aligned both the C and native runtimes on strict RFC 3629 UTF-8 validation (rejecting overlong forms, UTF-16 surrogates, and code points above `U+10FFFF`).
- Set platform-native shared-library internal names (`DT_SONAME` on Linux, `@rpath/` `install_name` on macOS, PE export name on Windows) and `lib<name>` Unix output stems for `brine build --lib -o` so generated `.so`/`.dylib`/`.dll` artifacts link cleanly from C and never shadow Python wrapper modules.

## [0.10.0] - 2026-12-09
Language ergonomics, stdlib helpers, and faster native dev builds and test sharding.

### Added
- Type aliases (`type Id = int`, `type Pair[T] = (T, T)`), including generic
  aliases, expanded at type-check time and usable in annotations, signatures,
  struct fields and module imports.
- Default parameter values (`fn connect(host: str, port: int = 8080)`), named
  arguments (`connect("example.com", timeout=5)`), and default struct field
  values (`struct Config: port: int = 8080`).
- Struct update syntax (`Point(..p, x=10)`) to copy a struct while overriding
  named fields without mutating the original.
- Pattern-binding control flow: `if let Pat = expr:` (with optional `else:`),
  `while let Pat = expr:`, and `let Pat = expr else:` (whose `else` branch
  must diverge via `return`, `break`, `continue`, `panic` or `exit`).
- `match` as an expression (`let s = match x: case ...: val`), returning a
  value from every arm.
- `zip(a, b)` for lockstep iteration over two arrays up to the shorter length.
- Map comprehensions (`{k: v for x in xs}`, with optional `if` filter).
- Filtered parallel comprehensions (`par [expr for x in xs if cond]`).
- Endian byte conversion methods on fixed-width integers (`to_le_bytes`,
  `to_be_bytes`, `from_le_bytes`, `from_be_bytes` on `u16`/`i16`/`u32`/`i32`/
  `u64`/`i64`/`u128`/`i128` and `int`), with length checks proven away when
  the slice length is known.
- `brine test --shard <i/n>` to deterministically partition a test run across
  multiple machines or CI jobs.

### Changed
- Native register allocation caps its interference matrix at the 2,048 most-used
  candidates per function, and `compiler/explain.br` uses multiline string
  literals instead of ~1,400 runtime concatenations — cutting dev builds of
  large straight-line functions (and the compiler itself) by an order of
  magnitude.
- `BRINE_VERIFY_IR=1` verifies functions in parallel and checks post-SSA IR
  directly inside the x86-64 and AArch64 backends without optimizing twice.

### Fixed
- Fixed a verifier panic when checking `Option.None` in a module that also
  defines a generic enum.

## [0.9.2] - 2026-11-09
Fixes for what twelve real projects found in 0.9.1 (the 0.9.1 stress lab).

### Changed
- `s[i]` on a `str` is the whole character that starts at byte `i` (`"aé"[1]`
  is `"é"`), so every `str` stays valid UTF-8. An `i` inside a character
  panics, as a slice there does. ASCII indexing is unchanged, but code that
  walks a `str` one byte at a time with `s[i]` and `i += 1` now panics on
  non-ASCII text: step with `i += len(s[i])`, or use `s.bytes()` for bytes.
- `str.from_utf8`, `read_file`, arguments, environment variables and
  directory names follow RFC 3629 exactly: overlong forms, surrogates and
  code points past U+10FFFF are rejected (or, for text from outside the
  program, replaced by U+FFFD).
- `brine spec-diff --json` gives each finding a `spans` list in the shape of
  diagnostics instead of a `location` string. `spec-diff` now follows
  renames, signature changes and removed items, so renaming is no longer a
  way past a spec gate; the diff is shown before any errors.
- `brine test` builds every file of a project, as `check` does, and says
  `running N tests in M files`. A filter that matches nothing, a second
  filter, or a folder that isn't a project is an error, not an empty pass.
- A value flag followed by another flag (`-o --json`) and a switch given a
  value (`--json=false`) are errors. `--json` covers every command:
  `run` ends with `{"exit":N}`, and `test`, `--version`, help, `guide`,
  `emit-ir`, `emit-c` and `rules --receipt` print JSON.
- An exit code outside the 32-bit range, from `exit` or `main`, is a panic
  instead of a truncated code.
- `" ".to_float()` is `None` and `float(" ")` panics: blank text is no number.
- Imports not found from the main file's directory are found from the
  importing file's own directory too (the main file's directory still comes
  first). `rules` commands use the RULES.br `check` uses, and builds say when
  a project's rules don't apply to a program outside its source folder.
- `world`: collectives are matched by operation and order, not source line;
  E0510 accepts rank-dependent branches that communicate the same way, and
  code that only runs on a world of one. A bad `BRINE_RANK`,
  `BRINE_WORLD_SIZE` or `BRINE_PEERS` is an error (exit 2). A rank that
  calls `exit(n)` with an error code stops the others (after 2 s).
- Runtime panics end with a line of help for the common cases (index out of
  bounds, `unwrap` on `None`, division by zero, a missing map key, ...), a
  failed `assert a == b` prints both sides, and a panic's call chain shows
  inlined functions and each frame's call line, on AArch64 too.
- Diagnostics: code written in Python, Rust, Go or C style (`vec![]`,
  `Type::new()`, `fmt.Println`, `xs.sort(reverse=True)`, `List[int]`, ...)
  gets E0115 or a help that says what brine writes, with a fix where the
  fixed program checks. A long source line is shown in a 120-character
  window. New warning W0006: a bare name in a `case` that was meant as a
  constant or a variant. E0614 shows the values that make a check fail and
  also catches `int("abc")`, `None.unwrap()` and a missing literal map key.
- Failed proofs say what is missing in the code's own terms: a called
  method's weak `ensures`, an `ensures` a return can never meet, the
  element of a loop by the loop variable's name. W0005 names the checks the
  prover gave up on, and `check --report` marks them.
- `atan2` and `hypot` are correctly rounded and give the same bits on every
  backend; they cost more (about 23 ns and 7 ns).
- Constants: tuples in a constant array, untyped literals past `int`
  (`const SIGN = 0x8000000000000000`), `i128(-big)` and 128-bit shifts in
  constants are accepted.
- Faster: release builds use jump tables for dense `match`es again (10x on
  a bytecode loop), small functions that return a struct or tuple are
  inlined (BLAKE2b-style code 2-4x), byte scans run 16 bytes at a time
  (10x), `for j in 0..len(src): out[j] = src[j]` is one copy (20x), `par`
  threads no longer contend on a shared array's count (2 threads were 9x
  slower than 1), each thread gets its own heap for big blocks on Windows
  (6-20x for allocating `par` jobs), a `let` of an element no longer
  makes the next write copy the array, and 8- and 16-bit rotates are one
  instruction.
- Proving is about linear in a function's length (an `elif` chain of 6,400
  arms took 3.6 GB), and past its limits the prover still proves what
  plainly holds instead of failing true claims.
- `os.sleep` on Windows sleeps about as long as asked (1 ms was 15.6 ms),
  `read_file` keeps a big file in memory once, and `BRINE_GPU_LOG` and GPU
  auto mode choose and explain better.

### Fixed
- Soundness: a value made on one path (a dead arm of `a if c else b`, a
  sibling branch) could prove checks on other paths, so `--proven` code
  could read out of bounds. A `u128` bound divided by a constant looked
  real, so false claims were proven and conversion checks dropped. A
  literal's element (`[p, q][i]`) bounded its index on every path.
- Concurrent `brine run`s and builds no longer prune, overwrite or half-link
  each other's programs and cache objects (on Windows, macOS and Linux, and
  through C).
- The compiler no longer overflows its stack on long chains like
  `a + b + c + ...` (about 1,200 terms).
- `--release` struct copies read padding as zero, not as an unset value
  (`Mixed(tag: u8, w: u16)` printed a wrong `w`).
- Struct invariants lock only the paths they read (E0406).
- `brine debug` keeps gdb's backtrace and locals right at a panic, and
  finishes when there is no terminal. A stack overflow on an Intel Mac
  names its frames.
- A rank that panics, runs out of memory or ends normally is no longer
  reported wrongly as "stopped" by its peers on Windows.
- `read_file` on a directory says it is a directory. `brine new` asks git
  whether it is inside a repository. `fmt` names a byte that isn't UTF-8 and
  where. `build -o /dev/null` (or `nul`) keeps nothing.
- `BRINE_VERIFY_IR=1` accepts release builds made with `BRINE_SSA=0`. Out of
  memory in `--release` reports an array's size as written.
- `rules --explain` names methods, says what "proven" covers, and picks
  "a"/"an" right; `effects m: extern` parses, and `os.name()` is no effect.
  W0003 points at the rules not approved yet. `brine check` on a module
  RULES.br imports no longer prints every error twice, and on a lone file
  that can only be a program fails E0703 as `run` does.
- The guide and `brine explain` no longer contradict the compiler; every
  error code has an example, and the guide's examples are tested.

## [0.9.1] - 2026-11-08
Fixes for what twelve real projects found in 0.9.0 (the 0.9.0 stress lab).

### Changed
- `--proven` code and code a rule covers must now be free of every runtime
  check that can fail, including string slices, `int(s)` / `float(s)`,
  `find` / `index` with a start, `min` / `max` of an empty array, `sum`,
  `unwrap()`, `range` steps and `extern` strings. Code 0.9.0 wrongly called
  proven can now fail with E0607; `brine explain E0607` says what to write
  instead.
- A runtime check that fails every time it runs (`xs[5]` on a 3-element array,
  `10 / 0`) is an error, E0614, and the proofs after it still have to hold.
  `assert false` written on purpose is still allowed.
- An unapproved change to RULES.br (E0613) is a warning in dev builds, `check`
  and `test`, and an error in `--release` builds, `brine rules` and CI (the
  `CI` environment variable). `brine rules approve` no longer needs `brine.toml`.
- A project's RULES.br applies to the main files in its source folder and the
  modules they import, not to every file near it: scratch files, repros and
  tools no longer fail E0610 / E0701. The build line names the RULES.br it used.
- A struct invariant only stops writes to the fields it reads (E0406).
- `brine new` no longer approves a starter rule, so a new project's first file
  read works; its AGENTS.md says to run `rules approve` only when the owner
  asked for the rule change. It doesn't run `git init` inside a repository.
- f-string widths align strings left (as in Python and the guide) and count
  characters, not bytes: `f"{s:6}"`.
- `to_float()` and `float()` read decimal only, like `int()`:
  `"0x10".to_float()` is `None`.
- A constant whose value overflows its type, or a conversion in a constant that
  would panic (`const A: u8 = 200 + 100`, `u8(300)`), is an error (E0317)
  instead of a wrong value.
- Every `--json` error, from any command, has one shape:
  `{code, message, spans, help, notes}`; `brine run --json` prints a panic in
  that shape too.
- The build cache prunes itself, least recently used first, above
  `BRINE_CACHE_SIZE` (default 2G). It can't see what older versions left in it:
  delete the cache folder once to reclaim that space.
- Rotates compile to one instruction (ChaCha20 1.75x faster), 128-bit products
  use the multiply-high instruction (3.6x), proven narrowing conversions cost
  nothing and unproven ones and shifts are inline, and copy-on-write checks
  move out of loops (Dijkstra 1.15x).
- `read_bytes` / `read_file` no longer hold two copies of the file; wasm
  allocation no longer slows as the heap grows.

### Fixed
- `--release` builds no longer crash on a loop over a struct's array field
  that range versioning copied (a pointer only the fast copy set).
  `BRINE_VERIFY_IR=1` checks the compiler's IR, and the tests use it.
- `brine check` no longer takes exponential time and memory on long functions
  (54 GB, then a silent exit): proving is about linear in a function's length,
  with a work budget and a memory ceiling per function that warn (W0005) and
  keep the runtime checks. Release builds of large constant arrays are fast.
- The prover knows more: `int(x)` of a float after a range check, lengths
  after `+=` on arrays and from `starts_with`, `bytes()` and `chars()`,
  bounds of `a if c else b`, the same value for the same bit operation or
  pure call (a call in a `while` condition informs the body), array elements
  a store at another index can't change, constants built from imported ones,
  128-bit checks well inside the range, and products such as
  `y*w + x < w*h`. Prover notes name values as the source does (no more `?`
  or `for'305`) and are at most about 400 characters.
- `--report` no longer says "0 remain" while checks still run, and marks
  "always fails" apart from "might fail".
- E0510 no longer fires when each arm of a `match` or `if` does the same
  communication.
- GPU `auto` no longer offloads loops whose copies cost more than the work
  (`par` maps over arrays of arrays), and `BRINE_GPU_LOG=1` says why.
- Panics show the values involved (an overflow's operands, a failed
  conversion's input) and, on x86-64, the functions they came through; a stack
  overflow names its function. `brine debug` stops at a panic.
- Out of memory is a panic that says how much was asked for.
- `brine check` checks what `brine run` checks (`main`'s signature, a missing
  `main`) and every file of a project.
- `brine run` passes a program's exit code through instead of calling codes
  above 255 a crash.
- A UTF-8 byte order mark at the start of a file is skipped, and `fmt` removes
  it; E0101 names invisible and look-alike characters.
- On Windows, a running program can be rebuilt, and paths over 260 characters
  work in the runtime.
- `.brine-hash` files are kept in the cache, not next to `-o` outputs.
- `fmt` keeps aligned trailing comments and skips nested projects and
  `node_modules`.
- Constants accept conversions (`u8(3)`, `u64(0x…)`, `f32(1) / f32(255)`), an
  untyped constant adapts to its context like its literal, a module's constant
  can be a `case` pattern, and `Box[(int, int)]` is one type argument.
- A loop that changes `self` only through its `ref self` methods keeps the
  invariant.
- Diagnostics: helps that work when followed (`let Some(x) = opt` suggests
  `match`), constructs from other languages named (E0115), suggested fixes that
  keep the code valid (`println!` became `printlnnot`), carets aligned after
  tabs and wide characters, an unclosed bracket reported where it opens, fewer
  cascades. 92% of the diagnostics corpus now has a help line (52% before).
- `rules --explain`, `rules approve`, `spec-diff` and `fmt` papercuts; unknown
  `brine.toml` keys warn (W0004).
- The C runtime reads "nan" as the canonical quiet NaN, as native code does.
- WebAssembly `list_dir` works under Node.js on Windows.
- Stale texts that still mentioned a C compiler (`doctor`, `explain E0702`).

## [0.9.0] - 2026-11-06
### Added
- `brine emit-ir` prints a program's intermediate representation, the code the
  native backends compile.

### Changed
- brine no longer needs a C compiler on x86-64 (Linux, Windows, macOS) or ARM64
  (Linux, Apple silicon). Every build there, dev, `--debug` and `--release`, is
  native machine code, linked by brine itself into PE, ELF or Mach-O
  executables. A C compiler is still used on other platforms, with
  `BRINE_BACKEND=c`, and for WebAssembly (through wasi-sdk).
- Release builds on x86-64 and ARM64 are native, and as fast as or faster than
  the C backend's on every benchmark in `bench/compare.br`. Examples on x86-64:
  mandelbrot 1.3x, binarytrees 1.2x and fannkuch 1.15x faster than release C;
  on ARM64: mandelbrot 1.5x, binarytrees 1.1x and sieve 1.1x faster.
- The native code generator has an SSA optimizer, register allocation from
  liveness, inlining, and vector kernels (SSE2, AVX2 and AVX-512 on x86-64, NEON
  on ARM64) for float and integer array loops.
- Native release builds optimize functions in parallel: a release build of the
  compiler on x86-64 takes 1.8 s instead of 3.3 s.
- The runtime's string, array and map fast paths are written in brine
  (`runtime/rt.br`) and inlined into native programs.
- Building brine itself starts from the previous release's binary
  (`sh scripts/dist.sh bootstrap`), not a generated C seed.
- `brine rules --receipt` names the C compiler as trusted only where builds use one.

### Fixed
- `brine` can replace itself on Windows while it runs.
- A `match` compiled to a jump table could skip a value it reads.
- Debuggers see `ptr` values as pointers.
- Const arrays accept `u64` values above `i64`'s range.
- `BRINE_LEAKCHECK` counts live objects on macOS too.

## [0.8.0] - 2026-11-04
### Added
- `RULES.br`: rules that say what the whole program must do, written and
  approved by its owner, and proven on every `build`, `run`, `test` and `check`.
  An unproven rule means nothing is built. A rule is a block like a `test`:
  `rule "name" for x: T, ...:` with `requires`, `let` and `prove` lines, over
  every input of those types. Agents write the code that keeps the rules;
  people decide what they say.
- Code a rule covers (everything its body and its `proven m.f` lines call) can't
  stop the program. Every runtime check there must be proven away (E0607), and
  it can't reach `panic`, `exit` or `unwrap()` (E0611), so a proof can't pass by
  stopping the program instead.
- `effects m: none` (or `console`, `files`, `clock`, `network`, ...) in a rule
  decides which effects module `m` can have, over everything it calls (E0612).
- `brine rules approve` records the owner's approval in `RULES.lock`: a hash of
  each rule, of RULES.br's own definitions and of each file in `rules/`, where
  definitions the rules judge by live. An approved rule or file that changes or
  goes away stops the build (E0613); a new rule only warns (W0003). Comments
  and layout don't count as changes.
- `brine rules` lists every rule as proven or not and approved or not (`--json`
  for tools). `--explain` renders the rules in plain English, mechanically,
  so the owner can check they say what was meant. `--receipt` writes a summary
  for a pull request, and `--base <rev>` adds what was approved since then.
- `brine new` and `brine init` write a starter `RULES.br`, approved, and the
  project's AGENTS.md tells agents to fix the code when a rule fails, never the
  rule.
- E0610 reports a malformed rule: outside RULES.br, unnamed or named twice,
  promising nothing, naming an unknown function or effect, a second RULES.br
  next to the main file, or an import of RULES.br.

## [0.7.0] - 2026-10-29
### Added
- `brine spec-diff [--base <rev>]` compares every `requires`, `ensures` and
  struct `invariant` with a git revision (default `HEAD`) and says which ones
  got weaker or stronger. The prover decides this, not a text diff, so the same
  spec written another way is not a change. It exits 1 when a function promises
  less or asks more of its callers, and counts the runtime checks left before
  and after. Run it in CI against the base branch to catch a change that makes
  the proofs pass by proving less.
- Struct invariants: `invariant` lines in a struct state facts about `self` that
  every value of the type keeps. They are proven where a value is built and
  where a `ref self` method returns, and known everywhere else, so functions
  that take the type need no `requires` for them. Only the struct's own methods
  may change its fields (E0406). E0609 reports an invariant that can't be
  proven. Generic structs can't have invariants yet (E0112).
- Failed proofs show values the prover can't rule out (`len(xs) = 0`), so you
  can tell a bug in the code from a fact the prover is missing.
- `proven = true` under `[check]` in brine.toml (or `--proven`) makes every
  runtime check the prover can't remove an error (E0607), so the program can't
  stop on a failed bounds, overflow, division, conversion or map-key check, or
  on an `assert`. `test` blocks are exempt.

### Changed
- A function whose `requires` can never all hold is an error (E0608). Before,
  every claim in its body was proven without meaning anything. Fix the
  `requires` that is wrong.
- `brine check --report` also lists the `assert`s outside `test` blocks, since
  they are runtime checks too.
- Building the same program to a second output reuses the objects already
  compiled for the first, instead of compiling them again.

### Fixed
- A failed proof in generic code is reported once, not once for each instance.

## [0.6.0] - 2026-10-28
### Added
- Reading input: `input()` / `input(prompt)` returns the next line of stdin as an
  `Option[str]` (`None` at its end) and `read_stdin()` all of it. Binary files:
  `os.read_bytes(path)` and `os.append_bytes`, and `str.from_utf8(bytes)` checks
  and converts. `append_file(path, text)` appends without rewriting the file.
- Parsing that doesn't panic: `s.to_int()` and `s.to_float()` return an `Option`
  (`s.to_int[u8]()` for other widths). `int()` and `float()` accept `_` between
  digits, like literals.
- Math: `asin`, `acos`, `atan`, `atan2`, `sinh`, `cosh`, `tanh`, `exp2`, `log2`,
  `log10`, `cbrt` and `hypot`, on `float` and `f32`; `pow` on `f32`. Float bits:
  `x.to_bits()`, `float.from_bits(u)`, `f32.from_bits(u)`.
- Integer methods: `wrapping_add`, `wrapping_sub`, `wrapping_mul`, `wrapping_neg`,
  `rotate_left`, `rotate_right`, `count_ones`, `leading_zeros` and
  `trailing_zeros`. Compound assignments `&=`, `|=`, `^=`, `<<=` and `>>=`. A
  literal takes the type it's converted to (`u64(0xcbf29ce484222325)`).
- `s.find(sub, start)` and `xs.index(x, start)`; `xs + ys` and `xs += ys` join
  arrays; `s * n` repeats a string.
- Format specs `{x:g}` and thousands separators `{n:,}` (also `{x:>12,.2f}`).
- `flush()`, and `os.thread_count()` (the threads `par` uses).
- Ordering: `<`, `<=`, `>`, `>=` compare tuples and structs part by part and enums
  without data in declaration order, so `sort()`, `min`/`max` and
  `min(... for ...)` work on them.
- Constants: array constants (`const TABLE = [1, 2, 3]`), `case NAME:` matches a
  constant's value, and enums without data convert to and from `int`
  (`int(color)`, `Color.from_int(i)` returns an `Option`).
- Syntax: multi-line strings (`"""..."""`, also f-strings), string literals inside
  f-string fields (`f"{d["k"]}"`), names bound in `|` patterns
  (`case A(x) | B(x):`), tuple assignment (`a, b = b, a % b`), `T(x)` in generic
  code, and `test` and `case` as ordinary names outside their statements.
- `import ..lib` imports from the parent directory (one `.` per level), and
  `from b import Thing` takes a name `b` imported itself.
- `let t = ref self.field` names a field; different fields of one value can be
  passed as separate `ref` arguments, and nested calls like `t.f(t.g(x))` are
  allowed when their order is fixed by the data.
- `main` may return `Result[int, E]`: `Ok(n)` exits with `n`.
- `first(...)` and `par first(...)`: the lowest-index `Some` of a generator of
  options, the same at every thread count; `par first` stops the work after a hit.
- `par for` may write `out[k * i + c]` (constants `k >= 1` and `c`, all writes of
  `out` with the same `k`), so red-black and strided sweeps run in place.
- GPU: 128-bit integer code runs in CUDA kernels.
- `extern` functions can take `str` arguments (C gets a NUL-terminated copy).
- `world`: `world.any`/`world.all`, array `sum`/`min`/`max`, edge shifts and
  narrow numeric messages.
- `brine test` stops a test that runs longer than `--timeout` (300 s by default);
  `# fmt: off` / `# fmt: on` keep lines as written; `--help`/`-h` on every command.

### Changed
- **Breaking:** `par for x in xs: out[x] = ...` is rejected: the elements of `xs`
  may repeat, so two iterations could write the same element at the same time.
  Loop over a range instead (`par for i in 0..len(xs)`).
- **Breaking:** a `par` body can't call a function that writes files, runs
  processes or reads stdin, however deep the call (these were only caught when
  written in the body itself). Do the effect before or after the `par`.
- **Breaking:** the `world` deadlock checker is now sound: it rejects programs it
  used to accept that could hang, such as a collective in an `assert` message, an
  `exit()` under a rank-dependent condition, or a builtin result used as if it
  were the same on every rank. It also accepts more correct programs: it follows
  values through assignments and tracks tuple elements, struct fields and array
  lengths separately.
- **Breaking:** the prover no longer accepts several false claims: what a
  `while` condition or a mutating array method changes, effects of branches,
  comprehension bodies and loop invariants are now modeled. Fix the `prove`,
  `requires`/`ensures` or invariant it reports, or add a runtime `assert`.
- A rank removes `BRINE_RANK`, `BRINE_WORLD_SIZE` and `BRINE_PEERS` from its
  environment after reading them, so programs it starts don't join its world.
  Use `world.rank()` instead of reading the variable.
- `brine fmt` breaks long lines at operators and inside nested brackets, so
  `fmt --check` may ask to reformat files formatted by 0.5.
- stdout is written line by line to terminals and pipes (still buffered to
  files), so line protocols over pipes work.
- `sin`, `exp`, `pow` and the other math functions give the same bits on every
  target (musl's code is built in), and generated C is compiled with
  `-ffp-contract=off`, so float results no longer depend on the C compiler.
- The prover knows more: bounds of products, remainders, bit operations, shifts
  and bit counts, lengths of `xs + ys` and `s * n`, ranges of literal arrays, and
  loops and calls forget only the fields they change. It is much faster on
  branchy loops (1.45 s to 0.01 s on one test), says when it gave up instead of
  "not proven", and its notes show only the parts of a claim it couldn't prove.
- Faster code:
  - Small enums that can't contain themselves (`Option[int]`, `Result`, small
    payloads) are stored in place instead of in heap boxes.
  - `for x in xs`, returning part of a parameter, `let`/`var` copies of fields,
    `x = f(x)`, `out[i] = f(out[i])` in a `par for`, and the take idiom borrow or
    move instead of copying.
  - Release builds check `a[j + x]` once before a loop that calls no
    functions instead of every iteration, so C compilers vectorize it (ikj
    matmul: 31 to 74 GFLOP/s).
  - Reference counts use plain instructions while no other thread runs.
  - Small local `[x] * n` arrays live in the stack frame.
  - x86-64 dev builds share registers, use jump tables for `match` and inline
    small functions (a ray tracer: 113 s to 45 s).
  - `par sum` over a few expensive elements uses all the threads; `par any` and
    `par all` stop starting work once the answer is known.
  - A GPU `par for` no longer uploads arrays it only writes; with `--ranks`, the
    k-th rank on a machine uses its k-th GPU.
  - `world` collectives take log2(ranks) rounds (sum at 8 ranks: 133 to 51 us),
    and each rank gets its share of the cores instead of all of them. A float
    `world.sum` adds in a tree: still the same on every run, but its last digits
    can differ from 0.5's rank-by-rank sum.
  - WebAssembly builds use SIMD.

### Fixed
- Crashes in `brine run` and `brine test` are reported with the reason instead of
  exit code 0; a stack overflow is a panic, `main` has a 64 MB stack, and freeing
  a deep structure no longer overflows the stack.
- `world` messages carry their call, so mismatched collectives panic with both
  call sites; a failing rank is named, and only the first panic is shown.
- GPU kernels were rejected as "using a global" when they used stack slots; the
  GPU log now gives the exact reason a construct stays on the CPU.
- A string slice that cuts a character in two panics; `unwrap()` on an `Err`
  shows the error; `nan` and `inf` print the same everywhere.
- By-value arguments that the same call changes through a `ref` are copied first.
- The smallest `i128` literal is accepted.
- A call's other arguments can't change what one of its `ref` arguments refers
  to, even inside a comprehension (E0405): `f(ref xs[0], sum(g(ref xs) for ...))`
  passed checks and broke `f`'s precondition at run time.
- WebAssembly programs run on a worker thread with a 256 MB stack, so deep
  recursion works as natively, and `--target web` programs run in a Web Worker.
- Many error messages: operators not defined for a type, unclosed strings (one
  error instead of a cascade), imports (where they looked), and help that
  suggested code which would have changed the program.

## [0.5.1] - 2026-10-28
### Fixed
- WebAssembly modules no longer carry the debug info of wasi-sdk's C library, which
  was most of their size: a release hello world goes from 398 KB to 36 KB, so pages
  that load brine programs download about a tenth as much. `--debug` builds keep it.

## [0.5.0] - 2026-10-28
### Added
- WebAssembly: `brine build --target wasm` makes a WASI module (wasm32-wasip1) and
  `brine build --target web` makes a folder for the browser (the module, a small
  loader `brine.js` and a starter page that rebuilds keep). `brine run` and
  `brine test` run WASI modules with Node.js, or with `$BRINE_WASM_RUNNER`. It needs
  wasi-sdk (`WASI_SDK_PATH`). On WebAssembly programs run on one thread and one
  `world` rank (`par` runs in order with the same results); processes, sockets and
  the GPU fail with a clear message, and the browser has no files.

### Changed
- Much faster release builds: on the benchmarks, `--release` now takes 0.28x to
  0.67x C's time (`gcc -O2`) on seven of eight programs, and ties C on wordfreq.
  Output and panics are unchanged; every fast path checks its conditions at run
  time or falls back to the code as written.
  - x86-64 release programs carry plain, AVX2 (x86-64-v3) and AVX-512 (x86-64-v4)
    copies and pick the newest one the CPU supports, so executables still run on
    any x86-64 machine. `BRINE_CPU=base` or `v3` caps the level.
  - The prover removes more overflow checks: compound assignments (`i += 1`) and
    loop counters.
  - Loops whose inputs are small run a copy without overflow checks, so C
    compilers vectorize them.
  - Independent loop iterations run four at a time (mandelbrot: 0.59 s to 0.43 s).
  - Local `[bool]` arrays are kept as bits and small integer arrays as bytes;
    reverse, rotate and copy loops run as one operation (fannkuch: 1.6 s to
    0.96 s).
  - Small fixed-size float array loops run as vector kernels with bit-identical
    results (nbody: 0.71 s to 0.49 s).
  - Faster strings and maps: inlined map lookups, one lookup for
    `if k in m: m[k] += v`, in-place byte appends for `s += t[i]`, and string
    buffers reused across loop iterations (wordfreq: 77.6 ms to 17.6 ms).
- Programs start 2 ms faster on Windows (3.0 ms for an empty program, from 5.0 ms).
- `BRINE_LEAKCHECK` is the only thing that counts live objects now, so allocation
  no longer pays for a locked counter.

### Fixed
- `brine test` reported zero tests and success when listing the tests failed.

## [0.4.0] - 2026-10-27
### Added
- `par for`, `par [...]` maps and `par` reductions run on the GPU when that's
  faster: NVIDIA GPUs through CUDA (Windows and Linux) and Apple GPUs (M1 and later)
  through Metal. Bodies that only compute qualify (arithmetic, comparisons,
  branches, loops, reads of plain data and arrays, calls to such functions), and
  nothing changes in the source. Results are bit-identical to the CPU's; a check
  that fails on the device reruns the construct on the CPU, which panics as usual.
  The GPU driver is loaded when the program runs, so there's nothing to install or
  link. `BRINE_GPU=off|on|auto` picks the policy and `BRINE_GPU_LOG=1` prints where
  each construct ran and why.
- A native AArch64 backend for Linux: dev and debug builds on 64-bit ARM Linux go
  straight to machine code, as on x86-64.
- Native debug builds: `--debug` on Windows and Linux carries DWARF line and
  variable info, so gdb and lldb break at `file.br:line` or a brine function, step
  through brine lines and show locals by their brine names and types.
- `brine debug` shows values the way brine prints them (`"hello"`, `[1, 2, 3]`,
  `Some(5)`) when gdb has Python, and steps over the runtime.
- Release builds on GitHub for Linux (x64, arm64), macOS (arm64, x64) and Windows
  (x64), with checksums and build provenance, and one-line installers:
  `curl -fsSL https://raw.githubusercontent.com/brinelang/brine/main/install.sh | sh`
  and `irm https://raw.githubusercontent.com/brinelang/brine/main/install.ps1 | iex`.
- `examples/find_signal.br`: a GPS signal search whose indexing is proved safe and
  whose search runs on the GPU.

### Changed
- **Breaking:** `par` reductions combine their elements in a fixed order: leaves of
  16 consecutive elements, each folded left to right, then a balanced tree. The
  result is the same for any thread count and on the GPU. `par sum` and
  `par product` of floats can differ from 0.3.0 in the last bits (usually closer to
  the exact result), and whether an integer `par sum` or `par product` overflows is
  decided by the new order. Programs that need the old bits must sum sequentially.
- Faster native code: local variables and floats live in registers (dev builds of
  nbody go from 7.96x C's time to 3.45x, spectral norm from 6.54x to 2.05x).
- Loops that index a local array load it once and make it unique before the loop,
  so C compilers vectorize them (matrix multiply: 8.7x C's time to 1.0x).
- Faster strings: `s += t` grows a string in place and `s[i]` is inlined.
- Faster allocation: small blocks come from brine's own allocator, and a value with
  one reference is freed without an atomic instruction (binary-trees on Windows:
  1.67x C's time to 0.67x).
- Parallel regions start and end without a lock, so short regions no longer slow
  down as threads are added.
- Division and remainder by a constant power of two compile to a shift and a mask.
- `match` on a `let` variable or a by-value parameter no longer retains and
  releases each value it visits.

### Fixed
- Programs failed to link on AArch64 Linux when clang was the C compiler (missing
  `__muloti4`).
- Float `min` and `max` of `-0.0` and `0.0` gave different results on different
  platforms; `min` now treats `-0.0` as the smaller.
- A panic's message could interleave with what other threads printed.
- The build cache could reuse an object built against an older runtime header,
  which then failed to link.
- A `BRINE_BACKEND` build could replace a default build's executable while it ran.
- `brine run --ranks N` listened on every network interface, so Windows asked to
  let each new build through the firewall; with every rank on this machine it
  listens on loopback.

## [0.3.0] - 2026-10-27
### Added
- `print` takes `sep=` and `end=`: `print(a, b, sep=", ", end="")`.
- Nested and parenthesized tuple unpacking in `for`, `let` and comprehensions:
  `for i, (k, v) in enumerate(pairs):`, `let (a, (b, c)) = t`.
- `s.contains(x)` on strings and `xs.contains(x)` on arrays (the same as `x in s`).
- Integer literals up to the largest `u128` (2^128 - 1); above `i128`'s maximum
  only a `u128` holds them.
- Native code has unwind tables (`.pdata`/`.xdata` on Windows, `.eh_frame` on
  Linux), so debuggers and profilers can walk through brine frames.

### Changed
- `upper()`, `lower()`, `strip()`, `split()` and `is_alpha`/`is_alnum`/`is_space`
  follow Unicode, as in Python (`"straße".upper()` is `"STRASSE"`). `is_digit` stays
  `0`-`9`, the digits `int()` reads.
- The compiler parses imported modules and proves functions in parallel (building
  the compiler itself: 0.85 s to 0.61 s).
- Faster native code: reference counting is inlined and values just stored aren't
  read back from memory.
- A build whose backend `BRINE_BACKEND` overrides goes to its own folder (`dev-c`),
  so it can't replace a default build's executable while that one runs.

### Fixed
- A function returning a call that returns nothing (`return f()` in a `-> ()`
  function, as in the prelude's `Result[(), E].unwrap()`) was rejected with E0301.
- Native calls whose 128-bit result is unused, and stack slots aligned to more than
  16 bytes.

## [0.2.0] - 2026-10-27
### Added
- A native x86-64 backend: dev builds on Windows and Linux go straight from the
  brine IR to machine code and a COFF or ELF object, then link with the runtime.
  The compiler builds itself in under a second (it took about 20 s through C).
  `BRINE_BACKEND=c` or `=native` picks a backend.
- The brine IR (`compiler/ir.br`), between the verifier and code generation. Both
  backends read it: x86-64, and C (for `--release`, `--debug` and other platforms).
- `os.write_bytes(path, bytes)` writes a `[u8]` file.
- `BRINE_TIMES=2` names the functions the prover is slow on.

### Changed
- C builds split the program into one translation unit per core, compiled in
  parallel and cached one by one, so an edit recompiles only what it touches
  (`--release` stays a single unit).
- Debug builds name C variables after the brine ones (`x_3`), so gdb and lldb
  show them.
- Faster checking: the deadlock pass skips programs that never communicate, and
  the prover bounds the facts it keeps where branches merge, with the same proofs
  (checking the whole compiler takes about half a second).

### Removed
- The AST-to-C generator (`codegen.br`); C comes from the IR.

## [0.1.0] - 2026-10-27
The first version.
- The language: structs and methods, enums and `match`, generics, `Option`/`Result`
  and `?`, tuples, arrays, maps, strings, f-strings, modules, `par` constructs,
  multi-process `world` programs, `test` blocks, file and process I/O (`os`).
- Contracts (`requires`, `ensures`, `invariant`, `prove`) checked at compile time by
  a built-in prover, which also removes runtime checks it can prove unnecessary.
- The `brine` CLI: `new`, `init`, `run`, `build`, `check`, `test`, `fmt`, `debug`,
  `explain`, `guide`, `doctor`, with `--json` output.
- The compiler is written in brine and builds itself; `bootstrap/brinec.c` builds it
  from scratch with only a C compiler.

[Unreleased]: https://github.com/brinelang/brine/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/brinelang/brine/compare/v0.11.0...v1.0.0
[0.11.0]: https://github.com/brinelang/brine/compare/v0.10.0...v0.11.0
[0.10.0]: https://github.com/brinelang/brine/compare/v0.9.2...v0.10.0
[0.9.2]: https://github.com/brinelang/brine/compare/v0.9.1...v0.9.2
[0.9.1]: https://github.com/brinelang/brine/compare/v0.9.0...v0.9.1
[0.9.0]: https://github.com/brinelang/brine/compare/v0.8.0...v0.9.0
[0.8.0]: https://github.com/brinelang/brine/compare/v0.7.0...v0.8.0
[0.7.0]: https://github.com/brinelang/brine/compare/v0.6.0...v0.7.0
[0.6.0]: https://github.com/brinelang/brine/compare/v0.5.1...v0.6.0
[0.5.1]: https://github.com/brinelang/brine/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/brinelang/brine/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/brinelang/brine/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/brinelang/brine/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/brinelang/brine/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/brinelang/brine/releases/tag/v0.1.0
