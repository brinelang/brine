0:	push   rbp
1:	mov    rbp,rsp
4:	sub    rsp,0x380
b:	movups XMMWORD PTR [rbp-0x10],xmm6
f:	movups XMMWORD PTR [rbp-0x20],xmm7
3:	movups XMMWORD PTR [rbp-0x30],xmm8
8:	movups XMMWORD PTR [rbp-0x40],xmm9
d:	movups XMMWORD PTR [rbp-0x50],xmm10
2:	movups XMMWORD PTR [rbp-0x60],xmm11
7:	movups XMMWORD PTR [rbp-0x70],xmm12
c:	movups XMMWORD PTR [rbp-0x80],xmm13
1:	movups XMMWORD PTR [rbp-0x90],xmm14
9:	movups XMMWORD PTR [rbp-0xa0],xmm15
1:	movsd  xmm0,QWORD PTR [rcx+0x10]
6:	movhpd xmm0,QWORD PTR [rcx+0x48]
b:	movapd xmm2,xmm0
f:	shufpd xmm2,xmm0,0x0
4:	movsd  xmm3,QWORD PTR [rcx+0x80]
c:	movhpd xmm3,QWORD PTR [rcx+0xb8]
4:	movapd xmm4,xmm0
8:	shufpd xmm4,xmm3,0x1
d:	movapd xmm5,xmm2
1:	subpd  xmm5,xmm4
5:	movsd  xmm6,QWORD PTR [rcx+0xf0]
d:	movapd xmm7,xmm3
1:	shufpd xmm7,xmm6,0x1
6:	subpd  xmm2,xmm7
a:	movapd xmm7,xmm0
e:	shufpd xmm7,xmm0,0x3
3:	subpd  xmm7,xmm3
7:	movapd xmm8,xmm6
c:	shufpd xmm8,xmm3,0x2
2:	subpd  xmm4,xmm8
7:	movapd xmm8,xmm6
c:	shufpd xmm8,xmm6,0x0
2:	movapd xmm9,xmm3
7:	subpd  xmm9,xmm8
c:	movsd  xmm8,QWORD PTR [rcx+0x8]
2:	movhpd xmm8,QWORD PTR [rcx+0x40]
8:	movapd xmm10,xmm8
d:	shufpd xmm10,xmm8,0x0
3:	movsd  xmm11,QWORD PTR [rcx+0x78]
9:	movhpd xmm11,QWORD PTR [rcx+0xb0]
2:	movapd xmm12,xmm8
7:	shufpd xmm12,xmm11,0x1
d:	movapd xmm13,xmm10
2:	subpd  xmm13,xmm12
7:	movsd  xmm14,QWORD PTR [rcx+0xe8]
0:	movapd xmm15,xmm11
5:	shufpd xmm15,xmm14,0x1
b:	subpd  xmm10,xmm15
0:	movapd xmm15,xmm8
5:	shufpd xmm15,xmm8,0x3
b:	subpd  xmm15,xmm11
0:	movapd xmm8,xmm14
5:	shufpd xmm8,xmm11,0x2
b:	subpd  xmm12,xmm8
0:	movapd xmm8,xmm14
5:	shufpd xmm8,xmm14,0x0
b:	movapd xmm14,xmm11
0:	subpd  xmm14,xmm8
5:	movsd  xmm8,QWORD PTR [rcx]
a:	movhpd xmm8,QWORD PTR [rcx+0x38]
0:	movapd xmm11,xmm8
5:	shufpd xmm11,xmm8,0x0
b:	movsd  xmm6,QWORD PTR [rcx+0x70]
0:	movhpd xmm6,QWORD PTR [rcx+0xa8]
8:	movapd xmm3,xmm8
d:	shufpd xmm3,xmm6,0x1
2:	movapd xmm0,xmm11
7:	subpd  xmm0,xmm3
b:	movapd XMMWORD PTR [rbp-0xb0],xmm1
3:	movsd  xmm1,QWORD PTR [rcx+0xe0]
b:	movapd XMMWORD PTR [rbp-0xc0],xmm0
3:	movapd xmm0,xmm6
7:	shufpd xmm0,xmm1,0x1
c:	subpd  xmm11,xmm0
1:	movapd xmm0,xmm8
6:	shufpd xmm0,xmm8,0x3
c:	subpd  xmm0,xmm6
0:	movapd xmm8,xmm1
5:	shufpd xmm8,xmm6,0x2
b:	subpd  xmm3,xmm8
0:	movapd xmm8,xmm1
5:	shufpd xmm8,xmm1,0x0
b:	movapd xmm1,xmm6
f:	subpd  xmm1,xmm8
4:	movapd xmm8,xmm5
9:	mulpd  xmm8,xmm5
e:	movapd xmm6,xmm2
2:	mulpd  xmm6,xmm2
6:	movapd XMMWORD PTR [rbp-0xd0],xmm5
e:	movapd xmm5,xmm7
2:	mulpd  xmm5,xmm7
6:	movapd XMMWORD PTR [rbp-0xe0],xmm7
e:	movapd xmm7,xmm4
2:	mulpd  xmm7,xmm4
6:	movapd XMMWORD PTR [rbp-0xf0],xmm2
e:	movapd xmm2,xmm9
3:	mulpd  xmm2,xmm9
8:	movapd XMMWORD PTR [rbp-0x100],xmm9
1:	movapd xmm9,xmm13
6:	mulpd  xmm9,xmm13
b:	movapd XMMWORD PTR [rbp-0x110],xmm13
4:	movapd xmm13,xmm10
9:	mulpd  xmm13,xmm10
e:	movapd XMMWORD PTR [rbp-0x120],xmm10
7:	movapd xmm10,xmm15
c:	mulpd  xmm10,xmm15
1:	movapd XMMWORD PTR [rbp-0x130],xmm15
a:	movapd xmm15,xmm12
f:	mulpd  xmm15,xmm12
4:	movapd XMMWORD PTR [rbp-0x140],xmm12
d:	movapd xmm12,xmm14
2:	mulpd  xmm12,xmm14
7:	movapd XMMWORD PTR [rbp-0x150],xmm14
0:	movapd xmm14,XMMWORD PTR [rbp-0xc0]
9:	movapd XMMWORD PTR [rbp-0x160],xmm4
1:	movapd xmm4,xmm14
6:	mulpd  xmm4,xmm14
b:	movapd xmm14,xmm11
0:	mulpd  xmm14,xmm11
5:	movapd XMMWORD PTR [rbp-0x170],xmm11
e:	movapd xmm11,xmm0
3:	mulpd  xmm11,xmm0
8:	movapd XMMWORD PTR [rbp-0x180],xmm0
0:	movapd xmm0,xmm3
4:	mulpd  xmm0,xmm3
8:	movapd XMMWORD PTR [rbp-0x190],xmm3
0:	movapd xmm3,xmm1
4:	mulpd  xmm3,xmm1
8:	addpd  xmm4,xmm9
d:	addpd  xmm14,xmm13
2:	addpd  xmm11,xmm10
7:	addpd  xmm0,xmm15
c:	addpd  xmm3,xmm12
1:	addpd  xmm4,xmm8
6:	addpd  xmm14,xmm6
b:	addpd  xmm11,xmm5
0:	addpd  xmm0,xmm7
4:	addpd  xmm3,xmm2
8:	sqrtpd xmm2,xmm4
c:	sqrtpd xmm5,xmm14
1:	sqrtpd xmm6,xmm11
6:	sqrtpd xmm7,xmm0
a:	sqrtpd xmm8,xmm3
f:	mulpd  xmm4,xmm2
3:	mulpd  xmm14,xmm5
8:	mulpd  xmm11,xmm6
d:	mulpd  xmm0,xmm7
1:	mulpd  xmm3,xmm8
6:	movapd xmm2,XMMWORD PTR [rbp-0xb0]
e:	movapd xmm5,xmm2
2:	shufpd xmm5,xmm2,0x0
7:	movapd xmm6,xmm5
b:	divpd  xmm6,xmm4
f:	movapd xmm4,xmm5
3:	divpd  xmm4,xmm14
8:	movapd xmm7,xmm5
c:	divpd  xmm7,xmm11
1:	movapd xmm8,xmm5
6:	divpd  xmm8,xmm0
b:	movapd xmm0,xmm5
f:	divpd  xmm0,xmm3
3:	movsd  xmm3,QWORD PTR [rcx+0x110]
b:	shufpd xmm3,xmm3,0x0
0:	movapd xmm9,xmm4
5:	shufpd xmm9,xmm8,0x1
b:	mulpd  xmm9,xmm3
0:	mulpd  xmm3,xmm0
4:	movsd  xmm10,QWORD PTR [rcx+0xa0]
d:	movhpd xmm10,QWORD PTR [rcx+0xd8]
6:	movapd xmm11,xmm10
b:	unpckhpd xmm11,xmm10
0:	movapd xmm12,xmm0
5:	unpckhpd xmm12,xmm0
a:	mulsd  xmm11,xmm12
f:	movapd xmm12,xmm10
4:	shufpd xmm12,xmm10,0x3
a:	movapd xmm13,xmm4
f:	shufpd xmm13,xmm7,0x2
5:	mulpd  xmm12,xmm13
a:	movapd xmm13,xmm10
f:	shufpd xmm13,xmm10,0x1
5:	movapd xmm14,xmm8
a:	shufpd xmm14,xmm8,0x3
0:	mulpd  xmm13,xmm14
5:	mulsd  xmm0,xmm10
a:	shufpd xmm10,xmm10,0x0
0:	movapd xmm14,xmm6
5:	shufpd xmm14,xmm7,0x1
b:	mulpd  xmm10,xmm14
0:	movsd  xmm14,QWORD PTR [rcx+0x30]
6:	movhpd xmm14,QWORD PTR [rcx+0x68]
c:	movapd xmm15,xmm14
1:	shufpd xmm15,xmm14,0x3
7:	mulpd  xmm15,xmm7
c:	movapd xmm7,xmm14
1:	unpckhpd xmm7,xmm14
6:	mulsd  xmm7,xmm8
b:	movapd xmm8,xmm14
0:	shufpd xmm8,xmm14,0x1
6:	movapd xmm2,xmm6
a:	shufpd xmm2,xmm6,0x0
f:	mulpd  xmm8,xmm2
4:	movapd xmm2,xmm14
9:	shufpd xmm2,xmm14,0x0
f:	shufpd xmm6,xmm4,0x1
4:	mulpd  xmm2,xmm6
8:	unpckhpd xmm4,xmm4
c:	mulsd  xmm14,xmm4
1:	movapd xmm4,XMMWORD PTR [rbp-0x160]
9:	movapd xmm6,XMMWORD PTR [rbp-0xf0]
1:	shufpd xmm6,xmm4,0x1
6:	mulpd  xmm6,xmm9
b:	movapd XMMWORD PTR [rbp-0x1a0],xmm5
3:	movapd xmm5,XMMWORD PTR [rbp-0x100]
b:	mulpd  xmm5,xmm3
f:	movapd XMMWORD PTR [rbp-0x1b0],xmm5
7:	movapd xmm5,XMMWORD PTR [rbp-0x100]
f:	movapd XMMWORD PTR [rbp-0x1c0],xmm6
7:	movapd xmm6,xmm5
b:	unpckhpd xmm6,xmm5
f:	mulsd  xmm6,xmm11
4:	movapd XMMWORD PTR [rbp-0x1d0],xmm6
c:	movapd xmm6,XMMWORD PTR [rbp-0xe0]
4:	movapd XMMWORD PTR [rbp-0x1e0],xmm1
c:	movapd xmm1,XMMWORD PTR [rbp-0xf0]
4:	shufpd xmm1,xmm6,0x2
9:	mulpd  xmm1,xmm12
e:	movapd XMMWORD PTR [rbp-0x1f0],xmm1
6:	movapd xmm1,xmm4
a:	shufpd xmm1,xmm4,0x3
f:	mulpd  xmm1,xmm13
4:	mulsd  xmm5,xmm0
8:	movapd XMMWORD PTR [rbp-0x200],xmm5
0:	movapd xmm5,XMMWORD PTR [rbp-0xd0]
8:	shufpd xmm5,xmm6,0x1
d:	mulpd  xmm5,xmm10
2:	mulpd  xmm6,xmm15
7:	mulsd  xmm4,xmm7
b:	movapd XMMWORD PTR [rbp-0x210],xmm1
3:	movapd xmm1,XMMWORD PTR [rbp-0xd0]
b:	movapd XMMWORD PTR [rbp-0x220],xmm4
3:	movapd xmm4,xmm1
7:	shufpd xmm4,xmm1,0x0
c:	mulpd  xmm4,xmm8
1:	movapd XMMWORD PTR [rbp-0x230],xmm6
9:	movapd xmm6,XMMWORD PTR [rbp-0xf0]
1:	shufpd xmm1,xmm6,0x1
6:	mulpd  xmm1,xmm2
a:	unpckhpd xmm6,xmm6
e:	mulsd  xmm6,xmm14
3:	movapd XMMWORD PTR [rbp-0x240],xmm5
b:	movapd xmm5,XMMWORD PTR [rbp-0x140]
3:	movapd XMMWORD PTR [rbp-0x250],xmm6
b:	movapd xmm6,XMMWORD PTR [rbp-0x120]
3:	shufpd xmm6,xmm5,0x1
8:	mulpd  xmm6,xmm9
d:	movapd XMMWORD PTR [rbp-0x260],xmm6
5:	movapd xmm6,XMMWORD PTR [rbp-0x150]
d:	mulpd  xmm6,xmm3
1:	movapd XMMWORD PTR [rbp-0x270],xmm6
9:	movapd xmm6,XMMWORD PTR [rbp-0x150]
1:	movapd XMMWORD PTR [rbp-0x280],xmm1
9:	movapd xmm1,xmm6
d:	unpckhpd xmm1,xmm6
1:	mulsd  xmm1,xmm11
6:	movapd XMMWORD PTR [rbp-0x290],xmm1
e:	movapd xmm1,XMMWORD PTR [rbp-0x130]
6:	movapd XMMWORD PTR [rbp-0x2a0],xmm4
e:	movapd xmm4,XMMWORD PTR [rbp-0x120]
6:	shufpd xmm4,xmm1,0x2
b:	mulpd  xmm4,xmm12
0:	movapd XMMWORD PTR [rbp-0x2b0],xmm4
8:	movapd xmm4,xmm5
c:	shufpd xmm4,xmm5,0x3
1:	mulpd  xmm4,xmm13
6:	mulsd  xmm6,xmm0
a:	movapd XMMWORD PTR [rbp-0x2c0],xmm6
2:	movapd xmm6,XMMWORD PTR [rbp-0x110]
a:	shufpd xmm6,xmm1,0x1
f:	mulpd  xmm6,xmm10
4:	mulpd  xmm1,xmm15
9:	mulsd  xmm5,xmm7
d:	movapd XMMWORD PTR [rbp-0x2d0],xmm4
5:	movapd xmm4,XMMWORD PTR [rbp-0x110]
d:	movapd XMMWORD PTR [rbp-0x2e0],xmm5
5:	movapd xmm5,xmm4
9:	shufpd xmm5,xmm4,0x0
e:	mulpd  xmm5,xmm8
3:	movapd XMMWORD PTR [rbp-0x2f0],xmm1
b:	movapd xmm1,XMMWORD PTR [rbp-0x120]
3:	shufpd xmm4,xmm1,0x1
8:	mulpd  xmm4,xmm2
c:	unpckhpd xmm1,xmm1
0:	mulsd  xmm1,xmm14
5:	movapd XMMWORD PTR [rbp-0x300],xmm6
d:	movapd xmm6,XMMWORD PTR [rbp-0x190]
5:	movapd XMMWORD PTR [rbp-0x310],xmm1
d:	movapd xmm1,XMMWORD PTR [rbp-0x170]
5:	shufpd xmm1,xmm6,0x1
a:	mulpd  xmm1,xmm9
f:	movapd xmm9,XMMWORD PTR [rbp-0x1e0]
8:	mulpd  xmm3,xmm9
d:	movapd XMMWORD PTR [rbp-0x320],xmm3
5:	movapd xmm3,xmm9
a:	unpckhpd xmm3,xmm9
f:	mulsd  xmm3,xmm11
4:	movapd xmm11,XMMWORD PTR [rbp-0x180]
d:	movapd XMMWORD PTR [rbp-0x330],xmm3
5:	movapd xmm3,XMMWORD PTR [rbp-0x170]
d:	shufpd xmm3,xmm11,0x2
3:	mulpd  xmm3,xmm12
8:	movapd xmm12,xmm6
d:	shufpd xmm12,xmm6,0x3
3:	mulpd  xmm12,xmm13
8:	mulsd  xmm9,xmm0
d:	movapd xmm0,XMMWORD PTR [rbp-0xc0]
5:	shufpd xmm0,xmm11,0x1
b:	mulpd  xmm0,xmm10
0:	mulpd  xmm11,xmm15
5:	mulsd  xmm6,xmm7
9:	movapd xmm7,XMMWORD PTR [rbp-0xc0]
1:	movapd xmm10,xmm7
6:	shufpd xmm10,xmm7,0x0
c:	mulpd  xmm10,xmm8
1:	movapd xmm8,XMMWORD PTR [rbp-0x170]
a:	shufpd xmm7,xmm8,0x1
0:	mulpd  xmm7,xmm2
4:	unpckhpd xmm8,xmm8
9:	mulsd  xmm8,xmm14
e:	movupd xmm2,XMMWORD PTR [rip+0x3bbaa]        # 14003f180 <__brx_v0>
6:	movapd xmm13,XMMWORD PTR [rbp-0x2a0]
f:	mulpd  xmm13,xmm2
4:	movsd  xmm14,QWORD PTR [rcx+0x28]
a:	movhpd xmm14,QWORD PTR [rcx+0x60]
0:	addpd  xmm14,xmm13
5:	movapd xmm13,XMMWORD PTR [rbp-0x280]
e:	movsd  xmm15,QWORD PTR [rcx+0x98]
7:	movhpd xmm15,QWORD PTR [rcx+0xd0]
0:	addpd  xmm15,xmm13
5:	movapd xmm13,XMMWORD PTR [rbp-0x250]
e:	movapd XMMWORD PTR [rbp-0x340],xmm1
6:	movsd  xmm1,QWORD PTR [rcx+0x108]
e:	addsd  xmm1,xmm13
3:	mulpd  xmm5,xmm2
7:	movsd  xmm13,QWORD PTR [rcx+0x20]
d:	movhpd xmm13,QWORD PTR [rcx+0x58]
3:	addpd  xmm13,xmm5
8:	movsd  xmm5,QWORD PTR [rcx+0x90]
0:	movhpd xmm5,QWORD PTR [rcx+0xc8]
8:	addpd  xmm5,xmm4
c:	movapd xmm4,XMMWORD PTR [rbp-0x310]
4:	movapd XMMWORD PTR [rbp-0x350],xmm9
d:	movsd  xmm9,QWORD PTR [rcx+0x100]
6:	addsd  xmm9,xmm4
b:	mulpd  xmm10,xmm2
0:	movsd  xmm4,QWORD PTR [rcx+0x18]
5:	movhpd xmm4,QWORD PTR [rcx+0x50]
a:	addpd  xmm4,xmm10
f:	movsd  xmm10,QWORD PTR [rcx+0x88]
8:	movhpd xmm10,QWORD PTR [rcx+0xc0]
1:	addpd  xmm10,xmm7
6:	movsd  xmm7,QWORD PTR [rcx+0xf8]
e:	addsd  xmm7,xmm8
3:	movapd xmm8,XMMWORD PTR [rbp-0x240]
c:	subpd  xmm14,xmm8
1:	movapd xmm8,XMMWORD PTR [rbp-0x230]
a:	addpd  xmm15,xmm8
f:	movapd xmm8,XMMWORD PTR [rbp-0x220]
8:	addsd  xmm1,xmm8
d:	movapd xmm8,XMMWORD PTR [rbp-0x300]
6:	subpd  xmm13,xmm8
b:	movapd xmm8,XMMWORD PTR [rbp-0x2f0]
4:	addpd  xmm5,xmm8
9:	movapd xmm8,XMMWORD PTR [rbp-0x2e0]
2:	addsd  xmm9,xmm8
7:	subpd  xmm4,xmm0
b:	addpd  xmm10,xmm11
0:	addsd  xmm7,xmm6
4:	movapd xmm0,XMMWORD PTR [rbp-0x1f0]
c:	subpd  xmm14,xmm0
1:	movapd xmm0,XMMWORD PTR [rbp-0x210]
9:	mulpd  xmm0,xmm2
d:	addpd  xmm15,xmm0
2:	movapd xmm0,XMMWORD PTR [rbp-0x200]
a:	addsd  xmm1,xmm0
e:	movapd xmm0,XMMWORD PTR [rbp-0x2b0]
6:	subpd  xmm13,xmm0
b:	movapd xmm0,XMMWORD PTR [rbp-0x2d0]
3:	mulpd  xmm0,xmm2
7:	addpd  xmm5,xmm0
b:	movapd xmm0,XMMWORD PTR [rbp-0x2c0]
3:	addsd  xmm9,xmm0
8:	subpd  xmm4,xmm3
c:	mulpd  xmm12,xmm2
1:	addpd  xmm10,xmm12
6:	movapd xmm0,XMMWORD PTR [rbp-0x350]
e:	addsd  xmm7,xmm0
2:	movapd xmm0,XMMWORD PTR [rbp-0x1c0]
a:	subpd  xmm14,xmm0
f:	movapd xmm0,XMMWORD PTR [rbp-0x1b0]
7:	subpd  xmm15,xmm0
c:	movapd xmm0,XMMWORD PTR [rbp-0x1d0]
4:	addsd  xmm1,xmm0
8:	movapd xmm0,XMMWORD PTR [rbp-0x260]
0:	subpd  xmm13,xmm0
5:	movapd xmm0,XMMWORD PTR [rbp-0x270]
d:	subpd  xmm5,xmm0
1:	movapd xmm0,XMMWORD PTR [rbp-0x290]
9:	addsd  xmm9,xmm0
e:	movapd xmm0,XMMWORD PTR [rbp-0x340]
6:	subpd  xmm4,xmm0
a:	movapd xmm0,XMMWORD PTR [rbp-0x320]
2:	subpd  xmm10,xmm0
7:	movapd xmm0,XMMWORD PTR [rbp-0x330]
f:	addsd  xmm7,xmm0
3:	movapd xmm0,XMMWORD PTR [rbp-0x1a0]
b:	mulpd  xmm0,xmm14
0:	movapd xmm2,XMMWORD PTR [rbp-0x1a0]
8:	mulpd  xmm2,xmm15
d:	movapd xmm3,XMMWORD PTR [rbp-0xb0]
5:	mulsd  xmm3,xmm1
9:	movapd xmm6,XMMWORD PTR [rbp-0x1a0]
1:	mulpd  xmm6,xmm13
6:	movapd xmm8,XMMWORD PTR [rbp-0x1a0]
f:	mulpd  xmm8,xmm5
4:	movapd xmm11,XMMWORD PTR [rbp-0xb0]
d:	mulsd  xmm11,xmm9
2:	movapd xmm12,XMMWORD PTR [rbp-0x1a0]
b:	mulpd  xmm12,xmm4
0:	movapd XMMWORD PTR [rbp-0x360],xmm1
8:	movapd xmm1,XMMWORD PTR [rbp-0x1a0]
0:	mulpd  xmm1,xmm10
5:	movapd XMMWORD PTR [rbp-0x370],xmm9
e:	movapd xmm9,XMMWORD PTR [rbp-0xb0]
7:	mulsd  xmm9,xmm7
c:	movapd XMMWORD PTR [rbp-0x380],xmm7
4:	movsd  xmm7,QWORD PTR [rcx+0x10]
9:	movhpd xmm7,QWORD PTR [rcx+0x48]
e:	addpd  xmm7,xmm0
2:	movsd  xmm0,QWORD PTR [rcx+0x80]
a:	movhpd xmm0,QWORD PTR [rcx+0xb8]
2:	addpd  xmm0,xmm2
6:	movsd  xmm2,QWORD PTR [rcx+0xf0]
e:	addsd  xmm2,xmm3
2:	movsd  xmm3,QWORD PTR [rcx+0x8]
7:	movhpd xmm3,QWORD PTR [rcx+0x40]
c:	addpd  xmm3,xmm6
0:	movsd  xmm6,QWORD PTR [rcx+0x78]
5:	movhpd xmm6,QWORD PTR [rcx+0xb0]
d:	addpd  xmm6,xmm8
2:	movsd  xmm8,QWORD PTR [rcx+0xe8]
b:	addsd  xmm8,xmm11
0:	movsd  xmm11,QWORD PTR [rcx]
5:	movhpd xmm11,QWORD PTR [rcx+0x38]
b:	addpd  xmm11,xmm12
0:	movsd  xmm12,QWORD PTR [rcx+0x70]
6:	movhpd xmm12,QWORD PTR [rcx+0xa8]
f:	addpd  xmm12,xmm1
4:	movsd  xmm1,QWORD PTR [rcx+0xe0]
c:	addsd  xmm1,xmm9
1:	movsd  QWORD PTR [rcx+0x18],xmm4
6:	movsd  QWORD PTR [rcx+0x20],xmm13
c:	movsd  QWORD PTR [rcx+0x28],xmm14
2:	movhpd QWORD PTR [rcx+0x50],xmm4
7:	movhpd QWORD PTR [rcx+0x58],xmm13
d:	movhpd QWORD PTR [rcx+0x60],xmm14
3:	movsd  QWORD PTR [rcx+0x88],xmm10
c:	movsd  QWORD PTR [rcx+0x90],xmm5
4:	movsd  QWORD PTR [rcx+0x98],xmm15
d:	movhpd QWORD PTR [rcx+0xc0],xmm10
6:	movhpd QWORD PTR [rcx+0xc8],xmm5
e:	movhpd QWORD PTR [rcx+0xd0],xmm15
7:	movapd xmm4,XMMWORD PTR [rbp-0x380]
f:	movsd  QWORD PTR [rcx+0xf8],xmm4
7:	movapd xmm4,XMMWORD PTR [rbp-0x370]
f:	movsd  QWORD PTR [rcx+0x100],xmm4
7:	movapd xmm4,XMMWORD PTR [rbp-0x360]
f:	movsd  QWORD PTR [rcx+0x108],xmm4
7:	movsd  QWORD PTR [rcx],xmm11
c:	movsd  QWORD PTR [rcx+0x8],xmm3
1:	movsd  QWORD PTR [rcx+0x10],xmm7
6:	movhpd QWORD PTR [rcx+0x38],xmm11
c:	movhpd QWORD PTR [rcx+0x40],xmm3
1:	movhpd QWORD PTR [rcx+0x48],xmm7
6:	movsd  QWORD PTR [rcx+0x70],xmm12
c:	movsd  QWORD PTR [rcx+0x78],xmm6
1:	movsd  QWORD PTR [rcx+0x80],xmm0
9:	movhpd QWORD PTR [rcx+0xa8],xmm12
2:	movhpd QWORD PTR [rcx+0xb0],xmm6
a:	movhpd QWORD PTR [rcx+0xb8],xmm0
2:	movsd  QWORD PTR [rcx+0xe0],xmm1
a:	movsd  QWORD PTR [rcx+0xe8],xmm8
3:	movsd  QWORD PTR [rcx+0xf0],xmm2
b:	movups xmm6,XMMWORD PTR [rbp-0x10]
f:	movups xmm7,XMMWORD PTR [rbp-0x20]
3:	movups xmm8,XMMWORD PTR [rbp-0x30]
8:	movups xmm9,XMMWORD PTR [rbp-0x40]
d:	movups xmm10,XMMWORD PTR [rbp-0x50]
2:	movups xmm11,XMMWORD PTR [rbp-0x60]
7:	movups xmm12,XMMWORD PTR [rbp-0x70]
c:	movups xmm13,XMMWORD PTR [rbp-0x80]
1:	movups xmm14,XMMWORD PTR [rbp-0x90]
9:	movups xmm15,XMMWORD PTR [rbp-0xa0]
1:	leave
2:	ret
