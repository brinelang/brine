p='compiler/opt.br'; s=open(p,newline='').read()
def rep(old,new):
    global s
    assert old in s, old[:80]
    s=s.replace(old,new,1)
rep('''# Small functions that call nothing are copied into their callers (native
# code, not debug builds): the calls of float code made of little helpers
# (`fmin`, a dot product) cost more than the helpers do.
const INLINE_MAX = 40

fn inlinable(f: Func) -> bool:
    if len(f.code) > INLINE_MAX or f.public:
        return false
    for x in f.code:
        if x.op == Op.Call or x.op == Op.CallInd or x.op == Op.Switch:
            return false
    return true
''','''# Small functions that call nothing are copied into their callers (native
# code, not debug builds): the calls of float code made of little helpers
# (`fmin`, a dot product) cost more than the helpers do. Tiny ones that do
# call are too (a release function that frees through `brine_drop`): one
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
''')
rep('''            case Op.Ret:
                if y.a >= 0 and call.d >= 0:''','''            case Op.Call:
                y.args = [a + vb for a in y.args]
            case Op.CallInd:
                y.a += vb
                y.args = [a + vb for a in y.args]
            case Op.Ret:
                if y.a >= 0 and call.d >= 0:''')
open(p,'w',newline='').write(s)
print("ok")
