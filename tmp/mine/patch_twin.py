import io
p = 'compiler/lower.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a[:70])
    s = s.replace(a, b)

rep('''    # in the fallback copy of a versioned loop: don't version again
    nv: bool
''', '''    # in the fallback copy of a versioned loop: don't version again
    nv: bool
    # lowering a loop twice (idiom.twin_body): 1 in the first copy, 2 in the
    # second; the labels in the second the idioms of the first fail over to
    # (by span), and the stack slots of the locals the copies share
    twin: int
    twin_out: {str: int}
    twin_slots: {int: int}
''')
rep('''        nc_calls={},
        nv=false
    )''', '''        nc_calls={},
        nv=false,
        twin=0,
        twin_out={},
        twin_slots={}
    )''')
# new_local: share slots between twin copies
rep('''    fn new_local(ref self, id: int, t: Ty) -> int:
        let lay = self.lay(t)
        let s = self.cx.fb.slot(lay.size, lay.align)''', '''    fn new_local(ref self, id: int, t: Ty) -> int:
        if self.cx.twin == 2:
            match self.cx.twin_slots.get(id):
                case Some(s0):
                    self.cx.lslot[id] = s0
                    return self.cx.fb.slot_addr(s0)
                case None:
                    pass
        let lay = self.lay(t)
        let s = self.cx.fb.slot(lay.size, lay.align)
        if self.cx.twin == 1:
            self.cx.twin_slots[id] = s''')
# block: rotate idiom
rep('''    fn block(ref self, b: Block):
        self.push_scope()
        for s in b.stmts:
            self.stmt(s)
        self.pop_scope()
''', '''    fn block(ref self, b: Block):
        self.push_scope()
        var k = 0
        while k < len(b.stmts):
            self.stmt(b.stmts[k])
            if self.rot_after(b.stmts, k):
                k += 3
            else:
                k += 1
        self.pop_scope()
''')
# While
rep('''            case StmtKind.While(cond, _, body):
                let iend = self.idiom_head(idiom.while_idiom(cond, body, self.flocals), None)
                let head = self.cx.fb.label()''', '''            case StmtKind.While(cond, _, body):
                if self.twin_while(s, cond, body):
                    return
                let iend = self.idiom_head(ranges.key(s.span), idiom.while_idiom(cond, body, self.flocals), None)
                if iend == -2:
                    return
                let head = self.cx.fb.label()''')
rep('''                    iend = self.idiom_head(idiom.for_idiom(iter, s.local, body, self.flocals), Some(iter))
                if is_par:''', '''                    iend = self.idiom_head(ranges.key(s.span), idiom.for_idiom(iter, s.local, body, self.flocals), Some(iter))
                if iend == -2:
                    pass
                elif is_par:''')
# idiom_head
rep('''    # Returns the label after the loop, or -1 having emitted nothing.
    fn idiom_head(ref self, id: Option[idiom.Idiom], iter: Option[Expr]) -> int:
        if not self.opts.fast or self.cx.lifted or len(self.cx.jx.act) > 0:
            return -1
        match id:
            case Some(x):
                var ok = -1
                match x:''', '''    # Returns the label after the loop, -1 having emitted nothing, or -2 in
    # the first copy of a twin loop: there the loop isn't lowered, a failure
    # goes to the second copy.
    fn idiom_head(ref self, key: str, id: Option[idiom.Idiom], iter: Option[Expr]) -> int:
        if not self.opts.fast or self.cx.lifted or len(self.cx.jx.act) > 0:
            return -1
        if self.cx.twin == 2:
            self.twin_land(key)
            return -1
        match id:
            case Some(x):
                var ok = -1
                match x:''')
rep('''                    case idiom.Idiom.Shl(a):
                        if a in self.cx.packed:
                            return -1''', '''                    case idiom.Idiom.Shl(a):
                        if a in self.cx.packed or not self.plain_elems(a):
                            return -1''')
rep('''                    case idiom.Idiom.Copy(b, a):
                        if a in self.cx.packed or b in self.cx.packed:
                            return -1''', '''                    case idiom.Idiom.Copy(b, a):
                        if a in self.cx.packed or b in self.cx.packed or not self.plain_elems(a):
                            return -1''')
rep('''                            ok = self.cx.fb.rt(K.Bool, "brine_arr_copy", [pb, av, lo, hi])
                let slow = self.cx.fb.label()
                let end = self.cx.fb.label()
                self.cx.fb.brnot(ok, slow)
                self.cx.fb.jmp(end)
                self.cx.fb.place(slow)
                return end
            case None:
                return -1
''', '''                            ok = self.cx.fb.rt(K.Bool, "brine_arr_copy", [pb, av, lo, hi])
                return self.idiom_fail(key, ok)
            case None:
                return -1

    # After an idiom's call: where to go when it returns false (see idiom_head)
    fn idiom_fail(ref self, key: str, ok: int) -> int:
        if self.cx.twin == 1:
            let l = self.cx.fb.label()
            self.cx.fb.brnot(ok, l)
            self.cx.twin_out[key] = l
            return -2
        let slow = self.cx.fb.label()
        let end = self.cx.fb.label()
        self.cx.fb.brnot(ok, slow)
        self.cx.fb.jmp(end)
        self.cx.fb.place(slow)
        return end

    # In the second copy of a twin loop: where the first's idiom `key` fails over to
    fn twin_land(ref self, key: str):
        match self.cx.twin_out.get(key):
            case Some(l):
                self.cx.fb.place(l)
            case None:
                pass

    fn plain_elems(self, a: int) -> bool:
        match self.flocals[a].ty:
            case Ty.Array(t):
                return not self.managed(t)
            case _:
                return false

    # `let x = a[lo]` was stmts[k]: when it and the next two statements rotate
    # a part of `a` (idiom.rot_idiom), the rotation in one call, else the
    # statements as written. Returns whether it lowered stmts[k + 1..k + 3].
    fn rot_after(ref self, stmts: [Stmt], k: int) -> bool:
        if not self.opts.fast or self.cx.lifted or len(self.cx.jx.act) > 0 or self.cx.fb.ends():
            return false
        let a = idiom.rot_idiom(stmts, k, self.flocals)
        if a < 0 or a in self.cx.packed or not self.plain_elems(a):
            return false
        let key = ranges.key(stmts[k + 1].span) + "r"
        if self.cx.twin == 2:
            self.twin_land(key)
            return false
        var lo = -1
        var hi = -1
        match stmts[k + 1].kind:
            case StmtKind.For(_, _, _, it, _, _, _):
                let (l, h) = self.idiom_bounds(it)
                lo = l
                hi = h
            case _:
                return false
        var ok = -1
        if a in self.cx.narrow:
            let (d, n) = self.bytes_of(a)
            ok = self.cx.fb.rt(K.Bool, "brine_bytes_rotl", [d, n, lo, hi])
        else:
            let pa = self.local_ptr(a)
            ok = self.cx.fb.rt(K.Bool, "brine_arr_rotl", [pa, lo, hi])
        let end = self.idiom_fail(key, ok)
        if end >= 0:
            self.stmt(stmts[k + 1])
            self.stmt(stmts[k + 2])
            self.cx.fb.place(end)
        return true

    # A loop idiom.twin_body allows, in two copies. Returns false having
    # emitted nothing when it doesn't qualify.
    fn twin_while(ref self, s: Stmt, cond: Expr, body: Block) -> bool:
        if not self.opts.fast or self.opts.debug or self.cx.lifted or len(self.cx.jx.act) > 0 or self.cx.twin != 0:
            return false
        if not idiom.twin_body(body, self.flocals):
            return false
        # the arrays both copies use, cached before either
        let saved = self.loop_arrays([cond], body)
        self.cx.twin = 1
        self.cx.twin_out = {}
        self.cx.twin_slots = {}
        self.stmt(s)
        let end = self.cx.fb.label()
        if not self.cx.fb.ends():
            self.cx.fb.jmp(end)
        self.cx.twin = 2
        if len(self.cx.twin_out) > 0:
            self.stmt(s)
        self.cx.twin = 0
        self.cx.twin_out = {}
        self.cx.twin_slots = {}
        self.cx.fb.place(end)
        self.cx.arrc = saved
        return true
''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
print('ok')
