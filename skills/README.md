# Official Brine Agent Skills

First-party [Agent Skills](https://agentskills.io) shipped with Brine so coding agents (Claude Code, Cursor, Antigravity, Codex, OpenCode) can implement verified systems code against locked `RULES.br` specifications without weakening contracts.

## Included Skills

| Skill | Audience | Purpose |
|---|---|---|
| [`brine-implementer`](brine-implementer/SKILL.md) | Coding agents | Read `RULES.br` and `brine.lock`, run millisecond `brine check --json --fail-fast` loops, interpret `counterexample_witness` JSON, write loop invariants and `decreases` measures, and ship zero-warning verified code without touching locked specs. |
| [`brine-spec-author`](brine-spec-author/SKILL.md) | Humans + Spec Co-authors | Draft crisp, unambiguous `RULES.br` invariants, pure vocabulary predicates in `rules/`, effect boundaries (`effects mod: none`), `# @locked` contract blocks, and lock them with `brine lock` + `CODEOWNERS`. |

## Quick Setup

### Copy into your project or editor
```sh
# Claude Code / Antigravity / Cursor / OpenCode project skills
cp -r skills/brine-implementer .claude/skills/
cp -r skills/brine-spec-author .claude/skills/
```

### Enforce Spec-Lock Governance in Git & CI
1. Copy [`templates/CODEOWNERS.example`](../templates/CODEOWNERS.example) to `.github/CODEOWNERS` and assign your human spec owners to `RULES.br`, `rules/`, `RULES.lock`, and `brine.lock`.
2. Lock your specification after human review:
   ```sh
   brine rules approve
   brine lock
   ```
3. Add the zero-config GitHub Action [`.github/actions/verify-spec-lock/action.yml`](../.github/actions/verify-spec-lock/action.yml) to your CI workflow:
   ```yaml
   - uses: brinelang/brine/.github/actions/verify-spec-lock@main
     with:
       base-ref: ${{ github.base_ref || 'main' }}
   ```
4. Optionally enable the local pre-commit hook (`.pre-commit-hooks.yaml` or `scripts/pre-commit-spec-lock.sh`) so agents cannot commit edits to locked specs locally.
