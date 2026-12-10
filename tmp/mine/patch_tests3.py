import io
p = 'tests/integration.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a[:60])
    s = s.replace(a, b)
rep('''        "tests/programs/bits.br",
''', '''        "tests/programs/bits.br",
        "tests/programs/versioned.br",
''')
rep('''test "every error code is explained":''', '''test "release builds drop overflow checks a bound rules out":
    let d = scratch("versioned")
    let c = d + "/versioned.c"
    let o = brine(["emit-c", "--release", "tests/programs/versioned.br", "-o", c])
    assert o.code == 0, o.all()
    # `total`'s loop calls a clone of `tri` without checks
    assert text(c).count("main__tri__nc(") == 3, text(c)
    # the bound fails here: the loop as written panics where it would have
    let f = "tests/programs/panic_versioned.br"
    for extra in [["-q"], ["-q", "--release"]]:
        var args = ["run", f]
        args.extend(extra)
        let r = brine(args)
        assert r.code == 101, f"{extra}: exit {r.code}\n{r.err}"
        assert "overflow in multiplication" in r.err and f"--> {f}:3:12" in r.err, r.err

test "every error code is explained":''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
