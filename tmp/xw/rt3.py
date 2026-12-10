def edit(p, pairs):
    s = open(p, newline='').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:90], s.count(old))
        s = s.replace(old, new, 1)
    open(p, 'w', newline='').write(s)

edit('compiler/lower.br', [
('''from info import ProgramInfo, ConstVal, TryKind, try_kind, mangle_module, PRELUDE''',
 '''from info import ProgramInfo, ConstVal, TryKind, try_kind, mangle_module, PRELUDE, RT'''),
('''    nvec: bool
    win: bool

struct Temp:''',
 '''    nvec: bool
    win: bool
    # for x64.br or a64.br: runtime helpers that runtime/rt.br has in brine
    # are calls of those, which the native inliner can take
    native: bool

struct Temp:'''),
('''    nc_body: bool
''', '''    nc_body: bool
    # lowering a function of the runtime module: its arithmetic wraps
    rt_body: bool
'''),
('''        nc_body=false,
''', '''        nc_body=false,
        rt_body=false,
'''),
('''        for m in prog.modules:
            for f in m.fns:
                if not f.is_extern:
                    self.gen_body(f, self.info.fns[f.id].c_name, false)''',
 '''        for m in prog.modules:
            if m.name == RT and not self.opts.native:
                continue
            for f in m.fns:
                if not f.is_extern:
                    self.gen_body(f, self.info.fns[f.id].c_name, false)'''),
('''        for sig in self.info.fns:
            if sig.is_extern and not (sig.c_name in seen):''',
 '''        for sig in self.info.fns:
            # (the runtime module's are the C runtime's own functions)
            if self.info.module_names[sig.module] == RT:
                continue
            if sig.is_extern and not (sig.c_name in seen):'''),
('''        self.gpu_emit()
        return Lowered(''', '''        self.gpu_emit()
        if self.opts.native:
            self.route_rt()
        return Lowered('''),
('''    # The IR parameters of brine function `id`: an sret pointer first for an''',
 '''    # Runtime helper calls `brine_<n>` become calls of `n` in the runtime
    # module, when it has one: ordinary brine functions, which native code
    # inlines (same parameters and result as brine_rt.h's).
    fn route_rt(ref self):
        var to: {str: str} = {}
        for sig in self.info.fns:
            if not sig.is_extern and self.info.module_names[sig.module] == RT:
                to["brine_" + sig.name] = sig.c_name
        for fi in 0..len(self.funcs):
            for xi in 0..len(self.funcs[fi].code):
                let x = self.funcs[fi].code[xi]
                if x.op == Op.Call and x.b == 1 and x.s in to:
                    self.funcs[fi].code[xi].s = to[x.s]
                    self.funcs[fi].code[xi].b = 0

    # A memory operation of the runtime module (`prim_sig` in check.br).
    fn prim(ref self, n: str, args: [Arg]) -> int:
        var vs: [int] = []
        for a in args:
            vs.push(self.expr(a.expr))
        if n == "call_bool":
            return self.cx.fb.call_ind(true, K.Bool, vs[0], vs[1:])
        if n == "bswap":
            return self.cx.fb.rt(K.U64, "brine_bswap_u64", vs)
        var k = K.Ptr
        if n.ends_with("_i64"):
            k = K.I64
        elif n.ends_with("_u64"):
            k = K.U64
        elif n.ends_with("_u8"):
            k = K.U8
        # a constant offset goes in the load or store
        var p = vs[0]
        var off = 0
        match self.const_of(vs[1]):
            case Some(c):
                off = c
            case None:
                p = self.cx.fb.elem(vs[0], vs[1], 1)
        if n.starts_with("load_"):
            return self.cx.fb.load(k, p, off)
        self.cx.fb.store(p, off, vs[2])
        return self.unit()

    # The value of vreg v if the instruction that makes it is a constant.
    fn const_of(self, v: int) -> Option[int]:
        let code = self.cx.fb.f.code
        var i = len(code) - 1
        while i >= 0:
            if code[i].d == v:
                if code[i].op == Op.Const and not self.cx.fb.f.vk[v].is_wide():
                    return Some(code[i].n)
                return None
            i -= 1
        return None

    # The IR parameters of brine function `id`: an sret pointer first for an'''),
('''        self.fnd = Some(f)
        self.flocals = f.locals
        self.cx = new_cx(new_func(name, ks, has, rk))''',
 '''        self.fnd = Some(f)
        self.flocals = f.locals
        self.rt_body = not is_test and self.info.module_names[self.info.fns[f.id].module] == RT
        self.cx = new_cx(new_func(name, ks, has, rk))'''),
('''                    case CallRes.Reduce(r):
                        return self.reduce(r, args[0].expr, e)
                    case CallRes.Convert(t):
                        return self.convert(t, args[0].expr, e)
                    case _:
                        return self.unit()''',
 '''                    case CallRes.Reduce(r):
                        return self.reduce(r, args[0].expr, e)
                    case CallRes.Convert(t):
                        return self.convert(t, args[0].expr, e)
                    case CallRes.Prim(n):
                        return self.prim(n, args)
                    case _:
                        return self.unit()'''),
('''    fn op_checked(self, op: Option[BinOp], ty: Ty, checked: bool) -> bool:
        if not checked or not self.cx.nc or ranges.handled(ty).is_none():''',
 '''    fn op_checked(self, op: Option[BinOp], ty: Ty, checked: bool) -> bool:
        if self.rt_body:
            return false
        if not checked or not self.cx.nc or ranges.handled(ty).is_none():'''),
('''    fn arith(ref self, op: BinOp, a: int, b: int, ty: Ty, checked: bool, span: Span) -> int:
        match ty:''',
 '''    fn arith(ref self, op: BinOp, a: int, b: int, ty: Ty, checked0: bool, span: Span) -> int:
        let checked = checked0 and not self.rt_body
        match ty:'''),
('''                    case _:
                        let fname = "brine_f_fmodf" if f == FloatTy.F32 else "brine_f_fmod"
                        return self.cx.fb.rt(fk, fname, [a, b])
            case _:
                return self.cx.fb.konst(K.I64, 0)''',
 '''                    case _:
                        let fname = "brine_f_fmodf" if f == FloatTy.F32 else "brine_f_fmod"
                        return self.cx.fb.rt(fk, fname, [a, b])
            case Ty.Ptr:
                # the runtime module's `p + n` and `p - n`
                var n = b
                if self.cx.fb.f.vk[b] != K.I64:
                    n = self.cx.fb.conv(K.I64, b)
                if op == BinOp.Sub:
                    n = self.cx.fb.un(Op.Neg, K.I64, n)
                return self.cx.fb.elem(a, n, 1)
            case _:
                return self.cx.fb.konst(K.I64, 0)'''),
])

edit('compiler/ra.br', [
('''        or (n == "brine_bytes_rev0" and x.d >= 0)
''', '''        or (n == "brine_bytes_rev0" and x.d >= 0)
        or (n == "brine_bswap_u64" and x.d >= 0)
'''),
])

edit('compiler/x64.br', [
('''            if x.s == "brine_bytes_copy":
                self.bytes_copy(x)
                return''', '''            if x.s == "brine_bytes_copy":
                self.bytes_copy(x)
                return
            if x.s == "brine_bswap_u64":
                self.ld(RAX, x.args[0])
                self.bswap(RAX)
                self.st(RAX, x.d)
                return'''),
])

edit('runtime/brine_rt.c', [
('''int64_t brine_x_popcnt_u64(uint64_t x) { return brine_popcnt_u64(x); }''',
 '''int64_t brine_x_popcnt_u64(uint64_t x) { return brine_popcnt_u64(x); }
/* runtime/rt.br's `bswap` (x64.br has it inline) */
uint64_t brine_x_bswap_u64(uint64_t x) { return __builtin_bswap64(x); }'''),
])
print("ok")
