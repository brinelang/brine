def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/specdiff.br', [
(r'''fn compare(old: Specs, new: Specs, ref qs: [Query]) -> [Finding]:''',
 r'''fn compare(old: Specs, new: Specs, base: str, ref qs: [Query]) -> [Finding]:'''),
(r'''                if len(o.requires) + len(o.ensures) > 0:
                    out.push(finding("removed", false, o.name, "", o.loc))''',
 r'''                if len(o.requires) + len(o.ensures) > 0:
                    out.push(finding("removed", false, o.name, "", base + ":" + o.loc))'''),
(r'''    var out = compare(old, new, ref qs)''', r'''    var out = compare(old, new, base, ref qs)'''),
(r'''    # Clauses that don't type-check against the new program can't be asked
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
''', r'''    # A clause that doesn't check against the new program (it names something
    # that is gone) can't be asked about, and stops verification: it is
    # dropped and the rest run again. Each round drops one, so this ends.
    var live = [true for _ in qs]
    while true:
        let g = generate(qs, live)
        var fe = driver.frontend_at(entry, opts(true), Source(rev=None, extra=g.extra))
        var broken: [int] = []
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
                        broken.push(i)
                case None:
                    real.push(d)
        for i in broken:
            live[i] = false
        if fe.report.is_none():
            if len(broken) > 0:
                continue
            # the new program itself has errors
            fe.diags = real
            return Ok(Outcome(findings=[], fe=Some(fe), checks_before=None, checks_after=None))
        fe.diags = real
'''),
])
