import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
new = open(sys.argv[2], encoding='utf-8').read()
old_start = s.index("fn prove_full(facts: [F], goal: F, ranges: [Option[(i128, i128)]]) -> int:")
old_end = s.index("# Does literal `f` mention an atom in `rel`?")
s = s[:old_start] + new + s[old_end:]
reps = [
    ('''    thorough: bool,
    depth: int
) -> Option[bool]:''', '''    thorough: bool,
    depth: int,
    ref leaf: Leaf
) -> Option[bool]:'''),
    ('''    if fm_unsat(b.eqs, b.ges)?:
        return Some(true)
    if len(ors) == 0:
        return Some(false)''', '''    if fm_unsat(b.eqs, b.ges)?:
        return Some(true)
    if len(ors) == 0:
        leaf.keep(b)
        return Some(false)'''),
    ('''    if len(live) == 0:
        return Some(false)''', '''    if len(live) == 0:
        leaf.keep(b)
        return Some(false)'''),
    ("return refute(ref nb, t, ref budget, thorough, depth + 1)",
     "return refute(ref nb, t, ref budget, thorough, depth + 1, ref leaf)"),
    ("let r = refute(ref nb2, t2, ref budget, thorough, depth + 1)",
     "let r = refute(ref nb2, t2, ref budget, thorough, depth + 1, ref leaf)"),
]
for a, b in reps:
    assert s.count(a) == 1, a
    s = s.replace(a, b)
open(p, 'w', encoding='utf-8', newline='\n').write(s)
