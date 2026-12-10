import re
def edit(p, pairs):
    s = open(p, newline='').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:90], s.count(old))
        s = s.replace(old, new, 1)
    open(p, 'w', newline='').write(s)

edit('compiler/types.br', [
('''    Struct(id: int)
    Enum(id: int)
    Range
    Never
''', '''    Struct(id: int)
    Enum(id: int)
    Range
    # a raw address: only in the runtime module (`__rt`, runtime/rt.br)
    Ptr
    Never
'''),
('''            case Ty.Range:
                return "range"
            case Ty.Never:
                return "never"''', '''            case Ty.Range:
                return "range"
            case Ty.Ptr:
                return "ptr"
            case Ty.Never:
                return "never"'''),
('''    Convert(t: Ty)
    # `range(...)` used as an iterable''', '''    Convert(t: Ty)
    # a memory operation of the runtime module: `load_u64(p, 8)` (see `prims`)
    Prim(n: str)
    # `range(...)` used as an iterable'''),
])

edit('compiler/info.br', [
('''# Name of the module that is visible everywhere (`Option`, `Result`).
const PRELUDE = "prelude"
''', '''# Name of the module that is visible everywhere (`Option`, `Result`).
const PRELUDE = "prelude"
# The runtime's fast paths, in brine (runtime/rt.br): part of every program,
# but only native code calls it. It alone has `ptr` and the memory operations.
const RT = "__rt"

# Modules that come with the compiler rather than from the program.
fn builtin_module(name: str) -> bool:
    return name == PRELUDE or name == RT
'''),
])

edit('compiler/driver.br', [
('''from info import ProgramInfo, TryKind, try_kind, PRELUDE''', '''from info import ProgramInfo, TryKind, try_kind, PRELUDE, RT'''),
('''const PRELUDE_SRC = embed("../runtime/prelude.br")''', '''const PRELUDE_SRC = embed("../runtime/prelude.br")
const RT_SRC = embed("../runtime/rt.br")'''),
('''        prog.modules.push(pm)
        prog.import_targets.push([])
    for mi in 0..len(prog.modules):''', '''        prog.modules.push(pm)
        prog.import_targets.push([])
    if RT not in by_name:
        let f = sm.add("<runtime>", RT_SRC)
        let (pm, pd) = parse_module(RT_SRC, f, RT)
        diags.extend(pd)
        prog.modules.push(pm)
        prog.import_targets.push([])
    for mi in 0..len(prog.modules):'''),
('''            and os.arch() == "x86_64",
            win=os.name() == "windows"
        )''', '''            and os.arch() == "x86_64",
            win=os.name() == "windows",
            native=not plat.is_wasm() and use_native(profile)
        )'''),
])
print("ok")
