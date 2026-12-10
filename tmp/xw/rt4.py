def edit(p, pairs):
    s = open(p, newline='').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:90], s.count(old))
        s = s.replace(old, new, 1)
    open(p, 'w', newline='').write(s)

edit('compiler/verify.br', [
('''from info import ProgramInfo, ConstVal, PRELUDE''', '''from info import ProgramInfo, ConstVal, PRELUDE, RT'''),
('''    var covers: [str] = []
    for m in prog.modules:
        fns.extend(m.fns)''', '''    var covers: [str] = []
    for m in prog.modules:
        # the runtime module is trusted code, with wrapping arithmetic
        if m.name == RT:
            continue
        fns.extend(m.fns)'''),
('''    for mi in 0..len(prog.modules):
        let nf = len(prog.modules[mi].fns)
        let nt = len(prog.modules[mi].tests)
        for k in 0..nf + nt:''', '''    for mi in 0..len(prog.modules):
        if prog.modules[mi].name == RT:
            continue
        let nf = len(prog.modules[mi].fns)
        let nt = len(prog.modules[mi].tests)
        for k in 0..nf + nt:'''),
])
edit('compiler/specdiff.br', [
('''from info import PRELUDE''', '''from info import builtin_module'''),
('''        if m.name == PRELUDE:
            continue
        var generic: {str: bool} = {}''', '''        if builtin_module(m.name):
            continue
        var generic: {str: bool} = {}'''),
])
edit('compiler/main.br', [
('''import specdiff
''', '''import specdiff
from info import builtin_module
'''),
('''                if m.name != "prelude":
                    hashes.push(fe.sm.file(m.file).text)''', '''                if not builtin_module(m.name):
                    hashes.push(fe.sm.file(m.file).text)'''),
])
edit('compiler/rules.br', [
('''        if m.name != PRELUDE and m.name != MODULE:
            names.push(m.name)''', '''        if not builtin_module(m.name) and m.name != MODULE:
            names.push(m.name)'''),
('''from info import ProgramInfo, PRELUDE''', '''from info import ProgramInfo, PRELUDE, builtin_module'''),
])
print("ok")
