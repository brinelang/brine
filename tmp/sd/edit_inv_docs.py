def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('docs/QUICKREF.md', [
(r'''var p = Particle(pos=0.0, vel=2.0)
p.step(0.1)
print(p, p.energy())                 # Particle(pos=0.2, vel=2.0) 2.0
```
''', r'''var p = Particle(pos=0.0, vel=2.0)
p.step(0.1)
print(p, p.energy())                 # Particle(pos=0.2, vel=2.0) 2.0
```

An `invariant` in a struct is a fact about `self` that every value of the type
keeps. It is proven where a value is built and where a `ref self` method
returns (or uses `self` whole); everywhere else it is a known fact. Only the
struct's own methods change its fields, through `self` (E0406), so build values
from untrusted input behind a check:

```python
struct Ring:
    items: [int]
    cap: int
    invariant 0 < self.cap
    invariant len(self.items) <= self.cap

    fn push(ref self, x: int) -> bool:
        if len(self.items) == self.cap:
            return false                 # without this check: E0609
        self.items.push(x)
        return true

fn new_ring(cap: int) -> Result[Ring, str]:
    if cap <= 0:
        return Err("the capacity must be positive")
    return Ok(Ring(items=[], cap=cap))   # proven here

fn room(r: Ring) -> int:
    ensures result >= 0                  # from the invariant: no `requires` needed
    return r.cap - len(r.items)
```
'''),
])

edit('docs/DESIGN.md', [
(r'''  * `invariant` — loop invariant; proven on entry and preserved by every iteration.
''', r'''  * `invariant` — loop invariant; proven on entry and preserved by every iteration.
    In a struct, a fact about `self` that every value of the type keeps: proven where
    a value is built and where a `ref self` method returns or uses `self` whole, and
    assumed everywhere else. Only the struct's methods change its fields (E0406), and
    values can't alias, so nothing else can break it in between ("parse, don't
    validate": check input once when building the value, and the fact travels with it).
'''),
(r'''| `E0608` | a function's preconditions contradict each other, so its proofs mean nothing |
''', r'''| `E0608` | a function's preconditions contradict each other, so its proofs mean nothing |
| `E0609` | a struct `invariant` can't be proven where a value is built or a method returns |
'''),
(r'''| `E04xx` | mutability and references (`let`/`var`, `ref` parameters and arguments, aliasing) |
''', r'''| `E04xx` | mutability and references (`let`/`var`, `ref` parameters and arguments, aliasing, fields of structs with an invariant) |
'''),
(r'''**Proofs:** generic bodies checked once against constraints (rather than per
instance), quantifiers in specs''', r'''**Proofs:** generic bodies checked once against constraints (rather than per
instance), invariants on generic structs, ranged integer types (`int in 0..=200`) and
distinct types, quantifiers in specs'''),
])

edit('compiler/templates/AGENTS.md.txt', [
(r'''- `brine check --report` lists the runtime checks that remain.''', r'''- A struct may declare `invariant` facts about `self`; only its own methods
  change its fields, and every value of the type is known to keep them.
- `brine check --report` lists the runtime checks that remain.'''),
])
