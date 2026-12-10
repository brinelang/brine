7:	nop    WORD PTR [rax+rax*1+0x0]
0:	call   140019cd0 <brine_arr_unique>
5:	mov    rax,QWORD PTR [rsp+0x188]
d:	mov    rax,QWORD PTR [rax+0x30]
1:	movsd  xmm2,QWORD PTR [rax+0x80]
9:	movsd  xmm3,QWORD PTR [rax+0x10]
e:	movsd  xmm1,QWORD PTR [rax+0xb8]
6:	movsd  xmm5,QWORD PTR [rax+0x48]
b:	movapd xmm12,xmm2
0:	unpcklpd xmm3,xmm3
4:	movsd  xmm8,QWORD PTR [rax+0x8]
a:	movsd  xmm0,QWORD PTR [rax+0x78]
f:	unpcklpd xmm12,xmm1
4:	unpcklpd xmm5,xmm2
8:	movapd xmm2,xmm3
c:	movhpd xmm1,QWORD PTR [rax+0xf0]
4:	subpd  xmm3,xmm1
8:	movsd  xmm1,QWORD PTR [rax+0x48]
d:	unpcklpd xmm8,xmm8
2:	subpd  xmm2,xmm5
6:	movapd xmm9,xmm0
b:	movsd  xmm6,QWORD PTR [rax+0x70]
0:	movupd xmm4,XMMWORD PTR [rax+0xe0]
8:	movhpd xmm9,QWORD PTR [rax+0xb0]
1:	unpcklpd xmm1,xmm1
5:	movupd xmm15,XMMWORD PTR [rax+0x30]
b:	movaps XMMWORD PTR [rsp+0x150],xmm12
4:	movsd  xmm7,QWORD PTR [rax+0xa8]
c:	subpd  xmm1,xmm12
1:	movaps XMMWORD PTR [rsp+0x40],xmm3
6:	movsd  xmm3,QWORD PTR [rax+0x40]
b:	movapd xmm11,xmm6
0:	movaps XMMWORD PTR [rsp+0x160],xmm9
9:	unpcklpd xmm11,xmm7
e:	movupd xmm14,XMMWORD PTR [rax+0xa0]
7:	unpcklpd xmm3,xmm0
b:	movapd xmm0,xmm8
0:	movaps XMMWORD PTR [rsp+0x50],xmm1
5:	movapd xmm1,xmm12
a:	subpd  xmm0,xmm3
e:	movlpd xmm1,QWORD PTR [rax+0xf0]
6:	subpd  xmm5,xmm1
a:	movsd  xmm1,QWORD PTR [rax+0xf0]
2:	unpcklpd xmm1,xmm1
6:	movaps XMMWORD PTR [rsp+0x30],xmm5
b:	movapd xmm5,xmm12
0:	subpd  xmm5,xmm1
4:	movapd xmm1,xmm0
8:	movapd xmm0,xmm4
c:	movlpd xmm0,QWORD PTR [rax+0xb0]
4:	subpd  xmm8,xmm0
9:	movsd  xmm0,QWORD PTR [rax+0x40]
e:	unpcklpd xmm0,xmm0
2:	movapd xmm12,xmm5
7:	subpd  xmm0,xmm9
c:	movaps XMMWORD PTR [rsp+0xa0],xmm0
4:	movapd xmm0,xmm4
8:	unpckhpd xmm0,xmm9
d:	subpd  xmm3,xmm0
1:	movapd xmm0,xmm4
5:	unpckhpd xmm0,xmm4
9:	movaps XMMWORD PTR [rsp+0x60],xmm3
e:	movapd xmm3,xmm9
3:	subpd  xmm3,xmm0
7:	movsd  xmm0,QWORD PTR [rax]
b:	unpcklpd xmm0,xmm0
f:	movapd xmm5,xmm0
3:	movsd  xmm0,QWORD PTR [rax+0x38]
8:	movapd xmm9,xmm3
d:	movapd xmm10,xmm5
2:	unpcklpd xmm0,xmm6
6:	subpd  xmm10,xmm0
b:	movapd xmm3,xmm0
f:	movapd xmm0,xmm7
3:	unpcklpd xmm0,xmm6
7:	movapd xmm6,xmm5
b:	unpcklpd xmm0,xmm4
f:	subpd  xmm6,xmm0
3:	movsd  xmm0,QWORD PTR [rax+0x38]
8:	unpcklpd xmm0,xmm0
c:	subpd  xmm0,xmm11
1:	movaps XMMWORD PTR [rsp+0x80],xmm6
9:	movapd xmm6,xmm3
d:	movaps XMMWORD PTR [rsp+0xb0],xmm0
5:	movapd xmm0,xmm4
9:	movapd xmm3,XMMWORD PTR [rsp+0x80]
2:	unpcklpd xmm0,xmm7
6:	movapd xmm7,xmm4
a:	movaps XMMWORD PTR [rsp+0x170],xmm11
3:	subpd  xmm6,xmm0
7:	unpcklpd xmm7,xmm4
b:	movapd xmm0,xmm10
0:	movaps XMMWORD PTR [rsp+0xd0],xmm8
9:	mulpd  xmm0,xmm10
e:	movaps XMMWORD PTR [rsp+0x70],xmm9
4:	movaps XMMWORD PTR [rsp+0x120],xmm10
d:	movaps XMMWORD PTR [rsp+0x90],xmm6
5:	movapd xmm6,xmm11
a:	movaps XMMWORD PTR [rsp+0x110],xmm12
3:	subpd  xmm6,xmm7
7:	movapd xmm7,xmm1
b:	mulpd  xmm7,xmm1
f:	movapd xmm11,xmm6
4:	movapd xmm6,XMMWORD PTR [rsp+0xa0]
d:	movaps XMMWORD PTR [rsp+0xc0],xmm11
6:	addpd  xmm0,xmm7
a:	movapd xmm7,xmm2
e:	mulpd  xmm7,xmm2
2:	addpd  xmm0,xmm7
6:	movapd xmm7,xmm8
b:	mulpd  xmm7,xmm8
0:	movapd xmm5,xmm7
4:	movapd xmm7,xmm3
8:	mulpd  xmm7,xmm3
c:	movapd xmm3,xmm7
0:	addpd  xmm3,xmm5
4:	movapd xmm5,XMMWORD PTR [rsp+0x40]
a:	movapd xmm7,xmm5
e:	mulpd  xmm7,xmm5
2:	addpd  xmm3,xmm7
6:	movapd xmm7,xmm6
a:	mulpd  xmm7,xmm6
e:	movapd xmm6,XMMWORD PTR [rsp+0x60]
4:	movapd xmm8,xmm6
9:	mulpd  xmm8,xmm6
e:	movapd xmm6,XMMWORD PTR [rsp+0x90]
7:	mulpd  xmm6,xmm6
b:	movapd xmm5,xmm7
f:	movapd xmm7,XMMWORD PTR [rsp+0xb0]
8:	mulpd  xmm7,xmm7
c:	addpd  xmm6,xmm8
1:	movapd xmm8,xmm9
6:	mulpd  xmm8,xmm9
b:	addpd  xmm7,xmm5
f:	movapd xmm5,XMMWORD PTR [rsp+0x50]
5:	mulpd  xmm5,xmm5
9:	addpd  xmm7,xmm5
d:	movapd xmm5,XMMWORD PTR [rsp+0x30]
3:	mulpd  xmm5,xmm5
7:	sqrtpd xmm10,xmm7
c:	mulpd  xmm7,xmm10
1:	addpd  xmm6,xmm5
5:	movapd xmm5,xmm11
a:	mulpd  xmm5,xmm11
f:	sqrtpd xmm11,xmm3
4:	mulpd  xmm11,xmm3
9:	movapd xmm3,xmm13
e:	sqrtpd xmm9,xmm6
3:	mulpd  xmm6,xmm9
8:	addpd  xmm5,xmm8
d:	movapd xmm8,xmm12
2:	divpd  xmm3,xmm11
7:	movapd xmm11,xmm13
c:	mulpd  xmm8,xmm12
1:	sqrtpd xmm12,xmm0
6:	mulpd  xmm12,xmm0
b:	movapd xmm0,xmm13
0:	addpd  xmm5,xmm8
5:	sqrtpd xmm8,xmm5
a:	mulpd  xmm5,xmm8
f:	divpd  xmm11,xmm7
4:	movapd xmm7,xmm13
9:	divpd  xmm7,xmm6
d:	divpd  xmm0,xmm12
2:	movapd xmm10,xmm7
7:	movapd xmm7,xmm13
c:	divpd  xmm7,xmm5
0:	movapd xmm6,xmm7
4:	movsd  xmm7,QWORD PTR [rax+0x110]
c:	unpcklpd xmm7,xmm7
0:	movapd xmm5,xmm7
4:	movapd xmm7,xmm3
8:	shufpd xmm7,xmm10,0x1
e:	mulpd  xmm7,xmm5
2:	movaps XMMWORD PTR [rsp+0xe0],xmm7
a:	movapd xmm7,xmm5
e:	movsd  xmm5,QWORD PTR [rax+0xd8]
6:	mulpd  xmm7,xmm6
a:	movaps XMMWORD PTR [rsp+0x130],xmm7
2:	movapd xmm7,xmm6
6:	mulsd  xmm6,xmm14
b:	unpckhpd xmm7,xmm7
f:	mulsd  xmm7,xmm5
3:	movupd xmm5,XMMWORD PTR [rax+0xd0]
b:	shufpd xmm5,xmm14,0x1
1:	unpcklpd xmm14,xmm14
6:	movsd  QWORD PTR [rsp+0x148],xmm7
f:	movupd xmm7,XMMWORD PTR [rax+0xd0]
7:	unpckhpd xmm7,xmm7
b:	movapd xmm8,xmm7
0:	movapd xmm7,xmm11
5:	movsd  xmm7,xmm3
9:	mulpd  xmm8,xmm7
e:	movapd xmm7,xmm10
3:	unpckhpd xmm7,xmm10
8:	mulpd  xmm7,xmm5
c:	movapd xmm5,xmm10
1:	movsd  xmm10,QWORD PTR [rax+0x68]
7:	mulsd  xmm5,xmm10
c:	movaps XMMWORD PTR [rsp+0xf0],xmm7
4:	movapd xmm7,xmm0
8:	shufpd xmm7,xmm11,0x1
e:	movapd xmm9,xmm7
3:	mulpd  xmm9,xmm14
8:	movupd xmm14,XMMWORD PTR [rax+0x60]
e:	unpckhpd xmm14,xmm14
3:	movapd xmm7,xmm14
8:	movapd xmm14,xmm0
d:	mulpd  xmm7,xmm11
2:	unpcklpd xmm14,xmm0
7:	shufpd xmm0,xmm3,0x1
c:	unpckhpd xmm3,xmm3
0:	mulsd  xmm3,xmm15
5:	movapd xmm10,xmm14
a:	movupd xmm14,XMMWORD PTR [rax+0x60]
0:	shufpd xmm14,xmm15,0x1
6:	mulpd  xmm10,xmm14
b:	movapd xmm14,xmm15
0:	unpcklpd xmm14,xmm15
5:	movapd xmm15,XMMWORD PTR [rsp+0xd0]
f:	movlpd xmm15,QWORD PTR [rsp+0x88]
9:	mulpd  xmm0,xmm14
e:	movapd xmm14,xmm3
3:	movapd xmm11,xmm15
8:	movapd xmm15,xmm5
d:	unpcklpd xmm14,xmm14
2:	unpcklpd xmm15,xmm15
7:	mulpd  xmm11,xmm14
c:	movupd xmm14,XMMWORD PTR [rax+0xf8]
5:	addpd  xmm11,xmm14
a:	movapd xmm14,XMMWORD PTR [rsp+0x90]
4:	movhpd xmm14,QWORD PTR [rsp+0x60]
b:	mulpd  xmm14,xmm15
0:	movapd xmm15,XMMWORD PTR [rsp+0xc0]
a:	movhpd xmm15,QWORD PTR [rsp+0x70]
1:	movapd xmm12,XMMWORD PTR [rsp+0x40]
8:	addpd  xmm14,xmm11
d:	movapd xmm11,xmm15
2:	movapd xmm15,xmm6
7:	unpcklpd xmm15,xmm15
c:	mulpd  xmm11,xmm15
1:	movapd xmm15,XMMWORD PTR [rsp+0x70]
8:	movlpd xmm15,QWORD PTR [rsp+0xc8]
2:	addpd  xmm11,xmm14
7:	movapd xmm14,xmm15
c:	movsd  xmm15,QWORD PTR [rsp+0x148]
6:	unpcklpd xmm15,xmm15
b:	mulpd  xmm14,xmm15
0:	movupd xmm15,XMMWORD PTR [rax+0x60]
6:	addpd  xmm11,xmm14
b:	movapd xmm14,xmm2
0:	unpcklpd xmm14,xmm2
5:	movaps XMMWORD PTR [rsp+0x100],xmm11
e:	movapd xmm11,xmm14
3:	movupd xmm14,XMMWORD PTR [rax+0x20]
9:	mulpd  xmm11,xmm10
e:	mulpd  xmm11,XMMWORD PTR [rip+0x3f459]        # 140042170 <.rdata+0x120>
7:	shufpd xmm14,xmm15,0x1
d:	addpd  xmm11,xmm14
2:	movapd xmm14,xmm2
7:	shufpd xmm2,xmm12,0x1
d:	shufpd xmm14,XMMWORD PTR [rsp+0x50],0x1
5:	mulpd  xmm14,xmm9
a:	mulpd  xmm2,xmm0
e:	subpd  xmm11,xmm14
3:	movapd xmm14,XMMWORD PTR [rsp+0x50]
a:	movsd  xmm14,xmm12
f:	mulpd  xmm14,xmm8
4:	subpd  xmm11,xmm14
9:	movapd xmm14,xmm12
e:	shufpd xmm14,XMMWORD PTR [rsp+0x30],0x1
6:	movupd xmm12,XMMWORD PTR [rax+0xd0]
f:	mulpd  xmm14,XMMWORD PTR [rsp+0xe0]
9:	subpd  xmm11,xmm14
e:	movapd xmm14,XMMWORD PTR [rsp+0x110]
8:	movapd xmm15,xmm11
d:	movupd xmm11,XMMWORD PTR [rax+0x90]
6:	shufpd xmm11,xmm12,0x1
c:	addpd  xmm11,xmm2
1:	movapd xmm2,XMMWORD PTR [rsp+0x50]
7:	mulpd  xmm2,xmm7
b:	addpd  xmm11,xmm2
0:	movapd xmm2,XMMWORD PTR [rsp+0x30]
6:	unpckhpd xmm2,xmm2
a:	mulpd  xmm2,XMMWORD PTR [rsp+0xf0]
3:	mulpd  xmm2,XMMWORD PTR [rip+0x3f3a5]        # 140042170 <.rdata+0x120>
b:	addpd  xmm2,xmm11
0:	movapd xmm11,XMMWORD PTR [rsp+0x130]
a:	mulpd  xmm11,xmm14
f:	subpd  xmm2,xmm11
4:	movapd xmm11,XMMWORD PTR [rsp+0xa0]
e:	movapd xmm12,xmm2
3:	movsd  xmm2,QWORD PTR [rsp+0x48]
9:	mulsd  xmm3,xmm2
d:	movsd  xmm2,QWORD PTR [rsp+0x30]
3:	addsd  xmm3,QWORD PTR [rax+0x108]
b:	mulsd  xmm2,xmm5
f:	movapd xmm5,xmm14
4:	mulsd  xmm5,xmm6
8:	movapd xmm6,xmm14
d:	unpckhpd xmm6,xmm6
1:	mulsd  xmm6,QWORD PTR [rsp+0x148]
a:	addsd  xmm2,xmm3
e:	movupd xmm3,XMMWORD PTR [rax+0x50]
3:	movlpd xmm3,QWORD PTR [rax+0x20]
8:	addsd  xmm5,xmm2
c:	movapd xmm2,xmm5
0:	addsd  xmm2,xmm6
4:	movapd xmm6,XMMWORD PTR [rsp+0xd0]
d:	movapd xmm14,xmm2
2:	movapd xmm2,xmm1
6:	unpcklpd xmm2,xmm1
a:	mulpd  xmm2,xmm10
f:	mulpd  xmm2,XMMWORD PTR [rip+0x3f309]        # 140042170 <.rdata+0x120>
7:	addpd  xmm2,xmm3
b:	movapd xmm3,xmm1
f:	shufpd xmm1,xmm6,0x1
4:	shufpd xmm3,xmm11,0x1
a:	mulpd  xmm3,xmm9
f:	mulpd  xmm1,xmm0
3:	subpd  xmm2,xmm3
7:	movapd xmm3,xmm11
c:	movsd  xmm3,xmm6
0:	mulpd  xmm3,xmm8
5:	subpd  xmm2,xmm3
9:	movapd xmm3,xmm6
d:	shufpd xmm3,XMMWORD PTR [rsp+0x60],0x1
4:	mulpd  xmm3,XMMWORD PTR [rsp+0xe0]
d:	subpd  xmm2,xmm3
1:	movapd xmm5,xmm2
5:	movupd xmm2,XMMWORD PTR [rax+0xc0]
d:	movlpd xmm2,QWORD PTR [rax+0x90]
5:	addpd  xmm2,xmm1
9:	movapd xmm6,XMMWORD PTR [rsp+0x120]
2:	movapd xmm1,xmm11
7:	movapd xmm11,XMMWORD PTR [rsp+0x130]
1:	movsd  QWORD PTR [rax+0x108],xmm14
a:	mulpd  xmm1,xmm7
e:	movapd xmm3,xmm6
2:	unpcklpd xmm3,xmm6
6:	mulpd  xmm3,xmm10
b:	movupd xmm10,XMMWORD PTR [rax+0x50]
1:	mulpd  xmm3,XMMWORD PTR [rip+0x3f267]        # 140042170 <.rdata+0x120>
9:	addpd  xmm1,xmm2
d:	movapd xmm2,XMMWORD PTR [rsp+0x60]
3:	unpckhpd xmm2,xmm2
7:	mulpd  xmm2,XMMWORD PTR [rsp+0xf0]
0:	mulpd  xmm2,XMMWORD PTR [rip+0x3f248]        # 140042170 <.rdata+0x120>
8:	addpd  xmm2,xmm1
c:	movapd xmm1,XMMWORD PTR [rsp+0x70]
2:	mulpd  xmm1,xmm11
7:	subpd  xmm2,xmm1
b:	movupd xmm1,XMMWORD PTR [rax+0x10]
0:	shufpd xmm1,xmm10,0x1
6:	movapd xmm10,xmm6
b:	addpd  xmm1,xmm3
f:	movapd xmm3,xmm6
3:	movapd xmm6,XMMWORD PTR [rsp+0xb0]
c:	shufpd xmm3,xmm6,0x1
1:	mulpd  xmm3,xmm9
6:	movapd xmm9,XMMWORD PTR [rsp+0x80]
0:	shufpd xmm10,xmm9,0x1
6:	subpd  xmm1,xmm3
a:	movapd xmm3,xmm6
e:	movsd  xmm3,xmm9
3:	mulpd  xmm3,xmm8
8:	movapd xmm8,XMMWORD PTR [rsp+0x90]
2:	subpd  xmm1,xmm3
6:	movapd xmm3,xmm9
b:	shufpd xmm3,xmm8,0x1
1:	unpckhpd xmm8,xmm8
6:	mulpd  xmm3,XMMWORD PTR [rsp+0xe0]
f:	subpd  xmm1,xmm3
3:	movapd xmm3,xmm10
8:	movupd xmm10,XMMWORD PTR [rax+0xc0]
1:	mulpd  xmm3,xmm0
5:	movupd xmm0,XMMWORD PTR [rax+0x80]
d:	shufpd xmm0,xmm10,0x1
3:	movapd xmm10,xmm5
8:	mulpd  xmm10,xmm13
d:	addpd  xmm3,xmm0
1:	movapd xmm0,xmm6
5:	movapd xmm6,XMMWORD PTR [rsp+0xc0]
e:	mulpd  xmm0,xmm7
2:	movapd xmm7,xmm15
7:	mulpd  xmm6,xmm11
c:	movapd xmm11,XMMWORD PTR [rsp+0x100]
6:	mulpd  xmm7,xmm13
b:	movapd xmm9,xmm10
0:	movapd xmm10,xmm2
5:	movups XMMWORD PTR [rax+0xf8],xmm11
d:	mulpd  xmm10,xmm13
2:	addpd  xmm10,XMMWORD PTR [rsp+0x160]
c:	addpd  xmm0,xmm3
0:	movapd xmm3,XMMWORD PTR [rsp+0xf0]
9:	mulpd  xmm3,xmm8
e:	movapd xmm8,xmm1
3:	mulpd  xmm3,XMMWORD PTR [rip+0x3f125]        # 140042170 <.rdata+0x120>
b:	mulpd  xmm8,xmm13
0:	addpd  xmm3,xmm0
4:	movapd xmm0,xmm3
8:	movsd  xmm3,QWORD PTR [rax+0x10]
d:	movhpd xmm3,QWORD PTR [rax+0x48]
2:	addpd  xmm7,xmm3
6:	subpd  xmm0,xmm6
a:	movsd  xmm6,QWORD PTR [rax+0x8]
f:	movhpd xmm6,QWORD PTR [rax+0x40]
4:	addpd  xmm9,xmm6
9:	movsd  xmm6,QWORD PTR [rax]
d:	movhpd xmm6,QWORD PTR [rax+0x38]
2:	addpd  xmm8,xmm6
7:	movapd xmm3,xmm12
c:	mulpd  xmm3,xmm13
1:	addpd  xmm3,XMMWORD PTR [rsp+0x150]
a:	movapd xmm6,xmm0
e:	mulpd  xmm6,xmm13
3:	movapd xmm11,xmm8
8:	unpckhpd xmm8,xmm9
d:	addpd  xmm6,XMMWORD PTR [rsp+0x170]
6:	unpcklpd xmm11,xmm9
b:	movups XMMWORD PTR [rax],xmm11
f:	movapd xmm11,xmm7
4:	unpckhpd xmm7,xmm1
8:	unpcklpd xmm11,xmm1
d:	movups XMMWORD PTR [rax+0x38],xmm8
2:	movapd xmm1,xmm6
6:	movups XMMWORD PTR [rax+0x10],xmm11
b:	movapd xmm11,xmm5
0:	unpckhpd xmm6,xmm10
5:	unpcklpd xmm1,xmm10
a:	unpcklpd xmm11,xmm15
f:	unpckhpd xmm5,xmm15
4:	movups XMMWORD PTR [rax+0x48],xmm7
8:	movups XMMWORD PTR [rax+0x70],xmm1
c:	movapd xmm1,xmm3
0:	unpckhpd xmm3,xmm0
4:	unpcklpd xmm1,xmm0
8:	movups XMMWORD PTR [rax+0x20],xmm11
d:	movapd xmm0,XMMWORD PTR [rsp+0x100]
6:	movups XMMWORD PTR [rax+0x80],xmm1
d:	movapd xmm1,xmm2
1:	unpckhpd xmm2,xmm12
6:	mulpd  xmm0,xmm13
b:	movups XMMWORD PTR [rax+0xc8],xmm2
2:	unpcklpd xmm1,xmm12
7:	movsd  xmm2,QWORD PTR [rip+0x3f021]        # 140042160 <.rdata+0x110>
f:	movups XMMWORD PTR [rax+0x58],xmm5
3:	mulsd  xmm2,xmm14
8:	movups XMMWORD PTR [rax+0x90],xmm1
f:	addsd  xmm2,QWORD PTR [rax+0xf0]
7:	movups XMMWORD PTR [rax+0xa8],xmm6
e:	movups XMMWORD PTR [rax+0xb8],xmm3
5:	addpd  xmm0,xmm4
9:	movsd  QWORD PTR [rax+0xf0],xmm2
1:	movups XMMWORD PTR [rax+0xe0],xmm0
8:	jmp    14000265b <brine_main_base+0x6ab>
d:	lea    rcx,[rsp+0x188]
5:	call   140019cd0 <brine_arr_unique>
a:	jmp    14000265b <brine_main_base+0x6ab>
f:	lea    rcx,[rsp+0x188]
7:	call   140019cd0 <brine_arr_unique>
c:	mov    rax,QWORD PTR [rsp+0x188]
4:	xor    ecx,ecx
6:	movsd  xmm6,QWORD PTR [rip+0x3efb2]        # 140042160 <.rdata+0x110>
e:	movapd xmm0,xmm13
3:	mov    r8,QWORD PTR [rax+0x30]
7:	jmp    14000262c <brine_main_base+0x67c>
c:	lock sub QWORD PTR [rcx],0x1
1:	jne    140002338 <brine_main_base+0x388>
7:	call   140016910 <brine_arr_free>
c:	jmp    140002338 <brine_main_base+0x388>
1:	lock sub QWORD PTR [rcx],0x1
6:	jne    140002287 <brine_main_base+0x2d7>
c:	call   140016910 <brine_arr_free>
1:	jmp    140002287 <brine_main_base+0x2d7>
6:	lock sub QWORD PTR [rcx],0x1
b:	jne    140002739 <brine_main_base+0x789>
1:	call   140016910 <brine_arr_free>
6:	jmp    140002739 <brine_main_base+0x789>
b:	lock sub QWORD PTR [rbx],0x1
0:	jne    140002713 <brine_main_base+0x763>
6:	mov    rcx,rbx
9:	call   140016250 <brine_str_free>
e:	jmp    140002713 <brine_main_base+0x763>
3:	lock sub QWORD PTR [rbx],0x1
8:	jne    1400023f0 <brine_main_base+0x440>
e:	mov    rcx,rbx
1:	call   140016250 <brine_str_free>
6:	jmp    1400023f0 <brine_main_base+0x440>
b:	lock add QWORD PTR [rcx],0x1
0:	mov    r9,QWORD PTR [rcx+0x8]
4:	test   r9,r9
7:	jg     140002152 <brine_main_base+0x1a2>
d:	movsd  xmm6,QWORD PTR [rip+0x3ef0b]        # 140042150 <.rdata+0x100>
5:	movapd xmm7,xmm6
9:	movapd xmm8,xmm6
e:	jmp    140002267 <brine_main_base+0x2b7>
3:	pxor   xmm0,xmm0
7:	xor    eax,eax
9:	movapd xmm1,xmm0
d:	movapd xmm8,xmm0
2:	jmp    140002216 <brine_main_base+0x266>
7:	lock add QWORD PTR [rbx],0x1
c:	jmp    140002310 <brine_main_base+0x360>
1:	nop
2:	nop
3:	nop
4:	nop
5:	nop
6:	nop
7:	nop
8:	nop
9:	nop
a:	nop
b:	nop
c:	nop
d:	nop
e:	nop
f:	nop

03280 <main__energy>:
0:	push   rdi
1:	push   rsi
2:	push   rbx
3:	sub    rsp,0x120
a:	vmovups XMMWORD PTR [rsp+0x80],xmm6
3:	vmovups XMMWORD PTR [rsp+0x90],xmm7
c:	vmovups XMMWORD PTR [rsp+0xa0],xmm8
5:	vmovups XMMWORD PTR [rsp+0xb0],xmm9
e:	vmovups XMMWORD PTR [rsp+0xc0],xmm10
7:	vmovups XMMWORD PTR [rsp+0xd0],xmm11
0:	vmovups XMMWORD PTR [rsp+0xe0],xmm12
9:	vmovups XMMWORD PTR [rsp+0xf0],xmm13
2:	vmovups XMMWORD PTR [rsp+0x100],xmm14
b:	vmovups XMMWORD PTR [rsp+0x110],xmm15
4:	mov    r10,QWORD PTR [rcx+0x8]
8:	cmp    r10,0x5
c:	je     1400034c0 <main__energy+0x240>
2:	movabs rax,0x2000000000000000
c:	lea    r11,[r10-0x1]
0:	cmp    r11,rax
3:	jg     140003920 <main__energy+0x6a0>
9:	test   r10,r10
c:	jle    140003932 <main__energy+0x6b2>
2:	mov    rbx,QWORD PTR [rcx+0x30]
6:	vmovsd xmm11,QWORD PTR [rip+0x3ee62]        # 140042180 <.rdata>
e:	vmovsd xmm0,QWORD PTR [rbx+0x18]
3:	vmovsd xmm3,QWORD PTR [rbx+0x20]
8:	vmovsd xmm1,QWORD PTR [rbx+0x28]
d:	vmovsd xmm4,QWORD PTR [rbx+0x30]
2:	vmulsd xmm2,xmm0,xmm0
6:	vmulsd xmm3,xmm3,xmm3
a:	vmulsd xmm1,xmm1,xmm1
e:	vmulsd xmm0,xmm4,xmm11
3:	vaddsd xmm2,xmm2,xmm3
7:	vaddsd xmm2,xmm2,xmm1
b:	vmulsd xmm2,xmm2,xmm0
f:	vxorpd xmm0,xmm0,xmm0
3:	vaddsd xmm2,xmm2,xmm0
7:	cmp    r10,0x1
b:	je     1400038b1 <main__energy+0x631>
1:	lea    rdx,[rbx+0x38]
5:	mov    r9d,0x1
b:	nop    DWORD PTR [rax+rax*1+0x0]
0:	vmovsd xmm6,QWORD PTR [rdx-0x38]
5:	vmovsd xmm3,QWORD PTR [rdx-0x30]
a:	vmovsd xmm5,QWORD PTR [rdx-0x28]
f:	cmp    r11,0x1
3:	je     140003940 <main__energy+0x6c0>
9:	cmp    r10,r9
c:	jle    140003940 <main__energy+0x6c0>
2:	mov    edi,0x1
7:	vmovddup xmm10,xmm4
b:	vmovddup xmm9,xmm6
f:	mov    rax,rdx
2:	cmovg  rdi,r11
6:	vmovddup xmm8,xmm3
a:	vmovddup xmm7,xmm5
e:	mov    rcx,rdi
1:	shr    rcx,1
4:	imul   r8,rcx,0x70
8:	add    r8,rdx
b:	nop    DWORD PTR [rax+rax*1+0x0]
0:	vmovupd xmm13,XMMWORD PTR [rax]
4:	vmovupd xmm1,XMMWORD PTR [rax+0x30]
9:	add    rax,0x70
d:	vmovupd xmm12,XMMWORD PTR [rax-0x30]
2:	vmovsd xmm0,xmm1,xmm13
6:	vsubpd xmm0,xmm9,xmm0
a:	vmovhps xmm1,xmm1,QWORD PTR [rax-0x8]
f:	vmulpd xmm1,xmm1,xmm10
4:	vshufpd xmm13,xmm13,xmm12,0x1
a:	vsubpd xmm13,xmm8,xmm13
f:	vmovlpd xmm12,xmm12,QWORD PTR [rax-0x60]
4:	vsubpd xmm12,xmm7,xmm12
9:	vmulpd xmm0,xmm0,xmm0
d:	vmulpd xmm13,xmm13,xmm13
2:	vmulpd xmm12,xmm12,xmm12
7:	vaddpd xmm0,xmm0,xmm13
c:	vaddpd xmm0,xmm0,xmm12
1:	vsqrtpd xmm0,xmm0
5:	vdivpd xmm1,xmm1,xmm0
9:	vsubsd xmm2,xmm2,xmm1
d:	vunpckhpd xmm1,xmm1,xmm1
1:	vsubsd xmm2,xmm2,xmm1
5:	cmp    r8,rax
8:	jne    1400033c0 <main__energy+0x140>
a:	add    rcx,rcx
d:	lea    rax,[rcx+r9*1]
1:	cmp    rcx,rdi
4:	je     140003470 <main__energy+0x1f0>
6:	imul   rax,rax,0x38
a:	add    rax,rbx
d:	vsubsd xmm6,xmm6,QWORD PTR [rax]
1:	vsubsd xmm3,xmm3,QWORD PTR [rax+0x8]
6:	vsubsd xmm5,xmm5,QWORD PTR [rax+0x10]
b:	vmulsd xmm4,xmm4,QWORD PTR [rax+0x30]
0:	vmulsd xmm3,xmm3,xmm3
4:	vmulsd xmm6,xmm6,xmm6
8:	vmulsd xmm5,xmm5,xmm5
c:	vaddsd xmm3,xmm3,xmm6
0:	vaddsd xmm3,xmm3,xmm5
4:	vsqrtsd xmm0,xmm3,xmm3
8:	vdivsd xmm4,xmm4,xmm0
c:	vsubsd xmm2,xmm2,xmm4
0:	vmovsd xmm0,QWORD PTR [rdx+0x18]
5:	vmovsd xmm3,QWORD PTR [rdx+0x20]
a:	add    r9,0x1
e:	add    rdx,0x38
2:	vmovsd xmm1,QWORD PTR [rdx-0x10]
7:	vmovsd xmm4,QWORD PTR [rdx-0x8]
c:	sub    r11,0x1
0:	vmulsd xmm0,xmm0,xmm0
4:	vmulsd xmm3,xmm3,xmm3
8:	vmulsd xmm1,xmm1,xmm1
c:	vaddsd xmm0,xmm0,xmm3
0:	vaddsd xmm0,xmm0,xmm1
4:	vmulsd xmm1,xmm4,xmm11
9:	vmulsd xmm0,xmm0,xmm1
d:	vaddsd xmm2,xmm2,xmm0
1:	cmp    r10,r9
4:	jne    140003370 <main__energy+0xf0>
a:	jmp    1400038b1 <main__energy+0x631>
f:	nop
0:	mov    rax,QWORD PTR [rcx+0x30]
4:	vmovsd xmm12,QWORD PTR [rax+0x68]
9:	vmovsd xmm5,QWORD PTR [rax+0x108]
1:	vmovupd xmm4,XMMWORD PTR [rax+0x20]
6:	vmovupd xmm1,XMMWORD PTR [rax+0x90]
e:	vshufpd xmm3,xmm4,XMMWORD PTR [rax+0x60],0x1
4:	vshufpd xmm2,xmm1,XMMWORD PTR [rax+0xd0],0x1
d:	vmovsd QWORD PTR [rsp+0x68],xmm12
3:	vinsertf128 ymm12,ymm3,xmm2,0x1
9:	vmovupd xmm3,XMMWORD PTR [rax+0xc0]
1:	vmovsd xmm2,QWORD PTR [rax+0x100]
9:	vmovsd QWORD PTR [rsp+0x8],xmm5
f:	vmovupd xmm5,XMMWORD PTR [rax+0x50]
4:	mov    r8,QWORD PTR [rax+0x80]
b:	vmovsd xmm1,xmm3,xmm1
f:	vmovsd QWORD PTR [rsp+0x10],xmm2
5:	vmovupd xmm2,XMMWORD PTR [rax+0x10]
a:	vmovsd xmm14,QWORD PTR [rax+0xb8]
2:	vmovsd xmm4,xmm5,xmm4
6:	vinsertf128 ymm9,ymm4,xmm1,0x1
c:	vmovsd xmm11,QWORD PTR [rax+0x40]
1:	vmovupd xmm1,XMMWORD PTR [rax+0x80]
9:	vmovsd xmm13,QWORD PTR [rax+0xf0]
1:	vshufpd xmm2,xmm2,xmm5,0x1
6:	vmovsd xmm5,QWORD PTR [rax+0x48]
b:	vmovq  xmm4,r8
0:	vshufpd xmm1,xmm1,xmm3,0x1
5:	vmovsd xmm3,QWORD PTR [rax+0xf8]
d:	vmovsd xmm15,QWORD PTR [rax+0x10]
2:	vinsertf128 ymm2,ymm2,xmm1,0x1
8:	vmovsd xmm0,QWORD PTR [rax+0x30]
d:	vmovsd xmm6,QWORD PTR [rax+0x110]
5:	vmovupd YMMWORD PTR [rsp+0x20],ymm9
b:	mov    rsi,QWORD PTR [rax+0x8]
f:	mov    rcx,QWORD PTR [rax+0x78]
3:	vmovupd YMMWORD PTR [rsp+0x40],ymm2
9:	vunpcklpd xmm2,xmm5,xmm4
d:	mov    r10,QWORD PTR [rax+0xd8]
4:	mov    r9,QWORD PTR [rax+0xa0]
b:	vmovsd QWORD PTR [rsp+0x18],xmm3
1:	vbroadcastsd ymm3,xmm15
6:	vmovsd QWORD PTR [rsp+0x70],xmm11
c:	vmovsd xmm11,QWORD PTR [rax+0xb0]
4:	mov    rbx,QWORD PTR [rax]
7:	vmovq  xmm1,rsi
c:	vmovsd QWORD PTR [rsp+0x60],xmm5
2:	vunpcklpd xmm5,xmm14,xmm13
7:	vmovsd xmm10,QWORD PTR [rax+0xe8]
f:	vbroadcastsd ymm1,xmm1
4:	vinsertf128 ymm5,ymm2,xmm5,0x1
a:	vmovq  xmm9,rbx
f:	mov    r11,QWORD PTR [rax+0xa8]
6:	mov    rdx,QWORD PTR [rax+0x70]
a:	vsubpd ymm7,ymm3,ymm5
e:	vmovddup xmm5,QWORD PTR [rsp+0x60]
4:	vbroadcastsd ymm8,xmm9
9:	vmovsd xmm9,QWORD PTR [rax+0x38]
e:	vinsertf128 ymm4,ymm5,xmm2,0x1
4:	vunpcklpd xmm5,xmm15,xmm14
9:	vmovq  xmm15,r8
e:	vmovsd QWORD PTR [rsp+0x78],xmm9
4:	vunpcklpd xmm15,xmm15,xmm14
9:	vmovsd xmm5,xmm5,xmm13
d:	vmovsd xmm9,QWORD PTR [rax+0xe0]
5:	vinsertf128 ymm5,ymm15,xmm5,0x1
b:	vinsertf128 ymm15,ymm15,xmm3,0x1
1:	vmovsd xmm3,QWORD PTR [rsp+0x70]
7:	vsubpd ymm14,ymm4,ymm5
b:	vbroadcastsd ymm5,xmm13
0:	vmovq  xmm4,rcx
5:	vunpcklpd xmm2,xmm3,xmm4
9:	vsubpd ymm13,ymm15,ymm5
d:	vunpcklpd xmm5,xmm11,xmm10
2:	vinsertf128 ymm5,ymm2,xmm5,0x1
8:	vmovq  xmm4,rsi
d:	vmovddup xmm3,xmm3
1:	vsubpd ymm15,ymm1,ymm5
5:	vunpcklpd xmm5,xmm4,xmm11
a:	vmovq  xmm4,rcx
f:	vinsertf128 ymm3,ymm3,xmm2,0x1
5:	vunpcklpd xmm2,xmm4,xmm11
a:	vmovsd xmm5,xmm5,xmm10
e:	vmovq  xmm4,r11
3:	vinsertf128 ymm5,ymm2,xmm5,0x1
9:	vinsertf128 ymm1,ymm2,xmm1,0x1
f:	vbroadcastsd ymm10,xmm10
4:	vmovsd xmm2,QWORD PTR [rsp+0x78]
a:	vsubpd ymm11,ymm3,ymm5
e:	vunpcklpd xmm5,xmm4,xmm9
3:	vmovq  xmm4,rdx
8:	vunpcklpd xmm3,xmm2,xmm4
c:	vsubpd ymm1,ymm1,ymm10
1:	vmovq  xmm4,rbx
6:	vmovddup xmm10,xmm2
a:	vmovq  xmm2,r11
f:	vinsertf128 ymm5,ymm3,xmm5,0x1
5:	vinsertf128 ymm10,ymm10,xmm3,0x1
b:	vunpcklpd xmm3,xmm4,xmm2
f:	vmovq  xmm4,rdx
4:	vunpcklpd xmm2,xmm4,xmm2
8:	vsubpd ymm5,ymm8,ymm5
c:	vmovsd xmm3,xmm3,xmm9
0:	vmovupd ymm4,YMMWORD PTR [rsp+0x20]
6:	vinsertf128 ymm8,ymm2,xmm8,0x1
c:	vinsertf128 ymm3,ymm2,xmm3,0x1
2:	vbroadcastsd ymm9,xmm9
7:	vmovupd ymm2,YMMWORD PTR [rsp+0x40]
d:	vmulpd ymm4,ymm4,ymm4
1:	vsubpd ymm3,ymm10,ymm3
5:	vsubpd ymm10,ymm8,ymm9
a:	vmulpd ymm2,ymm2,ymm2
e:	vmovq  xmm8,r10
3:	vmulpd ymm5,ymm5,ymm5
7:	vmulpd ymm3,ymm3,ymm3
b:	vaddpd ymm2,ymm4,ymm2
f:	vmulpd ymm4,ymm12,ymm12
4:	vmovsd xmm12,QWORD PTR [rsp+0x68]
a:	vaddpd ymm9,ymm2,ymm4
e:	vmovq  xmm4,r9
3:	vunpcklpd xmm2,xmm4,xmm8
8:	vunpcklpd xmm4,xmm0,xmm12
d:	vbroadcastsd ymm8,QWORD PTR [rip+0x3ea2a]        # 140042180 <.rdata>
6:	vinsertf128 ymm4,ymm4,xmm2,0x1
c:	vmulpd ymm4,ymm4,ymm8
1:	vmulpd ymm8,ymm15,ymm15
6:	vmulpd ymm4,ymm9,ymm4
a:	vaddpd ymm5,ymm8,ymm5
e:	vmulpd ymm8,ymm7,ymm7
2:	vbroadcastsd ymm7,xmm0
7:	vmulpd ymm9,ymm1,ymm1
b:	vmulpd ymm1,ymm10,ymm10
0:	vaddpd ymm5,ymm5,ymm8
5:	vmulpd ymm8,ymm11,ymm11
a:	vaddpd ymm9,ymm9,ymm1
e:	vmulpd ymm1,ymm13,ymm13
3:	vsqrtpd ymm5,ymm5
7:	vaddpd ymm3,ymm8,ymm3
b:	vmulpd ymm8,ymm14,ymm14
0:	vmovq  xmm14,r10
5:	vaddpd ymm9,ymm9,ymm1
9:	vmovq  xmm1,r10
e:	vaddpd ymm3,ymm3,ymm8
3:	vsqrtpd ymm9,ymm9
8:	vsqrtpd ymm8,ymm3
c:	vunpcklpd xmm3,xmm1,xmm6
0:	vmovq  xmm1,r9
5:	vunpcklpd xmm1,xmm12,xmm1
9:	vinsertf128 ymm3,ymm1,xmm3,0x1
f:	vmulpd ymm3,ymm3,ymm7
3:	vdivpd ymm5,ymm3,ymm5
7:	vunpcklpd xmm3,xmm0,xmm14
c:	vmovddup xmm0,xmm12
1:	vinsertf128 ymm0,ymm0,xmm1,0x1
7:	vmovsd xmm3,xmm3,xmm6
b:	vinsertf128 ymm3,ymm2,xmm3,0x1
1:	vinsertf128 ymm1,ymm2,xmm7,0x1
7:	vmulpd ymm3,ymm3,ymm0
b:	vxorpd xmm7,xmm7,xmm7
f:	vbroadcastsd ymm0,xmm6
4:	vmulpd ymm1,ymm1,ymm0
8:	vaddsd xmm0,xmm4,xmm7
c:	vunpckhpd xmm2,xmm4,xmm4
0:	vmulsd xmm6,xmm6,QWORD PTR [rip+0x3e968]        # 140042180 <.rdata>
8:	vextractf128 xmm4,ymm4,0x1
e:	vdivpd ymm3,ymm3,ymm8
3:	vsubsd xmm0,xmm0,xmm5
7:	vunpckhpd xmm7,xmm5,xmm5
b:	vextractf128 xmm5,ymm5,0x1
1:	vsubsd xmm0,xmm0,xmm7
5:	vmovsd xmm7,QWORD PTR [rsp+0x10]
b:	vsubsd xmm0,xmm0,xmm5
f:	vunpckhpd xmm5,xmm5,xmm5
3:	vsubsd xmm0,xmm0,xmm5
7:	vdivpd ymm1,ymm1,ymm9
c:	vaddsd xmm0,xmm0,xmm2
0:	vsubsd xmm0,xmm0,xmm3
4:	vunpckhpd xmm2,xmm3,xmm3
8:	vextractf128 xmm3,ymm3,0x1
e:	vsubsd xmm0,xmm0,xmm2
2:	vsubsd xmm0,xmm0,xmm3
6:	vunpckhpd xmm3,xmm3,xmm3
a:	vaddsd xmm2,xmm0,xmm4
e:	vmulsd xmm0,xmm7,xmm7
2:	vunpckhpd xmm4,xmm4,xmm4
6:	vmovsd xmm7,QWORD PTR [rsp+0x18]
c:	vsubsd xmm2,xmm2,xmm3
0:	vsubsd xmm2,xmm2,xmm1
4:	vunpckhpd xmm1,xmm1,xmm1
8:	vaddsd xmm2,xmm2,xmm4
c:	vsubsd xmm2,xmm2,xmm1
0:	vmulsd xmm1,xmm7,xmm7
4:	vmovsd xmm7,QWORD PTR [rsp+0x8]
a:	vaddsd xmm0,xmm0,xmm1
e:	vmulsd xmm1,xmm7,xmm7
2:	vaddsd xmm0,xmm0,xmm1
6:	vmulsd xmm0,xmm0,xmm6
a:	vaddsd xmm2,xmm2,xmm0
e:	vzeroupper
1:	vmovups xmm6,XMMWORD PTR [rsp+0x80]
a:	vmovupd xmm0,xmm2
e:	vmovups xmm7,XMMWORD PTR [rsp+0x90]
7:	vmovups xmm8,XMMWORD PTR [rsp+0xa0]
0:	vmovups xmm9,XMMWORD PTR [rsp+0xb0]
9:	vmovups xmm10,XMMWORD PTR [rsp+0xc0]
2:	vmovups xmm11,XMMWORD PTR [rsp+0xd0]
b:	vmovups xmm12,XMMWORD PTR [rsp+0xe0]
4:	vmovups xmm13,XMMWORD PTR [rsp+0xf0]
d:	vmovups xmm14,XMMWORD PTR [rsp+0x100]
6:	vmovups xmm15,XMMWORD PTR [rsp+0x110]
f:	add    rsp,0x120
6:	pop    rbx
7:	pop    rsi
8:	pop    rdi
9:	ret
