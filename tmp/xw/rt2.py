def edit(p, pairs):
    s = open(p, newline='').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:90], s.count(old))
        s = s.replace(old, new, 1)
    open(p, 'w', newline='').write(s)

edit('compiler/check.br', [
('''from info import TryKind, try_kind, new_info, mangle_module, PRELUDE''',
 '''from info import TryKind, try_kind, new_info, mangle_module, PRELUDE, RT'''),
('''fn builtin_by_name(n: str) -> Option[Builtin]:''',
 '''# The memory operations of the runtime module (runtime/rt.br), as
# (parameters, result): `load_<t>(p, off)` reads the <t> at address p + off,
# `store_<t>(p, off, v)` writes one, and `bswap(x)` reverses x's bytes.
# (`call_bool(f, ...)`, which calls the function at f, is checked apart.)
fn prim_sig(n: str) -> Option[([Ty], Ty)]:
    let u64 = Ty.Int(IntTy.U64)
    let ts = [("i64", int_ty()), ("u64", u64), ("u8", Ty.Int(IntTy.U8)), ("ptr", Ty.Ptr)]
    for k, t in ts:
        if n == "load_" + k:
            return Some(([Ty.Ptr, int_ty()], t))
        if n == "store_" + k:
            return Some(([Ty.Ptr, int_ty(), t], Ty.Unit))
    if n == "bswap":
        return Some(([u64], u64))
    return None

fn builtin_by_name(n: str) -> Option[Builtin]:'''),
('''    fn has_item(self, name: str) -> bool:''',
 '''    # Checking the runtime module, which alone has `ptr` and its operations?
    fn in_rt(self) -> bool:
        return self.info.module_names[self.cur_mod] == RT

    fn has_item(self, name: str) -> bool:'''),
('''                elif len(path) == 1 and prim_type(name).is_some():
                    found = prim_type(name)
                else:''',
 '''                elif len(path) == 1 and prim_type(name).is_some():
                    found = prim_type(name)
                elif name == "ptr" and self.in_rt():
                    found = Some(Ty.Ptr)
                else:'''),
('''                if op == BinOp.Mul and lt == Ty.Str and rt.is_int():
                    return Ty.Str
                if lt.is_numeric() and lt == rt:''',
 '''                if op == BinOp.Mul and lt == Ty.Str and rt.is_int():
                    return Ty.Str
                # the runtime's address arithmetic: `p + 8`, `p - n`
                if (op == BinOp.Add or op == BinOp.Sub) and lt == Ty.Ptr and rt.is_int():
                    return Ty.Ptr
                if lt.is_numeric() and lt == rt:'''),
('''                        match ps.ty:
                            case Ty.Int(_) | Ty.Float(_) | Ty.Bool | Ty.Str:
                                ok = true
                            case _:
                                pass''',
 '''                        match ps.ty:
                            case Ty.Int(_) | Ty.Float(_) | Ty.Bool | Ty.Str:
                                ok = true
                            case Ty.Ptr:
                                ok = true
                            case _:
                                pass'''),
('''                    match ret:
                        case Ty.Int(_) | Ty.Float(_) | Ty.Bool | Ty.Unit:
                            rok = true
                        case _:
                            pass''',
 '''                    match ret:
                        case Ty.Int(_) | Ty.Float(_) | Ty.Bool | Ty.Unit | Ty.Ptr:
                            rok = true
                        case _:
                            pass'''),
('''        match builtin_by_name(name):
            case Some(b):
                res = CallRes.Builtin(b)
                return self.check_builtin(b, ref args, exp, span)
            case None:
                pass
        if name == "first":''',
 '''        if self.in_rt():
            if name == "call_bool":
                res = CallRes.Prim(name)
                for i in 0..len(args):
                    let t = self.check_expr(ref args[i].expr, Some(Ty.Ptr) if i == 0 else None)
                    if i == 0:
                        self.expect_ty(Ty.Ptr, args[i].expr)
                    elif not t.is_int() and t != Ty.Ptr and t != Ty.Bool:
                        self.expect_ty(Ty.Ptr, args[i].expr)
                if len(args) == 0:
                    self.nargs(name, ref args, 1, span)
                return Ty.Bool
            match prim_sig(name):
                case Some(sig):
                    res = CallRes.Prim(name)
                    self.typed_args(name, ref args, sig.0, span)
                    return sig.1
                case None:
                    pass
        match builtin_by_name(name):
            case Some(b):
                res = CallRes.Builtin(b)
                return self.check_builtin(b, ref args, exp, span)
            case None:
                pass
        if name == "first":'''),
('''fn unordered_part(info: ProgramInfo, t: Ty) -> Option[(str, Ty)]:
    if t.is_numeric() or t == Ty.Str or t.is_error():''',
 '''fn unordered_part(info: ProgramInfo, t: Ty) -> Option[(str, Ty)]:
    if t.is_numeric() or t == Ty.Str or t == Ty.Ptr or t.is_error():'''),
])
print("ok")
