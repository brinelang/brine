def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/driver.br', [
(r'''# Path for messages: relative to the current directory when it's inside it.
''', r'''# Where `load` reads a program from: the files on disk, or (`rev`) the files
# as they are in a git revision. `extra` is more source for a module, by module
# name: `brine spec-diff` adds functions to a program this way.
struct Source:
    rev: Option[str]
    extra: {str: str}

fn on_disk() -> Source:
    return Source(rev=None, extra={})

fn read_at(path: str, rev: Option[str]) -> Result[str, str]:
    match rev:
        case None:
            return read_source(path)
        case Some(r):
            let dir = dir_of(path)
            let name = project.file_name(path).unwrap_or(path)
            let cmd = ["git", "-C", dir if dir != "" else ".", "show", r + ":./" + name]
            match os.spawn(cmd, {}, true, false):
                case Ok(p):
                    let code = os.wait(p)
                    let (out, _) = os.output(p)
                    if code != 0:
                        return Err(f"`{display_path(path)}` is not in git revision `{r}`")
                    return Ok(out.replace("\r\n", "\n"))
                case Err(e):
                    return Err(f"could not run git: {e}")

# Path for messages: relative to the current directory when it's inside it.
'''),
(r'''fn load(entry: str, ref sm: SourceMap, ref diags: [Diag]) -> Option[Program]:
    var root = dir_of(entry)
    if root == "":
        root = "."
    var text = ""
    match read_source(entry):
''', r'''fn load(entry: str, ref sm: SourceMap, ref diags: [Diag]) -> Option[Program]:
    return load_from(entry, on_disk(), ref sm, ref diags)

fn load_from(entry: str, from: Source, ref sm: SourceMap, ref diags: [Diag]) -> Option[Program]:
    var root = dir_of(entry)
    if root == "":
        root = "."
    var text = ""
    match read_at(entry, from.rev):
'''),
(r'''                match read_source(p):
                    case Ok(src):
                        found.push(''', r'''                match read_at(p, from.rev):
                    case Ok(src):
                        found.push('''),
(r'''        prog.modules.push(pm)
        prog.import_targets.push([])
    prog.main_module = 0
    return Some(prog)
''', r'''        prog.modules.push(pm)
        prog.import_targets.push([])
    for mi in 0..len(prog.modules):
        let name = prog.modules[mi].name
        match from.extra.get(name):
            case Some(src):
                let f = sm.add(f"<spec-diff {name}>", src)
                let (em, ed) = parse_module(src, f, name)
                diags.extend(ed)
                prog.modules[mi].fns.extend(em.fns)
            case None:
                pass
    prog.main_module = 0
    return Some(prog)
'''),
(r'''fn frontend(entry: str, opts: FrontOpts) -> Frontend:
    var sm = SourceMap.new()
    var diags: [Diag] = []
    var t = clock()
    let loaded = load(entry, ref sm, ref diags)
''', r'''fn frontend(entry: str, opts: FrontOpts) -> Frontend:
    return frontend_at(entry, opts, on_disk())

fn frontend_at(entry: str, opts: FrontOpts, from: Source) -> Frontend:
    var sm = SourceMap.new()
    var diags: [Diag] = []
    var t = clock()
    let loaded = load_from(entry, from, ref sm, ref diags)
'''),
])
