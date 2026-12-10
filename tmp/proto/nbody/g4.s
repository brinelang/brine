	.file	"g4.c"
	.text
	.p2align 4
	.def	energy;	.scl	3;	.type	32;	.endef
	.seh_proc	energy
energy:
	subq	$152, %rsp
	.seh_stackalloc	152
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	vmovaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	vmovaps	%xmm10, 64(%rsp)
	.seh_savexmm	%xmm10, 64
	vmovaps	%xmm11, 80(%rsp)
	.seh_savexmm	%xmm11, 80
	vmovaps	%xmm12, 96(%rsp)
	.seh_savexmm	%xmm12, 96
	vmovaps	%xmm13, 112(%rsp)
	.seh_savexmm	%xmm13, 112
	vmovaps	%xmm14, 128(%rsp)
	.seh_savexmm	%xmm14, 128
	.seh_endprologue
	movl	$4, %r8d
	movl	$1, %r9d
	vmovsd	32(%rcx), %xmm0
	vmovsd	24(%rcx), %xmm4
	vmovsd	40(%rcx), %xmm1
	vmovsd	48(%rcx), %xmm3
	vmulsd	%xmm0, %xmm0, %xmm2
	vmulsd	%xmm4, %xmm4, %xmm4
	vmulsd	%xmm1, %xmm1, %xmm1
	movq	%rcx, %rax
	vaddsd	%xmm4, %xmm2, %xmm2
	vmovsd	.LC0(%rip), %xmm4
	vmulsd	%xmm4, %xmm3, %xmm0
	vaddsd	%xmm1, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm2, %xmm2
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
.L2:
	vmovsd	(%rax), %xmm8
	vmovsd	8(%rax), %xmm6
	vmovsd	16(%rax), %xmm7
	cmpl	$4, %r9d
	je	.L7
	vmovupd	56(%rax), %xmm0
	vmovddup	%xmm8, %xmm12
	vmovddup	%xmm6, %xmm11
	movl	%r8d, %edx
	vmovupd	104(%rax), %xmm5
	vmovupd	120(%rax), %xmm13
	vmovddup	%xmm7, %xmm9
	shrl	%edx
	vmovddup	%xmm3, %xmm10
	vmovsd	%xmm0, %xmm5, %xmm14
	vshufpd	$1, %xmm13, %xmm0, %xmm0
	vsubpd	%xmm14, %xmm12, %xmm14
	vsubpd	%xmm0, %xmm11, %xmm0
	vmovlpd	72(%rax), %xmm13, %xmm13
	vsubpd	%xmm13, %xmm9, %xmm13
	vmovhps	160(%rax), %xmm5, %xmm5
	vmulpd	%xmm10, %xmm5, %xmm5
	vmulpd	%xmm0, %xmm0, %xmm1
	vmulpd	%xmm14, %xmm14, %xmm14
	vmulpd	%xmm13, %xmm13, %xmm13
	vaddpd	%xmm14, %xmm1, %xmm1
	vaddpd	%xmm13, %xmm1, %xmm1
	vsqrtpd	%xmm1, %xmm1
	vdivpd	%xmm1, %xmm5, %xmm5
	vsubsd	%xmm5, %xmm2, %xmm2
	vunpckhpd	%xmm5, %xmm5, %xmm5
	vsubsd	%xmm5, %xmm2, %xmm2
	cmpl	$2, %edx
	jne	.L5
	vmovupd	168(%rax), %xmm5
	vmovupd	216(%rax), %xmm1
	vmovsd	%xmm5, %xmm1, %xmm0
	vsubpd	%xmm0, %xmm12, %xmm0
	vmovupd	232(%rax), %xmm12
	vmovhps	272(%rax), %xmm1, %xmm1
	vmulpd	%xmm10, %xmm1, %xmm1
	vshufpd	$1, %xmm12, %xmm5, %xmm5
	vsubpd	%xmm5, %xmm11, %xmm5
	vmovlpd	184(%rax), %xmm12, %xmm12
	vsubpd	%xmm12, %xmm9, %xmm9
	vmulpd	%xmm0, %xmm0, %xmm0
	vmulpd	%xmm5, %xmm5, %xmm5
	vmulpd	%xmm9, %xmm9, %xmm9
	vaddpd	%xmm5, %xmm0, %xmm0
	vaddpd	%xmm9, %xmm0, %xmm0
	vsqrtpd	%xmm0, %xmm0
	vdivpd	%xmm0, %xmm1, %xmm0
	vsubsd	%xmm0, %xmm2, %xmm2
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vsubsd	%xmm0, %xmm2, %xmm2
.L5:
	addl	%edx, %edx
	cmpl	%r8d, %edx
	je	.L6
	addl	%r9d, %edx
.L4:
	imulq	$56, %rdx, %rdx
	addq	%rcx, %rdx
	vsubsd	(%rdx), %xmm8, %xmm8
	vsubsd	8(%rdx), %xmm6, %xmm0
	vsubsd	16(%rdx), %xmm7, %xmm7
	vmulsd	48(%rdx), %xmm3, %xmm3
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm8, %xmm8, %xmm8
	vmulsd	%xmm7, %xmm7, %xmm7
	vaddsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm7, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm3, %xmm3
	vsubsd	%xmm3, %xmm2, %xmm2
.L6:
	vmovsd	80(%rax), %xmm0
	vmovsd	88(%rax), %xmm5
	addq	$56, %rax
	addl	$1, %r9d
	vmovsd	40(%rax), %xmm1
	vmovsd	48(%rax), %xmm3
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm5, %xmm5, %xmm5
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm5, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm4, %xmm3, %xmm1
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	subl	$1, %r8d
	jne	.L2
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovapd	%xmm2, %xmm0
	vmovaps	32(%rsp), %xmm8
	vmovaps	48(%rsp), %xmm9
	vmovaps	64(%rsp), %xmm10
	vmovaps	80(%rsp), %xmm11
	vmovaps	96(%rsp), %xmm12
	vmovaps	112(%rsp), %xmm13
	vmovaps	128(%rsp), %xmm14
	addq	$152, %rsp
	ret
.L7:
	movl	$4, %edx
	jmp	.L4
	.seh_endproc
	.p2align 4
	.def	simulate.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	simulate.constprop.0
simulate.constprop.0:
	subq	$1352, %rsp
	.seh_stackalloc	1352
	vmovaps	%xmm6, 1184(%rsp)
	.seh_savexmm	%xmm6, 1184
	vmovaps	%xmm7, 1200(%rsp)
	.seh_savexmm	%xmm7, 1200
	vmovaps	%xmm8, 1216(%rsp)
	.seh_savexmm	%xmm8, 1216
	vmovaps	%xmm9, 1232(%rsp)
	.seh_savexmm	%xmm9, 1232
	vmovaps	%xmm10, 1248(%rsp)
	.seh_savexmm	%xmm10, 1248
	vmovaps	%xmm11, 1264(%rsp)
	.seh_savexmm	%xmm11, 1264
	vmovaps	%xmm12, 1280(%rsp)
	.seh_savexmm	%xmm12, 1280
	vmovaps	%xmm13, 1296(%rsp)
	.seh_savexmm	%xmm13, 1296
	vmovaps	%xmm14, 1312(%rsp)
	.seh_savexmm	%xmm14, 1312
	vmovaps	%xmm15, 1328(%rsp)
	.seh_savexmm	%xmm15, 1328
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovupd	64(%rcx), %xmm3
	vmovupd	48(%rcx), %xmm2
	vmovupd	96(%rcx), %xmm1
	vmovupd	176(%rcx), %xmm5
	vmovdqu	%ymm0, 832(%rsp)
	vmovdqu	%ymm0, 896(%rsp)
	vmovdqu	%ymm0, 960(%rsp)
	vmovdqu	%ymm0, 1024(%rsp)
	vmovdqu	%ymm0, 1088(%rsp)
	vmovdqu	%ymm0, 1152(%rsp)
	vmovupd	(%rcx), %xmm0
	vmovsd	%xmm0, %xmm2, %xmm4
	vshufpd	$1, %xmm3, %xmm0, %xmm0
	vmovapd	%xmm4, 800(%rsp)
	vmovlpd	16(%rcx), %xmm3, %xmm4
	vmovapd	%xmm4, 928(%rsp)
	vmovupd	80(%rcx), %xmm3
	vmovupd	16(%rcx), %xmm4
	vmovapd	%xmm0, 864(%rsp)
	vshufpd	$1, %xmm3, %xmm4, %xmm0
	vmovapd	%xmm0, 992(%rsp)
	vmovupd	32(%rcx), %xmm0
	vmovsd	%xmm0, %xmm3, %xmm4
	vshufpd	$1, %xmm1, %xmm0, %xmm0
	vmovapd	%xmm4, 1056(%rsp)
	vmovupd	112(%rcx), %xmm4
	vmovapd	%xmm0, 1120(%rsp)
	vmovupd	160(%rcx), %xmm0
	vmovupd	208(%rcx), %xmm3
	vmovsd	%xmm4, %xmm0, %xmm7
	vshufpd	$1, %xmm5, %xmm4, %xmm4
	vmovapd	%xmm4, 880(%rsp)
	vmovlpd	128(%rcx), %xmm5, %xmm4
	vmovupd	192(%rcx), %xmm5
	vmovapd	%xmm4, 944(%rsp)
	vmovupd	128(%rcx), %xmm4
	vmovapd	%xmm7, 816(%rsp)
	vshufpd	$1, %xmm5, %xmm4, %xmm4
	vmovapd	%xmm4, 1008(%rsp)
	vmovupd	144(%rcx), %xmm4
	vmovsd	%xmm4, %xmm5, %xmm5
	vshufpd	$1, %xmm3, %xmm4, %xmm4
	vmovapd	%xmm5, 1072(%rsp)
	vmovsd	272(%rcx), %xmm6
	vmovapd	%xmm4, 1136(%rsp)
	vmovsd	224(%rcx), %xmm4
	vmovupd	800(%rsp), %ymm15
	vmovupd	864(%rsp), %ymm13
	vmovsd	%xmm4, 832(%rsp)
	vmovsd	232(%rcx), %xmm4
	vmovsd	%xmm4, 896(%rsp)
	vmovsd	240(%rcx), %xmm4
	vmovsd	%xmm4, 960(%rsp)
	vmovsd	248(%rcx), %xmm4
	vmovsd	%xmm4, 1024(%rsp)
	vmovsd	256(%rcx), %xmm4
	vmovsd	%xmm4, 1088(%rsp)
	vmovsd	264(%rcx), %xmm4
	vmovupd	1088(%rsp), %ymm7
	vmovsd	%xmm4, 1152(%rsp)
	vmovupd	832(%rsp), %ymm4
	vmovupd	%ymm7, 384(%rsp)
	vmovupd	%ymm4, 32(%rsp)
	vmovupd	896(%rsp), %ymm4
	vmovupd	%ymm4, 64(%rsp)
	vmovupd	928(%rsp), %ymm4
	vmovupd	%ymm4, (%rsp)
	vmovupd	960(%rsp), %ymm4
	vmovupd	%ymm4, 96(%rsp)
	vmovupd	992(%rsp), %ymm4
	vmovupd	%ymm4, 256(%rsp)
	vmovupd	1024(%rsp), %ymm4
	vmovupd	%ymm4, 352(%rsp)
	vmovupd	1056(%rsp), %ymm4
	vmovupd	%ymm4, 288(%rsp)
	vmovupd	1120(%rsp), %ymm5
	vmovupd	1152(%rsp), %ymm4
	vmovupd	%ymm5, 320(%rsp)
	vmovupd	%ymm4, 416(%rsp)
	testl	%edx, %edx
	jle	.L10
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vmovddup	%xmm2, %xmm5
	vunpckhpd	%xmm3, %xmm3, %xmm3
	xorl	%eax, %eax
	vxorpd	.LC2(%rip), %xmm1, %xmm4
	vxorpd	.LC2(%rip), %xmm6, %xmm6
	vbroadcastsd	.LC4(%rip), %ymm14
	vunpcklpd	%xmm2, %xmm4, %xmm4
	vinsertf128	$0x1, %xmm5, %ymm4, %ymm7
	vmovq	%xmm2, %xmm5
	vmovddup	%xmm1, %xmm4
	vxorpd	.LC2(%rip), %xmm0, %xmm2
	vmovupd	%ymm7, 544(%rsp)
	vmovq	%xmm1, %xmm7
	vxorpd	.LC2(%rip), %xmm3, %xmm1
	vmovupd	%ymm5, 576(%rsp)
	vmovupd	%ymm7, 640(%rsp)
	vmovddup	%xmm2, %xmm2
	vbroadcastsd	%xmm6, %ymm7
	vmovupd	%ymm7, 736(%rsp)
	vinsertf128	$0x1, %xmm4, %ymm2, %ymm4
	vunpcklpd	%xmm0, %xmm1, %xmm2
	vmovddup	%xmm1, %xmm1
	vmovupd	%ymm4, 608(%rsp)
	vinsertf128	$0x1, %xmm2, %ymm1, %ymm5
	vmovq	%xmm0, %xmm4
	vmovupd	%ymm5, 672(%rsp)
	vmovq	%xmm3, %xmm5
	vmovupd	%ymm4, 704(%rsp)
	vmovupd	%ymm5, 768(%rsp)
	.p2align 4
	.p2align 3
.L11:
	vpermpd	$149, %ymm15, %ymm5
	vpermpd	$254, %ymm15, %ymm7
	vbroadcastsd	%xmm15, %ymm2
	addl	$1, %eax
	vperm2f128	$33, 32(%rsp), %ymm15, %ymm0
	vpermpd	$149, %ymm13, %ymm4
	vmovupd	(%rsp), %ymm11
	vperm2f128	$33, 96(%rsp), %ymm11, %ymm6
	vshufpd	$5, %ymm0, %ymm15, %ymm1
	vpermpd	$100, %ymm0, %ymm0
	vsubpd	%ymm1, %ymm2, %ymm2
	vbroadcastsd	%xmm13, %ymm1
	vsubpd	%ymm0, %ymm5, %ymm5
	vbroadcastsd	32(%rsp), %ymm0
	vpermpd	$254, %ymm11, %ymm8
	vsubpd	%ymm0, %ymm7, %ymm7
	vperm2f128	$33, 64(%rsp), %ymm13, %ymm0
	vshufpd	$5, %ymm0, %ymm13, %ymm3
	vpermpd	$100, %ymm0, %ymm0
	vsubpd	%ymm3, %ymm1, %ymm1
	vpermpd	$254, %ymm13, %ymm3
	vsubpd	%ymm0, %ymm4, %ymm4
	vbroadcastsd	64(%rsp), %ymm0
	vmulpd	%ymm7, %ymm7, %ymm9
	vsubpd	%ymm0, %ymm3, %ymm12
	vbroadcastsd	%xmm11, %ymm0
	vshufpd	$5, %ymm6, %ymm11, %ymm3
	vpermpd	$100, %ymm6, %ymm6
	vsubpd	%ymm3, %ymm0, %ymm0
	vmulpd	%ymm1, %ymm1, %ymm10
	vpermpd	$149, %ymm11, %ymm3
	vsubpd	%ymm6, %ymm3, %ymm3
	vbroadcastsd	96(%rsp), %ymm6
	vmovupd	%ymm12, 128(%rsp)
	vsubpd	%ymm6, %ymm8, %ymm6
	vmulpd	%ymm5, %ymm5, %ymm8
	vmovupd	%ymm3, 160(%rsp)
	vmovapd	%ymm6, %ymm11
	vmovupd	%ymm11, 192(%rsp)
	vmulpd	%ymm2, %ymm2, %ymm6
	vaddpd	%ymm10, %ymm6, %ymm10
	vmulpd	%ymm0, %ymm0, %ymm6
	vaddpd	%ymm6, %ymm10, %ymm10
	vmulpd	%ymm4, %ymm4, %ymm6
	vaddpd	%ymm6, %ymm8, %ymm6
	vmulpd	%ymm3, %ymm3, %ymm8
	vaddpd	%ymm8, %ymm6, %ymm6
	vmulpd	%ymm12, %ymm12, %ymm8
	vsqrtpd	%ymm6, %ymm12
	vaddpd	%ymm8, %ymm9, %ymm8
	vmulpd	%ymm11, %ymm11, %ymm9
	vmulpd	%ymm6, %ymm12, %ymm12
	vaddpd	%ymm9, %ymm8, %ymm8
	vsqrtpd	%ymm10, %ymm9
	vdivpd	%ymm12, %ymm14, %ymm12
	vsqrtpd	%ymm8, %ymm6
	vmulpd	%ymm10, %ymm9, %ymm9
	vmulpd	%ymm8, %ymm6, %ymm6
	vdivpd	%ymm9, %ymm14, %ymm9
	vdivpd	%ymm6, %ymm14, %ymm6
	vpermpd	$144, %ymm9, %ymm8
	vinsertf128	$1, %xmm12, %ymm9, %ymm11
	vmulpd	544(%rsp), %ymm8, %ymm8
	vpermpd	$233, %ymm11, %ymm11
	vmulpd	608(%rsp), %ymm11, %ymm11
	vmovapd	%ymm8, %ymm3
	vpermpd	$3, %ymm9, %ymm8
	vmulpd	576(%rsp), %ymm8, %ymm8
	vmovupd	%ymm3, 224(%rsp)
	vmovupd	%ymm8, 448(%rsp)
	vpermpd	$2, %ymm12, %ymm8
	vmulpd	640(%rsp), %ymm8, %ymm10
	vmovupd	%ymm10, 480(%rsp)
	vpalignr	$8, %ymm12, %ymm9, %ymm10
	vpermpd	$163, %ymm10, %ymm10
	vmulpd	672(%rsp), %ymm10, %ymm10
	vbroadcastsd	%xmm6, %ymm8
	vmulpd	704(%rsp), %ymm8, %ymm8
	vmovupd	%ymm8, 512(%rsp)
	vpermpd	$78, %ymm9, %ymm8
	vperm2f128	$3, %ymm12, %ymm9, %ymm9
	vinsertf128	$1, %xmm5, %ymm2, %ymm12
	vpermpd	$233, %ymm12, %ymm12
	vshufpd	$1, %ymm9, %ymm8, %ymm8
	vpermpd	$144, %ymm2, %ymm9
	vinsertf128	$1, %xmm6, %ymm8, %ymm8
	vmulpd	%ymm11, %ymm12, %ymm12
	vpermpd	$1, %ymm6, %ymm6
	vmulpd	%ymm3, %ymm9, %ymm9
	vperm2f128	$3, %ymm5, %ymm2, %ymm3
	vaddpd	256(%rsp), %ymm9, %ymm9
	vmulpd	736(%rsp), %ymm8, %ymm8
	vaddpd	%ymm12, %ymm9, %ymm9
	vpalignr	$8, %ymm5, %ymm2, %ymm12
	vpermpd	$2, %ymm5, %ymm5
	vpermpd	$163, %ymm12, %ymm12
	vmulpd	%ymm10, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm9, %ymm9
	vpermpd	$78, %ymm2, %ymm12
	vpermpd	$3, %ymm2, %ymm2
	vshufpd	$1, %ymm3, %ymm12, %ymm12
	vinsertf128	$1, %xmm7, %ymm12, %ymm12
	vperm2f128	$3, %ymm4, %ymm1, %ymm3
	vmulpd	%ymm8, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm9, %ymm9
	vinsertf128	$1, %xmm4, %ymm1, %ymm12
	vpermpd	$233, %ymm12, %ymm12
	vmulpd	%ymm11, %ymm12, %ymm12
	vmovupd	%ymm9, 256(%rsp)
	vpermpd	$144, %ymm1, %ymm9
	vmulpd	224(%rsp), %ymm9, %ymm9
	vaddpd	288(%rsp), %ymm9, %ymm9
	vaddpd	%ymm12, %ymm9, %ymm9
	vpalignr	$8, %ymm4, %ymm1, %ymm12
	vpermpd	$2, %ymm4, %ymm4
	vpermpd	$163, %ymm12, %ymm12
	vmulpd	%ymm10, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm9, %ymm9
	vpermpd	$78, %ymm1, %ymm12
	vpermpd	$3, %ymm1, %ymm1
	vshufpd	$1, %ymm3, %ymm12, %ymm12
	vinsertf128	$1, 128(%rsp), %ymm12, %ymm12
	vmulpd	%ymm8, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm9, %ymm12
	vinsertf128	$1, 160(%rsp), %ymm0, %ymm9
	vpermpd	$233, %ymm9, %ymm9
	vmovupd	%ymm12, 288(%rsp)
	vmulpd	%ymm11, %ymm9, %ymm9
	vpalignr	$8, 160(%rsp), %ymm0, %ymm11
	vpermpd	$144, %ymm0, %ymm12
	vmulpd	224(%rsp), %ymm12, %ymm12
	vaddpd	320(%rsp), %ymm12, %ymm12
	vpermpd	$163, %ymm11, %ymm11
	vmulpd	%ymm10, %ymm11, %ymm10
	vperm2f128	$3, 160(%rsp), %ymm0, %ymm11
	vaddpd	%ymm9, %ymm12, %ymm9
	vaddpd	%ymm10, %ymm9, %ymm10
	vpermpd	$78, %ymm0, %ymm9
	vpermpd	$3, %ymm0, %ymm0
	vshufpd	$1, %ymm11, %ymm9, %ymm9
	vmovupd	192(%rsp), %ymm11
	vmulpd	768(%rsp), %ymm6, %ymm6
	vpermpd	$2, 160(%rsp), %ymm3
	vinsertf128	$1, %xmm11, %ymm9, %ymm9
	vmulpd	%ymm8, %ymm9, %ymm9
	vmovupd	448(%rsp), %ymm8
	vmulpd	%ymm8, %ymm2, %ymm2
	vaddpd	352(%rsp), %ymm2, %ymm2
	vmulpd	%ymm8, %ymm1, %ymm1
	vaddpd	384(%rsp), %ymm1, %ymm1
	vmulpd	%ymm8, %ymm0, %ymm0
	vaddpd	416(%rsp), %ymm0, %ymm0
	vaddpd	%ymm9, %ymm10, %ymm9
	vmovupd	512(%rsp), %ymm10
	vmovupd	%ymm9, 320(%rsp)
	vmovupd	480(%rsp), %ymm9
	vmulpd	%ymm9, %ymm5, %ymm5
	vmulpd	%ymm9, %ymm4, %ymm4
	vmulpd	%ymm9, %ymm3, %ymm3
	vaddpd	%ymm5, %ymm2, %ymm5
	vbroadcastsd	%xmm7, %ymm2
	vpermpd	$1, %ymm7, %ymm7
	vmulpd	%ymm10, %ymm2, %ymm2
	vaddpd	%ymm4, %ymm1, %ymm4
	vbroadcastsd	128(%rsp), %ymm1
	vmulpd	%ymm6, %ymm7, %ymm7
	vaddpd	%ymm3, %ymm0, %ymm3
	vbroadcastsd	%xmm11, %ymm0
	vmulpd	%ymm10, %ymm1, %ymm1
	vmulpd	%ymm10, %ymm0, %ymm0
	vaddpd	%ymm2, %ymm5, %ymm2
	vaddpd	%ymm1, %ymm4, %ymm1
	vaddpd	%ymm7, %ymm2, %ymm5
	vaddpd	%ymm0, %ymm3, %ymm0
	vpermpd	$1, 128(%rsp), %ymm2
	vmulpd	%ymm6, %ymm2, %ymm2
	vmovupd	%ymm5, 352(%rsp)
	vaddpd	%ymm2, %ymm1, %ymm2
	vpermpd	$1, %ymm11, %ymm1
	vmulpd	%ymm6, %ymm1, %ymm1
	vmovupd	%ymm2, 384(%rsp)
	vaddpd	%ymm1, %ymm0, %ymm3
	vmulpd	256(%rsp), %ymm14, %ymm0
	vmovupd	%ymm3, 416(%rsp)
	vaddpd	%ymm0, %ymm15, %ymm15
	vmulpd	288(%rsp), %ymm14, %ymm0
	vaddpd	%ymm0, %ymm13, %ymm13
	vmulpd	320(%rsp), %ymm14, %ymm0
	vaddpd	(%rsp), %ymm0, %ymm7
	vmulpd	352(%rsp), %ymm14, %ymm0
	vaddpd	32(%rsp), %ymm0, %ymm4
	vmulpd	%ymm2, %ymm14, %ymm0
	vaddpd	64(%rsp), %ymm0, %ymm5
	vmulpd	%ymm3, %ymm14, %ymm0
	vmovupd	%ymm7, (%rsp)
	vaddpd	96(%rsp), %ymm0, %ymm7
	vmovupd	%ymm4, 32(%rsp)
	vmovupd	%ymm5, 64(%rsp)
	vmovupd	%ymm7, 96(%rsp)
	cmpl	%edx, %eax
	jne	.L11
.L10:
	vpermpd	$68, %ymm13, %ymm0
	vpermpd	$68, %ymm15, %ymm2
	vpermpd	$238, %ymm15, %ymm1
	vshufpd	$12, %ymm0, %ymm2, %ymm2
	vpermpd	$238, %ymm13, %ymm0
	vpermpd	$68, (%rsp), %ymm4
	vpermpd	$238, 256(%rsp), %ymm3
	vshufpd	$12, %ymm0, %ymm1, %ymm1
	vmovupd	%xmm1, 112(%rcx)
	vpermpd	$68, 256(%rsp), %ymm0
	vpermpd	$68, 288(%rsp), %ymm6
	vpermpd	$238, 320(%rsp), %ymm5
	vmovupd	%xmm2, (%rcx)
	vextractf128	$0x1, %ymm1, 168(%rcx)
	vmovapd	64(%rsp), %xmm1
	vshufpd	$12, %ymm0, %ymm4, %ymm4
	vpermpd	$238, (%rsp), %ymm0
	vextractf128	$0x1, %ymm2, 56(%rcx)
	vmovupd	%xmm4, 16(%rcx)
	vmovapd	%xmm1, %xmm2
	vmovapd	96(%rsp), %xmm1
	vextractf128	$0x1, %ymm4, 72(%rcx)
	vshufpd	$12, %ymm3, %ymm0, %ymm0
	vmovupd	%xmm0, 128(%rcx)
	vpermpd	$68, 320(%rsp), %ymm3
	vextractf128	$0x1, %ymm0, 184(%rcx)
	vmovapd	32(%rsp), %xmm0
	vshufpd	$12, %ymm3, %ymm6, %ymm6
	vmovupd	%xmm6, 32(%rcx)
	vpermpd	$238, 288(%rsp), %ymm3
	vextractf128	$0x1, %ymm6, 88(%rcx)
	vunpcklpd	%xmm2, %xmm0, %xmm0
	vshufpd	$12, %ymm5, %ymm3, %ymm3
	vmovupd	%xmm3, 144(%rcx)
	vextractf128	$0x1, %ymm3, 200(%rcx)
	vmovapd	352(%rsp), %xmm3
	vunpcklpd	%xmm3, %xmm1, %xmm1
	vinsertf128	$0x1, %xmm1, %ymm0, %ymm0
	vmovupd	%ymm0, 224(%rcx)
	vpermilpd	$8, 416(%rsp), %ymm0
	vblendpd	$13, 384(%rsp), %ymm0, %ymm0
	vmovupd	%xmm0, 256(%rcx)
	vzeroupper
	vmovaps	1184(%rsp), %xmm6
	vmovaps	1200(%rsp), %xmm7
	vmovaps	1216(%rsp), %xmm8
	vmovaps	1232(%rsp), %xmm9
	vmovaps	1248(%rsp), %xmm10
	vmovaps	1264(%rsp), %xmm11
	vmovaps	1280(%rsp), %xmm12
	vmovaps	1296(%rsp), %xmm13
	vmovaps	1312(%rsp), %xmm14
	vmovaps	1328(%rsp), %xmm15
	addq	$1352, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC16:
	.ascii "%.9f\12\0"
.LC17:
	.ascii "DUMP\0"
.LC18:
	.ascii "state %016llx\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$320, %rsp
	.seh_stackalloc	320
	.seh_endprologue
	movl	$20000000, %edi
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	cmpl	$1, %ebx
	jle	.L14
	movq	8(%rsi), %rcx
	call	atol
	movl	%eax, %edi
.L14:
	vmovapd	.LC6(%rip), %xmm0
	movq	.LC7(%rip), %rax
	leaq	32(%rsp), %rcx
	vmovapd	%xmm0, 288(%rsp)
	vmovapd	.LC8(%rip), %ymm0
	movq	%rax, 304(%rsp)
	vmovupd	%ymm0, 32(%rsp)
	vmovapd	.LC9(%rip), %ymm0
	vmovupd	%ymm0, 64(%rsp)
	vmovapd	.LC10(%rip), %ymm0
	vmovupd	%ymm0, 96(%rsp)
	vmovapd	.LC11(%rip), %ymm0
	vmovupd	%ymm0, 128(%rsp)
	vmovapd	.LC12(%rip), %ymm0
	vmovupd	%ymm0, 160(%rsp)
	vmovapd	.LC13(%rip), %ymm0
	vmovupd	%ymm0, 192(%rsp)
	vmovapd	.LC14(%rip), %ymm0
	vmovupd	%ymm0, 224(%rsp)
	vmovapd	.LC15(%rip), %ymm0
	vmovupd	%ymm0, 256(%rsp)
	call	energy
	leaq	.LC16(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	movl	%edi, %edx
	leaq	32(%rsp), %rcx
	call	simulate.constprop.0
	call	energy
	leaq	.LC16(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	leaq	.LC17(%rip), %rcx
	call	getenv
	testq	%rax, %rax
	je	.L15
	leaq	32(%rsp), %rax
	leaq	312(%rsp), %r9
	movabsq	$1469598103934665603, %rdx
	movabsq	$1099511628211, %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
	movzbl	(%rax), %ecx
	addq	$1, %rax
	xorq	%rcx, %rdx
	imulq	%r8, %rdx
	cmpq	%rax, %r9
	jne	.L16
	leaq	.LC18(%rip), %rcx
	call	printf
.L15:
	xorl	%eax, %eax
	addq	$320, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1071644672
	.align 16
.LC2:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC4:
	.long	1202590843
	.long	1065646817
	.align 16
.LC6:
	.long	834993059
	.long	1071843270
	.long	1484154358
	.long	-1079915640
	.align 8
.LC7:
	.long	1394055596
	.long	1063299315
	.align 32
.LC8:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	-1478437133
	.long	-1086756887
	.align 32
.LC9:
	.long	-28276229
	.long	-1083517716
	.long	520850033
	.long	1056512307
	.long	-910277154
	.long	1078181180
	.long	876402988
	.long	1075010976
	.align 32
.LC10:
	.long	-1071654020
	.long	-1074622293
	.long	1814424560
	.long	-1078294791
	.long	-1684812612
	.long	1071867654
	.long	-176319333
	.long	1074167538
	.align 32
.LC11:
	.long	-1705375979
	.long	-1080438057
	.long	-643091496
	.long	1067666581
	.long	-1020081561
	.long	1075883981
	.long	836633008
	.long	1074823115
	.align 32
.LC12:
	.long	-504674692
	.long	-1076243629
	.long	-1199074238
	.long	-1074779103
	.long	-1088450797
	.long	1073559017
	.long	1594958772
	.long	1065434184
	.align 32
.LC13:
	.long	218613303
	.long	1065819465
	.long	-827860529
	.long	1076480490
	.long	-702126466
	.long	-1070712600
	.long	-1104839264
	.long	-1077111465
	.align 32
.LC14:
	.long	-1450107921
	.long	1072780060
	.long	1045740485
	.long	1072417919
	.long	-84787588
	.long	-1081725077
	.long	-1661722957
	.long	1063009746
	.align 32
.LC15:
	.long	-1459267798
	.long	1076806247
	.long	868786720
	.long	-1069946024
	.long	-1817451200
	.long	1070002675
	.long	374979658
	.long	1072649398
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	atol;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	getenv;	.scl	2;	.type	32;	.endef
