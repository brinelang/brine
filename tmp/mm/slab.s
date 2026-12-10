	.file	"slab.c"
	.text
	.p2align 4
	.def	main__slab_builtin;	.scl	3;	.type	32;	.endef
	.seh_proc	main__slab_builtin
main__slab_builtin:
	.seh_endprologue
	vmovsd	40(%rsp), %xmm0
	vmovsd	48(%rsp), %xmm5
	vmovsd	56(%rsp), %xmm4
	vsubsd	%xmm3, %xmm2, %xmm2
	vsubsd	%xmm3, %xmm1, %xmm1
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vucomisd	%xmm2, %xmm2
	vmovq	%xmm2, %rax
	vmovq	%xmm1, %rdx
	setp	%r9b
	vcomisd	%xmm1, %xmm2
	ja	.L25
	movq	%rax, %r8
	vmovapd	%xmm2, %xmm0
	testb	%r9b, %r9b
	jne	.L25
.L3:
	vucomisd	%xmm2, %xmm1
	jp	.L5
	jne	.L5
	movq	%rdx, %r8
	orq	%rax, %r8
	vmovq	%r8, %xmm0
.L5:
	vcomisd	%xmm0, %xmm5
	ja	.L27
	vucomisd	%xmm0, %xmm0
	vmovapd	%xmm0, %xmm3
	jp	.L27
.L7:
	vucomisd	%xmm0, %xmm5
	jp	.L10
	jne	.L10
	vmovq	%xmm5, %r10
	andq	%r8, %r10
	vmovq	%r10, %xmm3
.L10:
	vcomisd	%xmm2, %xmm1
	ja	.L29
	movq	%rax, %r8
	vmovapd	%xmm2, %xmm0
	testb	%r9b, %r9b
	jne	.L29
.L12:
	vucomisd	%xmm2, %xmm1
	jp	.L14
	jne	.L14
	andq	%rax, %rdx
	movq	%rdx, %r8
	vmovq	%rdx, %xmm0
.L14:
	vcomisd	%xmm4, %xmm0
	ja	.L31
	vucomisd	%xmm0, %xmm0
	vmovapd	%xmm0, %xmm1
	jp	.L31
.L16:
	vucomisd	%xmm0, %xmm4
	jp	.L19
	jne	.L19
	vmovq	%xmm4, %rax
	orq	%r8, %rax
	vmovq	%rax, %xmm1
.L19:
	vunpcklpd	%xmm1, %xmm3, %xmm3
	vmovupd	%xmm3, (%rcx)
	ret
	.p2align 4,,10
	.p2align 3
.L31:
	vmovapd	%xmm4, %xmm1
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L27:
	vmovapd	%xmm5, %xmm3
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L29:
	movq	%rdx, %r8
	vmovapd	%xmm1, %xmm0
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%rdx, %r8
	vmovapd	%xmm1, %xmm0
	jmp	.L3
	.seh_endproc
	.p2align 4
	.def	main__slab_builtin.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	main__slab_builtin.constprop.0
main__slab_builtin.constprop.0:
	.seh_endprologue
	vmovsd	40(%rsp), %xmm0
	vsubsd	%xmm3, %xmm2, %xmm2
	vsubsd	%xmm3, %xmm1, %xmm1
	movq	%rcx, %rax
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vucomisd	%xmm2, %xmm2
	vmovq	%xmm2, %rcx
	vmovq	%xmm1, %r8
	setp	%r9b
	vcomisd	%xmm1, %xmm2
	ja	.L58
	movq	%rcx, %rdx
	vmovapd	%xmm2, %xmm0
	testb	%r9b, %r9b
	jne	.L58
.L40:
	vucomisd	%xmm2, %xmm1
	jp	.L42
	jne	.L42
	movq	%r8, %rdx
	orq	%rcx, %rdx
	vmovq	%rdx, %xmm0
.L42:
	vmovsd	.LC0(%rip), %xmm3
	vcomisd	%xmm0, %xmm3
	ja	.L55
	vucomisd	%xmm0, %xmm0
	jp	.L55
	movabsq	$-4167731427214848790, %r10
	andq	%r10, %rdx
	vucomisd	%xmm3, %xmm0
	jp	.L44
	vmovq	%xmm0, %r11
	cmove	%rdx, %r11
	vmovq	%r11, %xmm0
.L44:
	vcomisd	%xmm2, %xmm1
	ja	.L61
.L68:
	movq	%rcx, %rdx
	vmovapd	%xmm2, %xmm3
	testb	%r9b, %r9b
	jne	.L61
.L47:
	vucomisd	%xmm2, %xmm1
	jp	.L49
	jne	.L49
	movq	%r8, %rdx
	andq	%rcx, %rdx
	vmovq	%rdx, %xmm3
.L49:
	vcomisd	.LC1(%rip), %xmm3
	ja	.L57
	vucomisd	%xmm3, %xmm3
	jp	.L57
	movabsq	$5055640609639927018, %rcx
	orq	%rcx, %rdx
	vucomisd	.LC1(%rip), %xmm3
	jp	.L51
	vmovq	%xmm3, %rcx
	cmove	%rdx, %rcx
	vmovq	%rcx, %xmm3
.L51:
	vunpcklpd	%xmm3, %xmm0, %xmm0
	vmovupd	%xmm0, (%rax)
	ret
	.p2align 4,,10
	.p2align 3
.L57:
	vmovsd	.LC1(%rip), %xmm3
	vunpcklpd	%xmm3, %xmm0, %xmm0
	vmovupd	%xmm0, (%rax)
	ret
	.p2align 4,,10
	.p2align 3
.L55:
	vcomisd	%xmm2, %xmm1
	vmovapd	%xmm3, %xmm0
	jbe	.L68
.L61:
	movq	%r8, %rdx
	vmovapd	%xmm1, %xmm3
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L58:
	movq	%r8, %rdx
	vmovapd	%xmm1, %xmm0
	jmp	.L40
	.seh_endproc
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$408, %rsp
	.seh_stackalloc	408
	vmovaps	%xmm6, 240(%rsp)
	.seh_savexmm	%xmm6, 240
	vmovaps	%xmm7, 256(%rsp)
	.seh_savexmm	%xmm7, 256
	vmovaps	%xmm8, 272(%rsp)
	.seh_savexmm	%xmm8, 272
	vmovaps	%xmm9, 288(%rsp)
	.seh_savexmm	%xmm9, 288
	vmovaps	%xmm10, 304(%rsp)
	.seh_savexmm	%xmm10, 304
	vmovaps	%xmm11, 320(%rsp)
	.seh_savexmm	%xmm11, 320
	vmovaps	%xmm12, 336(%rsp)
	.seh_savexmm	%xmm12, 336
	vmovaps	%xmm13, 352(%rsp)
	.seh_savexmm	%xmm13, 352
	vmovaps	%xmm14, 368(%rsp)
	.seh_savexmm	%xmm14, 368
	vmovaps	%xmm15, 384(%rsp)
	.seh_savexmm	%xmm15, 384
	.seh_endprologue
	vxorps	%xmm6, %xmm6, %xmm6
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	xorl	%r8d, %r8d
	movl	$2000000, %ecx
	xorl	%r9d, %r9d
	leaq	br_c9da233ec4e18c23c(%rip), %rax
	movl	$8, %edx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	vmovsd	.LC2(%rip), %xmm7
	vmovsd	.LC3(%rip), %xmm1
	xorl	%ecx, %ecx
	movq	48(%rax), %r8
	movq	%rax, %r13
	movabsq	$2361183241434822607, %r11
	movabsq	$15838000000, %r10
	.p2align 4
	.p2align 3
.L70:
	movq	%rcx, %rdx
	addq	$8, %r8
	shrq	$3, %rdx
	movq	%rdx, %rax
	mulq	%r11
	movq	%rcx, %rax
	addq	$7919, %rcx
	shrq	$4, %rdx
	imulq	$1000, %rdx, %rdx
	subq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vmulsd	%xmm7, %xmm0, %xmm0
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, -8(%r8)
	cmpq	%r10, %rcx
	jne	.L70
	movq	48(%r13), %r15
	vmovsd	.LC4(%rip), %xmm6
	movl	$3, %r12d
	vmovsd	.LC5(%rip), %xmm8
	vmovsd	.LC0(%rip), %xmm12
	leaq	24(%r15), %rax
	vmovsd	.LC11(%rip), %xmm11
	leaq	15999976(%r15), %rdi
	movq	%rax, 72(%rsp)
	leaq	15999992(%r15), %rsi
.L71:
	call	brine_clock
	movq	%r15, %rbp
	xorl	%ebx, %ebx
	vmovapd	%xmm0, %xmm9
	cmpq	$1999999, 8(%r13)
	jg	.L77
.L79:
.L80:
	.p2align 4
	.p2align 3
.L78:
.L85:
.L84:
	vmovsd	24(%rbp), %xmm4
	vmovsd	8(%rbp), %xmm5
	leaq	112(%rsp), %rcx
	vmovsd	16(%rbp), %xmm10
	vmovsd	0(%rbp), %xmm1
	vaddsd	%xmm7, %xmm4, %xmm0
	vmovapd	%xmm5, %xmm2
	vmovapd	%xmm10, %xmm3
	vmovsd	%xmm1, 64(%rsp)
	vdivsd	%xmm0, %xmm6, %xmm0
	vmovsd	%xmm0, 32(%rsp)
	call	main__slab_builtin.constprop.0
	vaddsd	%xmm8, %xmm4, %xmm4
	vmovsd	120(%rsp), %xmm0
	vmovsd	64(%rsp), %xmm3
	vmovapd	%xmm10, %xmm2
	vmovapd	%xmm5, %xmm1
	leaq	128(%rsp), %rcx
	vmovsd	%xmm0, 48(%rsp)
	vmovsd	112(%rsp), %xmm0
	vdivsd	%xmm4, %xmm6, %xmm4
	vmovsd	%xmm0, 40(%rsp)
	vmovsd	%xmm4, 32(%rsp)
	call	main__slab_builtin
	vmovsd	136(%rsp), %xmm0
	vcomisd	128(%rsp), %xmm0
	sbbq	$-1, %rbx
	addq	$8, %rbp
	cmpq	%rbp, %rdi
	jne	.L78
.L82:
	call	brine_clock
	movq	72(%rsp), %rax
	vpxor	%xmm1, %xmm1, %xmm1
	vmovapd	%xmm0, %xmm10
	cmpq	$1999999, 8(%r13)
	jg	.L88
	.p2align 4
	.p2align 3
.L89:
	vmovupd	(%rax), %ymm0
	vmovupd	-24(%rax), %ymm15
	addq	$32, %rax
	vaddpd	.LC6(%rip), %ymm0, %ymm4
	vaddpd	.LC8(%rip), %ymm0, %ymm0
	vbroadcastsd	.LC4(%rip), %ymm13
	vmovupd	-40(%rax), %ymm14
	vmovupd	-48(%rax), %ymm2
	vdivpd	%ymm0, %ymm13, %ymm0
	vsubpd	%ymm14, %ymm15, %ymm5
	vsubpd	%ymm14, %ymm2, %ymm3
	vsubpd	%ymm15, %ymm14, %ymm14
	vsubpd	%ymm15, %ymm2, %ymm2
	vbroadcastsd	.LC1(%rip), %ymm15
	vdivpd	%ymm4, %ymm13, %ymm4
	vmulpd	%ymm3, %ymm0, %ymm3
	vmulpd	%ymm5, %ymm0, %ymm0
	vmaxpd	%ymm3, %ymm0, %ymm5
	vminpd	%ymm3, %ymm0, %ymm0
	vbroadcastsd	.LC0(%rip), %ymm3
	vminpd	%ymm5, %ymm15, %ymm5
	vmaxpd	%ymm0, %ymm3, %ymm0
	vmulpd	%ymm4, %ymm14, %ymm14
	vmulpd	%ymm4, %ymm2, %ymm2
	vmaxpd	%ymm14, %ymm2, %ymm4
	vminpd	%ymm14, %ymm2, %ymm2
	vminpd	%ymm4, %ymm5, %ymm4
	vmaxpd	%ymm2, %ymm0, %ymm0
	vcmplepd	%ymm4, %ymm0, %ymm0
	vpsubq	%ymm0, %ymm1, %ymm1
	cmpq	%rsi, %rax
	jne	.L89
	vmovsd	15999992(%r15), %xmm4
	vextracti128	$0x1, %ymm1, %xmm0
	vmovsd	15999968(%r15), %xmm5
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovsd	.LC1(%rip), %xmm13
	vaddsd	%xmm7, %xmm4, %xmm3
	vaddsd	%xmm8, %xmm4, %xmm4
	vpsrldq	$8, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovsd	15999984(%r15), %xmm1
	vmovq	%xmm0, %rbp
	vmovsd	15999976(%r15), %xmm0
	vdivsd	%xmm3, %xmm6, %xmm3
	vsubsd	%xmm1, %xmm5, %xmm2
	vdivsd	%xmm4, %xmm6, %xmm4
	vmulsd	%xmm3, %xmm2, %xmm14
	vsubsd	%xmm1, %xmm0, %xmm2
	vsubsd	%xmm5, %xmm0, %xmm0
	vsubsd	%xmm5, %xmm1, %xmm1
	vmulsd	%xmm3, %xmm2, %xmm2
	vminsd	%xmm2, %xmm14, %xmm15
	vmaxsd	%xmm2, %xmm14, %xmm2
	vmaxsd	%xmm15, %xmm12, %xmm3
	vminsd	%xmm2, %xmm13, %xmm2
	vmulsd	%xmm4, %xmm1, %xmm1
	vmulsd	%xmm4, %xmm0, %xmm0
	vminsd	%xmm1, %xmm0, %xmm4
	vmaxsd	%xmm1, %xmm0, %xmm0
	vmaxsd	%xmm4, %xmm3, %xmm3
	vminsd	%xmm0, %xmm2, %xmm1
	vcomisd	%xmm3, %xmm1
	sbbq	$-1, %rbp
.L100:
	vzeroupper
	call	brine_clock
	leaq	144(%rsp), %rcx
	vmovapd	%xmm0, %xmm14
	call	brine_sb_init
	leaq	br_ce7438fc907b743df(%rip), %rdx
	movl	$17, %r8d
	leaq	144(%rsp), %rcx
	call	brine_sb_cat
	movl	$102, %r9d
	movl	$1, %r8d
	leaq	144(%rsp), %rcx
	vsubsd	%xmm9, %xmm10, %xmm1
	vmulsd	%xmm11, %xmm1, %xmm1
	call	brine_sb_fmt_f64
	leaq	br_c2cde8cdb7fbcd48e(%rip), %rdx
	movl	$17, %r8d
	leaq	144(%rsp), %rcx
	call	brine_sb_cat
	movl	$102, %r9d
	movl	$1, %r8d
	leaq	144(%rsp), %rcx
	vsubsd	%xmm10, %xmm14, %xmm1
	vmulsd	%xmm11, %xmm1, %xmm1
	call	brine_sb_fmt_f64
	movl	$3, %r8d
	leaq	br_cc2ab9317cdd5281f(%rip), %rdx
	leaq	144(%rsp), %rcx
	call	brine_sb_cat
	leaq	144(%rsp), %rcx
	call	brine_sb_finish
	leaq	176(%rsp), %rcx
	movq	%rax, %r14
	call	brine_sb_init
	movq	%r14, %rdx
	leaq	176(%rsp), %rcx
	call	brine_sb_str
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	176(%rsp), %rcx
	call	brine_sb_cat
	leaq	176(%rsp), %rcx
	call	brine_out_sb
	movq	(%r14), %rax
	testq	%rax, %rax
	js	.L112
	cmpq	$1, %rax
	je	.L113
	movq	.refptr.brine_mt(%rip), %rdx
	movl	(%rdx), %edx
	testl	%edx, %edx
	jne	.L114
	subq	$1, %rax
	movq	%rax, (%r14)
.L112:
	subq	$1, %r12
	jne	.L71
	cmpq	%rbp, %rbx
	leaq	208(%rsp), %rcx
	sete	%bl
	call	brine_sb_init
	movzbl	%bl, %edx
	leaq	208(%rsp), %rcx
	call	brine_sb_bool
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	208(%rsp), %rcx
	call	brine_sb_cat
	leaq	208(%rsp), %rcx
	call	brine_out_sb
	movq	0(%r13), %rax
	cmpq	$1, %rax
	je	.L73
	movq	.refptr.brine_mt(%rip), %rdx
	cmpl	$0, (%rdx)
	jne	.L74
	subq	$1, %rax
	movq	%rax, 0(%r13)
.L75:
	call	brine_rt_shutdown
	xorl	%eax, %eax
	vmovaps	240(%rsp), %xmm6
	vmovaps	256(%rsp), %xmm7
	vmovaps	272(%rsp), %xmm8
	vmovaps	288(%rsp), %xmm9
	vmovaps	304(%rsp), %xmm10
	vmovaps	320(%rsp), %xmm11
	vmovaps	336(%rsp), %xmm12
	vmovaps	352(%rsp), %xmm13
	vmovaps	368(%rsp), %xmm14
	vmovaps	384(%rsp), %xmm15
	addq	$408, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L77:
.L81:
	vmovsd	24(%rbp), %xmm4
	vmovsd	8(%rbp), %xmm5
	leaq	80(%rsp), %rcx
	vmovsd	16(%rbp), %xmm10
	vmovsd	0(%rbp), %xmm1
	vaddsd	%xmm7, %xmm4, %xmm0
	vmovapd	%xmm5, %xmm2
	vmovapd	%xmm10, %xmm3
	vmovsd	%xmm1, 64(%rsp)
	vdivsd	%xmm0, %xmm6, %xmm0
	vmovsd	%xmm0, 32(%rsp)
	call	main__slab_builtin.constprop.0
	vaddsd	%xmm8, %xmm4, %xmm4
	vmovsd	88(%rsp), %xmm0
	vmovsd	64(%rsp), %xmm3
	vmovapd	%xmm10, %xmm2
	vmovapd	%xmm5, %xmm1
	leaq	96(%rsp), %rcx
	vmovsd	%xmm0, 48(%rsp)
	vmovsd	80(%rsp), %xmm0
	vdivsd	%xmm4, %xmm6, %xmm4
	vmovsd	%xmm0, 40(%rsp)
	vmovsd	%xmm4, 32(%rsp)
	call	main__slab_builtin
	vmovsd	104(%rsp), %xmm0
	vcomisd	96(%rsp), %xmm0
	sbbq	$-1, %rbx
	addq	$8, %rbp
	cmpq	%rdi, %rbp
	jne	.L77
	jmp	.L82
	.p2align 4,,10
	.p2align 3
.L88:
	vmovupd	(%rax), %ymm0
	vmovupd	-24(%rax), %ymm15
	addq	$32, %rax
	vaddpd	.LC6(%rip), %ymm0, %ymm4
	vaddpd	.LC8(%rip), %ymm0, %ymm0
	vbroadcastsd	.LC4(%rip), %ymm13
	vmovupd	-40(%rax), %ymm14
	vmovupd	-48(%rax), %ymm2
	vdivpd	%ymm0, %ymm13, %ymm0
	vsubpd	%ymm14, %ymm15, %ymm5
	vsubpd	%ymm14, %ymm2, %ymm3
	vsubpd	%ymm15, %ymm14, %ymm14
	vsubpd	%ymm15, %ymm2, %ymm2
	vbroadcastsd	.LC1(%rip), %ymm15
	vdivpd	%ymm4, %ymm13, %ymm4
	vmulpd	%ymm3, %ymm0, %ymm3
	vmulpd	%ymm5, %ymm0, %ymm0
	vmaxpd	%ymm3, %ymm0, %ymm5
	vminpd	%ymm3, %ymm0, %ymm0
	vminpd	%ymm5, %ymm15, %ymm5
	vmulpd	%ymm4, %ymm14, %ymm14
	vmulpd	%ymm4, %ymm2, %ymm2
	vmaxpd	%ymm14, %ymm2, %ymm4
	vminpd	%ymm14, %ymm2, %ymm2
	vminpd	%ymm4, %ymm5, %ymm4
	vbroadcastsd	.LC0(%rip), %ymm5
	vmaxpd	%ymm0, %ymm5, %ymm0
	vmaxpd	%ymm2, %ymm0, %ymm0
	vcmplepd	%ymm4, %ymm0, %ymm0
	vpsubq	%ymm0, %ymm1, %ymm1
	cmpq	%rsi, %rax
	jne	.L88
	vmovsd	15999992(%r15), %xmm14
	vextracti128	$0x1, %ymm1, %xmm0
	vmovsd	15999968(%r15), %xmm5
	vmovsd	15999976(%r15), %xmm2
	vpaddq	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm7, %xmm14, %xmm4
	vaddsd	%xmm8, %xmm14, %xmm14
	vpsrldq	$8, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovsd	15999984(%r15), %xmm1
	vmovq	%xmm0, %rbp
	vdivsd	%xmm4, %xmm6, %xmm4
	vsubsd	%xmm1, %xmm2, %xmm0
	vsubsd	%xmm1, %xmm5, %xmm3
	vsubsd	%xmm5, %xmm1, %xmm1
	vdivsd	%xmm14, %xmm6, %xmm14
	vmulsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm4, %xmm3, %xmm3
	vminsd	%xmm0, %xmm3, %xmm15
	vmaxsd	%xmm0, %xmm3, %xmm3
	vmovsd	.LC1(%rip), %xmm0
	vminsd	%xmm3, %xmm0, %xmm3
	vsubsd	%xmm5, %xmm2, %xmm0
	vmaxsd	%xmm15, %xmm12, %xmm4
	vmulsd	%xmm14, %xmm1, %xmm1
	vmulsd	%xmm14, %xmm0, %xmm0
	vminsd	%xmm1, %xmm0, %xmm2
	vmaxsd	%xmm1, %xmm0, %xmm0
	vmaxsd	%xmm2, %xmm4, %xmm4
	vminsd	%xmm0, %xmm3, %xmm1
	vcomisd	%xmm4, %xmm1
	sbbq	$-1, %rbp
	jmp	.L100
.L114:
	lock subq	$1, (%r14)
	jne	.L112
.L113:
	movq	%r14, %rcx
	call	brine_str_free
	jmp	.L112
.L74:
	lock subq	$1, 0(%r13)
	jne	.L75
.L73:
	movq	%r13, %rcx
	call	brine_arr_free
	jmp	.L75
	.seh_endproc
	.data
br_caf63c74c8601c8dd:
	.ascii "\12\0"
br_cc2ab9317cdd5281f:
	.ascii " ms\0"
br_c2cde8cdb7fbcd48e:
	.ascii " ms   ternaries: \0"
br_ce7438fc907b743df:
	.ascii "builtin min/max: \0"
br_c9da233ec4e18c23c:
	.ascii "slab.br:26:14\0"
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	966823146
	.long	-970375591
	.align 8
.LC1:
	.long	966823146
	.long	1177108057
	.set	.LC2,.LC8
	.align 8
.LC3:
	.long	0
	.long	1071644672
	.align 8
.LC4:
	.long	0
	.long	1072693248
	.set	.LC5,.LC6
	.align 32
.LC6:
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.align 32
.LC8:
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.align 8
.LC11:
	.long	0
	.long	1083129856
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_arr_new;	.scl	2;	.type	32;	.endef
	.def	brine_clock;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_sb_fmt_f64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_finish;	.scl	2;	.type	32;	.endef
	.def	brine_sb_str;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_sb_bool;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr.brine_mt, "dr"
	.p2align	3, 0
	.globl	.refptr.brine_mt
	.linkonce	discard
.refptr.brine_mt:
	.quad	brine_mt
