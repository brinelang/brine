def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/explain.br', [
(r'''    t.push(("E0405", "a variable is changed and used again in one expression", s))
''', r'''    t.push(("E0405", "a variable is changed and used again in one expression", s))

    s = "A struct with an `invariant` keeps it in every value of the type, so only\n"
    s += "its own methods may change its fields, through `self`: the invariant is\n"
    s += "proven when they return (E0609), and code everywhere else may rely on it.\n"
    s += "Elsewhere, call one of its `ref self` methods, or assign a whole new value\n"
    s += "(`r = Range(lo=0, hi=1)`), which is proven when it is built.\n"
    t.push(("E0406", "a field of a struct with an invariant changed outside its methods", s))
'''),
(r'''    t.push(("E0608", "preconditions that can never hold", s))
''', r'''    t.push(("E0608", "preconditions that can never hold", s))

    s = "An `invariant` in a struct is a fact about `self` that every value of the\n"
    s += "type keeps:\n"
    s += "\n"
    s += "    struct Range:\n"
    s += "        lo: int\n"
    s += "        hi: int\n"
    s += "        invariant self.lo <= self.hi\n"
    s += "\n"
    s += "It is proven where a value is built (`Range(lo=a, hi=b)`), and where a\n"
    s += "`ref self` method returns or uses `self` whole (passes, copies or returns\n"
    s += "it): in between, a method may break it. Everywhere else it is a known\n"
    s += "fact, so functions that take a `Range` don't need a `requires` for it.\n"
    s += "Check the values before building one (an `if` that returns an error is\n"
    s += "the usual way to parse untrusted input into it), or restore the invariant\n"
    s += "on every path through the method.\n"
    t.push(("E0609", "struct invariant not proven", s))
'''),
])

edit('tests/integration.br', [
(r'''        "E0601",
        "E0606",
        "E0607",
        "E0608",
''', r'''        "E0406",
        "E0601",
        "E0606",
        "E0607",
        "E0608",
        "E0609",
'''),
(r'''        "tests/programs/ref_fields.br",
''', r'''        "tests/programs/ref_fields.br",
        "tests/programs/struct_invariants.br",
'''),
(r'''test "the notes of failed proofs":''', r'''test "struct invariants are kept by every value":
    # built, returned from a `ref self` method, used whole in one
    assert (
        error_codes("tests/programs/invariant_errors.br")
        == ["E0609@6", "E0609@13", "E0609@24", "E0609@27"]
    )
    # only the struct's methods change its fields
    assert (
        error_codes("tests/programs/invariant_fields.br")
        == ["E0406@17", "E0406@18", "E0406@19", "E0406@20"]
    )
    let e = brine(["check", "tests/programs/invariant_errors.br"]).err
    assert "values the prover can't rule out: self.lo = 0, self.hi = 0, by = -1" in e, e
    assert "`self` is used here, where it might break the invariant" in e, e
    # generic structs can't have one yet; a field may still be named `invariant`
    let f = scratch("generic_inv") + "/g.br"
    write(
        f,
        "struct Pair[T]:\n    a: T\n    n: int\n    invariant self.n >= 0\n\n"
        + "struct K:\n    invariant: int\n\nfn main():\n    print(K(invariant=1).invariant)\n"
    )
    assert error_codes(f) == ["E0112@4"]

test "the notes of failed proofs":'''),
])
