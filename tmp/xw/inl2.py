def edit(p, pairs):
    s = open(p, newline='').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:90], s.count(old))
        s = s.replace(old, new, 1)
    open(p, 'w', newline='').write(s)

edit('compiler/opt.br', [
('''# call are too (a release function that frees through `brine_drop`): one
# call instead of two.
const INLINE_MAX = 40
const INLINE_CALLS = 12

fn inlinable(f: Func) -> bool:
    if len(f.code) > INLINE_MAX or f.public:
        return false
    var calls = false
    for x in f.code:
        if x.op == Op.CallInd or x.op == Op.Switch:
            return false
        if x.op == Op.Call:
            if x.b == 0 and x.s == f.name:
                return false
            calls = true
    return not calls or len(f.code) <= INLINE_CALLS

fn inline_small(fs: [Func]) -> [Func]:
    var small: {str: int} = {}
    for i, f in enumerate(fs):
        if inlinable(f):
            small[f.name] = i
    if len(small) == 0:
        return fs
    var out: [Func] = []
    for f in fs:
        if not any(x.op == Op.Call and x.b == 0 and x.s in small for x in f.code):
            out.push(f)
            continue
        var g = f
        var code: [Inst] = []
        for x in f.code:
            if x.op == Op.Call and x.b == 0 and x.s in small:
                let c = fs[small[x.s]]
                if len(x.args) == c.nparams and c.name != f.name:
                    inline_call(ref g, ref code, x, c)
                    continue
            code.push(x)
        g.code = code
        out.push(g)
    return out
''', '''# call are too (a release function that frees through `brine_drop`): one
# call instead of two. `hot` ones (the runtime's fast paths, a map's hash and
# key comparison) up to a larger size, calls and all; an indirect call of a
# function the caller names becomes a direct one, inlined in the next round.
const INLINE_MAX = 40
const INLINE_CALLS = 12
const INLINE_HOT = 160
const INLINE_ROUNDS = 3

fn inlinable(f: Func) -> bool:
    if f.public:
        return false
    if len(f.code) > (INLINE_HOT if f.hot else INLINE_MAX):
        return false
    var calls = false
    for x in f.code:
        if x.op == Op.Switch:
            return false
        if x.op == Op.CallInd:
            if not f.hot:
                return false
            calls = true
        if x.op == Op.Call:
            if x.b == 0 and x.s == f.name:
                return false
            calls = true
    return f.hot or not calls or len(f.code) <= INLINE_CALLS

fn inline_small(fs: [Func]) -> [Func]:
    var cur = fs
    for _ in 0..INLINE_ROUNDS:
        let (next, changed) = inline_round(cur)
        cur = next
        if not changed:
            break
    return cur

fn inline_round(fs: [Func]) -> ([Func], bool):
    var small: {str: Func} = {}
    var names: {str: bool} = {}
    for f in fs:
        names[f.name] = true
        if inlinable(f):
            # its parameters in vregs rather than slots
            small[f.name] = promote(f)
    var changed = false
    var out: [Func] = []
    for f in fs:
        let (g0, direct) = direct_calls(f, names)
        if direct:
            changed = true
        if not any(x.op == Op.Call and x.b == 0 and x.s in small for x in g0.code):
            out.push(g0)
            continue
        var g = g0
        var code: [Inst] = []
        for x in g0.code:
            if x.op == Op.Call and x.b == 0 and x.s in small:
                let c = small[x.s]
                if len(x.args) == c.nparams and c.name != f.name:
                    inline_call(ref g, ref code, x, c)
                    changed = true
                    continue
            code.push(x)
        g.code = code
        out.push(g)
    return (out, changed)

# An indirect call whose target is, through copies, the address of a function
# of the module: a call of that function.
fn direct_calls(f: Func, names: {str: bool}) -> (Func, bool):
    var def = [-1] * len(f.vk)
    var ndef = [0] * len(f.vk)
    for i, x in enumerate(f.code):
        if x.d >= 0:
            def[x.d] = i
            ndef[x.d] += 1
    var g = f
    var done = false
    for i, x in enumerate(f.code):
        if x.op != Op.CallInd:
            continue
        var v = x.a
        var sym = ""
        var hops = 0
        while v >= 0 and ndef[v] == 1 and hops < 16:
            let y = f.code[def[v]]
            if y.op == Op.Mov:
                v = y.a
                hops += 1
            elif y.op == Op.Global:
                sym = y.s
                break
            else:
                break
        if sym != "" and sym in names:
            g.code[i].op = Op.Call
            g.code[i].a = -1
            g.code[i].b = 0
            g.code[i].s = sym
            done = true
    return (g, done)
'''),
('''            case Op.Call:
                y.args = [a + vb for a in y.args]
''', '''            case Op.Call:
                y.args = [a + vb for a in y.args]
            case Op.CallInd:
                y.a += vb
                y.args = [a + vb for a in y.args]
'''),
])
print("ok")
