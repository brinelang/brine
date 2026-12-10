import sys
root = sys.argv[1]

def edit(path, pairs):
    p = root + '/' + path
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (path, s.count(a), a)
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('tests/programs/report_checks.br', [
    ('''    l: int,
    mut m: {int: int},''', '''    l: int,
    o: int,
    mut m: {int: int},'''),
    ('''    let st = "ab".repeat(b)
    return 0

fn main():
    print(f(1, 2, 3, 4, 5, 6, 7, 1, 2, 0, 0, {1: 1, 2: 2}, [1, 2], 1.5))''', '''    let st = "ab".repeat(b)
    assert o > 0
    return 0

fn main():
    print(f(1, 2, 3, 4, 5, 6, 7, 1, 2, 0, 0, 1, {1: 1, 2: 2}, [1, 2], 1.5))

# a test's asserts are what it checks at runtime: not listed
test "f":
    assert f(1, 2, 3, 4, 5, 6, 7, 1, 2, 0, 0, 1, {1: 1, 2: 2}, [1, 2], 1.5) == 0'''),
])

edit('tests/integration.br', [
    ('''        "character check",
        "repeat count check"
    ], o.all()
''', '''        "character check",
        "repeat count check",
        "assert"
    ], o.all()
'''),
    ('''# false claims the prover once accepted
test "proofs stay sound":''', '''test "failed proofs show values the prover can't rule out":
    let d = scratch("values")
    let f = d + "/values.br"
    write(
        f,
        "fn last(xs: [int]) -> int:\\n    ensures 0 <= result < len(xs)\\n    return len(xs) - 1\\n\\n"
        + "fn clamp(x: int, lo: int, hi: int) -> int:\\n    ensures lo <= result <= hi\\n    if x < lo:\\n        return lo\\n    return min(x, hi)\\n\\n"
        + "fn sign(neg: bool, x: int) -> int:\\n    ensures result >= 0\\n    if neg:\\n        return -x\\n    return x\\n\\n"
        + "fn count(n: int) -> int:\\n    var i = 0\\n    while i < n:\\n        invariant i <= n\\n        i += 2\\n    return i\\n\\n"
        + "fn main():\\n    print(last([1]), clamp(1, 0, 2), sign(false, 1), count(4))\\n"
    )
    let o = brine(["check", f])
    let e = o.err
    assert "values the prover can't rule out: len(xs) = 0\\n" in e, e
    # both returns of `clamp` fail when the range is empty
    assert e.count("values the prover can't rule out: lo = 1, hi = 0\\n") == 2, e
    assert "values the prover can't rule out: x = 1\\n" in e, e
    assert "values the prover can't rule out: x = -1\\n" in e, e
    # an invariant that doesn't hold on entry, and one a step breaks
    assert "values the prover can't rule out: n = -1\\n" in e, e
    assert "values the prover can't rule out: n = 1, i = 0\\n" in e, e
    # and in the JSON diagnostics
    let j = brine(["check", f, "--json"]).out
    assert "values the prover can't rule out: len(xs) = 0" in j, j

test "proven projects can't keep runtime checks":
    let d = scratch("proven")
    match os.make_dir(d + "/src"):
        case _:
            pass
    write(d + "/brine.toml", "[package]\\nname = \\"p\\"\\n\\n[check]\\nproven = true\\n")
    let src = (
        "fn get(xs: [int], i: int) -> int:\\n    return xs[i]\\n\\n"
        + "fn get_ok(xs: [int], i: int) -> int:\\n    requires 0 <= i < len(xs)\\n    return xs[i]\\n\\n"
        + "fn half(n: int) -> int:\\n    assert n % 2 == 0\\n    return n / 2\\n\\n"
        + "fn main():\\n    let m = {1: 2}\\n    prove len(m) >= 0\\n    print(get([1], 0), get_ok([1], 0), half(2), m.get(1).unwrap_or(0), m[1])\\n\\n"
        + "test \\"tests may check at runtime\\":\\n    var xs = [1, 2]\\n    assert xs.pop() == get(xs, 0) + 1\\n"
    )
    write(d + "/src/main.br", src)
    # the bounds check, the assert and the map read: not the test block
    assert error_codes(d) == ["E0607@2", "E0607@9", "E0607@14"]
    let e = brine(["check", d]).err
    assert "values the prover can't rule out: len(xs) = 0, i = -1" in e, e
    assert "use `m.get(k)`" in e, e
    # the same file outside the project: allowed, unless asked for
    write(d + "/plain.br", src)
    let o = brine(["check", d + "/plain.br"])
    assert o.code == 0, o.all()
    assert "3 remain" in o.err, o.all()
    assert error_codes(d + "/plain.br") == [] or false, "unreachable"

# false claims the prover once accepted
test "proofs stay sound":'''),
])
