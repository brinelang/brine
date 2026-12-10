import io
p = 'compiler/lower.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a[:70])
    s = s.replace(a, b)

rep('''import pack
''', '''import pack
import ranges
''')
rep('''    # the `[b] * n` being lowered makes one
    bits_init: bool
''', '''    # the `[b] * n` being lowered makes one
    bits_init: bool
    # in a range-versioned copy (ranges.br): integer arithmetic needs no
    # overflow checks, and these calls (by span) go to clones without them
    nc: bool
    nc_calls: {str: int}
    # in the fallback copy of a versioned loop: don't version again
    nv: bool
''')
rep('''        packed={},
        bits_init=false
    )''', '''        packed={},
        bits_init=false,
        nc=false,
        nc_calls={},
        nv=false
    )''')
rep('''        dtys={},
        gsites=[]
    )
    return g.run()''', '''        dtys={},
        gsites=[],
        fdecls={},
        clones=[],
        cloned={},
        nc_body=false
    )
    return g.run()''')
rep('''    # `par` constructs that may run on a GPU (see `gpu_emit`)
    gsites: [GpuSite]
''', '''    # `par` constructs that may run on a GPU (see `gpu_emit`)
    gsites: [GpuSite]
    # brine functions by id, and those that need a clone without overflow
    # checks (ranges.br)
    fdecls: {int: FnDecl}
    clones: [int]
    cloned: {int: bool}
    # the body being lowered is such a clone
    nc_body: bool
''')
rep('''        let prog = self.prog
        for m in prog.modules:
            for f in m.fns:
                if not f.is_extern:
                    self.gen_body(f, self.info.fns[f.id].c_name, false)
        if self.opts.tests:
            self.gen_tests()
        else:
            self.gen_main()
''', '''        let prog = self.prog
        if self.opts.fast:
            for m in prog.modules:
                for f in m.fns:
                    if not f.is_extern:
                        self.fdecls[f.id] = f
        for m in prog.modules:
            for f in m.fns:
                if not f.is_extern:
                    self.gen_body(f, self.info.fns[f.id].c_name, false)
        if self.opts.tests:
            self.gen_tests()
        else:
            self.gen_main()
        var ci = 0
        while ci < len(self.clones):
            let f = self.fdecls[self.clones[ci]]
            self.nc_body = true
            self.gen_body(f, self.info.fns[f.id].c_name + "__nc", false)
            self.nc_body = false
            ci += 1
''')
rep('''        self.cx = new_cx(new_func(name, ks, has, rk))
        if self.opts.debug:''', '''        self.cx = new_cx(new_func(name, ks, has, rk))
        self.cx.nc = self.nc_body
        if self.opts.debug:''')
# stmt-level assign
rep('''                self.assign(target, op, value, not s.proven, s.span)''',
    '''                self.assign(target, op, value, self.op_checked(op, target.ty, not s.proven), s.span)''')
rep('''                        let c = self.arith(
                            op.unwrap_or(BinOp.Add),
                            cur,
                            v,
                            ty,
                            not s.proven,
                            s.span
                        )''', '''                        let o = op.unwrap_or(BinOp.Add)
                        let c = self.arith(
                            o,
                            cur,
                            v,
                            ty,
                            self.op_checked(Some(o), ty, not s.proven),
                            s.span
                        )''')
# For stmt
rep('''                elif self.opts.fast and not self.cx.lifted and self.jam_for(iter, s.local, body):
                    pass''', '''                elif self.opts.fast and not self.cx.lifted and self.version_for(s, iter, body):
                    pass
                elif self.opts.fast and not self.cx.lifted and self.jam_for(iter, s.local, body):
                    pass''')
rep('''    # ============================================================ interleaving
''', '''    # ============================================================ range versioning
    # A loop ranges.br found free of overflow while its inputs are within a
    # bound: test them once, then run a copy without overflow checks, or the
    # loop as written. Returns false, having emitted nothing, when it doesn't
    # qualify.
    fn version_for(ref self, s: Stmt, iter: Expr, body: Block) -> bool:
        if self.cx.nc or self.cx.nv or len(self.cx.jx.act) > 0:
            return false
        match ranges.plan(iter, s.local, body, self.flocals, self.info, self.fdecls):
            case Some(v):
                let slow = self.cx.fb.label()
                let end = self.cx.fb.label()
                let t = int(v.bound)
                for p in v.params:
                    match self.flocals[p].ty:
                        case Ty.Int(k):
                            let kk = int_kind(k)
                            let x = self.read_local(p)
                            if v.bound < k.max():
                                let hi = self.cx.fb.konst(kk, t)
                                let ok = self.cx.fb.cmp(Op.Le, x, hi)
                                self.cx.fb.brnot(ok, slow)
                            if k.signed() and -v.bound > k.min():
                                let lo = self.cx.fb.konst(kk, -t)
                                let ok = self.cx.fb.cmp(Op.Ge, x, lo)
                                self.cx.fb.brnot(ok, slow)
                        case _:
                            pass
                for ck in v.calls:
                    let id = v.calls[ck]
                    if not (id in self.cloned):
                        self.cloned[id] = true
                        self.clones.push(id)
                self.cx.nc = true
                self.cx.nc_calls = v.calls
                self.stmt(s)
                self.cx.nc = false
                self.cx.nc_calls = {}
                if not self.cx.fb.ends():
                    self.cx.fb.jmp(end)
                self.cx.fb.place(slow)
                self.cx.nv = true
                self.stmt(s)
                self.cx.nv = false
                self.cx.fb.place(end)
                return true
            case None:
                return false

    # Is `op` on a `ty` checked, `checked` being what the source asks for? A
    # range-versioned copy drops the checks ranges.br showed can't fail.
    fn op_checked(self, op: Option[BinOp], ty: Ty, checked: bool) -> bool:
        if not checked or not self.cx.nc or ranges.handled(ty).is_none():
            return checked
        match op:
            case Some(o):
                match o:
                    case BinOp.Add | BinOp.Sub | BinOp.Mul | BinOp.Div | BinOp.Mod:
                        return false
                    case _:
                        return true
            case None:
                return checked

    # ============================================================ interleaving
''')
# Neg
rep('''                            case Ty.Int(k):
                                if k.signed():
                                    let loc = self.loc(e.span)
                                    return self.cx.fb.rt(
                                        int_kind(k),
                                        f"brine_neg_{k.suffix()}",''', '''                            case Ty.Int(k):
                                if k.signed() and not (self.cx.nc and ranges.handled(e.ty).is_some()):
                                    let loc = self.loc(e.span)
                                    return self.cx.fb.rt(
                                        int_kind(k),
                                        f"brine_neg_{k.suffix()}",''')
# Binary
rep('''                let a = self.expr(l)
                let sh = -1 if e.checked else pow2_shift(op, r, e.ty)''', '''                let a = self.expr(l)
                let chk = self.op_checked(Some(op), e.ty, e.checked)
                let sh = -1 if chk else pow2_shift(op, r, e.ty)''')
rep('''                let b = self.expr(r)
                return self.arith(op, a, b, e.ty, e.checked, e.span)''', '''                let b = self.expr(r)
                return self.arith(op, a, b, e.ty, chk, e.span)''')
# call_fn
rep('''    fn call_fn(ref self, id: int, recv: Option[Expr], args: [Arg], span: Span) -> int:
        let sig = self.info.fns[id]
''', '''    fn call_fn(ref self, id: int, recv: Option[Expr], args: [Arg], span: Span) -> int:
        var sig = self.info.fns[id]
        if len(self.cx.nc_calls) > 0 and ranges.key(span) in self.cx.nc_calls:
            sig.c_name = sig.c_name + "__nc"
''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
print("ok")
