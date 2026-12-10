	.file	"slab_051.c"
	.text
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
	subq	$328, %rsp
	.seh_stackalloc	328
	vmovaps	%xmm6, 160(%rsp)
	.seh_savexmm	%xmm6, 160
	vmovaps	%xmm7, 176(%rsp)
	.seh_savexmm	%xmm7, 176
	vmovaps	%xmm8, 192(%rsp)
	.seh_savexmm	%xmm8, 192
	vmovaps	%xmm9, 208(%rsp)
	.seh_savexmm	%xmm9, 208
	vmovaps	%xmm10, 224(%rsp)
	.seh_savexmm	%xmm10, 224
	vmovaps	%xmm11, 240(%rsp)
	.seh_savexmm	%xmm11, 240
	vmovaps	%xmm12, 256(%rsp)
	.seh_savexmm	%xmm12, 256
	vmovaps	%xmm13, 272(%rsp)
	.seh_savexmm	%xmm13, 272
	vmovaps	%xmm14, 288(%rsp)
	.seh_savexmm	%xmm14, 288
	vmovaps	%xmm15, 304(%rsp)
	.seh_savexmm	%xmm15, 304
	.seh_endprologue
	vxorps	%xmm6, %xmm6, %xmm6
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$2000000, %ecx
	leaq	br_c9da233ec4e18c23c(%rip), %rax
	movl	$8, %edx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	vmovsd	.LC3(%rip), %xmm1
	xorl	%ecx, %ecx
	movabsq	$2361183241434822607, %r10
	movq	48(%rax), %r8
	movq	%rax, %r14
	movabsq	$15838000000, %r9
	.p2align 4
	.p2align 3
.L2:
	movq	%rcx, %rdx
	addq	$8, %r8
	shrq	$3, %rdx
	movq	%rdx, %rax
	mulq	%r10
	movq	%rcx, %rax
	addq	$7919, %rcx
	shrq	$4, %rdx
	imulq	$1000, %rdx, %rdx
	subq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vmulsd	.LC2(%rip), %xmm0, %xmm0
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, -8(%r8)
	cmpq	%r9, %rcx
	jne	.L2
	movq	48(%r14), %rbp
	movl	$3, %r12d
	leaq	15999992(%rbp), %rsi
.L3:
	vzeroupper
	call	brine_clock
	leaq	24(%rbp), %rbx
	leaq	24(%rbp), %rax
	vmovapd	.LC8(%rip), %ymm8
	vmovapd	.LC10(%rip), %ymm9
	vpxor	%xmm14, %xmm14, %xmm14
	vmovsd	%xmm0, 56(%rsp)
	vmovapd	.LC7(%rip), %ymm10
	.p2align 4
	.p2align 3
.L8:
	vmovupd	(%rax), %ymm0
	vmovupd	-8(%rax), %ymm5
	addq	$32, %rax
	vaddpd	.LC6(%rip), %ymm0, %ymm3
	vaddpd	.LC12(%rip), %ymm0, %ymm0
	vmovupd	-56(%rax), %ymm1
	vmovupd	-48(%rax), %ymm7
	vdivpd	%ymm3, %ymm10, %ymm3
	vsubpd	%ymm1, %ymm7, %ymm15
	vsubpd	%ymm1, %ymm5, %ymm4
	vsubpd	%ymm5, %ymm7, %ymm7
	vsubpd	%ymm5, %ymm1, %ymm1
	vdivpd	%ymm0, %ymm10, %ymm0
	vmulpd	%ymm3, %ymm7, %ymm7
	vmulpd	%ymm3, %ymm1, %ymm1
	vcmpneqpd	%ymm7, %ymm7, %ymm2
	vcmpltpd	%ymm1, %ymm7, %ymm6
	vcmpltpd	%ymm7, %ymm1, %ymm5
	vpand	%ymm1, %ymm7, %ymm13
	vpor	%ymm1, %ymm7, %ymm12
	vpor	%ymm2, %ymm6, %ymm6
	vpor	%ymm2, %ymm5, %ymm5
	vblendvpd	%ymm6, %ymm1, %ymm7, %ymm3
	vblendvpd	%ymm5, %ymm1, %ymm7, %ymm2
	vpblendvb	%ymm6, %ymm1, %ymm7, %ymm6
	vpblendvb	%ymm5, %ymm1, %ymm7, %ymm5
	vcmpeqpd	%ymm7, %ymm1, %ymm1
	vblendvpd	%ymm1, %ymm13, %ymm3, %ymm3
	vpblendvb	%ymm1, %ymm13, %ymm6, %ymm6
	vpor	.LC9(%rip), %ymm6, %ymm6
	vcmpltpd	%ymm3, %ymm8, %ymm11
	vcmpneqpd	%ymm3, %ymm3, %ymm7
	vblendvpd	%ymm1, %ymm12, %ymm2, %ymm2
	vpblendvb	%ymm1, %ymm12, %ymm5, %ymm5
	vpand	.LC11(%rip), %ymm5, %ymm5
	vpor	%ymm11, %ymm7, %ymm7
	vcmpeqpd	%ymm8, %ymm3, %ymm11
	vmulpd	%ymm4, %ymm0, %ymm4
	vmulpd	%ymm15, %ymm0, %ymm0
	vpandn	%ymm11, %ymm7, %ymm11
	vblendvpd	%ymm11, %ymm6, %ymm3, %ymm3
	vcmpneqpd	%ymm2, %ymm2, %ymm6
	vblendvpd	%ymm7, %ymm8, %ymm3, %ymm3
	vcmpltpd	%ymm9, %ymm2, %ymm7
	vcmpneqpd	%ymm4, %ymm4, %ymm1
	vpor	%ymm7, %ymm6, %ymm6
	vcmpeqpd	%ymm9, %ymm2, %ymm7
	vpand	%ymm0, %ymm4, %ymm12
	vpandn	%ymm7, %ymm6, %ymm7
	vblendvpd	%ymm7, %ymm5, %ymm2, %ymm2
	vcmpltpd	%ymm0, %ymm4, %ymm5
	vpor	%ymm0, %ymm4, %ymm7
	vblendvpd	%ymm6, %ymm9, %ymm2, %ymm2
	vcmpltpd	%ymm4, %ymm0, %ymm6
	vpor	%ymm1, %ymm5, %ymm5
	vpor	%ymm1, %ymm6, %ymm6
	vblendvpd	%ymm5, %ymm0, %ymm4, %ymm11
	vpblendvb	%ymm5, %ymm0, %ymm4, %ymm5
	vblendvpd	%ymm6, %ymm0, %ymm4, %ymm1
	vpblendvb	%ymm6, %ymm0, %ymm4, %ymm6
	vcmpeqpd	%ymm4, %ymm0, %ymm0
	vblendvpd	%ymm0, %ymm12, %ymm11, %ymm4
	vpblendvb	%ymm0, %ymm12, %ymm5, %ymm5
	vblendvpd	%ymm0, %ymm7, %ymm1, %ymm1
	vcmpltpd	%ymm4, %ymm3, %ymm13
	vcmpneqpd	%ymm4, %ymm4, %ymm12
	vpor	%ymm3, %ymm5, %ymm5
	vcmpeqpd	%ymm3, %ymm4, %ymm11
	vpblendvb	%ymm0, %ymm7, %ymm6, %ymm0
	vcmpltpd	%ymm2, %ymm1, %ymm6
	vpand	%ymm2, %ymm0, %ymm0
	vpor	%ymm13, %ymm12, %ymm12
	vblendvpd	%ymm12, %ymm3, %ymm4, %ymm4
	vcmpneqpd	%ymm1, %ymm1, %ymm3
	vblendvpd	%ymm11, %ymm5, %ymm4, %ymm4
	vcmpeqpd	%ymm2, %ymm1, %ymm5
	vpor	%ymm6, %ymm3, %ymm3
	vblendvpd	%ymm3, %ymm2, %ymm1, %ymm1
	vblendvpd	%ymm5, %ymm0, %ymm1, %ymm1
	vcmplepd	%ymm4, %ymm1, %ymm1
	vpsubq	%ymm1, %ymm14, %ymm14
	cmpq	%rsi, %rax
	jne	.L8
	vmovsd	15999992(%rbp), %xmm6
	vaddsd	.LC2(%rip), %xmm6, %xmm4
	vextracti128	$0x1, %ymm14, %xmm0
	vmovsd	.LC4(%rip), %xmm2
	vpaddq	%xmm14, %xmm0, %xmm0
	vmovsd	15999984(%rbp), %xmm11
	vpsrldq	$8, %xmm0, %xmm1
	vmovsd	15999976(%rbp), %xmm3
	vmovsd	56(%rsp), %xmm7
	vdivsd	%xmm4, %xmm2, %xmm4
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovsd	15999968(%rbp), %xmm1
	vmovq	%xmm0, %rdi
	vsubsd	%xmm11, %xmm3, %xmm0
	vsubsd	%xmm11, %xmm1, %xmm2
	vmulsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm4, %xmm2, %xmm2
	vucomisd	%xmm0, %xmm0
	vmovq	%xmm0, %rdx
	vmovq	%xmm2, %rcx
	setp	%r8b
	vcomisd	%xmm2, %xmm0
	ja	.L57
	testb	%r8b, %r8b
	jne	.L57
	movq	%rdx, %rax
	vmovapd	%xmm0, %xmm4
.L10:
	vucomisd	%xmm0, %xmm2
	jp	.L38
	jne	.L38
	movq	%rcx, %rax
	orq	%rdx, %rax
	vmovq	%rax, %xmm4
.L38:
	vmovsd	.LC1(%rip), %xmm5
	vcomisd	%xmm4, %xmm5
	ja	.L64
	vucomisd	%xmm4, %xmm4
	jp	.L64
	movabsq	$-4167731427214848790, %r15
	andq	%r15, %rax
	vucomisd	%xmm5, %xmm4
	jp	.L35
	vmovq	%xmm4, %r11
	cmove	%rax, %r11
	vmovq	%r11, %xmm4
.L35:
	vcomisd	%xmm0, %xmm2
	ja	.L63
	testb	%r8b, %r8b
	jne	.L63
	movq	%rdx, %rax
	vmovapd	%xmm0, %xmm5
.L34:
	vucomisd	%xmm0, %xmm2
	jp	.L32
	jne	.L32
	movq	%rcx, %rax
	andq	%rdx, %rax
	vmovq	%rax, %xmm5
.L32:
	vcomisd	.LC0(%rip), %xmm5
	ja	.L62
	vucomisd	%xmm5, %xmm5
	jp	.L62
	movabsq	$5055640609639927018, %rcx
	orq	%rcx, %rax
	vucomisd	.LC0(%rip), %xmm5
	jp	.L29
	vmovq	%xmm5, %rcx
	cmove	%rax, %rcx
	vmovq	%rcx, %xmm5
.L29:
	vaddsd	.LC5(%rip), %xmm6, %xmm6
	vmovsd	.LC4(%rip), %xmm2
	vsubsd	%xmm1, %xmm11, %xmm0
	vdivsd	%xmm6, %xmm2, %xmm6
	vsubsd	%xmm1, %xmm3, %xmm2
	vmulsd	%xmm6, %xmm0, %xmm0
	vmulsd	%xmm6, %xmm2, %xmm2
	vucomisd	%xmm0, %xmm0
	vmovq	%xmm0, %rax
	vmovq	%xmm2, %rdx
	setp	%r8b
	vcomisd	%xmm2, %xmm0
	ja	.L61
	testb	%r8b, %r8b
	jne	.L61
	movq	%rax, %rcx
	vmovapd	%xmm0, %xmm1
.L28:
	vucomisd	%xmm0, %xmm2
	jp	.L25
	jne	.L25
	movq	%rdx, %rcx
	orq	%rax, %rcx
	vmovq	%rcx, %xmm1
.L25:
	vcomisd	%xmm1, %xmm4
	ja	.L60
	vucomisd	%xmm1, %xmm1
	vmovapd	%xmm1, %xmm3
	jnp	.L23
.L60:
	vmovapd	%xmm4, %xmm3
.L23:
	vucomisd	%xmm4, %xmm1
	jp	.L21
	jne	.L21
	vmovq	%xmm4, %r11
	andq	%rcx, %r11
	vmovq	%r11, %xmm3
.L21:
	vcomisd	%xmm0, %xmm2
	ja	.L59
	testb	%r8b, %r8b
	jne	.L59
	movq	%rax, %rcx
	vmovapd	%xmm0, %xmm1
.L20:
	vucomisd	%xmm0, %xmm2
	jp	.L18
	jne	.L18
	movq	%rdx, %rcx
	andq	%rax, %rcx
	vmovq	%rcx, %xmm1
.L18:
	vcomisd	%xmm5, %xmm1
	ja	.L58
	vucomisd	%xmm1, %xmm1
	vmovapd	%xmm1, %xmm0
	jnp	.L16
.L58:
	vmovapd	%xmm5, %xmm0
.L16:
	vucomisd	%xmm5, %xmm1
	jp	.L14
	jne	.L14
	vmovq	%xmm5, %rax
	orq	%rcx, %rax
	vmovq	%rax, %xmm0
.L14:
	vcomisd	%xmm3, %xmm0
	sbbq	$-1, %rdi
	vzeroupper
	call	brine_clock
	vmovapd	.LC8(%rip), %ymm8
	vpxor	%xmm2, %xmm2, %xmm2
	vmovapd	.LC10(%rip), %ymm9
	vmovapd	.LC7(%rip), %ymm10
	vmovapd	%xmm0, %xmm6
	.p2align 4
	.p2align 3
.L11:
	vmovupd	(%rbx), %ymm0
	vmovupd	-24(%rbx), %ymm12
	addq	$32, %rbx
	vaddpd	.LC12(%rip), %ymm0, %ymm11
	vaddpd	.LC6(%rip), %ymm0, %ymm0
	vmovupd	-40(%rbx), %ymm1
	vmovupd	-48(%rbx), %ymm3
	vdivpd	%ymm11, %ymm10, %ymm11
	vsubpd	%ymm1, %ymm3, %ymm4
	vsubpd	%ymm1, %ymm12, %ymm5
	vsubpd	%ymm12, %ymm3, %ymm3
	vsubpd	%ymm12, %ymm1, %ymm1
	vdivpd	%ymm0, %ymm10, %ymm0
	vmulpd	%ymm11, %ymm1, %ymm1
	vmulpd	%ymm11, %ymm3, %ymm3
	vmaxpd	%ymm1, %ymm3, %ymm11
	vminpd	%ymm1, %ymm3, %ymm3
	vmulpd	%ymm4, %ymm0, %ymm4
	vmulpd	%ymm5, %ymm0, %ymm0
	vmaxpd	%ymm4, %ymm0, %ymm1
	vminpd	%ymm4, %ymm0, %ymm0
	vminpd	%ymm1, %ymm8, %ymm1
	vmaxpd	%ymm0, %ymm9, %ymm0
	vminpd	%ymm11, %ymm1, %ymm1
	vmaxpd	%ymm3, %ymm0, %ymm0
	vcmplepd	%ymm1, %ymm0, %ymm0
	vpsubq	%ymm0, %ymm2, %ymm2
	cmpq	%rsi, %rbx
	jne	.L11
	vextracti128	$0x1, %ymm2, %xmm0
	vmovsd	.LC4(%rip), %xmm4
	vmovsd	15999968(%rbp), %xmm11
	vpaddq	%xmm2, %xmm0, %xmm0
	vmovsd	15999992(%rbp), %xmm2
	vaddsd	.LC2(%rip), %xmm2, %xmm3
	vpsrldq	$8, %xmm0, %xmm1
	vmovsd	.LC1(%rip), %xmm14
	vaddsd	.LC5(%rip), %xmm2, %xmm2
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovsd	15999984(%rbp), %xmm1
	vdivsd	%xmm3, %xmm4, %xmm3
	vmovq	%xmm0, %r15
	vmovsd	15999976(%rbp), %xmm0
	vsubsd	%xmm1, %xmm11, %xmm5
	vsubsd	%xmm1, %xmm0, %xmm12
	vsubsd	%xmm11, %xmm0, %xmm0
	vsubsd	%xmm11, %xmm1, %xmm1
	vmulsd	%xmm3, %xmm12, %xmm12
	vmulsd	%xmm3, %xmm5, %xmm5
	vminsd	%xmm12, %xmm5, %xmm3
	vmaxsd	%xmm3, %xmm14, %xmm4
	vmaxsd	%xmm12, %xmm5, %xmm3
	vmovsd	.LC0(%rip), %xmm5
	vminsd	%xmm3, %xmm5, %xmm3
	vmovsd	.LC4(%rip), %xmm5
	vdivsd	%xmm2, %xmm5, %xmm2
	vmulsd	%xmm2, %xmm1, %xmm1
	vmulsd	%xmm2, %xmm0, %xmm0
	vminsd	%xmm1, %xmm0, %xmm2
	vmaxsd	%xmm1, %xmm0, %xmm0
	vmaxsd	%xmm2, %xmm4, %xmm4
	vminsd	%xmm0, %xmm3, %xmm1
	vcomisd	%xmm4, %xmm1
	sbbq	$-1, %r15
	vzeroupper
	call	brine_clock
	leaq	64(%rsp), %rcx
	vmovapd	%xmm0, %xmm11
	call	brine_sb_init
	movl	$17, %r8d
	leaq	64(%rsp), %rcx
	leaq	br_ce7438fc907b743df(%rip), %rdx
	call	brine_sb_cat
	movl	$102, %r9d
	movl	$1, %r8d
	leaq	64(%rsp), %rcx
	vsubsd	%xmm7, %xmm6, %xmm1
	vmulsd	.LC13(%rip), %xmm1, %xmm1
	call	brine_sb_fmt_f64
	movl	$17, %r8d
	leaq	64(%rsp), %rcx
	leaq	br_c2cde8cdb7fbcd48e(%rip), %rdx
	call	brine_sb_cat
	movl	$102, %r9d
	movl	$1, %r8d
	leaq	64(%rsp), %rcx
	vsubsd	%xmm6, %xmm11, %xmm1
	vmulsd	.LC13(%rip), %xmm1, %xmm1
	call	brine_sb_fmt_f64
	movl	$3, %r8d
	leaq	64(%rsp), %rcx
	leaq	br_cc2ab9317cdd5281f(%rip), %rdx
	call	brine_sb_cat
	leaq	64(%rsp), %rcx
	call	brine_sb_finish
	leaq	96(%rsp), %rcx
	movq	%rax, %rbx
	call	brine_sb_init
	movq	%rbx, %rdx
	leaq	96(%rsp), %rcx
	call	brine_sb_str
	movl	$1, %r8d
	leaq	96(%rsp), %rcx
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	call	brine_sb_cat
	leaq	96(%rsp), %rcx
	call	brine_out_sb
	movq	(%rbx), %rax
	testq	%rax, %rax
	js	.L43
	cmpq	$1, %rax
	je	.L41
	movq	.refptr.brine_mt(%rip), %rcx
	movl	(%rcx), %edx
	testl	%edx, %edx
	jne	.L42
	subq	$1, %rax
	movq	%rax, (%rbx)
.L43:
	subq	$1, %r12
	jne	.L3
	cmpq	%rdi, %r15
	leaq	128(%rsp), %rcx
	sete	%bl
	vzeroupper
	call	brine_sb_init
	movzbl	%bl, %edx
	leaq	128(%rsp), %rcx
	call	brine_sb_bool
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_cat
	leaq	128(%rsp), %rcx
	call	brine_out_sb
	movq	(%r14), %rax
	cmpq	$1, %rax
	je	.L5
	movq	.refptr.brine_mt(%rip), %rdx
	cmpl	$0, (%rdx)
	jne	.L6
	subq	$1, %rax
	movq	%rax, (%r14)
.L7:
	call	brine_rt_shutdown
	xorl	%eax, %eax
	vmovaps	160(%rsp), %xmm6
	vmovaps	176(%rsp), %xmm7
	vmovaps	192(%rsp), %xmm8
	vmovaps	208(%rsp), %xmm9
	vmovaps	224(%rsp), %xmm10
	vmovaps	240(%rsp), %xmm11
	vmovaps	256(%rsp), %xmm12
	vmovaps	272(%rsp), %xmm13
	vmovaps	288(%rsp), %xmm14
	vmovaps	304(%rsp), %xmm15
	addq	$328, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L59:
	movq	%rdx, %rcx
	vmovapd	%xmm2, %xmm1
	jmp	.L20
.L61:
	movq	%rdx, %rcx
	vmovapd	%xmm2, %xmm1
	jmp	.L28
.L62:
	vmovsd	.LC0(%rip), %xmm5
	jmp	.L29
.L63:
	movq	%rcx, %rax
	vmovapd	%xmm2, %xmm5
	jmp	.L34
.L64:
	vmovsd	.LC1(%rip), %xmm4
	jmp	.L35
.L57:
	movq	%rcx, %rax
	vmovapd	%xmm2, %xmm4
	jmp	.L10
.L42:
	lock subq	$1, (%rbx)
	jne	.L43
.L41:
	movq	%rbx, %rcx
	vzeroupper
	call	brine_str_free
	jmp	.L43
.L6:
	lock subq	$1, (%r14)
	jne	.L7
.L5:
	movq	%r14, %rcx
	call	brine_arr_free
	jmp	.L7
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
	.set	.LC0,.LC8
	.set	.LC1,.LC10
	.set	.LC2,.LC6
	.section .rdata,"dr"
	.align 8
.LC3:
	.long	0
	.long	1071644672
	.set	.LC4,.LC7
	.set	.LC5,.LC12
	.align 32
.LC6:
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.long	-755914244
	.long	1062232653
	.align 32
.LC7:
	.long	0
	.long	1072693248
	.long	0
	.long	1072693248
	.long	0
	.long	1072693248
	.long	0
	.long	1072693248
	.align 32
.LC8:
	.long	966823146
	.long	1177108057
	.long	966823146
	.long	1177108057
	.long	966823146
	.long	1177108057
	.long	966823146
	.long	1177108057
	.set	.LC9,.LC8
	.align 32
.LC10:
	.long	966823146
	.long	-970375591
	.long	966823146
	.long	-970375591
	.long	966823146
	.long	-970375591
	.long	966823146
	.long	-970375591
	.set	.LC11,.LC10
	.align 32
.LC12:
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.long	-755914244
	.long	1063281229
	.align 8
.LC13:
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
