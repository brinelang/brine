import io
s = ''
def rep(old, new):
    global s
    assert s.count(old) == 1, (s.count(old), old[:80])
    s = s.replace(old, new)
p = 'compiler/lower.br'
s = io.open(p, encoding='utf-8', newline='').read()
rep('''import jam
''', '''import jam
import pack
''')
rep('''    # the lanes of the interleaved loop being lowered
    jx: JamCx
''', '''    # the lanes of the interleaved loop being lowered
    jx: JamCx
    # the local `[bool]` arrays kept as bits (pack.br)
    packed: {int: bool}
    # the `[b] * n` being lowered makes one
    bits_init: bool
''')
rep('''        lifted=false,
        jx=no_jam()
    )''', '''        lifted=false,
        jx=no_jam(),
        packed={},
        bits_init=false
    )''')
rep('''        self.cx = new_cx(new_func(name, ks, has, rk))
        if self.opts.debug:
            self.dbg_func(f, is_test)''', '''        self.cx = new_cx(new_func(name, ks, has, rk))
        if self.opts.debug:
            self.dbg_func(f, is_test)
        elif self.opts.fast:
            self.cx.packed = pack.find(f.body, f.locals)''')
rep('''            case StmtKind.Let(_, pat, _, init, _):
                self.push_frame()
                let v = self.owned(init)''', '''            case StmtKind.Let(_, pat, _, init, _):
                self.push_frame()
                self.cx.bits_init = s.locals[0] in self.cx.packed
                let v = self.owned(init)''')
rep('''            case ExprKind.Repeat(elem, count):
                let el = e.ty.elem()
                let v = self.expr(elem)
                let n0 = self.expr(count)
                let n = self.cx.fb.conv(K.I64, n0)
                let loc = self.loc(e.span)''', '''            case ExprKind.Repeat(elem, count):
                let bits = self.cx.bits_init
                self.cx.bits_init = false
                let el = e.ty.elem()
                let v = self.expr(elem)
                let n0 = self.expr(count)
                let n = self.cx.fb.conv(K.I64, n0)
                let loc = self.loc(e.span)
                if bits:
                    let fill = self.cx.fb.conv(K.I64, v)
                    let b = self.cx.fb.call(K.Ptr, "brine_bits_new", [n, fill, loc])
                    self.register(b, e.ty)
                    return b''')
# reads
rep('''                match self.cached_arr(base):
                    case Some(c):
                        let i = self.expr(idx)
                        let p = self.cached_elem_ptr(c, i, e.ty, e.checked, e.span)
                        return self.ld(p, 0, e.ty)
                    case None:
                        pass''', '''                if self.is_bits(base):
                    let (p, sh) = self.bit_at(base, idx, e.checked, e.span)
                    let w = self.cx.fb.load(K.U64, p, 0)
                    let x = self.cx.fb.bin(Op.Shr, K.U64, w, sh)
                    let one = self.cx.fb.konst(K.U64, 1)
                    let bit = self.cx.fb.bin(Op.And, K.U64, x, one)
                    let z = self.cx.fb.konst(K.U64, 0)
                    return self.cx.fb.cmp(Op.Ne, bit, z)
                match self.cached_arr(base):
                    case Some(c):
                        let i = self.expr(idx)
                        let p = self.cached_elem_ptr(c, i, e.ty, e.checked, e.span)
                        return self.ld(p, 0, e.ty)
                    case None:
                        pass''')
# writes
rep('''    fn assign(ref self, target: Expr, op: Option[BinOp], value: Expr, checked: bool, span: Span):
        let ty = target.ty
        match target.kind:
            case ExprKind.Index(b0, i0):''', '''    fn assign(ref self, target: Expr, op: Option[BinOp], value: Expr, checked: bool, span: Span):
        let ty = target.ty
        match target.kind:
            case ExprKind.Index(b0, i0):
                if self.is_bits(b0):
                    # pack.br only keeps arrays whose elements are set with `=`
                    let v = self.expr(value)
                    let (p, sh) = self.bit_at(b0, i0, target.checked, target.span)
                    let w = self.cx.fb.load(K.U64, p, 0)
                    let one = self.cx.fb.konst(K.U64, 1)
                    let m = self.cx.fb.bin(Op.Shl, K.U64, one, sh)
                    let nm = self.cx.fb.un(Op.Not, K.U64, m)
                    let keep = self.cx.fb.bin(Op.And, K.U64, w, nm)
                    let vb = self.cx.fb.conv(K.U64, v)
                    let set = self.cx.fb.bin(Op.Shl, K.U64, vb, sh)
                    let w2 = self.cx.fb.bin(Op.Or, K.U64, keep, set)
                    self.cx.fb.store(p, 0, w2)
                    return''')
rep('''    # The address of element `i` of a cached array.''', '''    fn is_bits(self, e: Expr) -> bool:
        match local_of(e):
            case Some(l):
                return l in self.cx.packed
            case None:
                return false

    # Element `idx` of bit array `base`: the address of its 64-bit word and
    # its place in the word.
    fn bit_at(ref self, base: Expr, idx: Expr, checked: bool, span: Span) -> (int, int):
        var data = -1
        var n = -1
        match self.cached_arr(base):
            case Some(c):
                data = c.data
                n = c.len
            case None:
                let a = self.expr(base)
                n = self.cx.fb.load(K.I64, a, 8)
                data = self.cx.fb.load(K.Ptr, a, 48)
        let i0 = self.expr(idx)
        var ix = self.cx.fb.conv(K.I64, i0)
        if checked:
            let loc = self.loc(span)
            ix = self.cx.fb.chk(Op.IdxChk, K.I64, ix, n, loc)
        let six = self.cx.fb.konst(K.I64, 6)
        let wi = self.cx.fb.bin(Op.Shr, K.I64, ix, six)
        let p = self.cx.fb.elem(data, wi, 8)
        let m63 = self.cx.fb.konst(K.I64, 63)
        let sh = self.cx.fb.bin(Op.And, K.I64, ix, m63)
        return (p, sh)

    # The address of element `i` of a cached array.''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
