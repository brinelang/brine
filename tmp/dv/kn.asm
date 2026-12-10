01760 <__brx_text>:
0:	push   rbp
1:	mov    rbp,rsp
4:	sub    rsp,0x40
8:	movsd  xmm2,QWORD PTR [rip+0x3d8f8]        # 14003f068 <__brx_f0>
0:	mulsd  xmm2,QWORD PTR [rip+0x3d8f8]        # 14003f070 <__brx_f1>
8:	mulsd  xmm2,QWORD PTR [rip+0x3d8f0]        # 14003f070 <__brx_f1>
0:	movaps xmm0,xmm2
3:	leave
4:	ret
5:	int3
6:	int3
7:	int3
8:	int3
9:	int3
a:	int3
b:	int3
c:	int3
d:	int3
e:	int3
f:	int3

01790 <main__planets>:
0:	push   rbp
1:	push   rbx
2:	push   rsi
3:	lea    rbp,[rsp+0x10]
8:	sub    rsp,0x340
f:	movups XMMWORD PTR [rbp-0x2e0],xmm6
6:	movups XMMWORD PTR [rbp-0x2f0],xmm7
d:	movups XMMWORD PTR [rbp-0x300],xmm8
5:	movups XMMWORD PTR [rbp-0x310],xmm9
d:	movsd  xmm9,QWORD PTR [rip+0x3d8a2]        # 14003f068 <__brx_f0>
6:	mulsd  xmm9,QWORD PTR [rip+0x3d8a1]        # 14003f070 <__brx_f1>
f:	mulsd  xmm9,QWORD PTR [rip+0x3d898]        # 14003f070 <__brx_f1>
8:	mov    rax,QWORD PTR [rip+0x3d8a1]        # 14003f080 <__brx_f3>
f:	mov    QWORD PTR [rbp-0x190],rax
6:	mov    rax,QWORD PTR [rip+0x3d893]        # 14003f080 <__brx_f3>
d:	mov    QWORD PTR [rbp-0x188],rax
4:	mov    rax,QWORD PTR [rip+0x3d885]        # 14003f080 <__brx_f3>
b:	mov    QWORD PTR [rbp-0x180],rax
2:	mov    rax,QWORD PTR [rip+0x3d877]        # 14003f080 <__brx_f3>
9:	mov    QWORD PTR [rbp-0x178],rax
0:	mov    rax,QWORD PTR [rip+0x3d869]        # 14003f080 <__brx_f3>
7:	mov    QWORD PTR [rbp-0x170],rax
e:	mov    rax,QWORD PTR [rip+0x3d85b]        # 14003f080 <__brx_f3>
5:	mov    QWORD PTR [rbp-0x168],rax
c:	movsd  QWORD PTR [rbp-0x160],xmm9
5:	movsd  xmm2,QWORD PTR [rip+0x3d863]        # 14003f0a0 <__brx_f7>
d:	mulsd  xmm2,QWORD PTR [rip+0x3d833]        # 14003f078 <__brx_f2>
5:	movsd  xmm3,QWORD PTR [rip+0x3d85b]        # 14003f0a8 <__brx_f8>
d:	mulsd  xmm3,QWORD PTR [rip+0x3d823]        # 14003f078 <__brx_f2>
5:	movsd  xmm4,QWORD PTR [rip+0x3d853]        # 14003f0b0 <__brx_f9>
d:	mulsd  xmm4,QWORD PTR [rip+0x3d813]        # 14003f078 <__brx_f2>
5:	movsd  xmm5,QWORD PTR [rip+0x3d84b]        # 14003f0b8 <__brx_f10>
d:	mulsd  xmm5,xmm9
2:	mov    rax,QWORD PTR [rip+0x3d80f]        # 14003f088 <__brx_f4>
9:	mov    QWORD PTR [rbp-0x1c8],rax
0:	mov    rax,QWORD PTR [rip+0x3d809]        # 14003f090 <__brx_f5>
7:	mov    QWORD PTR [rbp-0x1c0],rax
e:	mov    rax,QWORD PTR [rip+0x3d803]        # 14003f098 <__brx_f6>
5:	mov    QWORD PTR [rbp-0x1b8],rax
c:	movsd  QWORD PTR [rbp-0x1b0],xmm2
4:	movsd  QWORD PTR [rbp-0x1a8],xmm3
c:	movsd  QWORD PTR [rbp-0x1a0],xmm4
4:	movsd  QWORD PTR [rbp-0x198],xmm5
c:	movsd  xmm2,QWORD PTR [rip+0x3d814]        # 14003f0d8 <__brx_f14>
4:	mulsd  xmm2,QWORD PTR [rip+0x3d7ac]        # 14003f078 <__brx_f2>
c:	movsd  xmm3,QWORD PTR [rip+0x3d80c]        # 14003f0e0 <__brx_f15>
4:	mulsd  xmm3,QWORD PTR [rip+0x3d79c]        # 14003f078 <__brx_f2>
c:	movsd  xmm4,QWORD PTR [rip+0x3d804]        # 14003f0e8 <__brx_f16>
4:	mulsd  xmm4,QWORD PTR [rip+0x3d78c]        # 14003f078 <__brx_f2>
c:	movsd  xmm5,QWORD PTR [rip+0x3d7fc]        # 14003f0f0 <__brx_f17>
4:	mulsd  xmm5,xmm9
9:	mov    rax,QWORD PTR [rip+0x3d7c0]        # 14003f0c0 <__brx_f11>
0:	mov    QWORD PTR [rbp-0x200],rax
7:	mov    rax,QWORD PTR [rip+0x3d7ba]        # 14003f0c8 <__brx_f12>
e:	mov    QWORD PTR [rbp-0x1f8],rax
5:	mov    rax,QWORD PTR [rip+0x3d7b4]        # 14003f0d0 <__brx_f13>
c:	mov    QWORD PTR [rbp-0x1f0],rax
3:	movsd  QWORD PTR [rbp-0x1e8],xmm2
b:	movsd  QWORD PTR [rbp-0x1e0],xmm3
3:	movsd  QWORD PTR [rbp-0x1d8],xmm4
b:	movsd  QWORD PTR [rbp-0x1d0],xmm5
3:	movsd  xmm2,QWORD PTR [rip+0x3d7c5]        # 14003f110 <__brx_f21>
b:	mulsd  xmm2,QWORD PTR [rip+0x3d725]        # 14003f078 <__brx_f2>
3:	movsd  xmm3,QWORD PTR [rip+0x3d7bd]        # 14003f118 <__brx_f22>
b:	mulsd  xmm3,QWORD PTR [rip+0x3d715]        # 14003f078 <__brx_f2>
3:	movsd  xmm4,QWORD PTR [rip+0x3d7b5]        # 14003f120 <__brx_f23>
b:	mulsd  xmm4,QWORD PTR [rip+0x3d705]        # 14003f078 <__brx_f2>
3:	movsd  xmm5,QWORD PTR [rip+0x3d7ad]        # 14003f128 <__brx_f24>
b:	mulsd  xmm5,xmm9
0:	mov    rax,QWORD PTR [rip+0x3d771]        # 14003f0f8 <__brx_f18>
7:	mov    QWORD PTR [rbp-0x238],rax
e:	mov    rax,QWORD PTR [rip+0x3d76b]        # 14003f100 <__brx_f19>
5:	mov    QWORD PTR [rbp-0x230],rax
c:	mov    rax,QWORD PTR [rip+0x3d765]        # 14003f108 <__brx_f20>
3:	mov    QWORD PTR [rbp-0x228],rax
a:	movsd  QWORD PTR [rbp-0x220],xmm2
2:	movsd  QWORD PTR [rbp-0x218],xmm3
a:	movsd  QWORD PTR [rbp-0x210],xmm4
2:	movsd  QWORD PTR [rbp-0x208],xmm5
a:	movsd  xmm2,QWORD PTR [rip+0x3d776]        # 14003f148 <__brx_f28>
2:	mulsd  xmm2,QWORD PTR [rip+0x3d69e]        # 14003f078 <__brx_f2>
a:	movsd  xmm3,QWORD PTR [rip+0x3d76e]        # 14003f150 <__brx_f29>
2:	mulsd  xmm3,QWORD PTR [rip+0x3d68e]        # 14003f078 <__brx_f2>
a:	movsd  xmm4,QWORD PTR [rip+0x3d766]        # 14003f158 <__brx_f30>
2:	mulsd  xmm4,QWORD PTR [rip+0x3d67e]        # 14003f078 <__brx_f2>
a:	movsd  xmm5,QWORD PTR [rip+0x3d75e]        # 14003f160 <__brx_f31>
2:	mulsd  xmm5,xmm9
7:	mov    rax,QWORD PTR [rip+0x3d722]        # 14003f130 <__brx_f25>
e:	mov    QWORD PTR [rbp-0x270],rax
5:	mov    rax,QWORD PTR [rip+0x3d71c]        # 14003f138 <__brx_f26>
c:	mov    QWORD PTR [rbp-0x268],rax
3:	mov    rax,QWORD PTR [rip+0x3d716]        # 14003f140 <__brx_f27>
a:	mov    QWORD PTR [rbp-0x260],rax
1:	movsd  QWORD PTR [rbp-0x258],xmm2
9:	movsd  QWORD PTR [rbp-0x250],xmm3
1:	movsd  QWORD PTR [rbp-0x248],xmm4
9:	movsd  QWORD PTR [rbp-0x240],xmm5
1:	lea    rax,[rip+0x3d5f8]        # 14003f050 <br_c5ad549cbc6c19868>
8:	mov    QWORD PTR [rsp+0x20],rax
d:	mov    ecx,0x5
2:	mov    edx,0x38
7:	xor    r8d,r8d
a:	xor    r9d,r9d
d:	call   140016de0 <brine_arr_new>
2:	mov    rbx,rax
5:	mov    r8,QWORD PTR [rbx+0x30]
9:	mov    rax,QWORD PTR [rbp-0x190]
0:	mov    QWORD PTR [r8],rax
3:	mov    rax,QWORD PTR [rbp-0x188]
a:	mov    QWORD PTR [r8+0x8],rax
e:	mov    rax,QWORD PTR [rbp-0x180]
5:	mov    QWORD PTR [r8+0x10],rax
9:	mov    rax,QWORD PTR [rbp-0x178]
0:	mov    QWORD PTR [r8+0x18],rax
4:	mov    rax,QWORD PTR [rbp-0x170]
b:	mov    QWORD PTR [r8+0x20],rax
f:	mov    rax,QWORD PTR [rbp-0x168]
6:	mov    QWORD PTR [r8+0x28],rax
a:	mov    rax,QWORD PTR [rbp-0x160]
1:	mov    QWORD PTR [r8+0x30],rax
5:	lea    r9,[r8+0x38]
9:	mov    rax,QWORD PTR [rbp-0x1c8]
0:	mov    QWORD PTR [r9],rax
3:	mov    rax,QWORD PTR [rbp-0x1c0]
a:	mov    QWORD PTR [r9+0x8],rax
e:	mov    rax,QWORD PTR [rbp-0x1b8]
5:	mov    QWORD PTR [r9+0x10],rax
9:	mov    rax,QWORD PTR [rbp-0x1b0]
0:	mov    QWORD PTR [r9+0x18],rax
4:	mov    rax,QWORD PTR [rbp-0x1a8]
b:	mov    QWORD PTR [r9+0x20],rax
f:	mov    rax,QWORD PTR [rbp-0x1a0]
6:	mov    QWORD PTR [r9+0x28],rax
a:	mov    rax,QWORD PTR [rbp-0x198]
1:	mov    QWORD PTR [r9+0x30],rax
5:	lea    r9,[r8+0x70]
9:	mov    rax,QWORD PTR [rbp-0x200]
0:	mov    QWORD PTR [r9],rax
3:	mov    rax,QWORD PTR [rbp-0x1f8]
a:	mov    QWORD PTR [r9+0x8],rax
e:	mov    rax,QWORD PTR [rbp-0x1f0]
5:	mov    QWORD PTR [r9+0x10],rax
9:	mov    rax,QWORD PTR [rbp-0x1e8]
0:	mov    QWORD PTR [r9+0x18],rax
4:	mov    rax,QWORD PTR [rbp-0x1e0]
b:	mov    QWORD PTR [r9+0x20],rax
f:	mov    rax,QWORD PTR [rbp-0x1d8]
6:	mov    QWORD PTR [r9+0x28],rax
a:	mov    rax,QWORD PTR [rbp-0x1d0]
1:	mov    QWORD PTR [r9+0x30],rax
5:	lea    r9,[r8+0xa8]
c:	mov    rax,QWORD PTR [rbp-0x238]
3:	mov    QWORD PTR [r9],rax
6:	mov    rax,QWORD PTR [rbp-0x230]
d:	mov    QWORD PTR [r9+0x8],rax
1:	mov    rax,QWORD PTR [rbp-0x228]
8:	mov    QWORD PTR [r9+0x10],rax
c:	mov    rax,QWORD PTR [rbp-0x220]
3:	mov    QWORD PTR [r9+0x18],rax
7:	mov    rax,QWORD PTR [rbp-0x218]
e:	mov    QWORD PTR [r9+0x20],rax
2:	mov    rax,QWORD PTR [rbp-0x210]
9:	mov    QWORD PTR [r9+0x28],rax
d:	mov    rax,QWORD PTR [rbp-0x208]
4:	mov    QWORD PTR [r9+0x30],rax
8:	lea    r8,[r8+0xe0]
f:	mov    rax,QWORD PTR [rbp-0x270]
6:	mov    QWORD PTR [r8],rax
9:	mov    rax,QWORD PTR [rbp-0x268]
0:	mov    QWORD PTR [r8+0x8],rax
4:	mov    rax,QWORD PTR [rbp-0x260]
b:	mov    QWORD PTR [r8+0x10],rax
f:	mov    rax,QWORD PTR [rbp-0x258]
6:	mov    QWORD PTR [r8+0x18],rax
a:	mov    rax,QWORD PTR [rbp-0x250]
1:	mov    QWORD PTR [r8+0x20],rax
5:	mov    rax,QWORD PTR [rbp-0x248]
c:	mov    QWORD PTR [r8+0x28],rax
0:	mov    rax,QWORD PTR [rbp-0x240]
7:	mov    QWORD PTR [r8+0x30],rax
b:	mov    QWORD PTR [rbp-0x278],rbx
2:	cmp    DWORD PTR [rip+0x4f467],0x0        # 140051080 <brine_mt>
9:	jne    140001c20 <main__planets+0x490>
b:	inc    QWORD PTR [rbx]
e:	jmp    140001c24 <main__planets+0x494>
0:	lock inc QWORD PTR [rbx]
4:	mov    rsi,QWORD PTR [rbx+0x8]
8:	xor    r8d,r8d
b:	movsd  xmm6,QWORD PTR [rip+0x3d44d]        # 14003f080 <__brx_f3>
3:	movsd  xmm7,QWORD PTR [rip+0x3d445]        # 14003f080 <__brx_f3>
b:	movsd  xmm8,QWORD PTR [rip+0x3d43c]        # 14003f080 <__brx_f3>
4:	jmp    140001ce0 <main__planets+0x550>
9:	mov    r9,QWORD PTR [rbx+0x30]
d:	imul   rcx,r8,0x38
4:	add    r9,rcx
7:	mov    rax,QWORD PTR [r9]
a:	mov    QWORD PTR [rbp-0x2c8],rax
1:	mov    rax,QWORD PTR [r9+0x8]
5:	mov    QWORD PTR [rbp-0x2c0],rax
c:	mov    rax,QWORD PTR [r9+0x10]
0:	mov    QWORD PTR [rbp-0x2b8],rax
7:	mov    rax,QWORD PTR [r9+0x18]
b:	mov    QWORD PTR [rbp-0x2b0],rax
2:	mov    rax,QWORD PTR [r9+0x20]
6:	mov    QWORD PTR [rbp-0x2a8],rax
d:	mov    rax,QWORD PTR [r9+0x28]
1:	mov    QWORD PTR [rbp-0x2a0],rax
8:	mov    rax,QWORD PTR [r9+0x30]
c:	mov    QWORD PTR [rbp-0x298],rax
3:	movsd  xmm3,QWORD PTR [rbp-0x2b0]
b:	movsd  xmm2,QWORD PTR [rbp-0x298]
3:	mulsd  xmm3,xmm2
7:	addsd  xmm6,xmm3
b:	movsd  xmm3,QWORD PTR [rbp-0x2a8]
3:	mulsd  xmm3,xmm2
7:	addsd  xmm7,xmm3
b:	movsd  xmm3,QWORD PTR [rbp-0x2a0]
3:	mulsd  xmm3,xmm2
7:	addsd  xmm8,xmm3
c:	add    r8,0x1
0:	cmp    r8,rsi
3:	jl     140001c49 <main__planets+0x4b9>
9:	cmp    DWORD PTR [rip+0x4f390],0x0        # 140051080 <brine_mt>
0:	jne    140001cf7 <main__planets+0x567>
2:	dec    QWORD PTR [rbx]
5:	jmp    140001cfb <main__planets+0x56b>
7:	lock dec QWORD PTR [rbx]
b:	jne    140001d09 <main__planets+0x579>
1:	mov    rcx,rbx
4:	call   140014690 <brine_arr_free>
9:	movq   rax,xmm6
e:	btc    rax,0x3f
3:	movq   xmm2,rax
8:	movaps xmm6,xmm2
b:	divsd  xmm6,xmm9
0:	lea    rcx,[rbp-0x278]
7:	call   140017a50 <brine_arr_unique>
c:	mov    r8,QWORD PTR [rbp-0x278]
3:	mov    r8,QWORD PTR [r8+0x30]
7:	movsd  QWORD PTR [r8+0x18],xmm6
d:	movq   rax,xmm7
2:	btc    rax,0x3f
7:	movq   xmm2,rax
c:	movaps xmm6,xmm2
f:	divsd  xmm6,xmm9
4:	lea    rcx,[rbp-0x278]
b:	call   140017a50 <brine_arr_unique>
0:	mov    r8,QWORD PTR [rbp-0x278]
7:	mov    r8,QWORD PTR [r8+0x30]
b:	movsd  QWORD PTR [r8+0x20],xmm6
1:	movq   rax,xmm8
6:	btc    rax,0x3f
b:	movq   xmm2,rax
0:	movaps xmm6,xmm2
3:	divsd  xmm6,xmm9
8:	lea    rcx,[rbp-0x278]
f:	call   140017a50 <brine_arr_unique>
4:	mov    r8,QWORD PTR [rbp-0x278]
b:	mov    r8,QWORD PTR [r8+0x30]
f:	movsd  QWORD PTR [r8+0x28],xmm6
5:	mov    rbx,QWORD PTR [rbp-0x278]
c:	cmp    DWORD PTR [rip+0x4f2cd],0x0        # 140051080 <brine_mt>
3:	jne    140001dba <main__planets+0x62a>
5:	inc    QWORD PTR [rbx]
8:	jmp    140001dbe <main__planets+0x62e>
a:	lock inc QWORD PTR [rbx]
e:	mov    rsi,QWORD PTR [rbp-0x278]
5:	cmp    DWORD PTR [rip+0x4f2b4],0x0        # 140051080 <brine_mt>
c:	jne    140001dd3 <main__planets+0x643>
e:	dec    QWORD PTR [rsi]
1:	jmp    140001dd7 <main__planets+0x647>
3:	lock dec QWORD PTR [rsi]
7:	jne    140001de5 <main__planets+0x655>
d:	mov    rcx,rsi
0:	call   140014690 <brine_arr_free>
5:	mov    rax,rbx
8:	movups xmm6,XMMWORD PTR [rbp-0x2e0]
f:	movups xmm7,XMMWORD PTR [rbp-0x2f0]
6:	movups xmm8,XMMWORD PTR [rbp-0x300]
e:	movups xmm9,XMMWORD PTR [rbp-0x310]
6:	lea    rsp,[rbp-0x10]
a:	pop    rsi
b:	pop    rbx
c:	pop    rbp
d:	ret
e:	int3
f:	int3

01e10 <main__energy>:
0:	push   rbp
1:	push   rbx
2:	push   rsi
3:	push   rdi
4:	push   r12
6:	push   r13
8:	push   r14
a:	lea    rbp,[rsp+0x30]
f:	sub    rsp,0x570
6:	movups XMMWORD PTR [rbp-0x560],xmm6
d:	movups XMMWORD PTR [rbp-0x570],xmm7
4:	mov    r13,rcx
7:	mov    rsi,QWORD PTR [r13+0x8]
b:	cmp    rsi,0x5
f:	sete   al
2:	movzx  eax,al
5:	mov    r8,rax
8:	test   r8b,r8b
b:	je     140001e80 <main__energy+0x70>
1:	mov    rbx,QWORD PTR [r13+0x30]
5:	mov    rcx,rbx
8:	call   1400028b0 <brk_main__energy>
d:	movaps xmm2,xmm0
0:	movaps xmm0,xmm2
3:	movups xmm6,XMMWORD PTR [rbp-0x560]
a:	movups xmm7,XMMWORD PTR [rbp-0x570]
1:	lea    rsp,[rbp-0x30]
5:	pop    r14
7:	pop    r13
9:	pop    r12
b:	pop    rdi
c:	pop    rsi
d:	pop    rbx
e:	pop    rbp
f:	ret
0:	mov    r8,rsi
3:	sub    r8,0x1
7:	xor    eax,eax
9:	cmp    rax,r8
c:	jg     140001eae <main__energy+0x9e>
2:	movabs rcx,0x2000000000000000
c:	cmp    r8,rcx
f:	jg     140002178 <main__energy+0x368>
5:	cmp    r8,rsi
8:	jge    140002178 <main__energy+0x368>
e:	mov    rdi,QWORD PTR [r13+0x30]
2:	mov    r12,rsi
5:	sub    r12,0x1
9:	movabs rcx,0x2000000000000000
3:	cmp    r12,rcx
6:	setle  al
9:	movzx  eax,al
c:	mov    r14,rax
f:	xor    ebx,ebx
1:	movsd  xmm5,QWORD PTR [rip+0x3d1a7]        # 14003f080 <__brx_f3>
9:	jmp    1400020af <main__energy+0x29f>
e:	imul   r8,rbx,0x38
5:	add    r8,rdi
8:	mov    rax,QWORD PTR [r8]
b:	mov    QWORD PTR [rbp-0x488],rax
2:	mov    rax,QWORD PTR [r8+0x8]
6:	mov    QWORD PTR [rbp-0x480],rax
d:	mov    rax,QWORD PTR [r8+0x10]
1:	mov    QWORD PTR [rbp-0x478],rax
8:	mov    rax,QWORD PTR [r8+0x18]
c:	mov    QWORD PTR [rbp-0x470],rax
3:	mov    rax,QWORD PTR [r8+0x20]
7:	mov    QWORD PTR [rbp-0x468],rax
e:	mov    rax,QWORD PTR [r8+0x28]
2:	mov    QWORD PTR [rbp-0x460],rax
9:	mov    rax,QWORD PTR [r8+0x30]
d:	mov    QWORD PTR [rbp-0x458],rax
4:	movsd  xmm2,QWORD PTR [rbp-0x458]
c:	movsd  xmm3,QWORD PTR [rip+0x3d224]        # 14003f168 <__brx_f32>
4:	mulsd  xmm3,xmm2
8:	movsd  xmm2,QWORD PTR [rbp-0x470]
0:	movaps xmm4,xmm2
3:	mulsd  xmm4,xmm2
7:	movsd  xmm2,QWORD PTR [rbp-0x468]
f:	movaps xmm6,xmm2
2:	mulsd  xmm6,xmm2
6:	addsd  xmm4,xmm6
a:	movsd  xmm2,QWORD PTR [rbp-0x460]
2:	movaps xmm6,xmm2
5:	mulsd  xmm6,xmm2
9:	addsd  xmm4,xmm6
d:	mulsd  xmm3,xmm4
1:	addsd  xmm5,xmm3
5:	mov    r8,rbx
8:	add    r8,0x1
c:	cmp    r8,r12
f:	jg     140002015 <main__energy+0x205>
5:	movabs rcx,0xe000000000000000
f:	cmp    r8,rcx
2:	jl     1400020bd <main__energy+0x2ad>
8:	test   r14b,r14b
b:	je     1400020bd <main__energy+0x2ad>
1:	mov    r9,QWORD PTR [r13+0x8]
5:	test   r8,r8
8:	setge  al
b:	movzx  eax,al
e:	mov    r8,rax
1:	test   r8b,r8b
4:	je     1400020bd <main__energy+0x2ad>
a:	cmp    r12,r9
d:	setl   al
0:	movzx  eax,al
3:	mov    r9,rax
6:	test   r9b,r9b
9:	je     1400020bd <main__energy+0x2ad>
f:	test   r8b,r8b
2:	je     1400020bd <main__energy+0x2ad>
8:	test   r9b,r9b
b:	je     1400020bd <main__energy+0x2ad>
1:	test   r8b,r8b
4:	je     1400020bd <main__energy+0x2ad>
a:	test   r9b,r9b
d:	je     1400020bd <main__energy+0x2ad>
3:	test   r8b,r8b
6:	je     1400020bd <main__energy+0x2ad>
c:	test   r9b,r9b
f:	je     1400020bd <main__energy+0x2ad>
5:	mov    r9,rbx
8:	add    r9,0x1
c:	jmp    1400020a2 <main__energy+0x292>
1:	movsd  xmm2,QWORD PTR [rbp-0x488]
9:	imul   r8,r9,0x38
0:	add    r8,rdi
3:	movsd  xmm3,QWORD PTR [r8]
8:	subsd  xmm2,xmm3
c:	movsd  xmm3,QWORD PTR [rbp-0x480]
4:	movsd  xmm4,QWORD PTR [r8+0x8]
a:	subsd  xmm3,xmm4
e:	movsd  xmm4,QWORD PTR [rbp-0x478]
6:	movsd  xmm6,QWORD PTR [r8+0x10]
c:	subsd  xmm4,xmm6
0:	movsd  xmm6,QWORD PTR [rbp-0x458]
8:	movsd  xmm7,QWORD PTR [r8+0x30]
e:	mulsd  xmm6,xmm7
2:	movaps xmm7,xmm2
5:	mulsd  xmm7,xmm2
9:	movaps xmm2,xmm3
c:	mulsd  xmm2,xmm3
0:	addsd  xmm7,xmm2
4:	movaps xmm2,xmm4
7:	mulsd  xmm2,xmm4
b:	addsd  xmm7,xmm2
f:	xorps  xmm2,xmm2
2:	sqrtsd xmm2,xmm7
6:	divsd  xmm6,xmm2
a:	subsd  xmm5,xmm6
e:	add    r9,0x1
2:	cmp    r9,rsi
5:	jl     140002021 <main__energy+0x211>
b:	add    rbx,0x1
f:	cmp    rbx,rsi
2:	jge    140002158 <main__energy+0x348>
8:	jmp    140001ede <main__energy+0xce>
d:	mov    r9,rbx
0:	add    r9,0x1
4:	jmp    14000214a <main__energy+0x33a>
9:	movsd  xmm2,QWORD PTR [rbp-0x488]
1:	imul   r8,r9,0x38
8:	add    r8,rdi
b:	movsd  xmm3,QWORD PTR [r8]
0:	subsd  xmm2,xmm3
4:	movsd  xmm3,QWORD PTR [rbp-0x480]
c:	movsd  xmm4,QWORD PTR [r8+0x8]
2:	subsd  xmm3,xmm4
6:	movsd  xmm4,QWORD PTR [rbp-0x478]
e:	movsd  xmm6,QWORD PTR [r8+0x10]
4:	subsd  xmm4,xmm6
8:	movsd  xmm6,QWORD PTR [rbp-0x458]
0:	movsd  xmm7,QWORD PTR [r8+0x30]
6:	mulsd  xmm6,xmm7
a:	movaps xmm7,xmm2
d:	mulsd  xmm7,xmm2
1:	movaps xmm2,xmm3
4:	mulsd  xmm2,xmm3
8:	addsd  xmm7,xmm2
c:	movaps xmm2,xmm4
f:	mulsd  xmm2,xmm4
3:	addsd  xmm7,xmm2
7:	xorps  xmm2,xmm2
a:	sqrtsd xmm2,xmm7
e:	divsd  xmm6,xmm2
2:	subsd  xmm5,xmm6
6:	add    r9,0x1
a:	cmp    r9,rsi
d:	jl     1400020c9 <main__energy+0x2b9>
3:	jmp    1400020ab <main__energy+0x29b>
8:	movaps xmm0,xmm5
b:	movups xmm6,XMMWORD PTR [rbp-0x560]
2:	movups xmm7,XMMWORD PTR [rbp-0x570]
9:	lea    rsp,[rbp-0x30]
d:	pop    r14
f:	pop    r13
1:	pop    r12
3:	pop    rdi
4:	pop    rsi
5:	pop    rbx
6:	pop    rbp
7:	ret
8:	mov    rdi,QWORD PTR [r13+0x30]
c:	mov    r12,rsi
f:	sub    r12,0x1
3:	movabs rcx,0x2000000000000000
d:	cmp    r12,rcx
0:	setle  al
3:	movzx  eax,al
6:	mov    r14,rax
9:	xor    ebx,ebx
b:	movsd  xmm5,QWORD PTR [rip+0x3cedd]        # 14003f080 <__brx_f3>
3:	jmp    140002379 <main__energy+0x569>
8:	imul   r8,rbx,0x38
f:	add    r8,rdi
2:	mov    rax,QWORD PTR [r8]
5:	mov    QWORD PTR [rbp-0x508],rax
c:	mov    rax,QWORD PTR [r8+0x8]
0:	mov    QWORD PTR [rbp-0x500],rax
7:	mov    rax,QWORD PTR [r8+0x10]
b:	mov    QWORD PTR [rbp-0x4f8],rax
2:	mov    rax,QWORD PTR [r8+0x18]
6:	mov    QWORD PTR [rbp-0x4f0],rax
d:	mov    rax,QWORD PTR [r8+0x20]
1:	mov    QWORD PTR [rbp-0x4e8],rax
8:	mov    rax,QWORD PTR [r8+0x28]
c:	mov    QWORD PTR [rbp-0x4e0],rax
3:	mov    rax,QWORD PTR [r8+0x30]
7:	mov    QWORD PTR [rbp-0x4d8],rax
e:	movsd  xmm2,QWORD PTR [rbp-0x4d8]
6:	movsd  xmm3,QWORD PTR [rip+0x3cf5a]        # 14003f168 <__brx_f32>
e:	mulsd  xmm3,xmm2
2:	movsd  xmm2,QWORD PTR [rbp-0x4f0]
a:	movaps xmm4,xmm2
d:	mulsd  xmm4,xmm2
1:	movsd  xmm2,QWORD PTR [rbp-0x4e8]
9:	movaps xmm6,xmm2
c:	mulsd  xmm6,xmm2
0:	addsd  xmm4,xmm6
4:	movsd  xmm2,QWORD PTR [rbp-0x4e0]
c:	movaps xmm6,xmm2
f:	mulsd  xmm6,xmm2
3:	addsd  xmm4,xmm6
7:	mulsd  xmm3,xmm4
b:	addsd  xmm5,xmm3
f:	mov    r8,rbx
2:	add    r8,0x1
6:	cmp    r8,r12
9:	jg     1400022df <main__energy+0x4cf>
f:	movabs rcx,0xe000000000000000
9:	cmp    r8,rcx
c:	jl     140002387 <main__energy+0x577>
2:	test   r14b,r14b
5:	je     140002387 <main__energy+0x577>
b:	mov    r9,QWORD PTR [r13+0x8]
f:	test   r8,r8
2:	setge  al
5:	movzx  eax,al
8:	mov    r8,rax
b:	test   r8b,r8b
e:	je     140002387 <main__energy+0x577>
4:	cmp    r12,r9
7:	setl   al
a:	movzx  eax,al
d:	mov    r9,rax
0:	test   r9b,r9b
3:	je     140002387 <main__energy+0x577>
9:	test   r8b,r8b
c:	je     140002387 <main__energy+0x577>
2:	test   r9b,r9b
5:	je     140002387 <main__energy+0x577>
b:	test   r8b,r8b
e:	je     140002387 <main__energy+0x577>
4:	test   r9b,r9b
7:	je     140002387 <main__energy+0x577>
d:	test   r8b,r8b
0:	je     140002387 <main__energy+0x577>
6:	test   r9b,r9b
9:	je     140002387 <main__energy+0x577>
f:	mov    r9,rbx
2:	add    r9,0x1
6:	jmp    14000236c <main__energy+0x55c>
b:	movsd  xmm2,QWORD PTR [rbp-0x508]
3:	imul   r8,r9,0x38
a:	add    r8,rdi
d:	movsd  xmm3,QWORD PTR [r8]
2:	subsd  xmm2,xmm3
6:	movsd  xmm3,QWORD PTR [rbp-0x500]
e:	movsd  xmm4,QWORD PTR [r8+0x8]
4:	subsd  xmm3,xmm4
8:	movsd  xmm4,QWORD PTR [rbp-0x4f8]
0:	movsd  xmm6,QWORD PTR [r8+0x10]
6:	subsd  xmm4,xmm6
a:	movsd  xmm6,QWORD PTR [rbp-0x4d8]
2:	movsd  xmm7,QWORD PTR [r8+0x30]
8:	mulsd  xmm6,xmm7
c:	movaps xmm7,xmm2
f:	mulsd  xmm7,xmm2
3:	movaps xmm2,xmm3
6:	mulsd  xmm2,xmm3
a:	addsd  xmm7,xmm2
e:	movaps xmm2,xmm4
1:	mulsd  xmm2,xmm4
5:	addsd  xmm7,xmm2
9:	xorps  xmm2,xmm2
c:	sqrtsd xmm2,xmm7
0:	divsd  xmm6,xmm2
4:	subsd  xmm5,xmm6
8:	add    r9,0x1
c:	cmp    r9,rsi
f:	jl     1400022eb <main__energy+0x4db>
5:	add    rbx,0x1
9:	cmp    rbx,rsi
c:	jge    140002422 <main__energy+0x612>
2:	jmp    1400021a8 <main__energy+0x398>
7:	mov    r9,rbx
a:	add    r9,0x1
e:	jmp    140002414 <main__energy+0x604>
3:	movsd  xmm2,QWORD PTR [rbp-0x508]
b:	imul   r8,r9,0x38
2:	add    r8,rdi
5:	movsd  xmm3,QWORD PTR [r8]
a:	subsd  xmm2,xmm3
e:	movsd  xmm3,QWORD PTR [rbp-0x500]
6:	movsd  xmm4,QWORD PTR [r8+0x8]
c:	subsd  xmm3,xmm4
0:	movsd  xmm4,QWORD PTR [rbp-0x4f8]
8:	movsd  xmm6,QWORD PTR [r8+0x10]
e:	subsd  xmm4,xmm6
2:	movsd  xmm6,QWORD PTR [rbp-0x4d8]
a:	movsd  xmm7,QWORD PTR [r8+0x30]
0:	mulsd  xmm6,xmm7
4:	movaps xmm7,xmm2
7:	mulsd  xmm7,xmm2
b:	movaps xmm2,xmm3
e:	mulsd  xmm2,xmm3
2:	addsd  xmm7,xmm2
6:	movaps xmm2,xmm4
9:	mulsd  xmm2,xmm4
d:	addsd  xmm7,xmm2
1:	xorps  xmm2,xmm2
4:	sqrtsd xmm2,xmm7
8:	divsd  xmm6,xmm2
c:	subsd  xmm5,xmm6
0:	add    r9,0x1
4:	cmp    r9,rsi
7:	jl     140002393 <main__energy+0x583>
d:	jmp    140002375 <main__energy+0x565>
2:	jmp    140002158 <main__energy+0x348>
7:	int3
8:	int3
9:	int3
a:	int3
b:	int3
c:	int3
d:	int3
e:	int3
f:	int3

02430 <main__advance>:
0:	push   rbp
1:	push   rbx
2:	push   rsi
3:	push   rdi
4:	push   r12
6:	push   r13
8:	sub    rsp,0x8
c:	lea    rbp,[rsp+0x30]
1:	sub    rsp,0x290
8:	movups XMMWORD PTR [rbp-0x260],xmm6
f:	movups XMMWORD PTR [rbp-0x270],xmm7
6:	movups XMMWORD PTR [rbp-0x280],xmm8
e:	movups XMMWORD PTR [rbp-0x290],xmm9
6:	mov    r13,rcx
9:	movaps xmm9,xmm1
d:	mov    r8,QWORD PTR [r13+0x0]
1:	mov    rsi,QWORD PTR [r8+0x8]
5:	cmp    rsi,0x5
9:	jne    1400024c6 <main__advance+0x96>
f:	mov    rcx,r13
2:	call   140017a50 <brine_arr_unique>
7:	mov    r8,QWORD PTR [r13+0x0]
b:	mov    rbx,QWORD PTR [r8+0x30]
f:	mov    rcx,rbx
2:	movaps xmm1,xmm9
6:	call   140002f20 <brk_main__advance>
b:	movups xmm6,XMMWORD PTR [rbp-0x260]
2:	movups xmm7,XMMWORD PTR [rbp-0x270]
9:	movups xmm8,XMMWORD PTR [rbp-0x280]
1:	movups xmm9,XMMWORD PTR [rbp-0x290]
9:	lea    rsp,[rbp-0x28]
d:	pop    r13
f:	pop    r12
1:	pop    rdi
2:	pop    rsi
3:	pop    rbx
4:	pop    rbp
5:	ret
6:	mov    rcx,r13
9:	call   140017a50 <brine_arr_unique>
e:	mov    r8,QWORD PTR [r13+0x0]
2:	mov    rdi,QWORD PTR [r8+0x30]
6:	xor    r12d,r12d
9:	jmp    140002604 <main__advance+0x1d4>
e:	mov    rbx,r12
1:	add    rbx,0x1
5:	imul   r9,r12,0x38
c:	add    r9,rdi
f:	jmp    1400025f7 <main__advance+0x1c7>
4:	movsd  xmm2,QWORD PTR [r9]
9:	imul   r8,rbx,0x38
0:	add    r8,rdi
3:	movsd  xmm3,QWORD PTR [r8]
8:	subsd  xmm2,xmm3
c:	movsd  xmm3,QWORD PTR [r9+0x8]
2:	movsd  xmm4,QWORD PTR [r8+0x8]
8:	subsd  xmm3,xmm4
c:	movsd  xmm4,QWORD PTR [r9+0x10]
2:	movsd  xmm5,QWORD PTR [r8+0x10]
8:	subsd  xmm4,xmm5
c:	movaps xmm5,xmm2
f:	mulsd  xmm5,xmm2
3:	movaps xmm6,xmm3
6:	mulsd  xmm6,xmm3
a:	addsd  xmm5,xmm6
e:	movaps xmm6,xmm4
1:	mulsd  xmm6,xmm4
5:	addsd  xmm5,xmm6
9:	xorps  xmm6,xmm6
c:	sqrtsd xmm6,xmm5
0:	mulsd  xmm5,xmm6
4:	movaps xmm7,xmm9
8:	divsd  xmm7,xmm5
c:	movsd  xmm5,QWORD PTR [r9+0x30]
2:	mulsd  xmm5,xmm7
6:	movsd  xmm6,QWORD PTR [r8+0x30]
c:	mulsd  xmm6,xmm7
0:	movaps xmm7,xmm2
3:	mulsd  xmm7,xmm6
7:	movsd  xmm8,QWORD PTR [r9+0x18]
d:	subsd  xmm8,xmm7
2:	movsd  QWORD PTR [r9+0x18],xmm8
8:	movaps xmm7,xmm3
b:	mulsd  xmm7,xmm6
f:	movsd  xmm8,QWORD PTR [r9+0x20]
5:	subsd  xmm8,xmm7
a:	movsd  QWORD PTR [r9+0x20],xmm8
0:	movaps xmm7,xmm4
3:	mulsd  xmm7,xmm6
7:	movsd  xmm6,QWORD PTR [r9+0x28]
d:	subsd  xmm6,xmm7
1:	movsd  QWORD PTR [r9+0x28],xmm6
7:	mulsd  xmm2,xmm5
b:	movsd  xmm6,QWORD PTR [r8+0x18]
1:	addsd  xmm6,xmm2
5:	movsd  QWORD PTR [r8+0x18],xmm6
b:	mulsd  xmm3,xmm5
f:	movsd  xmm2,QWORD PTR [r8+0x20]
5:	addsd  xmm2,xmm3
9:	movsd  QWORD PTR [r8+0x20],xmm2
f:	mulsd  xmm4,xmm5
3:	movsd  xmm2,QWORD PTR [r8+0x28]
9:	addsd  xmm2,xmm4
d:	movsd  QWORD PTR [r8+0x28],xmm2
3:	add    rbx,0x1
7:	cmp    rbx,rsi
a:	jl     1400024f4 <main__advance+0xc4>
0:	add    r12,0x1
4:	cmp    r12,rsi
7:	jl     1400024de <main__advance+0xae>
d:	mov    rcx,r13
0:	call   140017a50 <brine_arr_unique>
5:	mov    r8,QWORD PTR [r13+0x0]
9:	mov    rbx,QWORD PTR [r8+0x30]
d:	xor    r9d,r9d
0:	jmp    14000268b <main__advance+0x25b>
5:	imul   r8,r9,0x38
c:	add    r8,rbx
f:	movsd  xmm2,QWORD PTR [r8+0x18]
5:	movaps xmm3,xmm9
9:	mulsd  xmm3,xmm2
d:	movsd  xmm2,QWORD PTR [r8]
2:	addsd  xmm2,xmm3
6:	movsd  QWORD PTR [r8],xmm2
b:	movsd  xmm2,QWORD PTR [r8+0x20]
1:	movaps xmm3,xmm9
5:	mulsd  xmm3,xmm2
9:	movsd  xmm2,QWORD PTR [r8+0x8]
f:	addsd  xmm2,xmm3
3:	movsd  QWORD PTR [r8+0x8],xmm2
9:	movsd  xmm2,QWORD PTR [r8+0x28]
f:	movaps xmm3,xmm9
3:	mulsd  xmm3,xmm2
7:	movsd  xmm2,QWORD PTR [r8+0x10]
d:	addsd  xmm2,xmm3
1:	movsd  QWORD PTR [r8+0x10],xmm2
7:	add    r9,0x1
b:	cmp    r9,rsi
e:	jl     140002625 <main__advance+0x1f5>
0:	movups xmm6,XMMWORD PTR [rbp-0x260]
7:	movups xmm7,XMMWORD PTR [rbp-0x270]
e:	movups xmm8,XMMWORD PTR [rbp-0x280]
6:	movups xmm9,XMMWORD PTR [rbp-0x290]
e:	lea    rsp,[rbp-0x28]
2:	pop    r13
4:	pop    r12
6:	pop    rdi
7:	pop    rsi
8:	pop    rbx
9:	pop    rbp
a:	ret
b:	int3
c:	int3
d:	int3
e:	int3
f:	int3

026c0 <main__main>:
0:	push   rbp
1:	push   rbx
2:	sub    rsp,0x8
6:	lea    rbp,[rsp+0x10]
b:	sub    rsp,0xc0
2:	call   140001790 <main__planets>
7:	mov    r8,rax
a:	mov    QWORD PTR [rbp-0x30],r8
e:	lea    rcx,[rbp-0x48]
2:	call   14001a780 <brine_sb_init>
7:	mov    rbx,QWORD PTR [rbp-0x30]
b:	mov    rcx,rbx
e:	call   140001e10 <main__energy>
3:	movsd  QWORD PTR [rbp-0x18],xmm0
8:	lea    rcx,[rbp-0x48]
c:	movsd  xmm1,QWORD PTR [rbp-0x18]
1:	mov    r8d,0x9
7:	mov    r9d,0x66
d:	call   14001dcc0 <brine_sb_fmt_f64>
2:	lea    rcx,[rbp-0x48]
6:	call   14001dff0 <brine_sb_finish>
b:	mov    rbx,rax
e:	lea    rcx,[rbp-0x60]
2:	call   14001a780 <brine_sb_init>
7:	lea    rcx,[rbp-0x60]
b:	mov    rdx,rbx
e:	call   14001b550 <brine_sb_str>
3:	lea    rcx,[rbp-0x60]
7:	lea    rdx,[rip+0x3c927]        # 14003f065 <br_caf63c74c8601c8dd>
e:	mov    r8d,0x1
4:	call   14001a830 <brine_sb_cat>
9:	lea    rcx,[rbp-0x60]
d:	call   14001f670 <brine_out_sb>
2:	cmp    QWORD PTR [rbx],0x0
6:	jl     14000277c <main__main+0xbc>
c:	cmp    DWORD PTR [rip+0x4e91d],0x0        # 140051080 <brine_mt>
3:	jne    14000276a <main__main+0xaa>
5:	dec    QWORD PTR [rbx]
8:	jmp    14000276e <main__main+0xae>
a:	lock dec QWORD PTR [rbx]
e:	jne    14000277c <main__main+0xbc>
4:	mov    rcx,rbx
7:	call   140013fd0 <brine_str_free>
c:	xor    ebx,ebx
e:	jmp    140002798 <main__main+0xd8>
3:	lea    rcx,[rbp-0x30]
7:	movsd  xmm1,QWORD PTR [rip+0x3c9e1]        # 14003f170 <__brx_f33>
f:	call   140002430 <main__advance>
4:	add    rbx,0x1
8:	cmp    rbx,0x1312d00
f:	jl     140002783 <main__main+0xc3>
1:	lea    rcx,[rbp-0x80]
5:	call   14001a780 <brine_sb_init>
a:	mov    rbx,QWORD PTR [rbp-0x30]
e:	mov    rcx,rbx
1:	call   140001e10 <main__energy>
6:	movsd  QWORD PTR [rbp-0x28],xmm0
b:	lea    rcx,[rbp-0x80]
f:	movsd  xmm1,QWORD PTR [rbp-0x28]
4:	mov    r8d,0x9
a:	mov    r9d,0x66
0:	call   14001dcc0 <brine_sb_fmt_f64>
5:	lea    rcx,[rbp-0x80]
9:	call   14001dff0 <brine_sb_finish>
e:	mov    rbx,rax
1:	lea    rcx,[rbp-0x98]
8:	call   14001a780 <brine_sb_init>
d:	lea    rcx,[rbp-0x98]
4:	mov    rdx,rbx
7:	call   14001b550 <brine_sb_str>
c:	lea    rcx,[rbp-0x98]
3:	lea    rdx,[rip+0x3c85b]        # 14003f065 <br_caf63c74c8601c8dd>
a:	mov    r8d,0x1
0:	call   14001a830 <brine_sb_cat>
5:	lea    rcx,[rbp-0x98]
c:	call   14001f670 <brine_out_sb>
1:	cmp    QWORD PTR [rbx],0x0
5:	jl     14000284b <main__main+0x18b>
b:	cmp    DWORD PTR [rip+0x4e84e],0x0        # 140051080 <brine_mt>
2:	jne    140002839 <main__main+0x179>
4:	dec    QWORD PTR [rbx]
7:	jmp    14000283d <main__main+0x17d>
9:	lock dec QWORD PTR [rbx]
d:	jne    14000284b <main__main+0x18b>
3:	mov    rcx,rbx
6:	call   140013fd0 <brine_str_free>
b:	mov    rbx,QWORD PTR [rbp-0x30]
f:	cmp    DWORD PTR [rip+0x4e82a],0x0        # 140051080 <brine_mt>
6:	jne    14000285d <main__main+0x19d>
8:	dec    QWORD PTR [rbx]
b:	jmp    140002861 <main__main+0x1a1>
d:	lock dec QWORD PTR [rbx]
1:	jne    14000286f <main__main+0x1af>
7:	mov    rcx,rbx
a:	call   140014690 <brine_arr_free>
f:	lea    rsp,[rbp-0x8]
3:	pop    rbx
4:	pop    rbp
5:	ret
6:	int3
7:	int3
8:	int3
9:	int3
a:	int3
b:	int3
c:	int3
d:	int3
e:	int3
f:	int3

