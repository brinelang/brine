# Brine v1.0.0 Stability & Compatibility Guarantee

Starting with **Brine v1.0.0**, the following language surfaces, diagnostic schemas,
lockfile formats, and FFI ABIs are **frozen for all v1.x releases** under Semantic
Versioning. Additive, backward-compatible extensions may ship in `1.y.0` minor
releases; breaking changes require a major version (`2.0.0`).

---

## 1. `RULES.br` Specification Syntax & Semantics (v1)

Frozen grammar and semantics for human-owned specification files:
- `rule "<name>" for <param>: <Type>, ...:` (and parameterless `rule "<name>":`)
- `requires <expr>` — domain assumptions on universally quantified rule parameters
- `effects <module>: none | <effect>, ...` — static effect-boundary enforcement (`E0612`)
- `proven <module.fn>` — requires every runtime safety check in the target function to be proven away (`E0607`)
- `prove <expr>` — universally quantified theorem proved by the compiler (`E0605`)
- `RULES.lock` — owner approval manifest managed by `brine rules approve` (`E0613`, `W0003`)

## 2. Core Contract Semantics (v1)

Frozen function, loop, and struct contract semantics:
- Function contracts: `requires`, `ensures` (with `result` and `old(expr)`), `decreases` (`E0601`, `E0602`, `E0615`)
- Loop contracts: `invariant`, `decreases` (`E0603`, `E0604`, `E0615`)
- Struct invariants: `invariant <expr>` enforced on construction, FFI entry, and when returning from or passing `self` whole in `ref self` methods (`E0609`; see `brine explain E0609`)
- Quantifiers: bounded `forall x in lo..hi: <expr>` and `exists x in lo..hi: <expr>`
- Pure specification functions: transitive purity (`E0606`), totality (`E0615`), and cycle-free contract checking
- Parallel determinism & race freedom: `par for`, `par [...]`, `par sum(...)` (`E0501`–`E0505`)

See [`docs/TCB.md`](TCB.md) for the exact Trusted Computing Base boundary (what is statically proven vs. assumed at the hardware/OS/FFI edge).

## 3. Machine-Readable Diagnostic Schema (`--json` v1)

Every diagnostic JSONL line emitted by `brine check --json`, `brine build --json`,
`brine test --json`, and `brine verify-lock --json` conforms to **schema v1**:

| Field | Type | Guarantee |
|---|---|---|
| `schema_version` | `1` | Fixed integer `1` for all v1.x releases |
| `error_code` | `string \| null` | Stable diagnostic code (e.g. `"E0602"`, `"E0501"`, `"E0616"`), or `null` for runtime test-failure records without a compiler code |
| `severity` | `"error" \| "warning"` | Diagnostic severity |
| `file` | `string \| null` | Primary source file path (forward-slash normalized) |
| `line` | `integer \| null` | 1-based primary start line |
| `col` | `integer \| null` | 1-based primary start column |
| `rule_id` | `string \| null` | Failing `RULES.br` rule name when applicable |
| `obligation_kind` | `string \| null` | One of `"requires"`, `"ensures"`, `"invariant"`, `"prove"`, `"safety"`, `"effect"`, `"race"`, `"control_flow"`, `"deadlock"`, `"termination"`, `"spec"`, or `null` |
| `counterexample_witness` | `object \| null` | Structured concrete/symbolic failing values when produced by the prover |
| `suggested_fix` | `string \| null` | Actionable remediation guidance |

Legacy fields (`code`, `related`, `notes`, `help`, `fixes`) remain present on
diagnostic records for backward compatibility; span-derived legacy fields
(`column`, `end_line`, `end_column`, `label`) are included when the diagnostic
has a primary source span.

`brine explain <CODE> --json` and `brine check --report --json` emit dedicated
v1 JSON record shapes (schema-tested in `tests/integration.br`).

## 4. Specification Lockfile Format (`brine.lock` v1)

- `version = 1`
- FIPS 180-4 SHA-256 digests (`manifest_sha256` + per-entry `sha256`) covering:
  - `RULES.br` (whole file + each named `rule`)
  - Vocabulary files under `rules/**/*.br`
  - `# @locked` functions and structs across all project source files (matching compiler/formatter directory traversal: skipping only `target/`, `node_modules/`, dot-directories, and nested sub-projects with `brine.toml`; contract surface only — implementation bodies remain editable)
  - `# @locked-start <name>` .. `# @locked-end` verbatim blocks
- Verified via `brine verify-lock` (emits `E0616` with `obligation_kind: "spec"` on any mismatch, missing entry, or manifest tampering).

## 5. C ABI & Host Interop Surface (v1)

Frozen binary ABI for `export fn` compiled via `brine build --lib` (shared `.so`/`.dylib`/`.dll` + Windows `.lib`, or static `.a` via `--static`) and `brine build --target wasm` (WASI reactor library):

- **Status codes:** `BRINE_OK = 0`, `BRINE_ERR = 1`, `BRINE_PRECONDITION_FAILED = 2`, `BRINE_PANIC = 3` (native `--lib` isolates panics, OOM, and `exit()` into `BRINE_PANIC = 3` via thread-local `setjmp`/`longjmp`; `wasm32-wasip1` has no C `setjmp`, so unverified panics terminate via WASI `proc_exit`, which the generated TypeScript loader surfaces as a JS `Error` — `--proven` modules statically rule out unproven runtime checks).
- **Runtime exports (declared in the generated C11 header):**
  - `const char *brine_lib_last_error(void)` (thread-local NUL-terminated buffer; messages longer than 1,023 bytes are truncated to 1,023 bytes)
  - `int64_t brine_lib_last_error_len(void)` (exact stored byte length up to 1,023 bytes, preserving embedded NULs)
  - `void *brine_lib_alloc(int64_t n)` (returns `NULL` if `n < 0` or `n > SIZE_MAX`)
  - `void brine_lib_free(void *ptr)`
- **Calling convention:**
  - Strings and arrays pass `(const T *ptr, int64_t len)` in and `(T **out_ptr, int64_t *out_len)` out (freed via `brine_lib_free`).
  - Flat scalar structs match C11 natural alignment (`_Static_assert` verified) and additionally export pointer-ABI trampolines `__brine_ptr_<name>` for uniform Bun/WASM marshalling.
  - Every `struct invariant` and `requires` clause is checked at the FFI boundary before executing verified module internals.
  - Generated bindings: C11 header (`.h`), Python 3 `ctypes` (`.py`), Rust edition 2024 safe wrappers (`--emit-rust`, `.rs`), TypeScript/Bun FFI (`--emit-ts` with `--lib`, `.ts`), and standalone WebAssembly TypeScript loader (`--target wasm --emit-ts`, `.ts`).
