def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/specdiff.br', [
(r'''from ast import Module, Program, FnDecl, StructDecl, Param
from diag import Span, Diag, SourceMap
from lexer import lex, Tok, Token
''', r'''from ast import Program, FnDecl, Param
from diag import Span, Diag, SourceMap
from lexer import lex, Tok
'''),
(r'''    let q = fn(assume: [str], goal: str, f: Finding) -> Query:
        return Query(module=new.module, params=new.params, assume=assume, goal=goal, finding=f)
    for i, c in enumerate(new.requires):
        if c not in old.requires:
            qs.push(q(pre0, pre1[i], finding("narrowed", true, new.name, c, new.loc)))
    for i, c in enumerate(old.requires):
        if c not in new.requires:
            qs.push(q(pre1, pre0[i], finding("widened", false, new.name, c, new.loc)))
    var both = pre0
    both.extend(pre1)
    for i, c in enumerate(old.ensures):
        if c not in new.ensures:
            var a = both
            a.extend(post1)
            qs.push(q(a, post0[i], finding("weakened", true, new.name, c, new.loc)))
    for i, c in enumerate(new.ensures):
        if c not in old.ensures:
            var a = both
            a.extend(post0)
            qs.push(q(a, post1[i], finding("stronger", false, new.name, c, new.loc)))
''', r'''    for i, c in enumerate(new.requires):
        if c not in old.requires:
            qs.push(query(new, pre0, pre1[i], "narrowed", true, c))
    for i, c in enumerate(old.requires):
        if c not in new.requires:
            qs.push(query(new, pre1, pre0[i], "widened", false, c))
    var both = pre0
    both.extend(pre1)
    for i, c in enumerate(old.ensures):
        if c not in new.ensures:
            var a = both
            a.extend(post1)
            qs.push(query(new, a, post0[i], "weakened", true, c))
    for i, c in enumerate(new.ensures):
        if c not in old.ensures:
            var a = both
            a.extend(post0)
            qs.push(query(new, a, post1[i], "stronger", false, c))

fn query(f: FnSpec, assume: [str], goal: str, kind: str, bad: bool, clause: str) -> Query:
    return Query(
        module=f.module,
        params=f.params,
        assume=assume,
        goal=goal,
        finding=finding(kind, bad, f.name, clause, f.loc)
    )
'''),
(r'''    # Clauses that don't type-check against the new program can't be asked
    # about; checking drops them, then verifying answers the rest.
    var live = [true for _ in qs]
    var fe = driver.frontend(entry, opts(true))
    var rounds = 0
    while rounds < 4:
        rounds += 1
        let g = generate(qs, live)
        fe = driver.frontend_at(entry, opts(true), Source(rev=None, extra=g.extra))
        var dropped = false
        var real: [Diag] = []
        var failed = [false for _ in qs]
        for d in fe.diags:
            match query_of(d, fe.sm, g):
                case Some(i):
                    if not d.is_error():
                        continue
                    if d.code == "E0605":
                        failed[i] = true
                    elif d.code != "E0608" and d.code[:3] != "E06":
                        live[i] = false
                        dropped = true
                    elif d.code != "E0608":
                        live[i] = false
                case None:
                    real.push(d)
        if dropped:
            continue
        fe.diags = real
        for i, q in enumerate(qs):
            if not live[i]:
                var f = q.finding
                f.kind = "unknown"
                f.bad = false
                out.push(f)
            elif failed[i]:
                out.push(q.finding)
        break
    return Ok(
''', r'''    # Clauses that don't type-check against the new program can't be asked
    # about. They stop verification, so they are dropped and it runs again:
    # each round drops at least one, so this ends.
    var live = [true for _ in qs]
    while true:
        let g = generate(qs, live)
        var fe = driver.frontend_at(entry, opts(true), Source(rev=None, extra=g.extra))
        var dropped = false
        var real: [Diag] = []
        var failed = [false for _ in qs]
        for d in fe.diags:
            match query_of(d, fe.sm, g):
                case Some(i):
                    if not d.is_error() or d.code == "E0608":
                        # E0608: the two sides can't both hold, so nothing is lost
                        continue
                    if d.code == "E0605":
                        failed[i] = true
                    else:
                        live[i] = false
                        dropped = dropped or not d.code.starts_with("E06")
                case None:
                    real.push(d)
        if dropped:
            continue
        fe.diags = real
        if fe.report.is_none():
            # the new program itself has errors
            return Ok(Outcome(findings=[], fe=Some(fe), checks_before=None, checks_after=None))
        for i, q in enumerate(qs):
            if not live[i]:
                var f = q.finding
                f.kind = "unknown"
                f.bad = false
                out.push(f)
            elif failed[i]:
                out.push(q.finding)
        return Ok(
            Outcome(
                findings=out,
                fe=Some(fe),
                checks_before=checks_by_kind(old_fe),
                checks_after=checks_by_kind(fe)
            )
        )
    return Err("unreachable")
'''),
(r'''    return Err("unreachable")
        Outcome(
            findings=out,
            fe=Some(fe),
            checks_before=checks_by_kind(old_fe),
            checks_after=checks_by_kind(fe)
        )
    )
''', '''    return Err("unreachable")
'''),
])
