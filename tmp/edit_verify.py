import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()

def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a)
    s = s.replace(a, b)

rep("from solver import Lin, F, AtomSet, prove_, prove_full, GAVE_UP,",
    "from solver import Lin, F, AtomSet, prove_, prove_full, counterexample, GAVE_UP,")

rep('''struct Report:
    diags: [Diag]
    # implicit checks that remain at runtime: (span, what)
    remaining: [(Span, str)]''', '''struct Report:
    diags: [Diag]
    # checks that remain at runtime, `assert`s outside tests included: (span, what)
    remaining: [(Span, str)]''')

rep("fn verify_program(ref prog: Program, info: ProgramInfo, sm: SourceMap) -> Report:",
    '''# `must_prove`: a runtime check the prover can't remove is an error (E0607),
# outside `test` blocks (`[check] proven = true`).
fn verify_program(ref prog: Program, info: ProgramInfo, sm: SourceMap, must_prove: bool) -> Report:''')

rep('''    var fns: [FnDecl] = []
    for m in prog.modules:
        fns.extend(m.fns)
        fns.extend(m.tests)
    let fps = footprints(prog, info)
    let done = par [verify_fn(info, specs, fps, sm, f) for f in fns]''', '''    var fns: [FnDecl] = []
    var tests: [bool] = []
    for m in prog.modules:
        fns.extend(m.fns)
        fns.extend(m.tests)
        tests.extend([false] * len(m.fns))
        tests.extend([true] * len(m.tests))
    let fps = footprints(prog, info)
    let done = par [
        verify_fn(info, specs, fps, sm, fns[i], tests[i], must_prove and not tests[i])
        for i in 0..len(fns)
    ]''')

rep('''    sm: SourceMap,
    f: FnDecl
) -> FnResult:
    let t0 = clock()
    if f.is_extern:
        return FnResult(name=f.name, diags=[], remaining=[], proven={}, time=0.0)
    var v = new_vf(info, specs, fps, sm, f)''', '''    sm: SourceMap,
    f: FnDecl,
    test: bool,
    must_prove: bool
) -> FnResult:
    let t0 = clock()
    if f.is_extern:
        return FnResult(name=f.name, diags=[], remaining=[], proven={}, time=0.0)
    var v = new_vf(info, specs, fps, sm, f)
    v.test = test
    v.must_prove = must_prove''')

rep('''        proven={},
        failed={},
        remaining=[],
        diags=[]
    )''', '''        proven={},
        failed={},
        remaining=[],
        test=false,
        must_prove=false,
        diags=[]
    )''')

# the struct field
i = s.index("struct Vf:")
j = s.index("    diags: [Diag]", i)
s = s[:j] + '''    # a `test` block: its `assert`s are its point, not checks to remove
    test: bool
    # every remaining runtime check is an error (E0607)
    must_prove: bool
''' + s[j:]

rep('''        if self.holds(goal):
            self.proven[key(span, tag)] = true
        else:
            self.failed[key(span, tag)] = true
            self.remaining.push((span, what))
        self.assume(goal)''', '''        if self.holds(goal):
            self.proven[key(span, tag)] = true
        else:
            self.failed[key(span, tag)] = true
            self.remain(span, what, Some(goal))
        self.assume(goal)

    # A check that stays at runtime: listed in `--report`, and an error where
    # everything must be proven. `goal`: what would remove it, if anything can.
    fn remain(ref self, span: Span, what: str, goal: Option[F]):
        self.remaining.push((span, what))
        if not self.must_prove:
            return
        let is_assert = what == "assert"
        var d = (
            diag.error("E0607", "a runtime check is left in code that must be proven")
            .label(
                span,
                "this `assert` is checked at runtime"
                if is_assert
                else f"the prover could not remove this {what}"
            )
            .note("`proven = true` under [check] in brine.toml (or `--proven`) makes every check the prover can't remove an error, outside `test` blocks")
        )
        if what == "map key check":
            d = d.with_help("use `m.get(k)`, which gives an `Option` to match on, or test `k in m` first")
        elif what == "conversion check" and goal.is_none():
            d = d.with_help("converting a float to an int is always checked at runtime: compare it with the range you need first, or keep this code outside the proven part")
        elif is_assert:
            d = d.with_help("give the prover the facts that make it true (`requires`, `invariant`), turn it into a `prove`, or handle the failing case with an `if`")
        else:
            d = d.with_help("give the prover the facts it needs (`requires`, `invariant`), or handle the failing case with an `if` before this point")
        match goal:
            case Some(g):
                self.fail(d, g)
            case None:
                self.diags.push(d)''')

rep('''                if not self.spec and self.live:
                    self.remaining.push((whole.span, "conversion check"))''', '''                if not self.spec and self.live:
                    self.remain(whole.span, "conversion check", None)''')
rep('''                            if not self.spec and self.live and not self.holds(one):
                                self.remaining.push((e.span, "character check"))''', '''                            if not self.spec and self.live and not self.holds(one):
                                self.remain(e.span, "character check", Some(one))''')
rep('''                if not self.spec and self.live:
                    self.remaining.push((span, "map key check"))''', '''                if not self.spec and self.live:
                    self.remain(span, "map key check", None)''')
rep('''        if not self.holds(goal):
            self.remaining.push((span, what))
        self.assume(goal)''', '''        if not self.holds(goal):
            self.remain(span, what, Some(goal))
        self.assume(goal)''')

rep('''                if pure_expr(cond) and len(self.remaining) == r0 and self.holds(c):
                    self.proven[key(s.span, TAG_ASSERT)] = true
                else:
                    self.failed[key(s.span, TAG_ASSERT)] = true
                self.assume(c)''', '''                if pure_expr(cond) and len(self.remaining) == r0 and self.holds(c):
                    self.proven[key(s.span, TAG_ASSERT)] = true
                else:
                    self.failed[key(s.span, TAG_ASSERT)] = true
                    if not self.test and self.live:
                        self.remain(s.span, "assert", Some(c))
                self.assume(c)''')

# the values note in fail()
rep('''            if self.live:
                var all = self.st.facts
                all.extend(self.defs)
                if prove_full(all, goal, self.ranges) == GAVE_UP:''', '''            if self.live:
                var all = self.st.facts
                all.extend(self.defs)
                let gave_up = prove_full(all, goal, self.ranges) == GAVE_UP
                if not gave_up:
                    match self.values_note(all, open):
                        case Some(n):
                            d = d.note(n)
                        case None:
                            pass
                if gave_up:''')

rep('''    fn snippet(self, s: Span) -> str:
        return self.sm.snippet(s)
''', '''    fn snippet(self, s: Span) -> str:
        return self.sm.snippet(s)

    # Values of the goal's names that satisfy every known fact but not the
    # goal, when the prover can find some: either the code is wrong for them,
    # or it needs a fact that rules them out.
    fn values_note(self, facts: [F], goal: F) -> Option[str]:
        let m = counterexample(facts, goal, self.ranges)?
        var ga = AtomSet.new()
        goal.atoms(ref ga)
        # the newest value of each name: older ones (before a loop changed
        # the variable) would read as the same name
        var newest: {str: int} = {}
        for a in ga.xs:
            let n = self.atom_name(a)
            if a != ATOM_UNKNOWN and n != "?" and a > newest.get(n).unwrap_or(-1):
                newest[n] = a
        var out: [str] = []
        for a2 in ga.xs:
            let n2 = self.atom_name(a2)
            if newest.get(n2) != Some(a2):
                continue
            match m.ints.get(a2):
                case Some(v):
                    out.push(f"{n2} = {v}")
                case None:
                    match m.bools.get(a2):
                        case Some(b):
                            out.push(n2 + " = " + ("true" if b else "false"))
                        case None:
                            pass
        if len(out) == 0:
            return None
        return Some("values the prover can't rule out: " + ", ".join(out))
''')

open(p, 'w', encoding='utf-8', newline='\n').write(s)
