import re, sys
root = sys.argv[1]

def edit(path, fn):
    p = root + '/' + path
    s = open(p, encoding='utf-8').read()
    s2 = fn(s)
    open(p, 'w', encoding='utf-8', newline='\n').write(s2)

def rep(s, a, b, n=1):
    assert s.count(a) == n, (s.count(a), a)
    return s.replace(a, b)

def project(s):
    s = rep(s, '''    # `[check] typed = true`: every variable needs a written type
    typed: bool
''', '''    # `[check] typed = true`: every variable needs a written type
    typed: bool
    # `[check] proven = true`: every runtime check must be proven away
    proven: bool
''')
    s = rep(s, '''                return Err(f"brine.toml: `typed` in [check] must be true or false, not `{v}`")
    return Ok(Project(root=root, name=name.unwrap(), version=version, main=main, typed=typed))''',
'''                return Err(f"brine.toml: `typed` in [check] must be true or false, not `{v}`")
    var proven = false
    match toml_get(kv, "check", "proven"):
        case None:
            pass
        case Some(v2):
            if v2 == "true":
                proven = true
            elif v2 != "false":
                return Err(f"brine.toml: `proven` in [check] must be true or false, not `{v2}`")
    return Ok(
        Project(
            root=root,
            name=name.unwrap(),
            version=version,
            main=main,
            typed=typed,
            proven=proven
        )
    )''')
    return s

def driver(s):
    s = rep(s, '''    # require a written type on every variable
    typed: bool
''', '''    # require a written type on every variable
    typed: bool
    # every runtime check must be proven away (E0607)
    proven: bool
''')
    s = rep(s, "verify.verify_program(ref prog, info, sm)", "verify.verify_program(ref prog, info, sm, opts.proven)")
    return s

def main(s):
    s = rep(s, '''    # every variable needs a written type
    typed: bool

    # `--typed` asks for written types even outside a typed project.
    fn typed_if(self, a: Args) -> Target:
        var t = self
        t.typed = t.typed or a.has("--typed")
        return t''', '''    # every variable needs a written type
    typed: bool
    # every runtime check must be proven away
    proven: bool

    # `--typed` and `--proven` ask for those even outside such a project.
    fn typed_if(self, a: Args) -> Target:
        var t = self
        t.typed = t.typed or a.has("--typed")
        t.proven = t.proven or a.has("--proven")
        return t''')
    s = rep(s, "typed=pr.typed\n", "typed=pr.typed,\n", 2)
    s = s.replace("typed=pr.typed,\n", "typed=pr.typed,\nPROVEN_PR\n")
    # indentation of the following line
    s = re.sub(r"(\n( *)typed=pr\.typed,\n)PROVEN_PR\n", lambda m: m.group(1) + m.group(2) + "proven=pr.proven\n", s)
    s = rep(s, "version=None, typed=false)", "version=None, typed=false, proven=false)", 2)
    s = rep(s, '''                            version=None,
                            typed=false
                        )''', '''                            version=None,
                            typed=false,
                            proven=false
                        )''')
    s = rep(s, "FrontOpts(verify=true, need_main=not tests, typed=t.typed)", "FrontOpts(verify=true, need_main=not tests, typed=t.typed, proven=t.proven)")
    s = rep(s, "FrontOpts(verify=true, need_main=false, typed=t.typed)", "FrontOpts(verify=true, need_main=false, typed=t.typed, proven=t.proven)")
    s = rep(s, "FrontOpts(verify=true, need_main=not tests, typed=false)", "FrontOpts(verify=true, need_main=not tests, typed=false, proven=false)")
    s = rep(s, '"--typed"]', '"--typed", "--proven"]', 1)
    s = s.replace('"--typed", "--target"', '"--typed", "--proven", "--target"')
    return s

edit('compiler/project.br', project)
edit('compiler/driver.br', driver)
edit('compiler/main.br', main)
