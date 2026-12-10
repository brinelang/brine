import io
p = 'compiler/lower.br'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a[:70])
    s = s.replace(a, b)

rep('''import ranges
''', '''import ranges
import idiom
''')
rep('''            case StmtKind.While(cond, _, body):
                let head = self.cx.fb.label()
                let brk = self.cx.fb.label()''', '''            case StmtKind.While(cond, _, body):
                let iend = self.idiom_head(idiom.while_idiom(cond, body, self.flocals), None)
                let head = self.cx.fb.label()
                let brk = self.cx.fb.label()''')
rep('''                if not self.cx.fb.ends():
                    self.cx.fb.jmp(head)
                self.cx.fb.place(brk)
                self.cx.arrc = saved
            case StmtKind.For(_, _, _, iter, _, body, is_par):
                if is_par:
                    self.par_for(iter, s.local, s.caps, s.writes, body, s.span)
                elif self.opts.fast and not self.cx.lifted and self.version_for(s, iter, body):''', '''                if not self.cx.fb.ends():
                    self.cx.fb.jmp(head)
                self.cx.fb.place(brk)
                self.cx.arrc = saved
                if iend >= 0:
                    self.cx.fb.place(iend)
            case StmtKind.For(_, _, _, iter, _, body, is_par):
                var iend = -1
                if not is_par:
                    iend = self.idiom_head(idiom.for_idiom(iter, s.local, body, self.flocals), Some(iter))
                if is_par:
                    self.par_for(iter, s.local, s.caps, s.writes, body, s.span)
                elif self.opts.fast and not self.cx.lifted and self.version_for(s, iter, body):''')
# find the end of the For case: the 'else' branch ends with pop_scope before Return case
rep('''                    self.loop_close(dom, lc)
                    self.cx.arrc = saved
                    self.pop_scope()
            case StmtKind.Return(value):''', '''                    self.loop_close(dom, lc)
                    self.cx.arrc = saved
                    self.pop_scope()
                if iend >= 0:
                    self.cx.fb.place(iend)
            case StmtKind.Return(value):''')
rep('''    # ============================================================ range versioning
''', '''    # ============================================================ idioms
    # A loop idiom.br recognized: one runtime call that does it when all it
    # touches is in bounds, else (the code that follows) the loop as written.
    # Returns the label after the loop, or -1 having emitted nothing.
    fn idiom_head(ref self, id: Option[idiom.Idiom], iter: Option[Expr]) -> int:
        if not self.opts.fast or self.cx.lifted or len(self.cx.jx.act) > 0:
            return -1
        match id:
            case Some(x):
                var ok = -1
                match x:
                    case idiom.Idiom.Rev(a, i, j):
                        if a in self.cx.packed:
                            return -1
                        let pa = self.local_ptr(a)
                        let pi = self.local_ptr(i)
                        let pj = self.local_ptr(j)
                        ok = self.cx.fb.rt(K.Bool, "brine_arr_rev", [pa, pi, pj])
                    case idiom.Idiom.Shl(a):
                        if a in self.cx.packed:
                            return -1
                        let (lo, hi) = self.idiom_bounds(iter.unwrap())
                        let pa = self.local_ptr(a)
                        ok = self.cx.fb.rt(K.Bool, "brine_arr_shl", [pa, lo, hi])
                    case idiom.Idiom.Copy(b, a):
                        if a in self.cx.packed or b in self.cx.packed:
                            return -1
                        let (lo, hi) = self.idiom_bounds(iter.unwrap())
                        let pb = self.local_ptr(b)
                        let av = self.read_local(a)
                        ok = self.cx.fb.rt(K.Bool, "brine_arr_copy", [pb, av, lo, hi])
                let slow = self.cx.fb.label()
                let end = self.cx.fb.label()
                self.cx.fb.brnot(ok, slow)
                self.cx.fb.jmp(end)
                self.cx.fb.place(slow)
                return end
            case None:
                return -1

    fn idiom_bounds(ref self, iter: Expr) -> (int, int):
        match iter.kind:
            case ExprKind.Range(lo, hi, _):
                let l = self.expr(lo)
                let h = self.expr(hi)
                return (l, h)
            case _:
                return (-1, -1)

    # ============================================================ range versioning
''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
print('ok')
