import sys
root = sys.argv[1]

def edit(path, pairs):
    p = root + '/' + path
    s = open(p, encoding='utf-8').read()
    for a, b, n in pairs:
        assert s.count(a) == n, (path, s.count(a), a)
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/main.br', [
    ('''            "  --target wasm       build WebAssembly and run it with Node.js",
            "  --typed             require a written type on every variable"
        ]''', '''            "  --target wasm       build WebAssembly and run it with Node.js",
            "  --typed             require a written type on every variable",
            "  --proven            make every runtime check the prover can't remove an error"
        ]''', 1),
    ('''            "  --typed               require a written type on every variable"
        ]''', '''            "  --typed               require a written type on every variable",
            "  --proven              make every runtime check the prover can't remove an error"
        ]''', 1),
    ('''            "  --report            list every runtime check the prover could not remove",
            "  --typed             require a written type on every variable"
        ]''', '''            "  --report            list every runtime check the prover could not remove",
            "  --typed             require a written type on every variable",
            "  --proven            make every runtime check the prover can't remove an error"
        ]''', 1),
    ('''            "  --timeout <s>       stop a test after <s> seconds (default 300; 0: no limit)",
            "  --typed             require a written type on every variable"
        ]''', '''            "  --timeout <s>       stop a test after <s> seconds (default 300; 0: no limit)",
            "  --typed             require a written type on every variable",
            "  --proven            make every runtime check the prover can't remove an error"
        ]''', 1),
])

edit('compiler/explain.br', [
    ('''    t.push(("E0606", "not allowed in a specification", s))
''', '''    t.push(("E0606", "not allowed in a specification", s))

    s = "With `proven = true` under [check] in brine.toml (or `--proven`), the\\n"
    s += "program may not depend on runtime checks: every check the language makes\\n"
    s += "(index bounds, overflow, division by zero, conversions, map keys, ...) and\\n"
    s += "every `assert` must be proven by the compiler, so the program can't panic\\n"
    s += "on them. `test` blocks are exempt: their asserts are their point.\\n"
    s += "\\n"
    s += "Give the prover the facts it needs: a `requires` that callers must meet,\\n"
    s += "an `invariant` on the loop, or an `if` that handles the failing case\\n"
    s += "before the check. The note shows values the prover can't rule out: if they\\n"
    s += "can happen, the code is wrong for them; if not, add the fact that says so.\\n"
    s += "Map reads `m[k]` and float-to-int conversions are always checked: use\\n"
    s += "`m.get(k)`, and compare a float with the range you need first.\\n"
    s += "`brine check --report` lists every check that remains.\\n"
    t.push(("E0607", "runtime check in proven code", s))
''', 1),
])

edit('tests/integration.br', [
    ('''        "E0606",
        "E0702",''', '''        "E0606",
        "E0607",
        "E0702",''', 1),
])
