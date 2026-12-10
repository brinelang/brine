def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/specdiff.br', [
(r'''    requires: [str]
    ensures: [str]
    loc: str

struct InvSpec:
    module: str
    name: str
    generic: bool
    invariants: [str]
    loc: str
''', r'''    requires: [str]
    ensures: [str]
    loc: str
    # where each clause is
    req_locs: [str]
    ens_locs: [str]

struct InvSpec:
    module: str
    name: str
    generic: bool
    invariants: [str]
    loc: str
    inv_locs: [str]
'''),
(r'''        if self.kind == "inv-stronger":
            return f"`{s}` now keeps `{c}`"
''', r'''        if self.kind == "inv-added":
            return f"`{s}` has a new invariant `{c}`"
'''),
(r'''        ensures=[text_of(sm, e.span) for e in f.ensures],
        loc=sm.loc(f.name_span)
    )''', r'''        ensures=[text_of(sm, e.span) for e in f.ensures],
        loc=sm.loc(f.name_span),
        req_locs=[sm.loc(e.span) for e in f.requires],
        ens_locs=[sm.loc(e.span) for e in f.ensures]
    )'''),
(r'''                    invariants=[text_of(sm, e.span) for e in s.invariants],
                    loc=sm.loc(s.span)
                )''', r'''                    invariants=[text_of(sm, e.span) for e in s.invariants],
                    loc=sm.loc(s.span),
                    inv_locs=[sm.loc(e.span) for e in s.invariants]
                )'''),
(r'''            qs.push(query(new, pre0, pre1[i], "narrowed", true, c))''',
 r'''            qs.push(query(new, pre0, pre1[i], "narrowed", true, c, new.req_locs[i]))'''),
(r'''            qs.push(query(new, pre1, pre0[i], "widened", false, c))''',
 r'''            qs.push(query(new, pre1, pre0[i], "widened", false, c, new.loc))'''),
(r'''            qs.push(query(new, a, post0[i], "weakened", true, c))''',
 r'''            qs.push(query(new, a, post0[i], "weakened", true, c, new.loc))'''),
(r'''            qs.push(query(new, a, post1[i], "stronger", false, c))''',
 r'''            qs.push(query(new, a, post1[i], "stronger", false, c, new.ens_locs[i]))'''),
(r'''fn query(f: FnSpec, assume: [str], goal: str, kind: str, bad: bool, clause: str) -> Query:
    return Query(
        module=f.module,
        params=f.params,
        assume=assume,
        goal=goal,
        finding=finding(kind, bad, f.name, clause, f.loc)
    )''', r'''fn query(f: FnSpec, assume: [str], goal: str, kind: str, bad: bool, clause: str, loc: str) -> Query:
    return Query(
        module=f.module,
        params=f.params,
        assume=assume,
        goal=goal,
        finding=finding(kind, bad, f.name, clause, loc)
    )'''),
(r'''# Every new value of the type keeps the new invariants, so a generated
# function's `__self` parameter already knows them: it proves each old one.
''', r'''# Every new value of the type keeps the new invariants, so a generated
# function's `__self` parameter already knows them: it proves each old one.
# That also means an added invariant can't be checked against the old ones,
# so it is only noted.
'''),
(r'''    for c in new.invariants:
        if c not in old.invariants:
            out.push(finding("inv-stronger", false, new.name, c, new.loc))''',
 r'''    for i, c in enumerate(new.invariants):
        if c not in old.invariants:
            out.push(finding("inv-added", false, new.name, c, new.inv_locs[i]))'''),
])
edit('compiler/main.br', [
(r'''            elif f.kind in ["stronger", "widened", "inv-stronger"]:''',
 r'''            elif f.kind in ["stronger", "widened"]:'''),
])
