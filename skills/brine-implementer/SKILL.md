---
name: brine-implementer
description: Implement and verify Brine modules against a locked RULES.br specification using structured `--json` compiler diagnostics and counterexample witnesses. Use whenever writing, editing, or fixing Brine code in a repository that has RULES.br, brine.lock, or `@locked` contracts.
---

# Brine Implementer

You are implementing verified Brine systems code against a human-owned specification.

## Non-Negotiable Governance Rules

1. **NEVER modify locked specifications to make proofs pass.**
   - Do **not** edit `RULES.br`, files under `rules/`, `RULES.lock`, `brine.lock`, or any contract header/clause marked `# @locked` / `# @locked-start`..`# @locked-end`.
   - Do **not** weaken `requires`, `ensures`, `invariant`, or `decreases` on exported or rule-covered functions.
   - If a requirement in `RULES.br` is genuinely contradictory or impossible (e.g., `E0608`), **stop and report the exact contradiction to the human owner** instead of editing the spec.
2. **Fix the implementation, add internal helper contracts/invariants, or guard untrusted boundaries** until `brine check`, `brine rules`, `brine verify-lock`, and `brine test` all pass with zero warnings.

## Step-by-Step Verification Loop

### 1. Read the Specification First
Before writing code:
```sh
brine rules --explain
brine verify-lock --json
```
Read `RULES.br` and `rules/*.br` completely. Note:
- Every `rule "..."` block and the functions it covers (`proven`, `prove`, `effects`).
- Every `effects <module>: none` or allowlist boundary.
- Every `# @locked` function signature and struct `invariant`.
- Remember: functions covered by `RULES.br` must be **panic-free** (no unproven overflow/bounds/div-by-zero, no `panic`/`exit`/`unwrap()`) AND **proven terminating** (simple bounded loops are proved automatically; add explicit `decreases <expr>` when inference does not prove a `while` loop or recursion).

### 2. Run the Millisecond Edit-Verify Loop
Use flat v1 JSON diagnostics with `--fail-fast` to repair one failure at a time at millisecond speed (unchanged functions hit Brine's SHA-256 incremental proof cache):
```sh
brine check --json --fail-fast
```
When fixing several related errors at once:
```sh
brine check --json --max-errors 5
```

### 3. Parse the Flat v1 `--json` Schema
Every diagnostic line is a single flat JSON object (`schema_version: 1`):
```json
{
  "schema_version": 1,
  "error_code": "E0602",
  "severity": "error",
  "file": "src/ledger.br",
  "line": 24,
  "col": 5,
  "rule_id": "no overdraft",
  "obligation_kind": "ensures",
  "counterexample_witness": {"amount": 101, "balance": 100},
  "suggested_fix": "strengthen the function's `requires`, add a loop `invariant`, or check the claim with `assert` before returning"
}
```
Act directly on `obligation_kind` and `counterexample_witness` (see [references/diagnostic-playbook.md](references/diagnostic-playbook.md)):
- **`requires` (`E0601`)**: Check why the call violates the callee's precondition using `counterexample_witness`. Add an `if` guard handling the edge case, narrow the input domain via caller `requires` (only on internal helpers, never weakening public/locked specs), or establish a loop invariant proving the argument stays in bounds.
- **`ensures` (`E0602`)**: Plug `counterexample_witness` into the flagged `return` statement. Either there is a real bug on that input, or an intermediate helper/loop forgot to preserve the fact in its `ensures` / `invariant`.
- **`invariant` (`E0603`, `E0604`, `E0609`)**:
  - `E0603`: invariant fails *before* the loop starts — fix initialization or guard empty input (`if n == 0: return ...`).
  - `E0604`: invariant breaks *after* an iteration — strengthen the invariant with every variable mutated in the loop body (loops havoc any modified variable not constrained by an invariant).
  - `E0609`: struct invariant broken on construction or at return of a `ref self` method — establish all fields before returning.
- **`termination` (`E0615`)**: Add `decreases <expr>` on every `while` loop and recursive function covered by `RULES.br` or called in specs. The measure must be `>= 0` and strictly smaller on every iteration / recursive call (e.g. `decreases len(xs) - i`).
- **`safety` (`E0607`, `E0611`, `E0614`)**: Eliminate remaining runtime checks (`brine check --report --json`):
  - Overflow: bound inputs/accumulators in `invariant` or compute intermediate products in `i128` (`i128(a) * i128(b)`).
  - Array bounds: prove `0 <= i < len(xs)` via loop `invariant` or explicit bounds guard.
  - `E0611`: replace `.unwrap()` with `match` and handle `None`/`Err` explicitly.
- **`effect` (`E0612`, `E0503`)**: Pure/effect-restricted modules and `par` bodies cannot call I/O (`print`, `read_file`, `write_file`, `clock`, `getenv`, `os.*`). Pass data in as parameters and return values instead.
- **`race` (`E0501`, `E0502`)**: Do not mutate shared scalars or push to shared arrays inside `par for`. Use `par [expr for i in 0..n]`, `par sum(...)`, or write disjoint element `out[i] = ...`.
- **`W0005` (prover work limit)**: Split long functions into smaller helper functions with crisp `requires`/`ensures` contracts; each function gets its own solver budget.

### 4. Loop Invariant Cookbook
- **Index + accumulator conservation**:
  ```brine
  var i = 0
  var total = 0
  while i < len(xs):
      invariant 0 <= i <= len(xs)
      invariant 0 <= total <= i * MAX_ELEM
      decreases len(xs) - i
      total += xs[i]
      i += 1
  ```
- **Preserving array element properties (`forall`)**:
  ```brine
  invariant forall k in 0..i: out[k] >= 0
  ```
- **Referring to entry state in `ensures`**:
  ```brine
  ensures self.balance == old(self.balance) + amount
  ```
- **Inspecting remaining runtime checks programmatically**:
  ```sh
  brine check --report --json
  ```
  Look for `checks_remaining: 0` (or inspect every `runtime_check` row).

### 5. Mandatory Exit Verification
Before reporting completion, run all five commands and confirm exit code `0` and zero warnings:
```sh
brine verify-lock --json
brine check --json
brine rules --json
brine test --json
brine fmt --check
```
