p='compiler/x64.br'; s=open(p,newline='').read()
def rep(old,new):
    global s
    assert old in s, old[:80]
    s=s.replace(old,new,1)

rep('''    # callee-saved xmm registers it writes (Windows) and its 16-byte slots.
    fn kernel(ref self, k: KFunc):
        let gp = [RCX, RDX, R8, R9] if self.win else [RDI, RSI, RDX, RCX]
        self.saved = []
        self.fsaved = []
        self.fsave_at = []
        if self.win:
            for r in k.regs:
                if r >= 6 and r < 16:
                    self.fsaved.push(r)
        var off = 0
        for _ in self.fsaved:
            off += 16
            self.fsave_at.push(-off)
        let slots = off
        off += max(16 * k.nslots, 64 * k.wslots)
        if k.loop or k.lanes or len(k.wide) > 0:''',
'''    # callee-saved xmm registers it writes (Windows) and its 16-byte slots.
    # One with an AVX-512 version is that, under the kernel's name, and the
    # SSE2 version it jumps to when the CPU lacks AVX-512: each saves only
    # the registers it writes.
    fn kernel(ref self, k: KFunc):
        if len(k.wide) == 0:
            self.kernel_fn(k, k.name, false, -1)
            return
        let sse = self.kernel_fn(k, k.name + "_sse2", false, -1)
        self.kernel_fn(k, k.name, true, sse)

    # One version of a kernel, at the position it returns: `wide` the
    # AVX-512 one, which jumps to `sse` on other CPUs.
    fn kernel_fn(ref self, k: KFunc, name: str, wide: bool, sse: int) -> int:
        let gp = [RCX, RDX, R8, R9] if self.win else [RDI, RSI, RDX, RCX]
        self.saved = []
        self.fsaved = []
        self.fsave_at = []
        var regs = k.regs
        if wide:
            regs = []
            for o in k.wide:
                if o.op != KW_ST and o.op != KW_STH and o.op != KW_SPILL and o.a not in regs:
                    regs.push(o.a)
        if self.win:
            for r in regs:
                if r >= 6 and r < 16:
                    self.fsaved.push(r)
        var off = 0
        for _ in self.fsaved:
            off += 16
            self.fsave_at.push(-off)
        let slots = off
        off += 64 * k.wslots if wide else 16 * k.nslots
        if k.loop or k.lanes or wide:''')
rep('''        self.sym_def(k.name, SEC_TEXT, self.pos(), false, true)
        self.u = Unw(''',
'''        let start = self.pos()
        self.sym_def(name, SEC_TEXT, start, false, true)
        self.u = Unw(''')
rep('''        elif len(k.wide) > 0:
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
        else:''',
'''        elif wide:
            self.cpu_level(slots)
            self.alu_ri(CMP, RAX, 7)
            let have = self.j32(CC_AE)
            # no AVX-512: the SSE2 version, with this frame gone
            for i, x in enumerate(self.fsaved):
                self.xrestore(x, mrb(self.fsave_at[i]))
            # leave; jmp sse
            self.b(201)
            self.b(233)
            self.b32(sse - (self.pos() + 4))
            self.here32(have)
            for o in k.wide:
                self.kw(o, gp, slots, k)
            # vzeroupper
            self.b(197)
            self.b(248)
            self.b(119)
        else:''')
open(p,'w',newline='').write(s)
print("ok")
