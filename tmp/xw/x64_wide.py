p='compiler/x64.br'; s=open(p,newline='').read()
def rep(old,new):
    global s
    assert old in s, old[:80]
    s=s.replace(old,new,1)

rep('''    # EVEX op reg, v, rm (no masks, registers 0..15): map and pp as for VEX,''',
'''    # EVEX op reg, v, rm (no masks, registers 0..31): map and pp as for VEX,''')
rep('''            | (((x & 1) ^ 1) << 5)
            | 16
            | map
        )
        self.b((w << 7) | ((15 - v) << 3) | 4 | pp)
        self.b((l << 5) | 8)
        self.b(op)
        if m.base == RIP:''',
'''            | (((x & 1) ^ 1) << 5)
            | ((((reg >> 4) & 1) ^ 1) << 4)
            | map
        )
        self.b((w << 7) | ((15 - (v & 15)) << 3) | 4 | pp)
        self.b((l << 5) | ((((v >> 4) & 1) ^ 1) << 3))
        self.b(op)
        if m.base == RIP:''')
rep('''    fn evex_r(ref self, map: int, pp: int, w: int, l: int, op: int, reg: int, v: int, r: int):
        self.b(98)
        self.b((((reg >> 3) ^ 1) << 7) | 64 | (((r >> 3) ^ 1) << 5) | 16 | map)
        self.b((w << 7) | ((15 - v) << 3) | 4 | pp)
        self.b((l << 5) | 8)''',
'''    fn evex_r(ref self, map: int, pp: int, w: int, l: int, op: int, reg: int, v: int, r: int):
        self.b(98)
        self.b(
            ((((reg >> 3) & 1) ^ 1) << 7)
            | ((((r >> 4) & 1) ^ 1) << 6)
            | ((((r >> 3) & 1) ^ 1) << 5)
            | ((((reg >> 4) & 1) ^ 1) << 4)
            | map
        )
        self.b((w << 7) | ((15 - (v & 15)) << 3) | 4 | pp)
        self.b((l << 5) | ((((v >> 4) & 1) ^ 1) << 3))''')
rep('''from ir import KL_LD, KL_ST, KL_MOV, KL_OP, KL_CMP, KL_SEL, KL_NOT, KL_ANY''',
'''from ir import KL_LD, KL_ST, KL_MOV, KL_OP, KL_CMP, KL_SEL, KL_NOT, KL_ANY
from ir import KW_LD, KW_LDH, KW_LDD, KW_LDP, KW_LDV, KW_INS, KW_BC, KW_BCA, KW_OP, KW_SQRT
from ir import KW_PERM, KW_LDK, KW_ALIGN, KW_ST, KW_STH, KW_SPILL, KW_FILL, KW_MOV, KW_ARG''')
rep('''    # ------------------------------------------------------------ kernels''',
'''    # The symbol of 64 bytes of .rodata: the 8 integers ls.
    fn wconst_sym(ref self, ls: [int]) -> int:
        var key = "w"
        for x in ls:
            key += f"{x},"
        match self.vpool.get(key):
            case Some(s):
                return s
            case None:
                pass
        while len(self.o.rodata) % 64 != 0:
            self.o.rodata.push(0)
        self.o.rodata_align = max(self.o.rodata_align, 64)
        let off = len(self.o.rodata)
        for x in ls:
            put64(ref self.o.rodata, x)
        let s = self.sym_def(f"__brx_v{len(self.vpool)}", SEC_RODATA, off, false, false)
        self.vpool[key] = s
        return s

    # ------------------------------------------------------------ kernels''')
rep('''        if self.win:
            for r in k.regs:
                if r >= 6:
                    self.fsaved.push(r)
        var off = 0
        for _ in self.fsaved:
            off += 16
            self.fsave_at.push(-off)
        let slots = off
        off += 16 * k.nslots
        if k.loop or k.lanes:''',
'''        if self.win:
            for r in k.regs:
                if r >= 6 and r < 16:
                    self.fsaved.push(r)
        var off = 0
        for _ in self.fsaved:
            off += 16
            self.fsave_at.push(-off)
        let slots = off
        off += max(16 * k.nslots, 64 * k.wslots)
        if k.loop or k.lanes or len(k.wide) > 0:''')
rep('''        elif k.lanes:
            self.kernel_lanes(k, gp[0], slots)
        else:
            for o in k.ops:
                self.kop(o, gp, slots)
        self.epilogue()''',
'''        elif k.lanes:
            self.kernel_lanes(k, gp[0], slots)
        elif len(k.wide) > 0:
            # the AVX-512 version when the CPU has it
            self.cpu_level(slots)
            self.alu_ri(CMP, RAX, 7)
            let sse = self.j32(CC_B)
            for o in k.wide:
                self.kw(o, gp, slots, k)
            # vzeroupper
            self.b(197)
            self.b(248)
            self.b(119)
            let done = self.jmp32()
            self.here32(sse)
            for o in k.ops:
                self.kop(o, gp, slots)
            self.here32(done)
        else:
            for o in k.ops:
                self.kop(o, gp, slots)
        self.epilogue()''')
rep('''    # ------------------------------------------------------------ unwind tables''',
'''    # One operation of a kernel's AVX-512 version (xwide.br): EVEX, packed
    # operations k.wl long (1 ymm, 2 zmm). Stack slots start `slots` bytes
    # below rbp.
    fn kw(ref self, o: KOp, gp: [int], slots: int, k: KFunc):
        let l = k.wl
        let vn = 16 << l
        var m = mrb(0)
        if o.op <= KW_LDV or o.op == KW_ST or o.op == KW_STH:
            m = mreg(gp[o.b], o.n)
        match o.op:
            case KW_LD:
                # vmovsd xmm, m64
                self.evex_m(1, 3, 1, 0, 16, o.a, 0, m, 8)
            case KW_LDH:
                # vmovhpd xmm, xmm, m64
                self.evex_m(1, 1, 1, 0, 22, o.a, o.a, m, 8)
            case KW_LDD:
                # vmovddup xmm, m64
                self.evex_m(1, 3, 1, 0, 18, o.a, 0, m, 8)
            case KW_LDP:
                # vmovupd xmm, m128
                self.evex_m(1, 1, 1, 0, 16, o.a, 0, m, 16)
            case KW_LDV:
                self.evex_m(1, 1, 1, l, 16, o.a, 0, m, vn)
            case KW_INS:
                if o.m == 1:
                    # vinsertf32x4 ymm, ymm, xmm, 1
                    self.evex_r(3, 1, 0, 1, 24, o.a, o.a, o.b)
                else:
                    # vinsertf64x4 zmm, zmm, ymm, 1
                    self.evex_r(3, 1, 1, 2, 26, o.a, o.a, o.b)
                self.b(1)
            case KW_BC:
                # vbroadcastsd
                self.evex_r(2, 1, 1, l, 25, o.a, 0, o.b)
            case KW_BCA:
                self.evex_m(2, 1, 1, l, 25, o.a, 0, mrb(o.n), 8)
            case KW_OP:
                let op = o.m & 255
                let scalar = o.m >= 256
                # scalar ops are the F2 ones, on the low lane; xor has only
                # a packed one (on all of xmm)
                let pp = 3 if scalar and op != 87 else 1
                let ll = 0 if scalar else l
                let n = 8 if scalar and op != 87 else (16 if scalar else vn)
                if o.n >= 1000:
                    let ks = mrip(self.wconst_sym(k.wk[o.n - 1000]), 0)
                    self.evex_m(1, pp, 1, ll, op, o.a, o.b, ks, n)
                else:
                    self.evex_r(1, pp, 1, ll, op, o.a, o.b, o.n)
            case KW_SQRT:
                if o.m == 1:
                    # vsqrtsd a, b, b
                    self.evex_r(1, 3, 1, 0, 81, o.a, o.b, o.b)
                else:
                    self.evex_r(1, 1, 1, l, 81, o.a, 0, o.b)
            case KW_PERM:
                # the index, then vpermi2pd a, b, n
                self.evex_m(1, 1, 1, l, 16, o.a, 0, mrip(self.wconst_sym(k.wk[o.m]), 0), vn)
                self.evex_r(2, 1, 1, l, 119, o.a, o.b, o.n)
            case KW_LDK:
                self.evex_m(1, 1, 1, l, 16, o.a, 0, mrip(self.wconst_sym(k.wk[o.n]), 0), vn)
            case KW_ALIGN:
                # valignq a, b, b, n
                self.evex_r(3, 1, 1, l, 3, o.a, o.b, o.b)
                self.b(o.n)
            case KW_ST:
                # vmovsd m64, xmm
                self.evex_m(1, 3, 1, 0, 17, o.a, 0, m, 8)
            case KW_STH:
                # vmovhpd m64, xmm
                self.evex_m(1, 1, 1, 0, 23, o.a, 0, m, 8)
            case KW_SPILL:
                self.evex_m(1, 1, 1, l, 17, o.a, 0, mrb(-slots - 64 * (o.n + 1)), vn)
            case KW_FILL:
                self.evex_m(1, 1, 1, l, 16, o.a, 0, mrb(-slots - 64 * (o.n + 1)), vn)
            case KW_MOV:
                # vmovapd
                self.evex_r(1, 1, 1, l, 40, o.a, 0, o.b)
            case _:
                # KW_ARG: vmovsd xmm, [rbp + n]
                self.evex_m(1, 3, 1, 0, 16, o.a, 0, mrb(o.n), 8)

    # ------------------------------------------------------------ unwind tables''')
open(p,'w',newline='').write(s)
print("ok")
