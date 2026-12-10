	.file	"v2_simd8.c"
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
	subq	$552, %rsp
	.seh_stackalloc	552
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
	vmovaps	%xmm14, 512(%rsp)
	.seh_savexmm	%xmm14, 512
	vmovaps	%xmm15, 528(%rsp)
	.seh_savexmm	%xmm15, 528
	.seh_endprologue
	vpxord	%xmm25, %xmm25, %xmm25
	movl	$16, %eax
	kmovb	%eax, %k1
	vmovupd	(%rcx), %xmm2
	vmovupd	64(%rcx), %xmm1
	vmovupd	48(%rcx), %xmm0
	vmovupd	96(%rcx), %xmm3
	vshufpd	$1, %xmm1, %xmm2, %xmm7
	vmovupd	112(%rcx), %xmm4
	vmovsd	%xmm2, %xmm0, %xmm6
	vmovupd	80(%rcx), %xmm2
	vmovupd	%zmm25, (%rsp)
	vmovupd	%zmm25, 128(%rsp)
	vmovapd	%xmm6, (%rsp)
	vmovlpd	16(%rcx), %xmm1, %xmm6
	vmovupd	32(%rcx), %xmm1
	vmovapd	%xmm6, 128(%rsp)
	vmovupd	16(%rcx), %xmm6
	vmovupd	%zmm25, 64(%rsp)
	vmovupd	%zmm25, 192(%rsp)
	vmovapd	%xmm7, 64(%rsp)
	vshufpd	$1, %xmm2, %xmm6, %xmm7
	vshufpd	$1, %xmm3, %xmm1, %xmm6
	vmovapd	%xmm7, 192(%rsp)
	vmovsd	%xmm1, %xmm2, %xmm7
	vmovupd	176(%rcx), %xmm1
	vmovupd	160(%rcx), %xmm2
	vmovupd	%zmm25, 256(%rsp)
	vmovupd	%zmm25, 320(%rsp)
	vmovapd	%xmm7, 256(%rsp)
	vmovupd	128(%rcx), %xmm7
	vmovapd	%xmm6, 320(%rsp)
	vmovsd	%xmm4, %xmm2, %xmm6
	vmovapd	%xmm6, 16(%rsp)
	vshufpd	$1, %xmm1, %xmm4, %xmm6
	vmovupd	144(%rcx), %xmm4
	vmovapd	%xmm6, 80(%rsp)
	vmovlpd	128(%rcx), %xmm1, %xmm6
	vmovupd	192(%rcx), %xmm1
	vmovapd	%xmm6, 144(%rsp)
	vshufpd	$1, %xmm1, %xmm7, %xmm6
	vmovsd	%xmm4, %xmm1, %xmm7
	vmovapd	%xmm6, 208(%rsp)
	vmovapd	%xmm7, 272(%rsp)
	vmovupd	208(%rcx), %xmm1
	vmovupd	(%rsp), %zmm17
	vmovupd	64(%rsp), %zmm20
	vmovupd	128(%rsp), %zmm18
	vshufpd	$1, %xmm1, %xmm4, %xmm7
	vmovupd	256(%rsp), %zmm5
	vmovupd	192(%rsp), %zmm4
	vmovapd	%xmm7, 336(%rsp)
	vbroadcastsd	224(%rcx), %zmm17{%k1}
	vmovupd	320(%rsp), %zmm16
	vbroadcastsd	232(%rcx), %zmm20{%k1}
	vbroadcastsd	240(%rcx), %zmm18{%k1}
	vbroadcastsd	248(%rcx), %zmm4{%k1}
	vbroadcastsd	256(%rcx), %zmm5{%k1}
	vbroadcastsd	264(%rcx), %zmm16{%k1}
	testl	%edx, %edx
	jle	.L10
	vunpckhpd	%xmm3, %xmm3, %xmm3
	vmovq	%xmm0, %xmm7
	vmovddup	%xmm0, %xmm8
	xorl	%eax, %eax
	vunpcklpd	%xmm0, %xmm3, %xmm12
	vmovddup	%xmm2, %xmm14
	vmovq	%xmm3, %xmm0
	vbroadcastsd	272(%rcx), %ymm15
	vmovddup	%xmm3, %xmm3
	vinsertf64x2	$0x1, %xmm8, %ymm12, %ymm12
	vmovdqa64	.LC2(%rip), %zmm11
	vmovdqa64	.LC3(%rip), %zmm10
	vinsertf64x2	$0x1, %xmm3, %ymm14, %ymm14
	vinsertf64x4	$0x1, %ymm7, %zmm12, %zmm12
	vmovdqa64	.LC4(%rip), %zmm9
	vmovdqa64	.LC8(%rip), %zmm29
	vinsertf64x4	$0x1, %ymm0, %zmm14, %zmm14
	vunpckhpd	%xmm1, %xmm1, %xmm0
	vmovq	%xmm2, %xmm1
	vmovdqa64	.LC9(%rip), %zmm8
	vunpcklpd	%xmm2, %xmm0, %xmm2
	vmovddup	%xmm0, %xmm13
	vmovq	%xmm0, %xmm0
	vmovdqa64	.LC10(%rip), %zmm28
	vinsertf64x4	$0x1, %ymm0, %zmm15, %zmm15
	vbroadcastsd	.LC6(%rip), %zmm0
	vinsertf64x2	$0x1, %xmm2, %ymm13, %ymm13
	vmovdqa64	.LC11(%rip), %zmm7
	vmovdqa64	.LC12(%rip), %zmm27
	vmovdqa64	.LC13(%rip), %zmm6
	vinsertf64x4	$0x1, %ymm1, %zmm13, %zmm13
	vmovdqa64	.LC14(%rip), %zmm26
	vmovdqa64	.LC15(%rip), %zmm31
	vmovapd	%zmm0, %zmm30
	vmovapd	%xmm0, 256(%rsp)
	.p2align 4
	.p2align 3
.L11:
	vpermpd	%zmm17, %zmm10, %zmm0
	vpermpd	%zmm17, %zmm11, %zmm2
	addl	$1, %eax
	vmovupd	%zmm25, (%rsp)
	vsubpd	%zmm0, %zmm2, %zmm2
	vpermpd	%zmm20, %zmm11, %zmm1
	vpermpd	%zmm20, %zmm10, %zmm0
	vmovupd	%zmm25, 64(%rsp)
	vsubpd	%zmm0, %zmm1, %zmm1
	vpermpd	%zmm18, %zmm10, %zmm3
	vpermpd	%zmm18, %zmm11, %zmm0
	vmovupd	%zmm25, 128(%rsp)
	vsubpd	%zmm3, %zmm0, %zmm0
	vextracti32x4	$1, %zmm17, %xmm24
	vpermpd	%zmm17, %zmm9, %zmm3
	vmovupd	%zmm25, 192(%rsp)
	vsubpd	%xmm3, %xmm24, %xmm24
	vextracti32x4	$1, %zmm20, %xmm23
	vpermpd	%zmm20, %zmm9, %zmm3
	vsubpd	%xmm3, %xmm23, %xmm23
	vextracti32x4	$1, %zmm18, %xmm22
	vpermpd	%zmm18, %zmm9, %zmm3
	vsubpd	%xmm3, %xmm22, %xmm22
	vmulpd	%zmm2, %zmm2, %zmm21
	vmulpd	%zmm1, %zmm1, %zmm3
	vmovapd	%xmm24, (%rsp)
	vmulpd	%xmm24, %xmm24, %xmm19
	vmovapd	%xmm23, 64(%rsp)
	vmovapd	256(%rsp), %xmm24
	vmovapd	%xmm22, 128(%rsp)
	vaddpd	%zmm3, %zmm21, %zmm21
	vmulpd	%zmm0, %zmm0, %zmm3
	vaddpd	%zmm3, %zmm21, %zmm21
	vmulpd	%xmm23, %xmm23, %xmm3
	vpermpd	%zmm0, %zmm29, %zmm23
	vaddpd	%xmm3, %xmm19, %xmm19
	vmulpd	%xmm22, %xmm22, %xmm3
	vaddpd	%xmm3, %xmm19, %xmm19
	vsqrtpd	%zmm21, %zmm3
	vmulpd	%zmm21, %zmm3, %zmm3
	vsqrtpd	%xmm19, %xmm21
	vmulpd	%xmm19, %xmm21, %xmm19
	vdivpd	%zmm3, %zmm30, %zmm3
	vpermpd	%zmm3, %zmm29, %zmm21
	vmulpd	%zmm12, %zmm21, %zmm21
	vdivpd	%xmm19, %xmm24, %xmm24
	vpermpd	%zmm2, %zmm29, %zmm19
	vmulpd	%zmm21, %zmm19, %zmm19
	vmulpd	%zmm21, %zmm23, %zmm23
	vsubpd	%zmm19, %zmm4, %zmm22
	vaddpd	%zmm4, %zmm19, %zmm19
	vpermpd	%zmm2, %zmm28, %zmm4
	vpternlogq	$216, %zmm8, %zmm19, %zmm22
	vsubpd	%zmm23, %zmm16, %zmm19
	vaddpd	%zmm16, %zmm23, %zmm23
	vpermpd	%zmm1, %zmm28, %zmm16
	vpternlogq	$216, %zmm8, %zmm23, %zmm19
	vpermpd	%zmm3, %zmm28, %zmm23
	vmulpd	%zmm14, %zmm23, %zmm23
	vmulpd	%zmm23, %zmm4, %zmm4
	vmulpd	%zmm23, %zmm16, %zmm16
	vmovapd	%xmm24, 192(%rsp)
	vpermpd	%zmm1, %zmm29, %zmm24
	vmulpd	%zmm21, %zmm24, %zmm24
	vsubpd	%zmm24, %zmm5, %zmm21
	vaddpd	%zmm5, %zmm24, %zmm24
	vpermpd	%zmm0, %zmm28, %zmm5
	vmulpd	%zmm23, %zmm5, %zmm5
	vsubpd	%zmm4, %zmm22, %zmm23
	vaddpd	%zmm22, %zmm4, %zmm4
	vpternlogq	$216, %zmm8, %zmm24, %zmm21
	vpternlogq	$216, %zmm7, %zmm4, %zmm23
	vmovapd	%zmm3, %zmm4
	vsubpd	%zmm16, %zmm21, %zmm22
	vpermt2pd	192(%rsp), %zmm27, %zmm4
	vaddpd	%zmm21, %zmm16, %zmm16
	vpermt2pd	192(%rsp), %zmm26, %zmm3
	vmulpd	%zmm13, %zmm4, %zmm4
	vsubpd	%zmm5, %zmm19, %zmm21
	vaddpd	%zmm19, %zmm5, %zmm5
	vmulpd	%zmm15, %zmm3, %zmm3
	vmovapd	%zmm0, %zmm19
	vpermt2pd	128(%rsp), %zmm26, %zmm0
	vpternlogq	$216, %zmm7, %zmm16, %zmm22
	vmovapd	%zmm1, %zmm16
	vpermt2pd	128(%rsp), %zmm27, %zmm19
	vpternlogq	$216, %zmm7, %zmm5, %zmm21
	vmovapd	%zmm2, %zmm5
	vpermt2pd	64(%rsp), %zmm27, %zmm16
	vpermt2pd	(%rsp), %zmm27, %zmm5
	vpermt2pd	(%rsp), %zmm26, %zmm2
	vpermt2pd	64(%rsp), %zmm26, %zmm1
	vmulpd	%zmm4, %zmm5, %zmm5
	vmulpd	%zmm4, %zmm16, %zmm16
	vmulpd	%zmm3, %zmm2, %zmm2
	vmulpd	%zmm4, %zmm19, %zmm19
	vmulpd	%zmm3, %zmm1, %zmm1
	vsubpd	%zmm5, %zmm23, %zmm4
	vaddpd	%zmm23, %zmm5, %zmm5
	vmulpd	%zmm3, %zmm0, %zmm0
	vpternlogq	$216, %zmm6, %zmm5, %zmm4
	vsubpd	%zmm16, %zmm22, %zmm5
	vaddpd	%zmm22, %zmm16, %zmm16
	vsubpd	%zmm2, %zmm4, %zmm3
	vaddpd	%zmm4, %zmm2, %zmm2
	vpternlogq	$216, %zmm6, %zmm16, %zmm5
	vsubpd	%zmm19, %zmm21, %zmm16
	vaddpd	%zmm21, %zmm19, %zmm19
	vpternlogq	$216, %zmm31, %zmm2, %zmm3
	vsubpd	%zmm1, %zmm5, %zmm2
	vaddpd	%zmm5, %zmm1, %zmm1
	vmovapd	%zmm3, %zmm4
	vmulpd	%zmm3, %zmm30, %zmm3
	vpternlogq	$216, %zmm6, %zmm19, %zmm16
	vpternlogq	$216, %zmm31, %zmm1, %zmm2
	vsubpd	%zmm0, %zmm16, %zmm1
	vaddpd	%zmm16, %zmm0, %zmm0
	vmovapd	%zmm2, %zmm5
	vmulpd	%zmm2, %zmm30, %zmm2
	vpternlogq	$216, %zmm31, %zmm0, %zmm1
	vmovapd	%zmm1, %zmm16
	vaddpd	%zmm3, %zmm17, %zmm17
	vmulpd	%zmm1, %zmm30, %zmm1
	vaddpd	%zmm2, %zmm20, %zmm20
	vaddpd	%zmm1, %zmm18, %zmm18
	cmpl	%edx, %eax
	jne	.L11
.L10:
	vmovdqa	.LC16(%rip), %ymm1
	vmovapd	%ymm17, %ymm3
	vmovdqa	.LC17(%rip), %ymm0
	vmovapd	%ymm17, %ymm7
	vmovapd	%ymm18, %ymm2
	vmovapd	%ymm18, %ymm6
	vpermt2pd	%ymm20, %ymm1, %ymm7
	vpermt2pd	%ymm20, %ymm0, %ymm3
	vpermt2pd	%ymm4, %ymm1, %ymm6
	vextractf64x2	$2, %zmm20, %xmm20
	vpermt2pd	%ymm4, %ymm0, %ymm2
	vpermi2pd	%ymm16, %ymm5, %ymm1
	vpermi2pd	%ymm16, %ymm5, %ymm0
	vextractf64x2	$2, %zmm4, %xmm4
	vmovupd	%xmm1, 32(%rcx)
	vextractf64x2	$0x1, %ymm1, 88(%rcx)
	vextractf64x2	$0x1, %ymm0, 200(%rcx)
	vextractf64x2	$2, %zmm18, %xmm1
	vmovupd	%xmm7, (%rcx)
	vextractf64x2	$0x1, %ymm7, 56(%rcx)
	vextractf64x2	$0x1, %ymm6, 72(%rcx)
	vmovupd	%xmm0, 144(%rcx)
	vextractf64x2	$0x1, %ymm3, 168(%rcx)
	vextractf64x2	$0x1, %ymm2, 184(%rcx)
	vextractf64x2	$2, %zmm17, %xmm0
	vmovupd	%xmm6, 16(%rcx)
	vmovupd	%xmm3, 112(%rcx)
	vmovupd	%xmm2, 128(%rcx)
	vunpcklpd	%xmm4, %xmm1, %xmm1
	vunpcklpd	%xmm20, %xmm0, %xmm0
	vinsertf64x2	$0x1, %xmm1, %ymm0, %ymm0
	vmovupd	%ymm0, 224(%rcx)
	vmovdqa64	.LC18(%rip), %zmm0
	vpermi2pd	%zmm16, %zmm5, %zmm0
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
	vmovaps	512(%rsp), %xmm14
	vmovaps	528(%rsp), %xmm15
	addq	$552, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC25:
	.ascii "%.9f\12\0"
.LC26:
	.ascii "DUMP\0"
.LC27:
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
	vmovapd	.LC19(%rip), %xmm0
	movq	.LC20(%rip), %rax
	leaq	32(%rsp), %rcx
	vmovapd	%xmm0, 288(%rsp)
	vmovapd	.LC21(%rip), %zmm0
	movq	%rax, 304(%rsp)
	vmovupd	%zmm0, 32(%rsp)
	vmovapd	.LC22(%rip), %zmm0
	vmovupd	%zmm0, 96(%rsp)
	vmovapd	.LC23(%rip), %zmm0
	vmovupd	%zmm0, 160(%rsp)
	vmovapd	.LC24(%rip), %zmm0
	vmovupd	%zmm0, 224(%rsp)
	call	energy
	leaq	.LC25(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	movl	%edi, %edx
	leaq	32(%rsp), %rcx
	call	simulate.constprop.0
	call	energy
	leaq	.LC25(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	leaq	.LC26(%rip), %rcx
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
	leaq	.LC27(%rip), %rcx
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
	.align 64
.LC2:
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	1
	.quad	1
	.quad	1
	.quad	2
	.align 64
.LC3:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	2
	.quad	3
	.quad	4
	.quad	3
	.align 64
.LC4:
	.quad	4
	.quad	4
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.align 8
.LC6:
	.long	1202590843
	.long	1065646817
	.align 64
.LC8:
	.quad	0
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC9:
	.quad	0
	.quad	-1
	.quad	-1
	.quad	-1
	.quad	-1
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
	.quad	0
	.quad	0
	.quad	-1
	.quad	-1
	.quad	-1
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC12:
	.quad	2
	.quad	5
	.quad	7
	.quad	7
	.quad	8
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC13:
	.quad	0
	.quad	0
	.quad	0
	.quad	-1
	.quad	-1
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC14:
	.quad	3
	.quad	6
	.quad	8
	.quad	9
	.quad	9
	.quad	0
	.quad	0
	.quad	0
	.align 64
.LC15:
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	-1
	.quad	0
	.quad	0
	.quad	0
	.align 32
.LC16:
	.quad	0
	.quad	4
	.quad	1
	.quad	5
	.align 32
.LC17:
	.quad	2
	.quad	6
	.quad	3
	.quad	7
	.align 64
.LC18:
	.quad	4
	.quad	12
	.quad	10
	.quad	11
	.quad	12
	.quad	13
	.quad	14
	.quad	15
	.align 16
.LC19:
	.long	834993059
	.long	1071843270
	.long	1484154358
	.long	-1079915640
	.align 8
.LC20:
	.long	1394055596
	.long	1063299315
	.align 64
.LC21:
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
.LC22:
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
.LC23:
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
.LC24:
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
