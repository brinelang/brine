import sys
root = sys.argv[1]

def edit(path, pairs):
    p = root + '/' + path
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (path, s.count(a), a)
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('docs/QUICKREF.md', [
    ('''brine check --typed            # also require a written type on every variable
''', '''brine check --typed            # also require a written type on every variable
brine check --proven           # also require every runtime check to be proven away
'''),
    ('''* `requires`, `ensures`, `invariant` and `prove e` **must** be proven at compile
  time; if the prover can't, it's an error listing the facts it knew.''', '''* `requires`, `ensures`, `invariant` and `prove e` **must** be proven at compile
  time; if the prover can't, it's an error listing the facts it knew and, when
  it finds some, values it can't rule out (`len(xs) = 0`): either the code is
  wrong for them, or it needs a fact that excludes them.'''),
    ('''* `brine check --report` lists the runtime checks that remain.
''', '''* `brine check --report` lists the runtime checks that remain, `assert`s outside
  `test` blocks included. With `proven = true` under `[check]` in brine.toml (or
  `--proven`), each of them is an error (E0607): outside `test` blocks, the
  program can't stop on a failed check.
'''),
])

edit('docs/DESIGN.md', [
    ('''  never be disabled). `brine check --report` lists every remaining runtime check so they
  can be eliminated by adding facts.''', '''  never be disabled). `brine check --report` lists every remaining runtime check so they
  can be eliminated by adding facts. A project can require that none remain:
  `proven = true` under `[check]` in brine.toml (or `--proven`) makes each one, and
  each `assert` the prover can't remove, an error (E0607), outside `test` blocks.

When a claim isn't proven, the error shows the facts the prover knew, the goal, and,
when the prover finds them, values it can't rule out (`len(xs) = 0`). They come from
the case its search couldn't close: Fourier–Motzkin elimination run forward, then
values picked in reverse elimination order, each as close to 0 as its bounds allow.
Integer tightening isn't exact, so every candidate is checked by evaluating the facts
and the goal with it, and only values that pass are shown.'''),
    ('''| `brine check [--report] [--typed]` | Type-check + verify, no codegen. Fastest feedback loop. `--typed` (or `typed = true` under `[check]` in brine.toml) requires a written type on every variable. |''',
     '''| `brine check [--report] [--typed] [--proven]` | Type-check + verify, no codegen. Fastest feedback loop. `--typed` (or `typed = true` under `[check]` in brine.toml) requires a written type on every variable; `--proven` (or `proven = true`) requires every runtime check to be proven away. |'''),
    ('''| `E0606` | something not allowed in a specification (e.g. a call with side effects) |
''', '''| `E0606` | something not allowed in a specification (e.g. a call with side effects) |
| `E0607` | a runtime check is left in code that must be proven (`proven = true`) |
'''),
    ('''reasoning, nonlinear facts (`i * j`), counterexamples on proof failure.''',
     '''reasoning, nonlinear facts (`i * j`), running a failed proof's values through the code
to tell a bug from a missing fact.'''),
])

edit('README.md', [
    ('''```text
$ brine check examples/contracts.br --report
   Checked contracts in 0.00s — 9 runtime checks proven unnecessary, 0 remain
```
''', '''```text
$ brine check examples/contracts.br --report
   Checked contracts in 0.00s — 9 runtime checks proven unnecessary, 0 remain
```

A project can require that none remain: with `proven = true` under `[check]` in
brine.toml (or `--proven`), every runtime check and `assert` the prover can't
remove is an error, so code written by anyone, or by an AI, can't stop on a
failed check. A failed proof shows values the prover can't rule out:

```text
error[E0602]: cannot prove the postcondition of `last_index`
 --> last.br:3:5
  |
2 |     ensures 0 <= result < len(xs)
  |             --------------------- postcondition declared here
3 |     return len(xs) - 1
  |     ^^^^^^^^^^^^^^^^^^ this might return without `0 <= result < len(xs)` being true
  |
  = note: nothing is known here about the values involved
  = note: to prove: len(xs) > 0
  = note: values the prover can't rule out: len(xs) = 0
  = help: strengthen the function's `requires`, add a loop `invariant`, or check the claim with `assert` before returning
```
'''),
])
