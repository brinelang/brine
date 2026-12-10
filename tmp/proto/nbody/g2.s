	.file	"g2.c"
	.text
	.p2align 4
	.def	energy;	.scl	3;	.type	32;	.endef
	.seh_proc	energy
energy:
	subq	$152, %rsp
	.seh_stackalloc	152
	movaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	movaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	movaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	movaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	movaps	%xmm10, 64(%rsp)
	.seh_savexmm	%xmm10, 64
	movaps	%xmm11, 80(%rsp)
	.seh_savexmm	%xmm11, 80
	movaps	%xmm12, 96(%rsp)
	.seh_savexmm	%xmm12, 96
	movaps	%xmm13, 112(%rsp)
	.seh_savexmm	%xmm13, 112
	movaps	%xmm14, 128(%rsp)
	.seh_savexmm	%xmm14, 128
	.seh_endprologue
	movsd	.LC1(%rip), %xmm4
	movl	$1, %r8d
	movsd	24(%rcx), %xmm2
	movsd	32(%rcx), %xmm0
	movsd	40(%rcx), %xmm1
	movsd	48(%rcx), %xmm3
	mulsd	%xmm0, %xmm0
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	movq	%rcx, %r9
	movq	%rcx, %rax
	movl	$4, %ecx
	addsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movapd	%xmm3, %xmm1
	mulsd	%xmm4, %xmm1
	mulsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	addsd	%xmm1, %xmm0
.L2:
	movsd	(%rax), %xmm11
	movsd	8(%rax), %xmm1
	movsd	16(%rax), %xmm10
	cmpl	$4, %r8d
	je	.L7
	movupd	104(%rax), %xmm5
	movapd	%xmm11, %xmm6
	movupd	56(%rax), %xmm2
	movapd	%xmm1, %xmm8
	unpcklpd	%xmm6, %xmm6
	unpcklpd	%xmm8, %xmm8
	movapd	%xmm10, %xmm7
	movl	%ecx, %edx
	movapd	%xmm5, %xmm12
	movapd	%xmm6, %xmm13
	unpcklpd	%xmm7, %xmm7
	shrl	%edx
	movsd	%xmm2, %xmm12
	subpd	%xmm12, %xmm13
	movupd	120(%rax), %xmm12
	movapd	%xmm3, %xmm9
	unpcklpd	%xmm9, %xmm9
	movhps	160(%rax), %xmm5
	shufpd	$1, %xmm12, %xmm2
	mulpd	%xmm9, %xmm5
	movapd	%xmm2, %xmm14
	movapd	%xmm8, %xmm2
	subpd	%xmm14, %xmm2
	mulpd	%xmm13, %xmm13
	movapd	%xmm12, %xmm14
	movlpd	72(%rax), %xmm14
	movapd	%xmm7, %xmm12
	subpd	%xmm14, %xmm12
	mulpd	%xmm2, %xmm2
	mulpd	%xmm12, %xmm12
	addpd	%xmm13, %xmm2
	addpd	%xmm12, %xmm2
	sqrtpd	%xmm2, %xmm2
	divpd	%xmm2, %xmm5
	subsd	%xmm5, %xmm0
	unpckhpd	%xmm5, %xmm5
	subsd	%xmm5, %xmm0
	cmpl	$2, %edx
	jne	.L5
	movupd	216(%rax), %xmm2
	movupd	168(%rax), %xmm12
	movapd	%xmm2, %xmm5
	movhps	272(%rax), %xmm2
	movsd	%xmm12, %xmm5
	subpd	%xmm5, %xmm6
	mulpd	%xmm9, %xmm2
	movupd	232(%rax), %xmm5
	shufpd	$1, %xmm5, %xmm12
	subpd	%xmm12, %xmm8
	movlpd	184(%rax), %xmm5
	subpd	%xmm5, %xmm7
	mulpd	%xmm6, %xmm6
	mulpd	%xmm8, %xmm8
	mulpd	%xmm7, %xmm7
	addpd	%xmm8, %xmm6
	addpd	%xmm7, %xmm6
	sqrtpd	%xmm6, %xmm5
	divpd	%xmm5, %xmm2
	subsd	%xmm2, %xmm0
	unpckhpd	%xmm2, %xmm2
	subsd	%xmm2, %xmm0
.L5:
	addl	%edx, %edx
	cmpl	%ecx, %edx
	je	.L6
	addl	%r8d, %edx
.L4:
	imulq	$56, %rdx, %rdx
	addq	%r9, %rdx
	subsd	(%rdx), %xmm11
	subsd	8(%rdx), %xmm1
	subsd	16(%rdx), %xmm10
	mulsd	48(%rdx), %xmm3
	mulsd	%xmm1, %xmm1
	mulsd	%xmm11, %xmm11
	mulsd	%xmm10, %xmm10
	addsd	%xmm11, %xmm1
	addsd	%xmm10, %xmm1
	sqrtsd	%xmm1, %xmm1
	divsd	%xmm1, %xmm3
	subsd	%xmm3, %xmm0
.L6:
	movsd	80(%rax), %xmm1
	movsd	88(%rax), %xmm5
	addq	$56, %rax
	addl	$1, %r8d
	movsd	40(%rax), %xmm2
	movsd	48(%rax), %xmm3
	mulsd	%xmm1, %xmm1
	mulsd	%xmm5, %xmm5
	mulsd	%xmm2, %xmm2
	addsd	%xmm5, %xmm1
	addsd	%xmm2, %xmm1
	movapd	%xmm3, %xmm2
	mulsd	%xmm4, %xmm2
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	subl	$1, %ecx
	jne	.L2
	movaps	(%rsp), %xmm6
	movaps	16(%rsp), %xmm7
	movaps	32(%rsp), %xmm8
	movaps	48(%rsp), %xmm9
	movaps	64(%rsp), %xmm10
	movaps	80(%rsp), %xmm11
	movaps	96(%rsp), %xmm12
	movaps	112(%rsp), %xmm13
	movaps	128(%rsp), %xmm14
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
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$1160, %rsp
	.seh_stackalloc	1160
	movaps	%xmm6, 992(%rsp)
	.seh_savexmm	%xmm6, 992
	movaps	%xmm7, 1008(%rsp)
	.seh_savexmm	%xmm7, 1008
	movaps	%xmm8, 1024(%rsp)
	.seh_savexmm	%xmm8, 1024
	movaps	%xmm9, 1040(%rsp)
	.seh_savexmm	%xmm9, 1040
	movaps	%xmm10, 1056(%rsp)
	.seh_savexmm	%xmm10, 1056
	movaps	%xmm11, 1072(%rsp)
	.seh_savexmm	%xmm11, 1072
	movaps	%xmm12, 1088(%rsp)
	.seh_savexmm	%xmm12, 1088
	movaps	%xmm13, 1104(%rsp)
	.seh_savexmm	%xmm13, 1104
	movaps	%xmm14, 1120(%rsp)
	.seh_savexmm	%xmm14, 1120
	movaps	%xmm15, 1136(%rsp)
	.seh_savexmm	%xmm15, 1136
	.seh_endprologue
	movl	$288, %r8d
	movq	%rcx, %rbx
	movl	%edx, %esi
	leaq	704(%rsp), %rcx
	xorl	%edx, %edx
	call	memset
	movupd	48(%rbx), %xmm1
	movupd	(%rbx), %xmm2
	movupd	64(%rbx), %xmm3
	movupd	96(%rbx), %xmm0
	movapd	%xmm1, %xmm5
	movupd	208(%rbx), %xmm4
	movsd	%xmm2, %xmm5
	shufpd	$1, %xmm3, %xmm2
	movaps	%xmm2, 144(%rsp)
	movupd	16(%rbx), %xmm2
	movaps	%xmm5, 128(%rsp)
	movsd	%xmm2, %xmm3
	movaps	%xmm3, 160(%rsp)
	movupd	80(%rbx), %xmm3
	shufpd	$1, %xmm3, %xmm2
	movaps	%xmm2, 368(%rsp)
	movupd	32(%rbx), %xmm2
	movsd	%xmm2, %xmm3
	movaps	%xmm3, 384(%rsp)
	shufpd	$1, %xmm0, %xmm2
	movupd	160(%rbx), %xmm3
	movaps	%xmm2, 336(%rsp)
	movupd	112(%rbx), %xmm2
	movapd	%xmm3, %xmm5
	movsd	%xmm2, %xmm5
	movaps	%xmm5, 176(%rsp)
	movupd	176(%rbx), %xmm5
	shufpd	$1, %xmm5, %xmm2
	movaps	%xmm2, 192(%rsp)
	movupd	128(%rbx), %xmm2
	movsd	%xmm2, %xmm5
	movaps	%xmm5, 208(%rsp)
	movupd	192(%rbx), %xmm5
	shufpd	$1, %xmm5, %xmm2
	movaps	%xmm2, 352(%rsp)
	movupd	144(%rbx), %xmm2
	movsd	%xmm2, %xmm5
	shufpd	$1, %xmm4, %xmm2
	movaps	%xmm2, 464(%rsp)
	movsd	224(%rbx), %xmm2
	movaps	%xmm5, 320(%rsp)
	movsd	272(%rbx), %xmm5
	movsd	%xmm2, 736(%rsp)
	movsd	232(%rbx), %xmm2
	movsd	%xmm2, 784(%rsp)
	movsd	240(%rbx), %xmm2
	movsd	%xmm2, 832(%rsp)
	movapd	736(%rsp), %xmm6
	movsd	248(%rbx), %xmm2
	movaps	%xmm6, 224(%rsp)
	movapd	784(%rsp), %xmm6
	movsd	%xmm2, 880(%rsp)
	movsd	256(%rbx), %xmm2
	movaps	%xmm6, 240(%rsp)
	movapd	832(%rsp), %xmm6
	movsd	%xmm2, 928(%rsp)
	movsd	264(%rbx), %xmm2
	movaps	%xmm6, 96(%rsp)
	movapd	880(%rsp), %xmm6
	movsd	%xmm2, 976(%rsp)
	movaps	%xmm6, 432(%rsp)
	movapd	928(%rsp), %xmm6
	movaps	%xmm6, 448(%rsp)
	movapd	976(%rsp), %xmm6
	movaps	%xmm6, 416(%rsp)
	testl	%esi, %esi
	jle	.L10
	movapd	%xmm0, %xmm6
	xorpd	.LC3(%rip), %xmm5
	xorl	%eax, %eax
	movsd	.LC5(%rip), %xmm8
	unpckhpd	%xmm6, %xmm6
	movapd	%xmm6, %xmm2
	xorpd	.LC3(%rip), %xmm2
	movapd	%xmm1, %xmm6
	unpcklpd	%xmm1, %xmm6
	unpcklpd	%xmm8, %xmm8
	unpcklpd	%xmm2, %xmm2
	movaps	%xmm6, 592(%rsp)
	movq	%xmm1, %xmm6
	unpcklpd	%xmm1, %xmm2
	movapd	%xmm3, %xmm1
	xorpd	.LC3(%rip), %xmm1
	movaps	%xmm6, 608(%rsp)
	movaps	%xmm2, 624(%rsp)
	movapd	%xmm1, %xmm6
	unpcklpd	%xmm6, %xmm6
	movaps	%xmm6, 544(%rsp)
	movapd	%xmm0, %xmm6
	unpckhpd	%xmm0, %xmm6
	movaps	%xmm6, 640(%rsp)
	movdqa	%xmm0, %xmm6
	psrldq	$8, %xmm6
	movaps	%xmm6, 656(%rsp)
	movapd	%xmm4, %xmm6
	unpckhpd	%xmm6, %xmm6
	movapd	%xmm6, %xmm0
	xorpd	.LC3(%rip), %xmm0
	movapd	%xmm0, %xmm6
	unpcklpd	%xmm6, %xmm6
	movaps	%xmm6, 560(%rsp)
	unpcklpd	%xmm3, %xmm6
	movaps	%xmm6, 672(%rsp)
	movq	%xmm3, %xmm6
	movaps	%xmm6, 576(%rsp)
	movapd	%xmm5, %xmm6
	movdqa	%xmm4, %xmm5
	unpcklpd	%xmm6, %xmm6
	psrldq	$8, %xmm5
	movaps	%xmm6, 480(%rsp)
	movaps	%xmm5, 688(%rsp)
	.p2align 4
	.p2align 3
.L11:
	movapd	128(%rsp), %xmm6
	addl	$1, %eax
	movapd	176(%rsp), %xmm5
	movapd	224(%rsp), %xmm3
	movapd	144(%rsp), %xmm9
	movapd	%xmm6, %xmm2
	movapd	%xmm5, %xmm0
	movapd	%xmm5, %xmm14
	movapd	192(%rsp), %xmm10
	unpcklpd	%xmm6, %xmm2
	shufpd	$1, %xmm3, %xmm0
	movapd	%xmm6, %xmm1
	movapd	240(%rsp), %xmm15
	movapd	%xmm2, %xmm4
	movapd	%xmm2, %xmm7
	movapd	%xmm3, %xmm2
	shufpd	$1, %xmm5, %xmm1
	subpd	%xmm0, %xmm4
	movapd	%xmm6, %xmm0
	unpcklpd	%xmm3, %xmm2
	unpckhpd	%xmm6, %xmm0
	subpd	%xmm2, %xmm14
	movapd	%xmm9, %xmm2
	subpd	%xmm5, %xmm0
	unpcklpd	%xmm9, %xmm2
	movapd	%xmm10, %xmm11
	shufpd	$1, %xmm15, %xmm11
	subpd	%xmm1, %xmm7
	movaps	%xmm4, 256(%rsp)
	movaps	%xmm0, 64(%rsp)
	movapd	%xmm5, %xmm0
	movsd	%xmm3, %xmm0
	movapd	%xmm2, %xmm3
	subpd	%xmm11, %xmm2
	subpd	%xmm0, %xmm1
	movapd	%xmm10, %xmm11
	movapd	%xmm2, %xmm13
	movapd	%xmm9, %xmm2
	movapd	%xmm1, %xmm6
	unpckhpd	%xmm9, %xmm2
	movapd	%xmm9, %xmm1
	movapd	208(%rsp), %xmm9
	movaps	%xmm13, 272(%rsp)
	movapd	%xmm2, %xmm12
	shufpd	$1, %xmm10, %xmm1
	subpd	%xmm1, %xmm3
	subpd	%xmm10, %xmm12
	movaps	%xmm3, 112(%rsp)
	movaps	%xmm12, 80(%rsp)
	movapd	%xmm10, %xmm12
	movsd	%xmm15, %xmm12
	subpd	%xmm12, %xmm1
	movapd	%xmm9, %xmm12
	shufpd	$1, 96(%rsp), %xmm12
	movapd	%xmm1, %xmm5
	movapd	%xmm15, %xmm1
	unpcklpd	%xmm15, %xmm1
	movapd	160(%rsp), %xmm15
	subpd	%xmm1, %xmm11
	movapd	%xmm15, %xmm1
	unpcklpd	%xmm15, %xmm1
	movapd	%xmm1, %xmm2
	movapd	%xmm15, %xmm1
	movapd	%xmm2, %xmm0
	subpd	%xmm12, %xmm2
	movapd	%xmm15, %xmm12
	shufpd	$1, %xmm9, %xmm1
	unpckhpd	%xmm15, %xmm12
	subpd	%xmm1, %xmm0
	movapd	%xmm12, %xmm15
	movapd	96(%rsp), %xmm12
	movapd	%xmm2, %xmm10
	subpd	%xmm9, %xmm15
	movapd	%xmm9, %xmm2
	movsd	%xmm12, %xmm9
	subpd	%xmm9, %xmm1
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm15, 48(%rsp)
	movapd	%xmm7, %xmm15
	movapd	%xmm1, %xmm9
	movapd	%xmm12, %xmm1
	unpcklpd	%xmm12, %xmm1
	movapd	%xmm1, %xmm0
	movapd	%xmm2, %xmm1
	movapd	%xmm3, %xmm2
	subpd	%xmm0, %xmm1
	mulpd	%xmm3, %xmm2
	movapd	%xmm7, %xmm0
	movapd	80(%rsp), %xmm3
	mulpd	%xmm7, %xmm0
	mulpd	%xmm3, %xmm3
	movapd	%xmm1, %xmm12
	movapd	%xmm13, %xmm1
	mulpd	%xmm13, %xmm1
	movapd	%xmm8, %xmm13
	addpd	%xmm0, %xmm2
	movapd	32(%rsp), %xmm0
	mulpd	%xmm0, %xmm0
	addpd	%xmm0, %xmm2
	movapd	%xmm4, %xmm0
	mulpd	%xmm4, %xmm0
	movapd	%xmm5, %xmm4
	mulpd	%xmm5, %xmm4
	addpd	%xmm0, %xmm1
	movapd	%xmm10, %xmm0
	mulpd	%xmm10, %xmm0
	addpd	%xmm0, %xmm1
	movapd	64(%rsp), %xmm0
	mulpd	%xmm0, %xmm0
	addpd	%xmm0, %xmm3
	movapd	48(%rsp), %xmm0
	mulpd	%xmm0, %xmm0
	addpd	%xmm0, %xmm3
	movapd	%xmm6, %xmm0
	mulpd	%xmm6, %xmm0
	addpd	%xmm0, %xmm4
	movapd	%xmm9, %xmm0
	mulpd	%xmm9, %xmm0
	addpd	%xmm0, %xmm4
	movapd	%xmm14, %xmm0
	mulpd	%xmm14, %xmm0
	movapd	%xmm0, %xmm7
	movapd	%xmm11, %xmm0
	mulpd	%xmm11, %xmm0
	addpd	%xmm7, %xmm0
	movapd	%xmm12, %xmm7
	mulpd	%xmm12, %xmm7
	addpd	%xmm7, %xmm0
	sqrtpd	%xmm2, %xmm7
	mulpd	%xmm2, %xmm7
	movapd	%xmm8, %xmm2
	divpd	%xmm7, %xmm2
	sqrtpd	%xmm1, %xmm7
	mulpd	%xmm1, %xmm7
	movapd	%xmm8, %xmm1
	divpd	%xmm7, %xmm1
	sqrtpd	%xmm3, %xmm7
	mulpd	%xmm3, %xmm7
	divpd	%xmm7, %xmm13
	sqrtpd	%xmm4, %xmm7
	mulpd	%xmm4, %xmm7
	movapd	%xmm8, %xmm4
	divpd	%xmm7, %xmm4
	sqrtpd	%xmm0, %xmm7
	mulpd	%xmm0, %xmm7
	movapd	%xmm8, %xmm0
	movapd	%xmm13, %xmm3
	movapd	%xmm2, %xmm13
	unpcklpd	%xmm2, %xmm13
	mulpd	624(%rsp), %xmm13
	divpd	%xmm7, %xmm0
	movapd	%xmm2, %xmm7
	shufpd	$1, %xmm3, %xmm2
	mulpd	544(%rsp), %xmm2
	shufpd	$1, %xmm1, %xmm7
	mulpd	592(%rsp), %xmm7
	movaps	%xmm7, 496(%rsp)
	movapd	%xmm1, %xmm7
	shufpd	$1, %xmm1, %xmm7
	mulpd	608(%rsp), %xmm7
	movaps	%xmm7, 512(%rsp)
	movapd	640(%rsp), %xmm7
	mulpd	%xmm3, %xmm7
	movsd	%xmm1, %xmm3
	shufpd	$1, %xmm4, %xmm1
	mulpd	560(%rsp), %xmm3
	movaps	%xmm7, 288(%rsp)
	movapd	%xmm4, %xmm7
	unpcklpd	%xmm4, %xmm7
	mulpd	656(%rsp), %xmm7
	movaps	%xmm7, 528(%rsp)
	movapd	%xmm4, %xmm7
	unpckhpd	%xmm4, %xmm7
	movapd	%xmm15, %xmm4
	mulpd	672(%rsp), %xmm7
	unpcklpd	%xmm15, %xmm4
	movaps	%xmm15, 400(%rsp)
	shufpd	$1, 64(%rsp), %xmm15
	mulpd	%xmm2, %xmm15
	mulpd	%xmm13, %xmm4
	addpd	368(%rsp), %xmm4
	mulpd	480(%rsp), %xmm1
	movaps	%xmm7, 304(%rsp)
	movapd	%xmm0, %xmm7
	addpd	%xmm15, %xmm4
	movapd	64(%rsp), %xmm15
	unpcklpd	%xmm0, %xmm7
	movlpd	256(%rsp), %xmm15
	mulpd	%xmm3, %xmm15
	mulpd	576(%rsp), %xmm7
	addpd	%xmm15, %xmm4
	movapd	256(%rsp), %xmm15
	shufpd	$1, %xmm6, %xmm15
	mulpd	%xmm1, %xmm15
	addpd	%xmm15, %xmm4
	movapd	112(%rsp), %xmm15
	movaps	%xmm4, 368(%rsp)
	movapd	%xmm15, %xmm4
	unpcklpd	%xmm15, %xmm4
	shufpd	$1, 80(%rsp), %xmm15
	mulpd	%xmm2, %xmm15
	mulpd	%xmm13, %xmm4
	addpd	384(%rsp), %xmm4
	addpd	%xmm15, %xmm4
	movapd	80(%rsp), %xmm15
	movlpd	272(%rsp), %xmm15
	mulpd	%xmm3, %xmm15
	addpd	%xmm15, %xmm4
	movapd	272(%rsp), %xmm15
	shufpd	$1, %xmm5, %xmm15
	mulpd	%xmm1, %xmm15
	addpd	%xmm15, %xmm4
	movapd	32(%rsp), %xmm15
	movaps	%xmm4, 384(%rsp)
	movapd	%xmm15, %xmm4
	unpcklpd	%xmm15, %xmm4
	mulpd	%xmm4, %xmm13
	movapd	%xmm15, %xmm4
	shufpd	$1, 48(%rsp), %xmm4
	movapd	400(%rsp), %xmm15
	addpd	336(%rsp), %xmm13
	mulpd	%xmm2, %xmm4
	movapd	48(%rsp), %xmm2
	movsd	%xmm10, %xmm2
	mulpd	%xmm3, %xmm2
	addpd	%xmm13, %xmm4
	movapd	%xmm10, %xmm13
	shufpd	$1, %xmm9, %xmm13
	movapd	%xmm13, %xmm3
	movapd	480(%rsp), %xmm13
	mulpd	%xmm1, %xmm3
	addpd	%xmm4, %xmm2
	mulpd	%xmm0, %xmm13
	shufpd	$1, %xmm0, %xmm0
	movapd	256(%rsp), %xmm4
	shufpd	$1, %xmm4, %xmm15
	movapd	%xmm15, %xmm1
	movapd	496(%rsp), %xmm15
	addpd	%xmm3, %xmm2
	movapd	64(%rsp), %xmm3
	mulpd	%xmm15, %xmm1
	mulpd	288(%rsp), %xmm3
	addpd	352(%rsp), %xmm1
	movaps	%xmm2, 336(%rsp)
	movapd	%xmm13, %xmm2
	addpd	%xmm3, %xmm1
	movapd	%xmm6, %xmm3
	unpckhpd	%xmm6, %xmm3
	unpcklpd	%xmm6, %xmm6
	mulpd	304(%rsp), %xmm3
	addpd	%xmm3, %xmm1
	movapd	%xmm14, %xmm3
	mulpd	%xmm13, %xmm3
	movapd	%xmm1, %xmm13
	addpd	%xmm3, %xmm13
	movaps	%xmm13, 352(%rsp)
	movapd	112(%rsp), %xmm1
	movapd	272(%rsp), %xmm13
	mulpd	688(%rsp), %xmm0
	movapd	80(%rsp), %xmm3
	mulpd	288(%rsp), %xmm3
	shufpd	$1, %xmm13, %xmm1
	mulpd	%xmm15, %xmm1
	addpd	320(%rsp), %xmm1
	addpd	%xmm3, %xmm1
	movapd	%xmm5, %xmm3
	unpckhpd	%xmm5, %xmm3
	mulpd	304(%rsp), %xmm3
	addpd	%xmm3, %xmm1
	movapd	%xmm11, %xmm3
	mulpd	%xmm2, %xmm3
	mulpd	%xmm12, %xmm2
	addpd	%xmm3, %xmm1
	movapd	464(%rsp), %xmm3
	movaps	%xmm1, 320(%rsp)
	movapd	32(%rsp), %xmm1
	shufpd	$1, %xmm10, %xmm1
	mulpd	%xmm15, %xmm1
	shufpd	$1, %xmm10, %xmm10
	addpd	%xmm1, %xmm3
	movapd	48(%rsp), %xmm1
	mulpd	288(%rsp), %xmm1
	addpd	%xmm3, %xmm1
	movapd	%xmm9, %xmm3
	unpckhpd	%xmm9, %xmm3
	unpcklpd	%xmm9, %xmm9
	mulpd	304(%rsp), %xmm3
	addpd	%xmm1, %xmm3
	movapd	%xmm6, %xmm1
	movapd	528(%rsp), %xmm6
	mulpd	%xmm6, %xmm1
	addpd	%xmm2, %xmm3
	movapd	%xmm4, %xmm2
	shufpd	$1, %xmm4, %xmm2
	movapd	512(%rsp), %xmm4
	mulpd	%xmm4, %xmm2
	movaps	%xmm3, 464(%rsp)
	addpd	432(%rsp), %xmm2
	addpd	%xmm2, %xmm1
	movapd	%xmm14, %xmm2
	unpcklpd	%xmm14, %xmm2
	shufpd	$1, %xmm14, %xmm14
	mulpd	%xmm7, %xmm2
	addpd	%xmm1, %xmm2
	movapd	%xmm14, %xmm1
	mulpd	%xmm0, %xmm1
	movapd	%xmm2, %xmm14
	movapd	%xmm13, %xmm2
	shufpd	$1, %xmm13, %xmm2
	mulpd	%xmm4, %xmm2
	movapd	%xmm5, %xmm13
	addpd	448(%rsp), %xmm2
	unpcklpd	%xmm5, %xmm13
	movapd	%xmm11, %xmm5
	addpd	%xmm1, %xmm14
	movapd	%xmm13, %xmm1
	unpcklpd	%xmm11, %xmm5
	shufpd	$1, %xmm11, %xmm11
	mulpd	%xmm6, %xmm1
	movapd	%xmm12, %xmm13
	unpcklpd	%xmm12, %xmm13
	movaps	%xmm14, 432(%rsp)
	addpd	%xmm2, %xmm1
	movapd	%xmm5, %xmm2
	mulpd	%xmm7, %xmm2
	addpd	%xmm1, %xmm2
	movapd	%xmm11, %xmm1
	mulpd	%xmm0, %xmm1
	movapd	%xmm2, %xmm11
	movapd	%xmm9, %xmm2
	mulpd	%xmm6, %xmm2
	movapd	144(%rsp), %xmm6
	addpd	%xmm1, %xmm11
	movapd	%xmm10, %xmm1
	mulpd	%xmm4, %xmm1
	movapd	128(%rsp), %xmm4
	addpd	416(%rsp), %xmm1
	movaps	%xmm11, 448(%rsp)
	addpd	%xmm1, %xmm2
	movapd	%xmm13, %xmm1
	mulpd	%xmm7, %xmm1
	movapd	%xmm12, %xmm7
	shufpd	$1, %xmm12, %xmm7
	addpd	%xmm2, %xmm1
	movapd	%xmm7, %xmm2
	mulpd	%xmm0, %xmm2
	movapd	368(%rsp), %xmm0
	mulpd	%xmm8, %xmm0
	movapd	%xmm1, %xmm7
	addpd	%xmm2, %xmm7
	addpd	%xmm0, %xmm4
	movapd	384(%rsp), %xmm0
	movaps	%xmm7, 416(%rsp)
	mulpd	%xmm8, %xmm7
	mulpd	%xmm8, %xmm0
	movaps	%xmm4, 128(%rsp)
	addpd	%xmm0, %xmm6
	movapd	336(%rsp), %xmm0
	mulpd	%xmm8, %xmm0
	movaps	%xmm6, 144(%rsp)
	movapd	160(%rsp), %xmm6
	addpd	%xmm0, %xmm6
	movapd	352(%rsp), %xmm0
	mulpd	%xmm8, %xmm0
	movaps	%xmm6, 160(%rsp)
	movapd	176(%rsp), %xmm6
	addpd	%xmm0, %xmm6
	movapd	320(%rsp), %xmm0
	mulpd	%xmm8, %xmm0
	addpd	192(%rsp), %xmm0
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	movapd	%xmm3, %xmm0
	mulpd	%xmm8, %xmm0
	addpd	208(%rsp), %xmm0
	movaps	%xmm0, 208(%rsp)
	movapd	%xmm14, %xmm0
	mulpd	%xmm8, %xmm0
	addpd	224(%rsp), %xmm0
	movaps	%xmm0, 224(%rsp)
	movapd	%xmm11, %xmm0
	mulpd	%xmm8, %xmm0
	addpd	240(%rsp), %xmm0
	movaps	%xmm0, 240(%rsp)
	movapd	96(%rsp), %xmm0
	addpd	%xmm7, %xmm0
	movaps	%xmm0, 96(%rsp)
	cmpl	%esi, %eax
	jne	.L11
.L10:
	movapd	144(%rsp), %xmm3
	movapd	128(%rsp), %xmm5
	movapd	160(%rsp), %xmm6
	movapd	368(%rsp), %xmm4
	movapd	384(%rsp), %xmm7
	movapd	%xmm5, %xmm0
	unpckhpd	%xmm3, %xmm5
	movapd	336(%rsp), %xmm2
	movups	%xmm5, 56(%rbx)
	movapd	%xmm6, %xmm5
	unpcklpd	%xmm3, %xmm0
	movapd	192(%rsp), %xmm3
	unpckhpd	%xmm4, %xmm5
	movups	%xmm0, (%rbx)
	movapd	%xmm6, %xmm0
	movapd	208(%rsp), %xmm6
	movups	%xmm5, 72(%rbx)
	movapd	%xmm7, %xmm5
	unpcklpd	%xmm4, %xmm0
	movapd	352(%rsp), %xmm4
	unpckhpd	%xmm2, %xmm5
	movups	%xmm0, 16(%rbx)
	movapd	%xmm7, %xmm0
	movapd	320(%rsp), %xmm7
	movups	%xmm5, 88(%rbx)
	unpcklpd	%xmm2, %xmm0
	movapd	176(%rsp), %xmm5
	movapd	464(%rsp), %xmm2
	movups	%xmm0, 32(%rbx)
	movapd	%xmm5, %xmm0
	unpckhpd	%xmm3, %xmm5
	unpcklpd	%xmm3, %xmm0
	movups	%xmm5, 168(%rbx)
	movapd	%xmm6, %xmm5
	movups	%xmm0, 112(%rbx)
	movapd	%xmm6, %xmm0
	unpckhpd	%xmm4, %xmm5
	unpcklpd	%xmm4, %xmm0
	movups	%xmm5, 184(%rbx)
	movapd	%xmm7, %xmm5
	movups	%xmm0, 128(%rbx)
	movapd	%xmm7, %xmm0
	unpckhpd	%xmm2, %xmm5
	unpcklpd	%xmm2, %xmm0
	movups	%xmm5, 200(%rbx)
	movups	%xmm0, 144(%rbx)
	movapd	224(%rsp), %xmm0
	movhpd	240(%rsp), %xmm0
	movups	%xmm0, 224(%rbx)
	movapd	96(%rsp), %xmm0
	movhpd	432(%rsp), %xmm0
	movups	%xmm0, 240(%rbx)
	movapd	448(%rsp), %xmm0
	movhpd	416(%rsp), %xmm0
	movups	%xmm0, 256(%rbx)
	movaps	992(%rsp), %xmm6
	movaps	1008(%rsp), %xmm7
	movaps	1024(%rsp), %xmm8
	movaps	1040(%rsp), %xmm9
	movaps	1056(%rsp), %xmm10
	movaps	1072(%rsp), %xmm11
	movaps	1088(%rsp), %xmm12
	movaps	1104(%rsp), %xmm13
	movaps	1120(%rsp), %xmm14
	movaps	1136(%rsp), %xmm15
	addq	$1160, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC8:
	.ascii "%.9f\12\0"
.LC9:
	.ascii "DUMP\0"
.LC10:
	.ascii "state %016llx\12\0"
	.data
	.align 32
.LC0:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	-910277154
	.long	1078181180
	.long	876402988
	.long	1075010976
	.long	-1071654020
	.long	-1074622293
	.long	1814424560
	.long	-1078294791
	.long	-1684812612
	.long	1071867654
	.long	-176319333
	.long	1074167538
	.long	-1705375979
	.long	-1080438057
	.long	-643091496
	.long	1067666581
	.long	-1020081561
	.long	1075883981
	.long	836633008
	.long	1074823115
	.long	-504674692
	.long	-1076243629
	.long	-1199074238
	.long	-1074779103
	.long	-1088450797
	.long	1073559017
	.long	1594958772
	.long	1065434184
	.long	218613303
	.long	1065819465
	.long	-827860529
	.long	1076480490
	.long	-702126466
	.long	-1070712600
	.long	-1104839264
	.long	-1077111465
	.long	-1450107921
	.long	1072780060
	.long	1045740485
	.long	1072417919
	.long	-84787588
	.long	-1081725077
	.long	-1661722957
	.long	1063009746
	.long	-1459267798
	.long	1076806247
	.long	868786720
	.long	-1069946024
	.long	-1817451200
	.long	1070002675
	.long	374979658
	.long	1072649398
	.long	834993059
	.long	1071843270
	.long	1484154358
	.long	-1079915640
	.long	1394055596
	.long	1063299315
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
	movl	$280, %r8d
	leaq	.LC0(%rip), %rdx
	leaq	32(%rsp), %rcx
	call	memcpy
	movapd	.LC6(%rip), %xmm0
	leaq	32(%rsp), %rcx
	movq	.LC7(%rip), %rax
	movups	%xmm0, 56(%rsp)
	movq	%rax, 72(%rsp)
	call	energy
	leaq	.LC8(%rip), %rcx
	movapd	%xmm0, %xmm1
	movq	%xmm0, %rdx
	call	printf
	movl	%edi, %edx
	leaq	32(%rsp), %rcx
	call	simulate.constprop.0
	leaq	32(%rsp), %rcx
	call	energy
	leaq	.LC8(%rip), %rcx
	movapd	%xmm0, %xmm1
	movq	%xmm0, %rdx
	call	printf
	leaq	.LC9(%rip), %rcx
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
	cmpq	%r9, %rax
	jne	.L16
	leaq	.LC10(%rip), %rcx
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
.LC1:
	.long	0
	.long	1071644672
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC5:
	.long	1202590843
	.long	1065646817
	.align 16
.LC6:
	.long	-1478437133
	.long	-1086756887
	.long	-28276229
	.long	-1083517716
	.align 8
.LC7:
	.long	520850033
	.long	1056512307
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	atol;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	getenv;	.scl	2;	.type	32;	.endef
