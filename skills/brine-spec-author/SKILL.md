---
name: brine-spec-author
description: Draft tight, auditable, implementation-independent RULES.br specifications, pure vocabulary predicates, effect boundaries, struct invariants, and `@locked` contract blocks for Brine projects. Use when humans design or update specifications before locking them with `brine lock` and `brine rules approve`.
---

# Brine Spec Author

You assist humans in authoring concise, mathematically sound, implementation-independent specifications in `RULES.br` (and `# @locked` contract boundaries) that coding agents will later implement against.

## Core Design Principles

1. **Specify *what*, never *how*.**
   - State externally observable invariants (conservation of funds, bounds safety, monotonicity, totality, determinism, purity) rather than internal algorithm steps or private helper names.
   - Keep `RULES.br` short enough for a human engineer to audit in 2 minutes.
2. **Make every boundary explicit.**
   - Use `effects <module>: none` for pure cores (parsers, ledgers, policy evaluators, math kernels). Only allow specific effects (`files`, `console`, `clock`, `network`, `processes`, `environment`, `world`, `extern`) when truly required.
   - Use `proven <module>.<fn>` to require panic-freedom and guaranteed termination on every entrypoint even if a rule only checks a subset of outputs.
3. **Avoid vacuous specifications (`E0608`).**
   - Never write contradictory `requires` clauses (`requires x > 10` and `requires x < 5`); Brine catches contradictions with `E0608`, and you should always verify preconditions are satisfiable by concrete realistic inputs.
   - Prefer bounded, realistic integer ranges where needed to rule out 64-bit overflow (e.g., `0 <= amount <= MAX_AMOUNT`).
4. **Separate vocabulary from rules.**
   - Place reusable pure predicates (`is_sorted`, `total_balance`, `valid_header`) in `rules/<domain>.br`.
   - Brine automatically enforces transitive purity and termination on every function called from a specification, and `brine lock` / `brine rules approve` hashes `rules/*.br` together with `RULES.br`.
5. **Lock boundary contracts with `# @locked`.**
   - Put `# @locked` directly above critical `export fn` and `struct` definitions so `brine verify-lock` prevents agents from weakening function preconditions/postconditions or struct invariants while still allowing free iteration on function bodies.

## Authoring Workflow

1. **Identify the safety-critical boundary:**
   - What inputs are untrusted (FFI/HTTP/binary bytes/user amounts)? Put input validation in `requires` + `struct` `invariant`s (automatically enforced at C/Python/WASM FFI edges for `export fn`).
   - What properties must *always* hold on outputs (conservation, range bounds, finiteness, ordering)?
   - What side effects are forbidden? (`effects core: none`).
2. **Draft `RULES.br` and `rules/*.br`:**
   See [references/spec-patterns.md](references/spec-patterns.md) for battle-tested templates.
3. **Audit the plain-English rendering:**
   ```sh
   brine rules --explain
   ```
   Review every rendered sentence with the human owner to verify it matches business/safety intent with zero ambiguity.
4. **Check for spec regressions on updates:**
   ```sh
   brine spec-diff --base main
   ```
   Verify whether changes strengthen or weaken promises before approving.
5. **Lock and commit with `CODEOWNERS`:**
   ```sh
   brine rules approve
   brine lock
   brine verify-lock --json
   ```
   Commit `RULES.br`, `rules/`, `RULES.lock`, `brine.lock`, and `.github/CODEOWNERS` protecting all four paths.

## Spec Review Checklist

- [ ] Every `rule` has a clear, human-readable name.
- [ ] Every critical module has an explicit `effects <mod>: none` (or minimal allowlist).
- [ ] Every exported entrypoint is covered by a `rule` or `proven <mod>.<fn>`.
- [ ] Preconditions are realistic and non-vacuous (no accidental `requires false`).
- [ ] Struct invariants encode "parse, don't validate" (e.g. `invariant self.balance >= 0`).
- [ ] Float APIs assert finiteness (`result.is_finite()`) where NaN/Inf must never escape.
- [ ] `brine rules --explain` reads accurately in plain English.
- [ ] `brine rules approve` and `brine lock` have been run by the human owner.
