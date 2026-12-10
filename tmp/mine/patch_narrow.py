import io
p = 'compiler/lower.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a[:70])
    s = s.replace(a, b)

rep('''import idiom
''', '''import idiom
import narrow
''')
rep('''    # the `[b] * n` being lowered makes one
    bits_init: bool
''', '''    # the `[b] * n` being lowered makes one
    bits_init: bool
    # the local integer arrays kept as bytes (narrow.br), and whether the
    # array being made is one
    narrow: {int: bool}
    narrow_init: bool
''')
rep('''        bits_init=false,
        nc=false,''', '''        bits_init=false,
        narrow={},
        narrow_init=false,
        nc=false,''')
# gen_body: guard + two copies
rep('''            if self.tracks_caller(f.id):
                self.cx.loc = len(ks) - 1
        self.block(f.body)
        if not self.cx.fb.ends():
            if has:
                self.cx.fb.unreachable()
            else:
                self.cx.fb.ret(-1)
        self.funcs.push(self.cx.fb.f)''', '''            if self.tracks_caller(f.id):
                self.cx.loc = len(ks) - 1
        var nw = narrow.Narrow(arrs={}, guards=[])
        if self.opts.fast and not self.opts.debug:
            nw = narrow.find(f.body, f.locals)
        if len(nw.arrs) > 0 and len(nw.guards) > 0:
            # bytes only while the parameters allow it, else plain arrays
            let slow = self.cx.fb.label()
            for p in nw.guards:
                let x = self.read_local(p)
                let top = self.cx.fb.konst(K.I64, 256)
                let ok = self.cx.fb.cmp(Op.Le, x, top)
                self.cx.fb.brnot(ok, slow)
            self.cx.narrow = nw.arrs
            self.block(f.body)
            self.end_body(has)
            self.cx.narrow = {}
            self.cx.fb.place(slow)
        else:
            self.cx.narrow = nw.arrs
        self.block(f.body)
        self.end_body(has)
        self.funcs.push(self.cx.fb.f)

    fn end_body(ref self, has: bool):
        if not self.cx.fb.ends():
            if has:
                self.cx.fb.unreachable()
            else:
                self.cx.fb.ret(-1)''')
rep('''                self.cx.bits_init = len(s.locals) > 0 and s.locals[0] in self.cx.packed''',
    '''                self.cx.bits_init = len(s.locals) > 0 and s.locals[0] in self.cx.packed
                self.cx.narrow_init = len(s.locals) > 0 and s.locals[0] in self.cx.narrow''')
# Repeat
rep('''                let bits = self.cx.bits_init
                self.cx.bits_init = false
                let el = e.ty.elem()
                let v = self.expr(elem)''', '''                let bits = self.cx.bits_init
                self.cx.bits_init = false
                var el = e.ty.elem()
                if self.cx.narrow_init:
                    self.cx.narrow_init = false
                    el = Ty.Int(IntTy.U8)
                var v = self.expr(elem)
                if el != e.ty.elem():
                    v = self.cx.fb.conv(K.U8, v)''')
# seq_list
rep('''    fn seq_list(ref self, c: Comp, e: Expr) -> int:
        let el = c.body.ty
''', '''    fn seq_list(ref self, c: Comp, e: Expr) -> int:
        var el = c.body.ty
        let bytes = self.cx.narrow_init
        self.cx.narrow_init = false
        if bytes:
            el = Ty.Int(IntTy.U8)
''')
rep('''                self.push_frame()
                let v = self.owned(c.body)
                let p = self.cx.fb.elem(data, k, self.lay(el).size)
                self.st(p, 0, el, v)''', '''                self.push_frame()
                var v = self.owned(c.body)
                if bytes:
                    v = self.cx.fb.conv(K.U8, v)
                let p = self.cx.fb.elem(data, k, self.lay(el).size)
                self.st(p, 0, el, v)''')
# Index read
rep('''                match self.cached_arr(base):
                    case Some(c):
                        let i = self.expr(idx)
                        let p = self.cached_elem_ptr(c, i, e.ty, e.checked, e.span)
                        return self.ld(p, 0, e.ty)
                    case None:
                        pass
                let b = self.expr(base)
                let i = self.expr(idx)
                let p = self.arr_elem_ptr(b, i, e.ty, e.checked, e.span)
                return self.ld(p, 0, e.ty)''', '''                let et = self.elem_ty(base, e.ty)
                var p = -1
                match self.cached_arr(base):
                    case Some(c):
                        let i = self.expr(idx)
                        p = self.cached_elem_ptr(c, i, et, e.checked, e.span)
                    case None:
                        let b = self.expr(base)
                        let i = self.expr(idx)
                        p = self.arr_elem_ptr(b, i, et, e.checked, e.span)
                let x = self.ld(p, 0, et)
                if et != e.ty:
                    return self.cx.fb.conv(self.kind(e.ty), x)
                return x''')
# lvalue Index
rep('''                let i = self.expr(idx)
                match self.cached_arr(base):
                    case Some(c):
                        return self.cached_elem_ptr(c, i, e.ty, e.checked, e.span)
                    case None:
                        pass''', '''                let i = self.expr(idx)
                let et = self.elem_ty(base, e.ty)
                match self.cached_arr(base):
                    case Some(c):
                        return self.cached_elem_ptr(c, i, et, e.checked, e.span)
                    case None:
                        pass''')
rep('''                let a = self.cx.fb.load(K.Ptr, b, 0)
                return self.arr_elem_ptr(a, i, e.ty, e.checked, e.span)''', '''                let a = self.cx.fb.load(K.Ptr, b, 0)
                return self.arr_elem_ptr(a, i, et, e.checked, e.span)''')
# assign: narrowed store
rep('''                    self.cx.fb.store(p, 0, w2)
                    return
                match b0.ty:''', '''                    self.cx.fb.store(p, 0, w2)
                    return
                if self.elem_ty(b0, ty) != ty:
                    # narrow.br only keeps arrays set with `=`, to small values
                    let v = self.expr(value)
                    let vb = self.cx.fb.conv(K.U8, v)
                    let lp = self.lvalue(target)
                    self.cx.fb.store(lp, 0, vb)
                    return
                match b0.ty:''')
rep('''    fn is_bits(self, e: Expr) -> bool:''', '''    # The type an array's elements are stored as: bytes for narrow.br's
    # arrays (the program sees `t`).
    fn elem_ty(self, base: Expr, t: Ty) -> Ty:
        if len(self.cx.narrow) == 0:
            return t
        match local_of(base):
            case Some(l):
                if l in self.cx.narrow:
                    return Ty.Int(IntTy.U8)
                return t
            case None:
                return t

    fn is_bits(self, e: Expr) -> bool:''')
# idioms: copy needs the same representation on both sides
rep('''                        if a in self.cx.packed or b in self.cx.packed:
                            return -1''', '''                        if a in self.cx.packed or b in self.cx.packed:
                            return -1
                        if (a in self.cx.narrow) != (b in self.cx.narrow):
                            return -1''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
print('ok')
