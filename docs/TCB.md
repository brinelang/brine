# Brine Trusted Computing Base (TCB) Audit

> **Status:** v1.0 Engineering Audit  
> **Principle:** *Rules cannot be broken.* Every invariant or safety rule in Brine is either statically proven by the compiler or enforced by a runtime check that cannot be disabled.

This document defines the exact boundary between what Brine **statically proves**, what it **enforces at runtime**, and what remains in the **Trusted Computing Base (TCB)** assumed at the compiler, runtime, OS, and hardware layers.

---

## 1. Statically Proven Guarantees (Compile-Time)

When `brine check` / `brine build` / `brine rules` succeeds with exit code `0`:

| Guarantee | Mechanism | Diagnostic Codes |
|---|---|---|
| **Explicit contracts** | `requires`, `ensures` (with `old(...)`), loop `invariant`, struct `invariant`, `prove`, bounded `forall`/`exists` | `E0601`–`E0605`, `E0608`, `E0609` |
| **Specification purity & totality** | Functions called in specs (`requires`/`ensures`/`invariant`/`RULES.br`) must be pure, panic-free, non-circular, and terminating; specification calls require callee preconditions before unfolding or congruence | `E0601`, `E0602`, `E0606`, `E0607`, `E0611`, `E0615` |
| **Termination** | Automatic for simple bounded loops with pure guards; explicit lexicographic `decreases` required on `RULES.br`-covered and spec-called loops & (mutually) recursive functions | `E0615` |
| **Elimination of implicit checks (`--proven`) & panic-freedom (`RULES.br`)** | `--proven` (`[check] proven = true`) makes every remaining implicit runtime check (overflow, bounds, div-by-zero, shift, narrowing, etc.) and unproven `assert` a compile error (`E0607`); explicit `panic()`/`exit()` are permitted outside `RULES.br` coverage and rejected inside `RULES.br`-covered or spec-called code (`E0611`) | `E0607`, `E0611`, `E0614` |
| **Effect isolation** | `effects <mod>: none` or explicit allowlist checked transitively over the full call graph (including monomorphized generics and `extern fn`) | `E0612`, `E0503` |
| **Data-race freedom & exclusive `ref`** | Second-class non-escaping `ref` parameters with static alias rejection; `par for` / `par [...]` / `par sum` disjoint write and effect enforcement | `E0405`, `E0406`, `E0501`–`E0505` |
| **Collective deadlock freedom (`world`)** | Uniform control-flow analysis ensures every rank executes matching `world` collectives in matching order | `E0510`–`E0512` |
| **Conservative IEEE-754 float finiteness & NaN tracking** | Conservative symbolic tracking of `is_finite()`, `is_nan()`, `is_inf()`, sign, and `f32` rounding through arithmetic, `sqrt`, `abs`, `min`/`max`, and `par [...]` | `E0601`–`E0605` |
| **Specification lock integrity** | `brine lock` / `brine verify-lock` (`brine.lock`, FIPS 180-4 SHA-256 over `RULES.br`, `rules/`, and AST-extracted `# @locked` contracts) and `brine rules approve` (`RULES.lock`, separate owner-approval lockfile checked by `brine rules` and CI) | `E0613`, `E0616` |

---

## 2. Dynamically Enforced Guarantees (Never Disableable)

There is no `unsafe`, no `-DNDEBUG`, and no `--unchecked` flag. Every implicit safety check (`compiler/checks.br`, cross-checked against runtime panic sites by `compiler/dev_checks.br`) that the prover does not eliminate remains compiled into the binary:

- **Arithmetic & conversions:** Signed/unsigned overflow (`+`, `-`, `*`, `-x`, `abs`, compound assignments), division/modulo by zero and `INT_MIN / -1`, out-of-range shifts, and narrowing conversions (`u8(x)`, `i32(x)`, etc.) trap deterministically with source location and operands.
- **Bounds & UTF-8:** Array indexing/slicing, string character-boundary indexing/slicing, and RFC 3629 UTF-8 validation (rejecting overlong encodings, UTF-16 surrogates, and code points `> U+10FFFF`) on both native and C runtimes.
- **FFI boundary validation (`export fn` / `--lib`):** Every untrusted call crossing from C, Python, Rust, or TypeScript/WASM into an `export fn` dynamically validates:
  - NULL pointers with non-zero length, negative lengths, and `int64_t` byte-size multiplication overflow;
  - Strict RFC 3629 UTF-8 validity on input `str`;
  - Every `struct` `invariant` on incoming struct and struct-array arguments;
  - Every `requires` precondition clause before entering the statically proven Brine core;
  - Thread-local `setjmp`/`longjmp` panic/OOM/exit isolation across both the calling thread and parallel `par` worker threads, propagating worker panics safely back to the calling FFI thread as an error code/exception.
- **Deterministic parallel reductions & portable math:** `par sum` / `par min` / `par max` / `par [...]` use fixed tree-reduction order independent of thread count (1 thread, 32 threads, WASM32, CUDA, or Metal), and `runtime/brine_math.c` provides one portable deterministic implementation across all targets (with documented sub-1-ULP / small-ULP accuracy bounds per function rather than relying on host `libm`).

---

## 3. Trusted Computing Base (Assumed, Not Formally Verified)

A proof in Brine is only as strong as the components that check and execute it. The exact TCB consists of:

1. **Compiler Frontend & Prover (`compiler/`):**
   - Lexer, parser, typechecker (`lexer.br`, `parser.br`, `check.br`), parallel/effect/deadlock analyzers (`uniform.br`, `pareffects.br`, `rules.br`), and the symbolic execution + Fourier–Motzkin prover (`verify.br`, `solver.br`).
   - Incremental proof cache (`proofcache.br`, `sha256.br`): detects accidental corruption via an unkeyed truncated SHA-256 record digest (`16` hex chars) plus AST check-site correspondence validation (not an adversary-resistant cryptographic MAC against local disk tampering); bypassable at any time via `--no-cache` or `BRINE_NO_PROOF_CACHE=1`.
   - Mitigations: prover soundness regression gauntlet (`tests/integration.br`), unit tests (`dev_solver.br`, `dev_checks.br`, `dev_diag.br`), fixed-point self-hosting (`brine` rebuilds itself to identical bytes).
2. **IR Lowering, Optimizer, Backends & Linker:**
   - `lower.br`, `ssa.br`, `opt.br`, `x64.br`, `a64.br`, `ptx.br`, `msl.br`, `ir_c.br`, `obj.br`, `link.br`, `libgen.br`.
   - Mitigations: `BRINE_VERIFY_IR=1` (`irverify.br`), cross-backend parity tests (native x86-64/AArch64 vs C backend vs WASM32 vs CUDA/Metal GPU).
3. **Runtime Libraries (`runtime/`):**
   - Native runtime (`runtime/rt.br`) and C runtime (`brine_rt.h`, `brine_rt.c`, `brine_math.c`, `brine_cpu.c`), including atomic reference counting, thread-pool scheduling, GPU launch dispatch, and FFI wrappers.
   - Note: `runtime/rt.br` (`__rt`) uses low-level pointer primitives and wrapping arithmetic and is explicitly excluded from user-level `verify.br` checks.
4. **Explicit `extern fn` Declarations:**
   - Any C function declared with `extern fn` is **trusted code** outside Brine's memory, effect, and termination proofs.
   - `brine rules` treats any call to an `extern fn` as the `extern` effect (rejected by `effects mod: none`) and lists every reachable `extern fn` explicitly in `brine rules --receipt`.
5. **External Toolchains (when used):**
   - System C compiler (`gcc`/`clang`) only when using `--lib`, `--target wasm`/`web` (`wasi-sdk`), or `BRINE_BACKEND=c`.
   - Native host builds on x86-64 (Linux/macOS/Windows) and AArch64 (Linux/macOS) invoke **no external C compiler or linker**.
6. **Hardware, OS & Execution Environment:**
   - Correct CPU/GPU/WASM instruction execution, OS virtual memory and thread primitives, and sufficient RAM/stack space.

---

## 4. Explicit Out-of-Scope Boundaries (What Brine Does NOT Prove)

- **Resource exhaustion (OOM / stack overflow):** Brine proves logical termination (`decreases`) and panic-freedom for covered code, not that the host machine has unbounded RAM or stack depth; OOM and stack overflow trap at runtime rather than causing silent memory corruption.
- **Hardware faults / cosmic rays / speculative execution side channels:** Out of scope.
- **Timing / constant-time cryptography:** Brine does not verify constant-time execution for secret-dependent branches.
- **Non-linear integer arithmetic completeness:** The built-in prover is a linear-integer + bounded-quantifier + conservative IEEE-754 decision procedure designed for soundness and tested against our soundness regression gauntlet, but is itself unverified compiler code in the TCB; non-linear properties (e.g., arbitrary `x * y` products) may require helper lemmas or explicit `assert`s.
- **Unverified `extern fn` implementations:** Bugs inside linked C libraries remain the responsibility of the linked library.
