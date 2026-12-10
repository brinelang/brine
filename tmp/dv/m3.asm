01760 <__brx_text>:
0:	push   rbp
1:	push   rbx
2:	push   rsi
3:	push   rdi
4:	push   r12
6:	push   r13
8:	push   r14
a:	push   r15
c:	sub    rsp,0x8
0:	lea    rbp,[rsp+0x40]
5:	sub    rsp,0x650
c:	movups XMMWORD PTR [rbp-0x5d0],xmm6
3:	movups XMMWORD PTR [rbp-0x5e0],xmm7
a:	movups XMMWORD PTR [rbp-0x5f0],xmm8
2:	movups XMMWORD PTR [rbp-0x600],xmm9
a:	movups XMMWORD PTR [rbp-0x610],xmm10
2:	movups XMMWORD PTR [rbp-0x620],xmm11
a:	movups XMMWORD PTR [rbp-0x630],xmm12
2:	movups XMMWORD PTR [rbp-0x640],xmm13
a:	movups XMMWORD PTR [rbp-0x650],xmm14
2:	movups XMMWORD PTR [rbp-0x660],xmm15
a:	xorps  xmm0,xmm0
d:	mov    eax,0xfa0
2:	cvtsi2sd xmm0,rax
7:	movsd  QWORD PTR [rbp-0x70],xmm0
c:	mov    QWORD PTR [rbp-0x48],0x0
4:	xor    r8d,r8d
7:	xor    esi,esi
9:	xor    r12d,r12d
c:	xor    r13d,r13d
f:	xor    ebx,ebx
1:	jmp    140001f82 <__brx_text+0x822>
6:	xorps  xmm0,xmm0
9:	cvtsi2sd xmm0,QWORD PTR [rbp-0x48]
f:	movaps xmm2,xmm0
2:	movsd  xmm3,QWORD PTR [rip+0x3c866]        # 14003e070 <__brx_f0>
a:	mulsd  xmm3,xmm2
e:	movaps xmm10,xmm3
2:	divsd  xmm10,QWORD PTR [rbp-0x70]
8:	subsd  xmm10,QWORD PTR [rip+0x3c857]        # 14003e078 <__brx_f1>
1:	xor    edi,edi
3:	mov    QWORD PTR [rbp-0x88],r8
a:	mov    QWORD PTR [rbp-0x90],rsi
1:	mov    QWORD PTR [rbp-0x98],r12
8:	mov    QWORD PTR [rbp-0xa0],r13
f:	mov    QWORD PTR [rbp-0xa8],rbx
6:	jmp    140001e64 <__brx_text+0x704>
b:	mov    rax,rdi
e:	mov    r8,rax
1:	mov    r9d,0xfa0
7:	sub    r9,r8
a:	cmp    r9,0x4
e:	jb     140001e71 <__brx_text+0x711>
4:	mov    r8,rdi
7:	add    r8,0x1
b:	mov    r9,rdi
e:	add    r9,0x2
2:	mov    rbx,rdi
5:	add    rbx,0x3
9:	xorps  xmm0,xmm0
c:	mov    rax,rdi
f:	cvtsi2sd xmm0,rax
4:	movaps xmm2,xmm0
7:	movsd  xmm3,QWORD PTR [rip+0x3c7e1]        # 14003e070 <__brx_f0>
f:	mulsd  xmm3,xmm2
3:	divsd  xmm3,QWORD PTR [rbp-0x70]
8:	movaps xmm0,xmm3
b:	subsd  xmm0,QWORD PTR [rip+0x3c7dd]        # 14003e080 <__brx_f2>
3:	movsd  QWORD PTR [rbp-0xd8],xmm0
b:	xorps  xmm0,xmm0
e:	mov    rax,r8
1:	cvtsi2sd xmm0,rax
6:	movaps xmm2,xmm0
9:	movsd  xmm3,QWORD PTR [rip+0x3c7af]        # 14003e070 <__brx_f0>
1:	mulsd  xmm3,xmm2
5:	divsd  xmm3,QWORD PTR [rbp-0x70]
a:	movaps xmm0,xmm3
d:	subsd  xmm0,QWORD PTR [rip+0x3c7ab]        # 14003e080 <__brx_f2>
5:	movsd  QWORD PTR [rbp-0xf8],xmm0
d:	xorps  xmm0,xmm0
0:	mov    rax,r9
3:	cvtsi2sd xmm0,rax
8:	movaps xmm2,xmm0
b:	movsd  xmm3,QWORD PTR [rip+0x3c77d]        # 14003e070 <__brx_f0>
3:	mulsd  xmm3,xmm2
7:	divsd  xmm3,QWORD PTR [rbp-0x70]
c:	movaps xmm0,xmm3
f:	subsd  xmm0,QWORD PTR [rip+0x3c779]        # 14003e080 <__brx_f2>
7:	movsd  QWORD PTR [rbp-0x118],xmm0
f:	xorps  xmm0,xmm0
2:	mov    rax,rbx
5:	cvtsi2sd xmm0,rax
a:	movaps xmm2,xmm0
d:	movsd  xmm3,QWORD PTR [rip+0x3c74b]        # 14003e070 <__brx_f0>
5:	mulsd  xmm3,xmm2
9:	divsd  xmm3,QWORD PTR [rbp-0x70]
e:	movaps xmm0,xmm3
1:	subsd  xmm0,QWORD PTR [rip+0x3c747]        # 14003e080 <__brx_f2>
9:	movsd  QWORD PTR [rbp-0x138],xmm0
1:	mov    r8d,0x1
7:	mov    r9d,0x1
d:	mov    ebx,0x1
2:	mov    esi,0x1
7:	movsd  xmm2,QWORD PTR [rip+0x3c729]        # 14003e088 <__brx_f3>
f:	movsd  xmm3,QWORD PTR [rip+0x3c721]        # 14003e088 <__brx_f3>
7:	movsd  xmm4,QWORD PTR [rip+0x3c719]        # 14003e088 <__brx_f3>
f:	movsd  xmm5,QWORD PTR [rip+0x3c711]        # 14003e088 <__brx_f3>
7:	movsd  xmm6,QWORD PTR [rip+0x3c709]        # 14003e088 <__brx_f3>
f:	movsd  xmm7,QWORD PTR [rip+0x3c701]        # 14003e088 <__brx_f3>
7:	movsd  xmm8,QWORD PTR [rip+0x3c6f8]        # 14003e088 <__brx_f3>
0:	movsd  xmm9,QWORD PTR [rip+0x3c6ef]        # 14003e088 <__brx_f3>
9:	xor    r12d,r12d
c:	xor    r13d,r13d
f:	xor    r14d,r14d
2:	xor    r15d,r15d
5:	mov    QWORD PTR [rbp-0x180],0x1
0:	mov    QWORD PTR [rbp-0x188],0x1
b:	mov    QWORD PTR [rbp-0x190],0x1
6:	mov    QWORD PTR [rbp-0x198],0x1
1:	jmp    140001d2f <__brx_text+0x5cf>
6:	movaps xmm11,xmm2
a:	mulsd  xmm11,xmm2
f:	movaps xmm12,xmm6
3:	mulsd  xmm12,xmm6
8:	subsd  xmm11,xmm12
d:	addsd  xmm11,QWORD PTR [rbp-0xd8]
6:	movaps xmm12,xmm3
a:	mulsd  xmm12,xmm3
f:	movaps xmm13,xmm7
3:	mulsd  xmm13,xmm7
8:	subsd  xmm12,xmm13
d:	addsd  xmm12,QWORD PTR [rbp-0xf8]
6:	movaps xmm13,xmm4
a:	mulsd  xmm13,xmm4
f:	movaps xmm14,xmm8
3:	mulsd  xmm14,xmm8
8:	subsd  xmm13,xmm14
d:	addsd  xmm13,QWORD PTR [rbp-0x118]
6:	movaps xmm14,xmm5
a:	mulsd  xmm14,xmm5
f:	movaps xmm15,xmm9
3:	mulsd  xmm15,xmm9
8:	subsd  xmm14,xmm15
d:	addsd  xmm14,QWORD PTR [rbp-0x138]
6:	movsd  xmm15,QWORD PTR [rip+0x3c611]        # 14003e070 <__brx_f0>
f:	mulsd  xmm15,xmm2
4:	mulsd  xmm15,xmm6
9:	addsd  xmm15,xmm10
e:	test   r8b,r8b
1:	je     140002032 <__brx_text+0x8d2>
7:	movaps xmm6,xmm15
b:	movsd  xmm15,QWORD PTR [rip+0x3c5ec]        # 14003e070 <__brx_f0>
4:	mulsd  xmm15,xmm3
9:	mulsd  xmm15,xmm7
e:	addsd  xmm15,xmm10
3:	test   r9b,r9b
6:	je     140002037 <__brx_text+0x8d7>
c:	movaps xmm7,xmm15
0:	movsd  xmm15,QWORD PTR [rip+0x3c5c7]        # 14003e070 <__brx_f0>
9:	mulsd  xmm15,xmm4
e:	mulsd  xmm15,xmm8
3:	addsd  xmm15,xmm10
8:	test   bl,bl
a:	je     14000203c <__brx_text+0x8dc>
0:	movaps xmm8,xmm15
4:	movsd  xmm15,QWORD PTR [rip+0x3c5a3]        # 14003e070 <__brx_f0>
d:	mulsd  xmm15,xmm5
2:	mulsd  xmm15,xmm9
7:	addsd  xmm15,xmm10
c:	test   sil,sil
f:	je     140002041 <__brx_text+0x8e1>
5:	movaps xmm9,xmm15
9:	test   r8b,r8b
c:	je     140002046 <__brx_text+0x8e6>
2:	movaps xmm2,xmm11
6:	test   r9b,r9b
9:	je     14000204b <__brx_text+0x8eb>
f:	movaps xmm3,xmm12
3:	test   bl,bl
5:	je     140002050 <__brx_text+0x8f0>
b:	movaps xmm4,xmm13
f:	test   sil,sil
2:	je     140002055 <__brx_text+0x8f5>
8:	movaps xmm5,xmm14
c:	movaps xmm11,xmm2
0:	mulsd  xmm11,xmm2
5:	movaps xmm12,xmm6
9:	mulsd  xmm12,xmm6
e:	addsd  xmm11,xmm12
3:	ucomisd xmm11,QWORD PTR [rip+0x3c554]        # 14003e090 <__brx_f4>
c:	seta   al
f:	movzx  eax,al
2:	and    rax,r8
5:	mov    QWORD PTR [rbp-0x318],rax
c:	movaps xmm11,xmm3
0:	mulsd  xmm11,xmm3
5:	movaps xmm12,xmm7
9:	mulsd  xmm12,xmm7
e:	addsd  xmm11,xmm12
3:	ucomisd xmm11,QWORD PTR [rip+0x3c524]        # 14003e090 <__brx_f4>
c:	seta   al
f:	movzx  eax,al
2:	and    rax,r9
5:	mov    QWORD PTR [rbp-0x340],rax
c:	movaps xmm11,xmm4
0:	mulsd  xmm11,xmm4
5:	movaps xmm12,xmm8
9:	mulsd  xmm12,xmm8
e:	addsd  xmm11,xmm12
3:	ucomisd xmm11,QWORD PTR [rip+0x3c4f4]        # 14003e090 <__brx_f4>
c:	seta   al
f:	movzx  eax,al
2:	and    rax,rbx
5:	mov    QWORD PTR [rbp-0x368],rax
c:	movaps xmm11,xmm5
0:	mulsd  xmm11,xmm5
5:	movaps xmm12,xmm9
9:	mulsd  xmm12,xmm9
e:	addsd  xmm11,xmm12
3:	ucomisd xmm11,QWORD PTR [rip+0x3c4c4]        # 14003e090 <__brx_f4>
c:	seta   al
f:	movzx  eax,al
2:	and    rax,rsi
5:	mov    QWORD PTR [rbp-0x390],rax
c:	cmp    BYTE PTR [rbp-0x318],0x0
3:	je     14000205a <__brx_text+0x8fa>
9:	mov    QWORD PTR [rbp-0x398],0x0
4:	cmp    BYTE PTR [rbp-0x340],0x0
b:	je     14000206d <__brx_text+0x90d>
1:	mov    QWORD PTR [rbp-0x3a0],0x0
c:	cmp    BYTE PTR [rbp-0x368],0x0
3:	je     140002080 <__brx_text+0x920>
9:	mov    QWORD PTR [rbp-0x3a8],0x0
4:	cmp    BYTE PTR [rbp-0x390],0x0
b:	je     140002093 <__brx_text+0x933>
1:	mov    QWORD PTR [rbp-0x3b0],0x0
c:	mov    rax,QWORD PTR [rbp-0x318]
3:	xor    eax,0x1
6:	and    rax,r8
9:	mov    QWORD PTR [rbp-0x3c0],rax
0:	mov    rax,QWORD PTR [rbp-0x340]
7:	xor    eax,0x1
a:	and    rax,r9
d:	mov    QWORD PTR [rbp-0x3d0],rax
4:	mov    rax,QWORD PTR [rbp-0x368]
b:	xor    eax,0x1
e:	and    rax,rbx
1:	mov    QWORD PTR [rbp-0x3e0],rax
8:	mov    rax,QWORD PTR [rbp-0x390]
f:	xor    eax,0x1
2:	and    rax,rsi
5:	mov    QWORD PTR [rbp-0x3f0],rax
c:	and    r8,QWORD PTR [rbp-0x3c0]
3:	and    r9,QWORD PTR [rbp-0x3d0]
a:	and    rbx,QWORD PTR [rbp-0x3e0]
1:	and    rsi,QWORD PTR [rbp-0x3f0]
8:	test   r8b,r8b
b:	je     1400020a6 <__brx_text+0x946>
1:	add    r12,0x1
5:	test   r9b,r9b
8:	je     1400020ab <__brx_text+0x94b>
e:	add    r13,0x1
2:	test   bl,bl
4:	je     1400020b0 <__brx_text+0x950>
a:	add    r14,0x1
e:	test   sil,sil
1:	je     1400020b5 <__brx_text+0x955>
7:	add    r15,0x1
b:	mov    r8,QWORD PTR [rbp-0x3c0]
2:	mov    r9,QWORD PTR [rbp-0x3d0]
9:	mov    rbx,QWORD PTR [rbp-0x3e0]
0:	mov    rsi,QWORD PTR [rbp-0x3f0]
7:	mov    rax,QWORD PTR [rbp-0x398]
e:	mov    QWORD PTR [rbp-0x180],rax
5:	mov    rax,QWORD PTR [rbp-0x3a0]
c:	mov    QWORD PTR [rbp-0x188],rax
3:	mov    rax,QWORD PTR [rbp-0x3a8]
a:	mov    QWORD PTR [rbp-0x190],rax
1:	mov    rax,QWORD PTR [rbp-0x3b0]
8:	mov    QWORD PTR [rbp-0x198],rax
f:	cmp    r12,0x32
3:	setl   al
6:	movzx  eax,al
9:	and    r8,rax
c:	cmp    r13,0x32
0:	setl   al
3:	movzx  eax,al
6:	and    r9,rax
9:	cmp    r14,0x32
d:	setl   al
0:	movzx  eax,al
3:	and    rbx,rax
6:	cmp    r15,0x32
a:	setl   al
d:	movzx  eax,al
0:	and    rsi,rax
3:	mov    rax,r8
6:	or     rax,r9
9:	or     rax,rbx
c:	or     rax,rsi
f:	test   al,al
1:	jne    1400019d6 <__brx_text+0x276>
7:	cmp    BYTE PTR [rbp-0x180],0x0
e:	je     1400020ba <__brx_text+0x95a>
4:	mov    r12d,0x1
a:	mov    r8d,0x1
0:	cmp    BYTE PTR [rbp-0x188],0x0
7:	je     1400020c9 <__brx_text+0x969>
d:	mov    r13d,0x1
3:	mov    r9d,0x1
9:	cmp    BYTE PTR [rbp-0x190],0x0
0:	je     1400020d8 <__brx_text+0x978>
6:	mov    r14d,0x1
c:	mov    ebx,0x1
1:	cmp    BYTE PTR [rbp-0x198],0x0
8:	je     1400020e7 <__brx_text+0x987>
e:	mov    r15d,0x1
4:	mov    esi,0x1
9:	test   r12b,r12b
c:	je     1400020f6 <__brx_text+0x996>
2:	mov    rax,QWORD PTR [rbp-0xa8]
9:	add    rax,r8
c:	jo     14000211b <__brx_text+0x9bb>
2:	mov    r12,rax
5:	test   r13b,r13b
8:	je     140002102 <__brx_text+0x9a2>
e:	mov    rax,r12
1:	add    rax,r9
4:	jo     140002131 <__brx_text+0x9d1>
a:	mov    r12,rax
d:	test   r14b,r14b
0:	je     140002107 <__brx_text+0x9a7>
6:	mov    rax,r12
9:	add    rax,rbx
c:	jo     140002147 <__brx_text+0x9e7>
2:	mov    r12,rax
5:	test   r15b,r15b
8:	je     14000210c <__brx_text+0x9ac>
e:	mov    rax,r12
1:	add    rax,rsi
4:	jo     14000215d <__brx_text+0x9fd>
a:	mov    r12,rax
d:	add    rdi,0x4
1:	mov    QWORD PTR [rbp-0x88],r8
8:	mov    QWORD PTR [rbp-0x90],r9
f:	mov    QWORD PTR [rbp-0x98],rbx
6:	mov    QWORD PTR [rbp-0xa0],rsi
d:	mov    QWORD PTR [rbp-0xa8],r12
4:	cmp    rdi,0xfa0
b:	jl     14000184b <__brx_text+0xeb>
1:	mov    r8,rdi
4:	mov    r9,QWORD PTR [rbp-0xa8]
b:	jmp    140001f2d <__brx_text+0x7cd>
0:	xorps  xmm0,xmm0
3:	mov    rax,r8
6:	cvtsi2sd xmm0,rax
b:	movaps xmm2,xmm0
e:	movsd  xmm3,QWORD PTR [rip+0x3c1da]        # 14003e070 <__brx_f0>
6:	mulsd  xmm3,xmm2
a:	divsd  xmm3,QWORD PTR [rbp-0x70]
f:	movaps xmm5,xmm3
2:	subsd  xmm5,QWORD PTR [rip+0x3c1d6]        # 14003e080 <__brx_f2>
a:	movsd  xmm2,QWORD PTR [rip+0x3c1d6]        # 14003e088 <__brx_f3>
2:	movsd  xmm3,QWORD PTR [rip+0x3c1ce]        # 14003e088 <__brx_f3>
a:	xor    ebx,ebx
c:	jmp    140001f46 <__brx_text+0x7e6>
1:	movaps xmm4,xmm2
4:	mulsd  xmm4,xmm2
8:	movaps xmm6,xmm3
b:	mulsd  xmm6,xmm3
f:	subsd  xmm4,xmm6
3:	addsd  xmm4,xmm5
7:	movsd  xmm6,QWORD PTR [rip+0x3c191]        # 14003e070 <__brx_f0>
f:	mulsd  xmm6,xmm2
3:	mulsd  xmm6,xmm3
7:	movaps xmm3,xmm6
a:	addsd  xmm3,xmm10
f:	movaps xmm2,xmm4
2:	mulsd  xmm2,xmm4
6:	movaps xmm6,xmm3
9:	mulsd  xmm6,xmm3
d:	addsd  xmm2,xmm6
1:	ucomisd xmm2,QWORD PTR [rip+0x3c187]        # 14003e090 <__brx_f4>
9:	jbe    140001f3f <__brx_text+0x7df>
f:	xor    ebx,ebx
1:	test   bl,bl
3:	je     140001f55 <__brx_text+0x7f5>
9:	mov    rax,r9
c:	add    rax,0x1
0:	jo     140002173 <__brx_text+0xa13>
6:	mov    r9,rax
9:	add    r8,0x1
d:	cmp    r8,0xfa0
4:	jge    140001f57 <__brx_text+0x7f7>
a:	jmp    140001e80 <__brx_text+0x720>
f:	add    rbx,0x1
3:	movaps xmm2,xmm4
6:	cmp    rbx,0x32
a:	jge    140002111 <__brx_text+0x9b1>
0:	jmp    140001ec1 <__brx_text+0x761>
5:	jmp    140001f29 <__brx_text+0x7c9>
7:	mov    r8,QWORD PTR [rbp-0x48]
b:	add    r8,0x1
f:	mov    QWORD PTR [rbp-0x48],r8
3:	mov    r8,QWORD PTR [rbp-0x88]
a:	mov    rsi,QWORD PTR [rbp-0x90]
1:	mov    r12,QWORD PTR [rbp-0x98]
8:	mov    r13,QWORD PTR [rbp-0xa0]
f:	mov    rbx,r9
2:	mov    rax,QWORD PTR [rbp-0x48]
6:	cmp    rax,0xfa0
d:	jl     1400017f6 <__brx_text+0x96>
3:	lea    rcx,[rbp-0x5c0]
a:	call   140018d40 <brine_sb_init>
f:	lea    rcx,[rbp-0x5c0]
6:	mov    rdx,rbx
9:	call   14001a180 <brine_sb_i64>
e:	lea    rcx,[rbp-0x5c0]
5:	lea    rdx,[rip+0x3c0ae]        # 14003e06a <br_caf63c74c8601c8dd>
c:	mov    r8d,0x1
2:	call   140018df0 <brine_sb_cat>
7:	lea    rcx,[rbp-0x5c0]
e:	call   14001dc30 <brine_out_sb>
3:	movups xmm6,XMMWORD PTR [rbp-0x5d0]
a:	movups xmm7,XMMWORD PTR [rbp-0x5e0]
1:	movups xmm8,XMMWORD PTR [rbp-0x5f0]
9:	movups xmm9,XMMWORD PTR [rbp-0x600]
1:	movups xmm10,XMMWORD PTR [rbp-0x610]
9:	movups xmm11,XMMWORD PTR [rbp-0x620]
1:	movups xmm12,XMMWORD PTR [rbp-0x630]
9:	movups xmm13,XMMWORD PTR [rbp-0x640]
1:	movups xmm14,XMMWORD PTR [rbp-0x650]
9:	movups xmm15,XMMWORD PTR [rbp-0x660]
1:	lea    rsp,[rbp-0x38]
5:	pop    r15
7:	pop    r14
9:	pop    r13
b:	pop    r12
d:	pop    rdi
e:	pop    rsi
f:	pop    rbx
0:	pop    rbp
1:	ret
2:	jmp    140001a7b <__brx_text+0x31b>
7:	jmp    140001aa0 <__brx_text+0x340>
c:	jmp    140001ac4 <__brx_text+0x364>
1:	jmp    140001ae9 <__brx_text+0x389>
6:	jmp    140001af6 <__brx_text+0x396>
b:	jmp    140001b03 <__brx_text+0x3a3>
0:	jmp    140001b0f <__brx_text+0x3af>
5:	jmp    140001b1c <__brx_text+0x3bc>
a:	mov    rax,QWORD PTR [rbp-0x180]
1:	mov    QWORD PTR [rbp-0x398],rax
8:	jmp    140001bf4 <__brx_text+0x494>
d:	mov    rax,QWORD PTR [rbp-0x188]
4:	mov    QWORD PTR [rbp-0x3a0],rax
b:	jmp    140001c0c <__brx_text+0x4ac>
0:	mov    rax,QWORD PTR [rbp-0x190]
7:	mov    QWORD PTR [rbp-0x3a8],rax
e:	jmp    140001c24 <__brx_text+0x4c4>
3:	mov    rax,QWORD PTR [rbp-0x198]
a:	mov    QWORD PTR [rbp-0x3b0],rax
1:	jmp    140001c3c <__brx_text+0x4dc>
6:	jmp    140001cb5 <__brx_text+0x555>
b:	jmp    140001cc2 <__brx_text+0x562>
0:	jmp    140001cce <__brx_text+0x56e>
5:	jmp    140001cdb <__brx_text+0x57b>
a:	xor    r12d,r12d
d:	mov    r8,QWORD PTR [rbp-0x88]
4:	jmp    140001d90 <__brx_text+0x630>
9:	xor    r13d,r13d
c:	mov    r9,QWORD PTR [rbp-0x90]
3:	jmp    140001da9 <__brx_text+0x649>
8:	xor    r14d,r14d
b:	mov    rbx,QWORD PTR [rbp-0x98]
2:	jmp    140001dc1 <__brx_text+0x661>
7:	xor    r15d,r15d
a:	mov    rsi,QWORD PTR [rbp-0xa0]
1:	jmp    140001dd9 <__brx_text+0x679>
6:	mov    r12,QWORD PTR [rbp-0xa8]
d:	jmp    140001df5 <__brx_text+0x695>
2:	jmp    140001e0d <__brx_text+0x6ad>
7:	jmp    140001e25 <__brx_text+0x6c5>
c:	jmp    140001e3d <__brx_text+0x6dd>
1:	mov    ebx,0x1
6:	jmp    140001f11 <__brx_text+0x7b1>
b:	lea    r11,[rip+0x3bf2e]        # 14003e050 <br_c1f081283c9b6417f>
2:	lea    rcx,[rip+0x3bf6f]        # 14003e098 <__brx_ovf_addition>
9:	mov    rdx,r11
c:	call   14000ed90 <brine_panic_ovf>
1:	lea    r11,[rip+0x3bf18]        # 14003e050 <br_c1f081283c9b6417f>
8:	lea    rcx,[rip+0x3bf59]        # 14003e098 <__brx_ovf_addition>
f:	mov    rdx,r11
2:	call   14000ed90 <brine_panic_ovf>
7:	lea    r11,[rip+0x3bf02]        # 14003e050 <br_c1f081283c9b6417f>
e:	lea    rcx,[rip+0x3bf43]        # 14003e098 <__brx_ovf_addition>
5:	mov    rdx,r11
8:	call   14000ed90 <brine_panic_ovf>
d:	lea    r11,[rip+0x3beec]        # 14003e050 <br_c1f081283c9b6417f>
4:	lea    rcx,[rip+0x3bf2d]        # 14003e098 <__brx_ovf_addition>
b:	mov    rdx,r11
e:	call   14000ed90 <brine_panic_ovf>
3:	lea    r11,[rip+0x3bed6]        # 14003e050 <br_c1f081283c9b6417f>
a:	lea    rcx,[rip+0x3bf17]        # 14003e098 <__brx_ovf_addition>
1:	mov    rdx,r11
4:	call   14000ed90 <brine_panic_ovf>
9:	int3
a:	int3
b:	int3
c:	int3
d:	int3
e:	int3
f:	int3

