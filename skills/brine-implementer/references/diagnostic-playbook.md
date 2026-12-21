# Brine `--json` Diagnostic Playbook

Concrete repair patterns for every prover and concurrency obligation kind in flat v1 `--json` output.

## `E0601` (`obligation_kind: "requires"`) — Precondition Not Proven
**Example JSON:**
```json
{"schema_version":1,"error_code":"E0601","obligation_kind":"requires","counterexample_witness":{"len(xs)":3,"i":3},"suggested_fix":"check the arguments with an `if` before the call..."}
```
**Repair:**
- Check whether the witness reveals a real off-by-one bug (`i <= len(xs)` vs `i < len(xs)`).
- If the value is validated at runtime, guard with `if 0 <= i and i < len(xs):` before calling.
- If the value comes from another helper, add an `ensures` clause to that helper so callers know its postcondition.

## `E0602` (`obligation_kind: "ensures"`) — Postcondition Not Proven
**Example JSON:**
```json
{"schema_version":1,"error_code":"E0602","obligation_kind":"ensures","counterexample_witness":{"x":1,"hi":0}}
```
**Repair:**
- Trace the flagged `return` with the concrete witness values (`x=1, hi=0`).
- Remember: after a loop, the prover only knows the loop `invariant` and the negated loop condition (`not cond`). Add the missing post-loop fact to the loop `invariant`.
- When returning a struct or mutating `ref self`, ensure `old(...)` relationships are tracked across every branch.

## `E0603` / `E0604` (`obligation_kind: "invariant"`) — Loop Invariant
- **`E0603` (init):** The invariant fails before iteration 0. Example witness `{"n": -1}` on `invariant 0 <= i <= n` means `n` can be negative; add `requires n >= 0` (on internal helper) or `if n <= 0: return ...` before the loop.
- **`E0604` (preservation):** The invariant holds at loop start and before an iteration, but fails after the body. Example witness `{"n": 1, "k": 0}` with `k += 2` shows `k` overshoots `n`; strengthen the guard (`while k + 2 <= n:`) or relax the bound to match the actual step (`k <= n + 1`).

## `E0607` / `E0611` / `E0614` (`obligation_kind: "safety"`)
- **`E0607`:** A runtime check remains in `--proven` or `RULES.br`-covered code.
  - Arithmetic overflow (`+`, `-`, `*`, `+=`): bound operands with `requires` / `invariant`, or widen (`i128(a) * i128(b)`).
  - Indexing (`xs[i]`): add `invariant 0 <= i <= len(xs)` and guard `i < len(xs)`.
  - Division (`a / b`): prove `b != 0` and (for signed `i64`) avoid `I64_MIN / -1`.
- **`E0611`:** Panic-capable operation (`panic`, `exit`, `.unwrap()`) reachable from a rule. Replace `.unwrap()` with `match x: case Some(v): ... case None: ...`.
- **`E0614`:** A check *always* fails whenever reached (e.g., `counterexample_witness: {"index": 5, "length": 2}`). This is always a real bug.

## `E0615` (`obligation_kind: "termination"`)
- Add `decreases <non-negative integer expression>` directly inside every `while` loop and recursive function covered by `RULES.br` or called in specs.
- Lexicographic tuples are supported: `decreases m, n`.

## `E0612` / `E0503` (`obligation_kind: "effect"`)
- A function reachable from an `effects mod: none` rule or from a `par` body performs I/O (`print`, `write_file`, `clock`, `os.*`, `extern`).
- Refactor to a pure core + thin imperative shell: pass inputs in, return structured results, and do I/O outside the pure/parallel core.

## `E0501` / `E0502` (`obligation_kind: "race"`)
- **`E0501`:** Writing a shared outer variable in `par for`. Replace with `par sum(...)`, `par min(...)`, `par max(...)`, or `par [f(i) for i in 0..n]`.
- **`E0502`:** Reading an array at a different index while `par for` mutates it. Read from an immutable input array `src` and write to a separate `out[i]`.

## `E0613` / `E0616` (`obligation_kind: "spec"`)
- A locked `RULES.br` rule, `rules/` file, or `# @locked` contract was modified without owner approval.
- Revert your edits to the locked specification immediately and fix the implementation instead.
