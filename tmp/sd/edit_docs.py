def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('docs/QUICKREF.md', [
(r'''brine fmt                      # format               brine fmt --check
''', r'''brine fmt                      # format               brine fmt --check
brine spec-diff --base main    # which specs got weaker since a git revision
'''),
(r'''  `--proven`), each of them is an error (E0607): outside `test` blocks, the
  program can't stop on a failed check.
''', r'''  `--proven`), each of them is an error (E0607): outside `test` blocks, the
  program can't stop on a failed check.
* A proof means only what its spec says. `brine spec-diff` compares every
  `requires`, `ensures` and struct `invariant` with a git revision (`--base`,
  default `HEAD`) by asking the prover, so `0 <= i < n` and `i >= 0 and i < n`
  are the same spec. It fails when one promises less: an `ensures` or
  `invariant` that no longer follows, or a `requires` that asks more of callers.
  It also counts the runtime checks left before and after. Run it in CI against
  the base branch, so a reviewer sees each weaker spec.
'''),
])

edit('docs/DESIGN.md', [
(r'''| `brine fmt [--check]` | Canonical formatting. |
''', r'''| `brine fmt [--check]` | Canonical formatting. |
| `brine spec-diff [--base <rev>]` | How every `requires`, `ensures` and struct `invariant` changed since a git revision, decided by the prover (weaker, stronger, or the same written another way), and the runtime checks left before and after. Exit 1 when a spec promises less. A proof only means what its spec says, so this is for review and CI: it shows when a change made the proofs pass by proving less. |
'''),
])

edit('README.md', [
(r'''| `brine fmt` | format sources (`--check`) |
''', r'''| `brine fmt` | format sources (`--check`) |
| `brine spec-diff` | which `requires`/`ensures`/`invariant`s got weaker since a git revision (`--base main`) |
'''),
])

edit('compiler/templates/AGENTS.md.txt', [
(r'''- `brine check --report` lists the runtime checks that remain. With
  `proven = true` under `[check]` in brine.toml, each one is an error (E0607).
''', r'''- `brine check --report` lists the runtime checks that remain. With
  `proven = true` under `[check]` in brine.toml, each one is an error (E0607).
- `brine spec-diff --base main` lists the specs your change made weaker (it
  exits 1 if there are any). If one is on purpose, say so to the reviewer.
'''),
])
