	.file	"v5_avx2_pack4.c"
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
	subq	$840, %rsp
	.seh_stackalloc	840
	vmovaps	%xmm6, 672(%rsp)
	.seh_savexmm	%xmm6, 672
	vmovaps	%xmm7, 688(%rsp)
	.seh_savexmm	%xmm7, 688
	vmovaps	%xmm8, 704(%rsp)
	.seh_savexmm	%xmm8, 704
	vmovaps	%xmm9, 720(%rsp)
	.seh_savexmm	%xmm9, 720
	vmovaps	%xmm10, 736(%rsp)
	.seh_savexmm	%xmm10, 736
	vmovaps	%xmm11, 752(%rsp)
	.seh_savexmm	%xmm11, 752
	vmovaps	%xmm12, 768(%rsp)
	.seh_savexmm	%xmm12, 768
	vmovaps	%xmm13, 784(%rsp)
	.seh_savexmm	%xmm13, 784
	vmovaps	%xmm14, 800(%rsp)
	.seh_savexmm	%xmm14, 800
	vmovaps	%xmm15, 816(%rsp)
	.seh_savexmm	%xmm15, 816
	.seh_endprologue
	vmovsd	112(%rcx), %xmm0
	vmovsd	(%rcx), %xmm1
	vmovhpd	168(%rcx), %xmm0, %xmm0
	vmovhpd	56(%rcx), %xmm1, %xmm1
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm6
	vmovsd	120(%rcx), %xmm0
	vmovsd	8(%rcx), %xmm1
	vmovhpd	176(%rcx), %xmm0, %xmm0
	vmovhpd	64(%rcx), %xmm1, %xmm1
	vmovupd	%ymm6, (%rsp)
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm6
	vmovsd	16(%rcx), %xmm1
	vmovsd	128(%rcx), %xmm0
	vmovhpd	72(%rcx), %xmm1, %xmm1
	vmovhpd	184(%rcx), %xmm0, %xmm0
	vmovupd	%ymm6, 32(%rsp)
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm6
	vmovupd	%ymm6, 64(%rsp)
	vmovsd	136(%rcx), %xmm0
	vmovsd	24(%rcx), %xmm1
	vmovhpd	192(%rcx), %xmm0, %xmm0
	vmovhpd	80(%rcx), %xmm1, %xmm1
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm5
	vmovsd	32(%rcx), %xmm1
	vmovsd	144(%rcx), %xmm0
	vmovhpd	88(%rcx), %xmm1, %xmm1
	vmovhpd	200(%rcx), %xmm0, %xmm0
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm6
	vmovsd	152(%rcx), %xmm0
	vmovsd	40(%rcx), %xmm1
	vmovhpd	96(%rcx), %xmm1, %xmm1
	vmovhpd	208(%rcx), %xmm0, %xmm0
	vinsertf128	$0x1, %xmm0, %ymm1, %ymm4
	vmovupd	224(%rcx), %xmm0
	vmovupd	%ymm5, 224(%rsp)
	vmovq	240(%rcx), %xmm1
	vmovupd	%ymm6, 256(%rsp)
	vmovupd	%ymm4, 320(%rsp)
	vinsertf128	$0x1, %xmm1, %ymm0, %ymm12
	vmovq	264(%rcx), %xmm1
	vmovupd	248(%rcx), %xmm0
	vinsertf128	$0x1, %xmm1, %ymm0, %ymm5
	vmovupd	%ymm5, 352(%rsp)
	testl	%edx, %edx
	jle	.L10
	vbroadcastsd	48(%rcx), %ymm3
	vmovsd	104(%rcx), %xmm4
	xorl	%eax, %eax
	vmovapd	%ymm12, %ymm15
	vmovsd	160(%rcx), %xmm1
	vmovsd	216(%rcx), %xmm0
	vmovupd	%ymm3, 544(%rsp)
	vbroadcastsd	%xmm4, %ymm2
	vxorpd	.LC2(%rip), %xmm4, %xmm4
	vmovhpd	48(%rcx), %xmm4, %xmm4
	vmovupd	%ymm2, 576(%rsp)
	vinsertf128	$0x1, %xmm3, %ymm4, %ymm6
	vxorpd	.LC2(%rip), %xmm1, %xmm4
	vmovupd	%ymm6, 416(%rsp)
	vmovddup	%xmm4, %xmm4
	vinsertf128	$0x1, %xmm2, %ymm4, %ymm4
	vmovupd	%ymm4, 448(%rsp)
	vxorpd	.LC2(%rip), %xmm0, %xmm4
	vunpcklpd	%xmm1, %xmm4, %xmm5
	vmovddup	%xmm4, %xmm4
	vinsertf128	$0x1, %xmm5, %ymm4, %ymm5
	vmovsd	272(%rcx), %xmm4
	vxorpd	.LC2(%rip), %xmm4, %xmm4
	vmovupd	%ymm5, 480(%rsp)
	vbroadcastsd	%xmm0, %ymm5
	vmovupd	%ymm5, 640(%rsp)
	vbroadcastsd	%xmm4, %ymm6
	vbroadcastsd	%xmm1, %ymm4
	vmovupd	%ymm6, 512(%rsp)
	vmovupd	%ymm4, 608(%rsp)
	.p2align 4
	.p2align 3
.L11:
	vmovupd	(%rsp), %ymm7
	vmovupd	32(%rsp), %ymm8
	addl	$1, %eax
	vmovupd	64(%rsp), %ymm10
	vbroadcastsd	32(%rsp), %ymm6
	vperm2f128	$33, %ymm15, %ymm7, %ymm5
	vperm2f128	$33, %ymm15, %ymm8, %ymm1
	vbroadcastsd	%xmm7, %ymm3
	vshufpd	$5, %ymm5, %ymm7, %ymm0
	vbroadcastsd	%xmm10, %ymm2
	vsubpd	%ymm0, %ymm3, %ymm3
	vshufpd	$13, %ymm1, %ymm8, %ymm0
	vsubpd	%ymm0, %ymm6, %ymm6
	vperm2f128	$49, %ymm15, %ymm10, %ymm0
	vpermpd	$149, 32(%rsp), %ymm8
	vshufpd	$5, %ymm0, %ymm10, %ymm4
	vpermpd	$100, %ymm5, %ymm5
	vsubpd	%ymm4, %ymm2, %ymm2
	vpermpd	$149, %ymm7, %ymm4
	vsubpd	%ymm5, %ymm4, %ymm4
	vpermpd	$116, %ymm1, %ymm1
	vpermpd	$149, %ymm10, %ymm5
	vpermpd	$100, %ymm0, %ymm0
	vsubpd	%ymm1, %ymm8, %ymm8
	vpermpd	$238, %ymm7, %ymm1
	vsubpd	%ymm0, %ymm5, %ymm5
	vbroadcastsd	%xmm15, %ymm0
	vpermpd	$78, %ymm2, %ymm14
	vsubpd	%ymm0, %ymm1, %ymm13
	vpermpd	$238, 32(%rsp), %ymm1
	vpermpd	$85, %ymm15, %ymm0
	vmulpd	%ymm8, %ymm8, %ymm9
	vsubpd	%ymm0, %ymm1, %ymm12
	vpermpd	$238, %ymm10, %ymm1
	vpermpd	$170, %ymm15, %ymm0
	vsubpd	%ymm0, %ymm1, %ymm11
	vmulpd	%ymm3, %ymm3, %ymm0
	vmovupd	%ymm13, 96(%rsp)
	vmulpd	%ymm6, %ymm6, %ymm1
	vmovupd	%ymm12, 128(%rsp)
	vmulpd	%ymm12, %ymm12, %ymm7
	vbroadcastsd	.LC4(%rip), %ymm12
	vmovupd	%ymm11, 160(%rsp)
	vaddpd	%ymm1, %ymm0, %ymm1
	vmulpd	%ymm2, %ymm2, %ymm0
	vaddpd	%ymm0, %ymm1, %ymm1
	vmulpd	%ymm4, %ymm4, %ymm0
	vaddpd	%ymm9, %ymm0, %ymm9
	vmulpd	%ymm5, %ymm5, %ymm0
	vaddpd	%ymm0, %ymm9, %ymm9
	vmulpd	%ymm13, %ymm13, %ymm0
	vperm2f128	$3, %ymm8, %ymm6, %ymm13
	vaddpd	%ymm7, %ymm0, %ymm7
	vmulpd	%ymm11, %ymm11, %ymm0
	vaddpd	%ymm0, %ymm7, %ymm7
	vsqrtpd	%ymm1, %ymm0
	vmulpd	%ymm1, %ymm0, %ymm0
	vbroadcastsd	.LC4(%rip), %ymm1
	vdivpd	%ymm0, %ymm1, %ymm0
	vsqrtpd	%ymm9, %ymm1
	vmulpd	%ymm9, %ymm1, %ymm1
	vbroadcastsd	.LC4(%rip), %ymm9
	vdivpd	%ymm1, %ymm9, %ymm1
	vsqrtpd	%ymm7, %ymm9
	vmulpd	%ymm7, %ymm9, %ymm9
	vpermpd	$144, %ymm0, %ymm7
	vdivpd	%ymm9, %ymm12, %ymm9
	vperm2f128	$3, %ymm1, %ymm0, %ymm11
	vinsertf128	$1, %xmm1, %ymm0, %ymm10
	vpermpd	$233, %ymm10, %ymm10
	vmulpd	448(%rsp), %ymm10, %ymm10
	vmovapd	%ymm9, %ymm12
	vmulpd	416(%rsp), %ymm7, %ymm9
	vpermpd	$78, %ymm0, %ymm7
	vmovupd	%ymm12, 288(%rsp)
	vshufpd	$1, %ymm11, %ymm7, %ymm7
	vperm2f128	$3, %ymm4, %ymm3, %ymm11
	vinsertf128	$1, %xmm12, %ymm7, %ymm7
	vpermpd	$78, %ymm3, %ymm12
	vmulpd	512(%rsp), %ymm7, %ymm7
	vshufpd	$1, %ymm11, %ymm12, %ymm12
	vpermpd	$78, %ymm6, %ymm11
	vshufpd	$1, %ymm13, %ymm11, %ymm11
	vperm2f128	$3, %ymm5, %ymm2, %ymm13
	vshufpd	$1, %ymm13, %ymm14, %ymm13
	vpermpd	$144, %ymm3, %ymm14
	vmovupd	%ymm13, 384(%rsp)
	vinsertf128	$1, %xmm4, %ymm3, %ymm13
	vmovupd	%ymm9, 192(%rsp)
	vpermpd	$233, %ymm13, %ymm13
	vpalignr	$8, %ymm1, %ymm0, %ymm9
	vpermpd	$255, %ymm0, %ymm0
	vmulpd	%ymm10, %ymm13, %ymm13
	vpermpd	$163, %ymm9, %ymm9
	vpermpd	$170, %ymm1, %ymm1
	vmulpd	192(%rsp), %ymm14, %ymm14
	vmulpd	480(%rsp), %ymm9, %ymm9
	vaddpd	224(%rsp), %ymm14, %ymm14
	vaddpd	%ymm13, %ymm14, %ymm14
	vpalignr	$8, %ymm4, %ymm3, %ymm13
	vperm2f128	$49, %ymm8, %ymm4, %ymm4
	vpermpd	$163, %ymm13, %ymm13
	vperm2f128	$49, %ymm6, %ymm3, %ymm3
	vpermpd	$8, %ymm4, %ymm4
	vmulpd	%ymm9, %ymm13, %ymm13
	vpermpd	$93, %ymm3, %ymm3
	vaddpd	%ymm13, %ymm14, %ymm13
	vmovupd	96(%rsp), %ymm14
	vinsertf128	$1, %xmm14, %ymm12, %ymm12
	vmulpd	%ymm7, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm13, %ymm13
	vinsertf128	$1, %xmm8, %ymm6, %ymm12
	vpermpd	$233, %ymm12, %ymm12
	vmulpd	%ymm10, %ymm12, %ymm12
	vmovupd	%ymm13, 224(%rsp)
	vpermpd	$144, %ymm6, %ymm13
	vmulpd	192(%rsp), %ymm13, %ymm13
	vaddpd	256(%rsp), %ymm13, %ymm13
	vaddpd	%ymm12, %ymm13, %ymm13
	vpalignr	$8, %ymm8, %ymm6, %ymm12
	vpermpd	$163, %ymm12, %ymm12
	vmulpd	%ymm9, %ymm12, %ymm12
	vaddpd	%ymm12, %ymm13, %ymm12
	vmovupd	128(%rsp), %ymm13
	vinsertf128	$1, %xmm13, %ymm11, %ymm11
	vinsertf128	$1, %xmm13, %ymm14, %ymm6
	vmulpd	%ymm7, %ymm11, %ymm11
	vaddpd	%ymm11, %ymm12, %ymm11
	vpermpd	$144, %ymm2, %ymm12
	vmulpd	192(%rsp), %ymm12, %ymm12
	vaddpd	320(%rsp), %ymm12, %ymm12
	vmovupd	%ymm11, 256(%rsp)
	vinsertf128	$1, %xmm5, %ymm2, %ymm11
	vpermpd	$233, %ymm11, %ymm11
	vmulpd	%ymm10, %ymm11, %ymm11
	vpalignr	$8, %ymm5, %ymm2, %ymm10
	vblendpd	$11, %ymm4, %ymm5, %ymm5
	vpermpd	$163, %ymm10, %ymm10
	vpermilpd	$14, %ymm2, %ymm2
	vmulpd	%ymm9, %ymm10, %ymm10
	vblendpd	$11, %ymm3, %ymm2, %ymm2
	vmovupd	384(%rsp), %ymm9
	vaddpd	%ymm11, %ymm12, %ymm11
	vaddpd	%ymm10, %ymm11, %ymm10
	vmovupd	160(%rsp), %ymm11
	vinsertf128	$1, %xmm11, %ymm9, %ymm9
	vmulpd	%ymm7, %ymm9, %ymm9
	vpermpd	$8, %ymm6, %ymm7
	vpermpd	$93, %ymm6, %ymm6
	vaddpd	%ymm9, %ymm10, %ymm9
	vmovupd	%ymm9, 320(%rsp)
	vmulpd	544(%rsp), %ymm0, %ymm0
	vmovupd	224(%rsp), %ymm13
	vmulpd	576(%rsp), %ymm1, %ymm1
	vmulpd	%ymm2, %ymm0, %ymm0
	vperm2f128	$33, %ymm11, %ymm7, %ymm2
	vmulpd	%ymm5, %ymm1, %ymm1
	vblendpd	$11, %ymm7, %ymm2, %ymm2
	vaddpd	352(%rsp), %ymm0, %ymm0
	vaddpd	%ymm1, %ymm0, %ymm1
	vbroadcastsd	288(%rsp), %ymm0
	vmulpd	608(%rsp), %ymm0, %ymm0
	vmulpd	%ymm2, %ymm0, %ymm0
	vpermpd	$212, %ymm11, %ymm2
	vmovupd	256(%rsp), %ymm11
	vblendpd	$11, %ymm6, %ymm2, %ymm2
	vaddpd	%ymm0, %ymm1, %ymm0
	vpermpd	$85, 288(%rsp), %ymm1
	vmulpd	640(%rsp), %ymm1, %ymm1
	vmulpd	%ymm2, %ymm1, %ymm1
	vaddpd	%ymm1, %ymm0, %ymm3
	vmulpd	.LC3(%rip), %ymm13, %ymm0
	vaddpd	(%rsp), %ymm0, %ymm6
	vmulpd	.LC3(%rip), %ymm11, %ymm0
	vaddpd	32(%rsp), %ymm0, %ymm5
	vmulpd	.LC3(%rip), %ymm9, %ymm0
	vmovupd	%ymm3, 352(%rsp)
	vaddpd	64(%rsp), %ymm0, %ymm4
	vmulpd	.LC3(%rip), %ymm3, %ymm0
	vmovupd	%ymm6, (%rsp)
	vmovupd	%ymm5, 32(%rsp)
	vmovupd	%ymm4, 64(%rsp)
	vaddpd	%ymm0, %ymm15, %ymm15
	cmpl	%edx, %eax
	jne	.L11
	vmovapd	%ymm15, %ymm12
.L10:
	vpermpd	$68, 32(%rsp), %ymm0
	vpermpd	$68, (%rsp), %ymm3
	vpermpd	$238, (%rsp), %ymm1
	vpermpd	$68, 64(%rsp), %ymm6
	vpermpd	$238, 224(%rsp), %ymm2
	vshufpd	$12, %ymm0, %ymm3, %ymm3
	vpermpd	$238, 32(%rsp), %ymm0
	vmovupd	%xmm3, (%rcx)
	vpermpd	$68, 256(%rsp), %ymm5
	vextractf128	$0x1, %ymm3, 56(%rcx)
	vpermpd	$238, 320(%rsp), %ymm4
	vshufpd	$12, %ymm0, %ymm1, %ymm1
	vmovupd	%xmm1, 112(%rcx)
	vpermpd	$68, 224(%rsp), %ymm0
	vextractf128	$0x1, %ymm1, 168(%rcx)
	vshufpd	$12, %ymm0, %ymm6, %ymm6
	vpermpd	$238, 64(%rsp), %ymm0
	vmovupd	%xmm6, 16(%rcx)
	vextractf128	$0x1, %ymm6, 72(%rcx)
	vmovupd	352(%rsp), %ymm6
	vshufpd	$12, %ymm2, %ymm0, %ymm0
	vmovupd	%xmm0, 128(%rcx)
	vpermpd	$68, 320(%rsp), %ymm2
	vextractf128	$0x1, %ymm0, 184(%rcx)
	vpermpd	$36, %ymm6, %ymm0
	vshufpd	$12, %ymm2, %ymm5, %ymm5
	vblendpd	$7, %ymm12, %ymm0, %ymm0
	vpermpd	$238, 256(%rsp), %ymm2
	vmovupd	%xmm5, 32(%rcx)
	vmovupd	%ymm0, 224(%rcx)
	vpermpd	$233, %ymm6, %ymm0
	vextractf128	$0x1, %ymm5, 88(%rcx)
	vshufpd	$12, %ymm4, %ymm2, %ymm2
	vmovupd	%xmm0, 256(%rcx)
	vextractf128	$0x1, %ymm2, 200(%rcx)
	vmovupd	%xmm2, 144(%rcx)
	vzeroupper
	vmovaps	672(%rsp), %xmm6
	vmovaps	688(%rsp), %xmm7
	vmovaps	704(%rsp), %xmm8
	vmovaps	720(%rsp), %xmm9
	vmovaps	736(%rsp), %xmm10
	vmovaps	752(%rsp), %xmm11
	vmovaps	768(%rsp), %xmm12
	vmovaps	784(%rsp), %xmm13
	vmovaps	800(%rsp), %xmm14
	vmovaps	816(%rsp), %xmm15
	addq	$840, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC15:
	.ascii "%.9f\12\0"
.LC16:
	.ascii "DUMP\0"
.LC17:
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
	vmovapd	.LC5(%rip), %xmm0
	movq	.LC6(%rip), %rax
	leaq	32(%rsp), %rcx
	vmovapd	%xmm0, 288(%rsp)
	vmovapd	.LC7(%rip), %ymm0
	movq	%rax, 304(%rsp)
	vmovupd	%ymm0, 32(%rsp)
	vmovapd	.LC8(%rip), %ymm0
	vmovupd	%ymm0, 64(%rsp)
	vmovapd	.LC9(%rip), %ymm0
	vmovupd	%ymm0, 96(%rsp)
	vmovapd	.LC10(%rip), %ymm0
	vmovupd	%ymm0, 128(%rsp)
	vmovapd	.LC11(%rip), %ymm0
	vmovupd	%ymm0, 160(%rsp)
	vmovapd	.LC12(%rip), %ymm0
	vmovupd	%ymm0, 192(%rsp)
	vmovapd	.LC13(%rip), %ymm0
	vmovupd	%ymm0, 224(%rsp)
	vmovapd	.LC14(%rip), %ymm0
	vmovupd	%ymm0, 256(%rsp)
	call	energy
	leaq	.LC15(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	movl	%edi, %edx
	leaq	32(%rsp), %rcx
	call	simulate.constprop.0
	call	energy
	leaq	.LC15(%rip), %rcx
	vmovapd	%xmm0, %xmm1
	vmovq	%xmm0, %rdx
	vzeroupper
	call	printf
	leaq	.LC16(%rip), %rcx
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
	leaq	.LC17(%rip), %rcx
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
	.align 32
.LC3:
	.long	1202590843
	.long	1065646817
	.long	1202590843
	.long	1065646817
	.long	1202590843
	.long	1065646817
	.long	1202590843
	.long	1065646817
	.set	.LC4,.LC3
	.align 16
.LC5:
	.long	834993059
	.long	1071843270
	.long	1484154358
	.long	-1079915640
	.align 8
.LC6:
	.long	1394055596
	.long	1063299315
	.align 32
.LC7:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	-1478437133
	.long	-1086756887
	.align 32
.LC8:
	.long	-28276229
	.long	-1083517716
	.long	520850033
	.long	1056512307
	.long	-910277154
	.long	1078181180
	.long	876402988
	.long	1075010976
	.align 32
.LC9:
	.long	-1071654020
	.long	-1074622293
	.long	1814424560
	.long	-1078294791
	.long	-1684812612
	.long	1071867654
	.long	-176319333
	.long	1074167538
	.align 32
.LC10:
	.long	-1705375979
	.long	-1080438057
	.long	-643091496
	.long	1067666581
	.long	-1020081561
	.long	1075883981
	.long	836633008
	.long	1074823115
	.align 32
.LC11:
	.long	-504674692
	.long	-1076243629
	.long	-1199074238
	.long	-1074779103
	.long	-1088450797
	.long	1073559017
	.long	1594958772
	.long	1065434184
	.align 32
.LC12:
	.long	218613303
	.long	1065819465
	.long	-827860529
	.long	1076480490
	.long	-702126466
	.long	-1070712600
	.long	-1104839264
	.long	-1077111465
	.align 32
.LC13:
	.long	-1450107921
	.long	1072780060
	.long	1045740485
	.long	1072417919
	.long	-84787588
	.long	-1081725077
	.long	-1661722957
	.long	1063009746
	.align 32
.LC14:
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
