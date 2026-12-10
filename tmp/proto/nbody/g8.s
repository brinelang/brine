	.file	"g8.c"
	.text
	.p2align 4
	.def	energy;	.scl	3;	.type	32;	.endef
	.seh_proc	energy
energy:
	.seh_endprologue
	movl	$4, %r8d
	movl	$1, %r9d
	vmovsd	.LC0(%rip), %xmm17
	vmovsd	32(%rcx), %xmm0
	vmovsd	24(%rcx), %xmm2
	vmovsd	40(%rcx), %xmm1
	vmovsd	48(%rcx), %xmm16
	vmulsd	%xmm0, %xmm0, %xmm3
	vmulsd	%xmm2, %xmm2, %xmm2
	vmulsd	%xmm1, %xmm1, %xmm1
	movq	%rcx, %rax
	vmulsd	%xmm17, %xmm16, %xmm0
	vaddsd	%xmm2, %xmm3, %xmm3
	vaddsd	%xmm1, %xmm3, %xmm3
	vmulsd	%xmm0, %xmm3, %xmm3
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm3, %xmm3
.L2:
	vmovsd	(%rax), %xmm20
	vmovsd	8(%rax), %xmm2
	vmovsd	16(%rax), %xmm19
	cmpl	$4, %r9d
	je	.L7
	vmovupd	56(%rax), %xmm0
	vmovupd	104(%rax), %xmm1
	movl	%r8d, %edx
	vmovddup	%xmm20, %xmm5
	vmovupd	120(%rax), %xmm4
	vmovddup	%xmm2, %xmm23
	vmovddup	%xmm19, %xmm21
	shrl	%edx
	vmovsd	%xmm0, %xmm1, %xmm18
	vsubpd	%xmm18, %xmm5, %xmm18
	vmovddup	%xmm16, %xmm22
	vmovhps	160(%rax), %xmm1, %xmm1
	vshufpd	$1, %xmm4, %xmm0, %xmm0
	vsubpd	%xmm0, %xmm23, %xmm0
	vmovlpd	72(%rax), %xmm4, %xmm4
	vsubpd	%xmm4, %xmm21, %xmm4
	vmulpd	%xmm22, %xmm1, %xmm1
	vmulpd	%xmm18, %xmm18, %xmm18
	vmulpd	%xmm0, %xmm0, %xmm0
	vmulpd	%xmm4, %xmm4, %xmm4
	vaddpd	%xmm18, %xmm0, %xmm0
	vaddpd	%xmm4, %xmm0, %xmm0
	vsqrtpd	%xmm0, %xmm0
	vdivpd	%xmm0, %xmm1, %xmm0
	vsubsd	%xmm0, %xmm3, %xmm3
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vsubsd	%xmm0, %xmm3, %xmm3
	cmpl	$2, %edx
	jne	.L5
	vmovupd	168(%rax), %xmm4
	vmovupd	216(%rax), %xmm0
	vmovsd	%xmm4, %xmm0, %xmm1
	vsubpd	%xmm1, %xmm5, %xmm5
	vmovupd	232(%rax), %xmm1
	vmovhps	272(%rax), %xmm0, %xmm0
	vshufpd	$1, %xmm1, %xmm4, %xmm4
	vsubpd	%xmm4, %xmm23, %xmm23
	vmovlpd	184(%rax), %xmm1, %xmm1
	vsubpd	%xmm1, %xmm21, %xmm21
	vmulpd	%xmm5, %xmm5, %xmm5
	vmulpd	%xmm22, %xmm0, %xmm1
	vmulpd	%xmm23, %xmm23, %xmm23
	vmulpd	%xmm21, %xmm21, %xmm21
	vaddpd	%xmm23, %xmm5, %xmm0
	vaddpd	%xmm21, %xmm0, %xmm0
	vsqrtpd	%xmm0, %xmm0
	vdivpd	%xmm0, %xmm1, %xmm0
	vsubsd	%xmm0, %xmm3, %xmm3
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vsubsd	%xmm0, %xmm3, %xmm3
.L5:
	addl	%edx, %edx
	cmpl	%r8d, %edx
	je	.L6
	addl	%r9d, %edx
.L4:
	imulq	$56, %rdx, %rdx
	addq	%rcx, %rdx
	vsubsd	(%rdx), %xmm20, %xmm20
	vsubsd	8(%rdx), %xmm2, %xmm2
	vsubsd	16(%rdx), %xmm19, %xmm19
	vmulsd	48(%rdx), %xmm16, %xmm16
	vmulsd	%xmm2, %xmm2, %xmm2
	vmulsd	%xmm20, %xmm20, %xmm20
	vmulsd	%xmm19, %xmm19, %xmm19
	vaddsd	%xmm20, %xmm2, %xmm2
	vaddsd	%xmm19, %xmm2, %xmm2
	vsqrtsd	%xmm2, %xmm2, %xmm0
	vdivsd	%xmm0, %xmm16, %xmm16
	vsubsd	%xmm16, %xmm3, %xmm3
.L6:
	vmovsd	80(%rax), %xmm0
	addq	$56, %rax
	addl	$1, %r9d
	vmovsd	32(%rax), %xmm2
	vmovsd	40(%rax), %xmm1
	vmovsd	48(%rax), %xmm16
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm2, %xmm2
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm17, %xmm16, %xmm1
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm3, %xmm3
	subl	$1, %r8d
	jne	.L2
	vmovapd	%xmm3, %xmm0
	ret
.L7:
	movl	$4, %edx
	jmp	.L4
	.seh_endproc
	.p2align 4
	.def	simulate.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	simulate.constprop.0
simulate.constprop.0:
	subq	$520, %rsp
	.seh_stackalloc	520
	vmovaps	%xmm6, 384(%rsp)
	.seh_savexmm	%xmm6, 384
	vmovaps	%xmm7, 400(%rsp)
	.seh_savexmm	%xmm7, 400
	vmovaps	%xmm8, 416(%rsp)
	.seh_savexmm	%xmm8, 416
	vmovaps	%xmm9, 432(%rsp)
	.seh_savexmm	%xmm9, 432
	vmovaps	%xmm10, 448(%rsp)
	.seh_savexmm	%xmm10, 448
	vmovaps	%xmm11, 464(%rsp)
	.seh_savexmm	%xmm11, 464
	vmovaps	%xmm12, 480(%rsp)
	.seh_savexmm	%xmm12, 480
	vmovaps	%xmm13, 496(%rsp)
	.seh_savexmm	%xmm13, 496
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovupd	64(%rcx), %xmm2
	vmovupd	48(%rcx), %xmm3
	vmovupd	96(%rcx), %xmm1
	vmovupd	112(%rcx), %xmm4
	vmovupd	128(%rcx), %xmm6
	vmovdqu8	%zmm0, (%rsp)
	vmovdqu8	%zmm0, 64(%rsp)
	vmovdqu8	%zmm0, 128(%rsp)
	vmovdqu8	%zmm0, 192(%rsp)
	vmovdqu8	%zmm0, 256(%rsp)
	vmovdqu8	%zmm0, 320(%rsp)
	vmovupd	(%rcx), %xmm0
	vmovsd	%xmm0, %xmm3, %xmm5
	vshufpd	$1, %xmm2, %xmm0, %xmm0
	vmovapd	%xmm5, (%rsp)
	vmovlpd	16(%rcx), %xmm2, %xmm5
	vmovupd	80(%rcx), %xmm2
	vmovapd	%xmm0, 64(%rsp)
	vmovapd	%xmm5, 128(%rsp)
	vmovupd	16(%rcx), %xmm5
	vshufpd	$1, %xmm2, %xmm5, %xmm0
	vmovapd	%xmm0, 192(%rsp)
	vmovupd	32(%rcx), %xmm0
	vmovsd	%xmm0, %xmm2, %xmm5
	vshufpd	$1, %xmm1, %xmm0, %xmm0
	vmovapd	%xmm0, 320(%rsp)
	vmovupd	160(%rcx), %xmm0
	vmovapd	%xmm5, 256(%rsp)
	vmovupd	208(%rcx), %xmm2
	vmovsd	%xmm4, %xmm0, %xmm5
	vmovapd	%xmm5, 16(%rsp)
	vmovupd	176(%rcx), %xmm5
	vshufpd	$1, %xmm5, %xmm4, %xmm4
	vmovapd	%xmm4, 80(%rsp)
	vmovlpd	128(%rcx), %xmm5, %xmm5
	vmovapd	%xmm5, 144(%rsp)
	vmovupd	192(%rcx), %xmm5
	vshufpd	$1, %xmm5, %xmm6, %xmm4
	vmovapd	%xmm4, 208(%rsp)
	vmovupd	144(%rcx), %xmm4
	vmovsd	%xmm4, %xmm5, %xmm5
	vshufpd	$1, %xmm2, %xmm4, %xmm4
	vmovapd	%xmm5, 272(%rsp)
	vmovsd	272(%rcx), %xmm28
	vmovapd	%xmm4, 336(%rsp)
	vmovsd	224(%rcx), %xmm4
	vmovsd	%xmm4, 32(%rsp)
	vmovupd	(%rsp), %zmm5
	vmovsd	232(%rcx), %xmm4
	vmovsd	%xmm4, 96(%rsp)
	vmovupd	64(%rsp), %zmm17
	vmovsd	240(%rcx), %xmm4
	vmovsd	%xmm4, 160(%rsp)
	vmovsd	248(%rcx), %xmm4
	vmovupd	128(%rsp), %zmm16
	vmovsd	%xmm4, 224(%rsp)
	vmovsd	256(%rcx), %xmm4
	vmovsd	%xmm4, 288(%rsp)
	vmovsd	264(%rcx), %xmm4
	vmovupd	256(%rsp), %zmm6
	vmovsd	%xmm4, 352(%rsp)
	vmovupd	192(%rsp), %zmm4
	vmovupd	320(%rsp), %zmm9
	testl	%edx, %edx
	jle	.L10
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm3, %xmm8
	xorl	%eax, %eax
	movl	$4, %r8d
	vxorpd	.LC2(%rip), %xmm1, %xmm30
	vmovddup	%xmm3, %xmm10
	vxorpd	.LC2(%rip), %xmm0, %xmm29
	vunpckhpd	%xmm2, %xmm2, %xmm2
	vpbroadcastq	%r8, %zmm23
	vxorpd	.LC2(%rip), %xmm28, %xmm28
	vmovdqa64	.LC3(%rip), %zmm26
	vunpcklpd	%xmm3, %xmm30, %xmm30
	vmovddup	%xmm29, %xmm29
	vmovq	%xmm1, %xmm3
	vmovdqa64	.LC4(%rip), %zmm25
	vmovddup	%xmm1, %xmm1
	vbroadcastsd	%xmm28, %ymm28
	vinsertf64x2	$0x1, %xmm10, %ymm30, %ymm30
	vmovdqa64	.LC5(%rip), %zmm24
	vinsertf64x2	$0x1, %xmm1, %ymm29, %ymm29
	vxorpd	.LC2(%rip), %xmm2, %xmm1
	vmovq	%xmm2, %xmm2
	vbroadcastsd	.LC8(%rip), %zmm18
	vinsertf64x4	$0x1, %ymm3, %zmm29, %zmm29
	vmovq	%xmm0, %xmm3
	vmovdqa64	.LC9(%rip), %zmm22
	vmovdqa64	.LC10(%rip), %zmm21
	vunpcklpd	%xmm0, %xmm1, %xmm0
	vmovddup	%xmm1, %xmm27
	vmovdqa64	.LC11(%rip), %zmm20
	vmovdqa64	.LC12(%rip), %zmm19
	vinsertf64x2	$0x1, %xmm0, %ymm27, %ymm27
	vinsertf64x4	$0x1, %ymm8, %zmm30, %zmm30
	vinsertf64x4	$0x1, %ymm2, %zmm28, %zmm28
	vinsertf64x4	$0x1, %ymm3, %zmm27, %zmm27
	.p2align 4
	.p2align 3
.L11:
	vpermpd	%zmm5, %zmm25, %zmm0
	vpermpd	%zmm5, %zmm26, %zmm1
	addl	$1, %eax
	vsubpd	%zmm0, %zmm1, %zmm1
	vpermpd	%zmm5, %zmm24, %zmm12
	vpermpd	%zmm5, %zmm23, %zmm0
	vsubpd	%zmm0, %zmm12, %zmm12
	vpermpd	%zmm17, %zmm25, %zmm2
	vpermpd	%zmm17, %zmm26, %zmm0
	vsubpd	%zmm2, %zmm0, %zmm0
	vpermpd	%zmm17, %zmm24, %zmm11
	vpermpd	%zmm17, %zmm23, %zmm2
	vsubpd	%zmm2, %zmm11, %zmm11
	vpermpd	%zmm16, %zmm26, %zmm3
	vpermpd	%zmm16, %zmm25, %zmm2
	vsubpd	%zmm2, %zmm3, %zmm3
	vpermpd	%zmm16, %zmm24, %zmm31
	vpermpd	%zmm16, %zmm23, %zmm2
	vsubpd	%zmm2, %zmm31, %zmm31
	vmulpd	%zmm1, %zmm1, %zmm8
	vmulpd	%zmm0, %zmm0, %zmm2
	vmulpd	%zmm12, %zmm12, %zmm7
	vaddpd	%zmm2, %zmm8, %zmm8
	vmulpd	%zmm3, %zmm3, %zmm2
	vaddpd	%zmm2, %zmm8, %zmm8
	vmulpd	%zmm11, %zmm11, %zmm2
	vaddpd	%zmm2, %zmm7, %zmm7
	vmulpd	%zmm31, %zmm31, %zmm2
	vaddpd	%zmm2, %zmm7, %zmm7
	vsqrtpd	%zmm8, %zmm2
	vmulpd	%zmm8, %zmm2, %zmm2
	vsqrtpd	%zmm7, %zmm13
	vmulpd	%zmm7, %zmm13, %zmm13
	vdivpd	%zmm2, %zmm18, %zmm2
	vpermpd	%zmm2, %zmm22, %zmm10
	vmovapd	%zmm2, %zmm7
	vpermpd	%zmm2, %zmm21, %zmm8
	vmulpd	%zmm30, %zmm10, %zmm10
	vmulpd	%zmm29, %zmm8, %zmm8
	vdivpd	%zmm13, %zmm18, %zmm13
	vpermt2pd	%zmm13, %zmm20, %zmm7
	vpermt2pd	%zmm13, %zmm19, %zmm2
	vpermpd	%zmm1, %zmm22, %zmm13
	vmulpd	%zmm27, %zmm7, %zmm7
	vmulpd	%zmm28, %zmm2, %zmm2
	vmulpd	%zmm10, %zmm13, %zmm13
	vaddpd	%zmm4, %zmm13, %zmm4
	vpermpd	%zmm1, %zmm21, %zmm13
	vmulpd	%zmm8, %zmm13, %zmm13
	vaddpd	%zmm13, %zmm4, %zmm13
	vmovapd	%zmm1, %zmm4
	vpermt2pd	%zmm12, %zmm19, %zmm1
	vmulpd	%zmm2, %zmm1, %zmm1
	vpermt2pd	%zmm12, %zmm20, %zmm4
	vmulpd	%zmm7, %zmm4, %zmm4
	vaddpd	%zmm4, %zmm13, %zmm4
	vaddpd	%zmm1, %zmm4, %zmm4
	vpermpd	%zmm0, %zmm22, %zmm1
	vmulpd	%zmm10, %zmm1, %zmm1
	vaddpd	%zmm6, %zmm1, %zmm6
	vpermpd	%zmm0, %zmm21, %zmm1
	vmulpd	%zmm8, %zmm1, %zmm1
	vaddpd	%zmm1, %zmm6, %zmm6
	vmovapd	%zmm0, %zmm1
	vpermt2pd	%zmm11, %zmm19, %zmm0
	vpermt2pd	%zmm11, %zmm20, %zmm1
	vmulpd	%zmm7, %zmm1, %zmm1
	vaddpd	%zmm1, %zmm6, %zmm6
	vmulpd	%zmm2, %zmm0, %zmm1
	vpermpd	%zmm3, %zmm21, %zmm0
	vmulpd	%zmm8, %zmm0, %zmm0
	vaddpd	%zmm1, %zmm6, %zmm6
	vpermpd	%zmm3, %zmm22, %zmm1
	vmulpd	%zmm10, %zmm1, %zmm1
	vaddpd	%zmm9, %zmm1, %zmm1
	vaddpd	%zmm0, %zmm1, %zmm1
	vmovapd	%zmm3, %zmm0
	vpermt2pd	%zmm31, %zmm19, %zmm3
	vpermt2pd	%zmm31, %zmm20, %zmm0
	vmulpd	%zmm7, %zmm0, %zmm0
	vaddpd	%zmm0, %zmm1, %zmm1
	vmulpd	%zmm2, %zmm3, %zmm0
	vaddpd	%zmm0, %zmm1, %zmm9
	vmulpd	%zmm18, %zmm4, %zmm0
	vaddpd	%zmm0, %zmm5, %zmm5
	vmulpd	%zmm18, %zmm6, %zmm0
	vaddpd	%zmm0, %zmm17, %zmm17
	vmulpd	%zmm18, %zmm9, %zmm0
	vaddpd	%zmm0, %zmm16, %zmm16
	cmpl	%edx, %eax
	jne	.L11
.L10:
	vmovdqa	.LC13(%rip), %ymm1
	vmovapd	%ymm5, %ymm3
	vmovdqa	.LC14(%rip), %ymm0
	vmovapd	%ymm5, %ymm8
	vmovapd	%ymm16, %ymm2
	vmovapd	%ymm16, %ymm7
	vpermt2pd	%ymm17, %ymm1, %ymm8
	vpermt2pd	%ymm17, %ymm0, %ymm3
	vpermt2pd	%ymm4, %ymm1, %ymm7
	vextractf64x2	$2, %zmm17, %xmm17
	vpermt2pd	%ymm4, %ymm0, %ymm2
	vpermi2pd	%ymm9, %ymm6, %ymm1
	vpermi2pd	%ymm9, %ymm6, %ymm0
	vextractf64x2	$2, %zmm4, %xmm4
	vmovupd	%xmm1, 32(%rcx)
	vextractf64x2	$0x1, %ymm1, 88(%rcx)
	vextractf64x2	$0x1, %ymm0, 200(%rcx)
	vextractf64x2	$2, %zmm16, %xmm1
	vmovupd	%xmm8, (%rcx)
	vextractf64x2	$0x1, %ymm8, 56(%rcx)
	vextractf64x2	$0x1, %ymm7, 72(%rcx)
	vmovupd	%xmm0, 144(%rcx)
	vextractf64x2	$0x1, %ymm3, 168(%rcx)
	vextractf64x2	$0x1, %ymm2, 184(%rcx)
	vextractf64x2	$2, %zmm5, %xmm0
	vmovupd	%xmm7, 16(%rcx)
	vmovupd	%xmm3, 112(%rcx)
	vmovupd	%xmm2, 128(%rcx)
	vunpcklpd	%xmm4, %xmm1, %xmm1
	vunpcklpd	%xmm17, %xmm0, %xmm0
	vinsertf64x2	$0x1, %xmm1, %ymm0, %ymm0
	vmovupd	%ymm0, 224(%rcx)
	vmovdqa64	.LC15(%rip), %zmm0
	vpermi2pd	%zmm9, %zmm6, %zmm0
	vmovupd	%xmm0, 256(%rcx)
	vzeroupper
	vmovaps	384(%rsp), %xmm6
	vmovaps	400(%rsp), %xmm7
	vmovaps	416(%rsp), %xmm8
	vmovaps	432(%rsp), %xmm9
	vmovaps	448(%rsp), %xmm10
	vmovaps	464(%rsp), %xmm11
	vmovaps	480(%rsp), %xmm12
	vmovaps	496(%rsp), %xmm13
	addq	$520, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC23:
	.ascii "%.9f\12\0"
.LC24:
	.ascii "DUMP\0"
.LC25:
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
	vmovapd	.LC17(%rip), %xmm0
	movq	.LC18(%rip), %rax
	leaq	32(%rsp), %rcx
	vmovapd	%xmm0, 288(%rsp)
	vmovapd	.LC19(%rip), %zmm0
	movq	%rax, 304(%rsp)
	vmovupd	%zmm0, 32(%rsp)
	vmovapd	.LC20(%rip), %zmm0
	vmovupd	%zmm0, 96(%rsp)
	vmovapd	.LC21(%rip), %zmm0
	vmovupd	%zmm0, 160(%rsp)
	vmovapd	.LC22(%rip), %zmm0
	vmovupd	%zmm0, 224(%rsp)
	call	energy
	leaq	.LC23(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	movl	%edi, %edx
	leaq	32(%rsp), %rcx
	call	simulate.constprop.0
	call	energy
	leaq	.LC23(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	leaq	.LC24(%rip), %rcx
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
	leaq	.LC25(%rip), %rcx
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
	.align 64
.LC3:
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	1
	.quad	1
	.quad	1
	.quad	2
	.align 64
.LC4:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	2
	.quad	3
	.quad	4
	.quad	3
	.align 64
.LC5:
	.quad	2
	.quad	3
	.quad	3
	.quad	3
	.quad	3
	.quad	3
	.quad	3
	.quad	3
	.align 8
.LC8:
	.long	1202590843
	.long	1065646817
	.align 64
.LC9:
	.quad	0
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC10:
	.quad	1
	.quad	4
	.quad	4
	.quad	5
	.quad	6
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC11:
	.quad	2
	.quad	5
	.quad	7
	.quad	7
	.quad	8
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC12:
	.quad	3
	.quad	6
	.quad	8
	.quad	9
	.quad	9
	.quad	0
	.quad	0
	.quad	0
	.align 32
.LC13:
	.quad	0
	.quad	4
	.quad	1
	.quad	5
	.align 32
.LC14:
	.quad	2
	.quad	6
	.quad	3
	.quad	7
	.align 64
.LC15:
	.quad	4
	.quad	12
	.quad	10
	.quad	11
	.quad	12
	.quad	13
	.quad	14
	.quad	15
	.align 16
.LC17:
	.long	834993059
	.long	1071843270
	.long	1484154358
	.long	-1079915640
	.align 8
.LC18:
	.long	1394055596
	.long	1063299315
	.align 64
.LC19:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	-1478437133
	.long	-1086756887
	.long	-28276229
	.long	-1083517716
	.long	520850033
	.long	1056512307
	.long	-910277154
	.long	1078181180
	.long	876402988
	.long	1075010976
	.align 64
.LC20:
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
	.align 64
.LC21:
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
	.align 64
.LC22:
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
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	atol;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	getenv;	.scl	2;	.type	32;	.endef
