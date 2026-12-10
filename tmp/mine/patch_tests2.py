import io
p = 'tests/integration.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a[:60])
    s = s.replace(a, b)
rep('''        "tests/programs/interleave.br",
''', '''        "tests/programs/interleave.br",
        "tests/programs/bits.br",
''')
rep('''    assert text(c).count("brine_panic_ovf(\\"addition\\"") == 1, text(c)
    run_ok(f, "10 70\\n", [])
''', '''    assert text(c).count("brine_panic_ovf(\\"addition\\"") == 1, text(c)
    run_ok(f, "10 70\\n", [])
    # a counter goes up by at most 1 per iteration: `hits` can't overflow,
    # `big` (which starts near the top) can
    let g = d + "/counter.br"
    write(
        g,
        "fn main():\\n    let n = int(\\"5\\")\\n    var hits = 0\\n    for i in 0..n:\\n        if i % 3 == 0:\\n            hits += 1\\n    var big = int(\\"9223372036854775800\\")\\n    for i in 0..n:\\n        big += 1\\n    print(hits, big)\\n"
    )
    let gc = d + "/counter.c"
    let o2 = brine(["emit-c", "--release", g, "-o", gc])
    assert o2.code == 0, o2.all()
    assert text(gc).count("brine_panic_ovf(\\"addition\\"") == 1, text(gc)
    run_ok(g, "2 9223372036854775805\\n", [])
''')
rep('''test "every error code is explained":''', '''test "release builds keep local bool arrays as bits":
    let d = scratch("bits")
    let c = d + "/bits.c"
    let o = brine(["emit-c", "--release", "tests/programs/bits.br", "-o", c])
    assert o.code == 0, o.all()
    # `primes` and `pattern`, not `main`'s array, which is passed on
    assert text(c).count("brine_bits_new(") == 2, text(c)
    let f = "tests/programs/panic_bits.br"
    for extra in [["-q"], ["-q", "--release"]]:
        var args = ["run", f]
        args.extend(extra)
        let r = brine(args)
        assert r.code == 101, f"{extra}: exit {r.code}\\n{r.err}"
        assert "index 70 is out of bounds" in r.err and f"--> {f}:5:11" in r.err, r.err

test "every error code is explained":''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
