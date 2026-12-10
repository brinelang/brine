import sys

def edit(p, pairs):
    s = open(p, encoding='utf-8').read()
    for a, b, n in pairs:
        assert s.count(a) == n, (p, a[:80], s.count(a))
        s = s.replace(a, b)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)

edit('compiler/verify.br', [
(r"""    # every remaining runtime check is an error (E0607)
    must_prove: bool
    diags: [Diag]
""", r"""    # every remaining runtime check is an error (E0607)
    must_prove: bool
    diags: [Diag]
    # in a method of a struct with an `invariant`: the `self` local, the
    # struct, and whether `self` is `ref`. `self` may break the invariant
    # in between: it is proven where `self` is used whole and on return.
    own_self: int
    own_sid: int
    own_ref: bool
    # `fresh_val` makes a value that may break its invariant (`self`, havocked)
    skip_inv: bool
""", 1),
(r"""        must_prove=false,
        diags=[]
    )""", r"""        must_prove=false,
        diags=[],
        own_self=-1,
        own_sid=-1,
        own_ref=false,
        skip_inv=false
    )""", 1),
(r"""    fn run(ref self, f: FnDecl):
        var env: {int: V} = {}
""", r"""    fn run(ref self, f: FnDecl):
        if f.method_of.is_some() and len(f.params) > 0 and f.params[0].name == "self":
            let id = f.param_locals[0]
            match self.local_ty(id):
                case Ty.Struct(sid):
                    if len(self.info.structs[sid].invariants) > 0:
                        self.own_self = id
                        self.own_sid = sid
                        self.own_ref = self.locals[id].kind == LocalKind.RefParam
                case _:
                    pass
        var env: {int: V} = {}
""", 1),
(r"""        self.block(f.body)
        if self.live:
            let end = Span(file=f.span.file, lo=f.span.hi, hi=f.span.hi)
            self.check_ensures(None, end)
""", r"""        self.block(f.body)
        if self.live:
            let end = Span(file=f.span.file, lo=f.span.hi, hi=f.span.hi)
            self.check_own_inv(end)
            self.check_ensures(None, end)
""", 1),
(r"""                if self.live:
                    self.check_ensures(v, s.span)
                self.live = false""", r"""                if self.live:
                    self.check_own_inv(s.span)
                    self.check_ensures(v, s.span)
                self.live = false""", 1),
(r"""                if self.live:
                    let saved = self.cur()
                    self.check_ensures(None, e.span)
                    self.put(saved)""", r"""                if self.live:
                    let saved = self.cur()
                    self.check_own_inv(e.span)
                    self.check_ensures(None, e.span)
                    self.put(saved)""", 1),
(r"""            case Ty.Struct(sid):
                let fields = self.info.structs[sid].fields
                var vs: [V] = []
                for n, t in fields:
                    vs.push(self.fresh_val(t, name + "." + n))
                return V.Agg(vs)
            case _:
                return V.Opaque
""", r"""            case Ty.Struct(sid):
                let skip = self.skip_inv
                self.skip_inv = false
                let fields = self.info.structs[sid].fields
                var vs: [V] = []
                for n, t in fields:
                    vs.push(self.fresh_val(t, name + "." + n))
                let v = V.Agg(vs)
                # every value of the type keeps its invariant
                if not skip:
                    self.assume_inv(sid, v)
                return v
            case _:
                return V.Opaque
""", 1),
(r"""            case ExprKind.Ident(_):
                match e.res:
                    case Res.Local(id):
                        return self.lookup(id, e.ty)
                    case Res.Const(id):
                        return self.const_val(id)
                    case _:
                        return V.Opaque
            case ExprKind.Try(x):""", r"""            case ExprKind.Ident(_):
                match e.res:
                    case Res.Local(id):
                        let v = self.lookup(id, e.ty)
                        # `self` leaves the method here (copied, passed, returned)
                        if id == self.own_self and not self.spec:
                            self.check_inv(
                                self.own_sid,
                                v,
                                e.span,
                                "`self` is used here, where it might break the invariant",
                                "restore the invariant before using `self` whole"
                            )
                        return v
                    case Res.Const(id):
                        return self.const_val(id)
                    case _:
                        return V.Opaque
            case ExprKind.Try(x):""", 1),
(r"""                match self.eval(b):
                    case V.Agg(vs):
                        if e.idx < len(vs):
                            return vs[e.idx]
                    case _:
                        pass
                return self.fresh_val(e.ty, "?")""", r"""                # a field of `self` is not a use of `self` whole
                var bv = V.Opaque
                if self.own_self >= 0 and local_of(b) == Some(self.own_self):
                    bv = self.lookup(self.own_self, b.ty)
                else:
                    bv = self.eval(b)
                match bv:
                    case V.Agg(vs):
                        if e.idx < len(vs):
                            return vs[e.idx]
                    case _:
                        pass
                return self.fresh_val(e.ty, "?")""", 1),
(r"""                    case CallRes.Ctor(sid):
                        let fields = self.info.structs[sid].fields
                        var vals: [V] = [V.Opaque] * len(fields)
                        for i, a in enumerate(args):
                            let v = self.eval(a.expr)
                            var idx = i
                            match a.name:
                                case Some((n, _)):
                                    for j, fd in enumerate(fields):
                                        if fd.0 == n:
                                            idx = j
                                            break
                                case None:
                                    pass
                            if idx < len(vals):
                                vals[idx] = v
                        return V.Agg(vals)""", r"""                    case CallRes.Ctor(sid):
                        return self.ctor(sid, args, e)""", 1),
(r"""            case ExprKind.MethodCall(recv, _, _, args):
                match e.cres:
                    case CallRes.Fn(id):
                        return self.call_user(id, None, args, e)""", r"""            case ExprKind.MethodCall(recv, _, _, args):
                match e.cres:
                    case CallRes.Ctor(sid):
                        return self.ctor(sid, args, e)
                    case CallRes.Fn(id):
                        return self.call_user(id, None, args, e)""", 1),
(r"""            match self.st.env.get(id):
                case Some(cur):
                    var nv = cur
                    for p in mods[id]:
                        nv = self.havoc_at(nv, p, self.local_ty(id), self.local_name(id))
                    self.bind(id, nv)
                case None:
                    pass""", r"""            match self.st.env.get(id):
                case Some(cur):
                    var nv = cur
                    for p in mods[id]:
                        self.skip_inv = id == self.own_self and len(p) == 0
                        nv = self.havoc_at(nv, p, self.local_ty(id), self.local_name(id))
                    self.skip_inv = false
                    # only a method's `self` breaks its invariant in between
                    if id != self.own_self:
                        match self.local_ty(id):
                            case Ty.Struct(sid):
                                self.assume_inv(sid, nv)
                            case _:
                                pass
                    self.bind(id, nv)
                case None:
                    pass""", 1),
(r"""                        self.bind(root, nr)
                        match self.at_path(nr, pre, rty):
                            case Some(nv):
                                vals[i] = nv
                            case None:
                                vals[i] = self.fresh_val(p.ty, name)""", r"""                        self.bind(root, nr)
                        match self.at_path(nr, pre, rty):
                            case Some(nv):
                                vals[i] = nv
                            case None:
                                vals[i] = self.fresh_val(p.ty, name)
                        # the callee keeps the invariant of what it changes
                        match p.ty:
                            case Ty.Struct(sid):
                                self.assume_inv(sid, vals[i])
                            case _:
                                pass""", 1),
(r"""    fn check_ensures(ref self, ret: Option[V], span: Span):""", r"""    # ------------------------------------------------------------ struct invariants
    fn inv_facts(ref self, sid: int, v: V) -> [F]:
        let si = self.info.structs[sid]
        var out: [F] = []
        for inv in si.invariants:
            out.push(self.spec_cond_in({si.inv_self: v}, inv))
        return out

    fn assume_inv(ref self, sid: int, v: V):
        if not self.live or len(self.info.structs[sid].invariants) == 0:
            return
        for f in self.inv_facts(sid, v):
            self.assume(f)

    # E0609 unless `v` keeps the invariant of struct `sid`
    fn check_inv(ref self, sid: int, v: V, span: Span, what: str, help: str):
        let si = self.info.structs[sid]
        if not self.live or len(si.invariants) == 0:
            return
        let fs = self.inv_facts(sid, v)
        for i, f in enumerate(fs):
            if not self.holds(f):
                let d = (
                    diag.error("E0609", f"cannot prove the invariant of `{self.info.struct_names[sid]}`")
                    .label(span, what)
                    .label(si.invariants[i].span, "invariant declared here")
                    .with_help(help)
                )
                self.fail(d, f)
            self.assume(f)

    # A `ref self` method returns: `self` must keep its invariant again.
    fn check_own_inv(ref self, span: Span):
        if self.own_self < 0 or not self.own_ref or not self.live:
            return
        let v = self.lookup(self.own_self, self.local_ty(self.own_self))
        self.check_inv(
            self.own_sid,
            v,
            span,
            "`self` might break the invariant when the method returns here",
            "make every path through the method restore the invariant, or `assert` the fact it needs"
        )

    # `S(...)`: a new value, which must keep the invariant of `S`
    fn ctor(ref self, sid: int, args: [Arg], e: Expr) -> V:
        let fields = self.info.structs[sid].fields
        var vals: [V] = [V.Opaque] * len(fields)
        for i, a in enumerate(args):
            let v = self.eval(a.expr)
            var idx = i
            match a.name:
                case Some((n, _)):
                    for j, fd in enumerate(fields):
                        if fd.0 == n:
                            idx = j
                            break
                case None:
                    pass
            if idx < len(vals):
                vals[idx] = v
        let out = V.Agg(vals)
        if not self.spec:
            self.check_inv(
                sid,
                out,
                e.span,
                f"this `{self.info.struct_names[sid]}` might break its invariant",
                "check the values before building it, e.g. with an `if` that returns an error otherwise"
            )
        return out

    fn check_ensures(ref self, ret: Option[V], span: Span):""", 1),
])
