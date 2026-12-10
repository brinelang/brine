	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.file	"v0_ref.c"
	.def	main;
	.scl	2;
	.type	32;
	.endef
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0xbf3967e9a7e0d6f3              # double -3.8766340719874267E-4
	.quad	0xbf6ad4ecfe5089fb              # double -0.0032753590371765707
	.text
	.globl	main
	.p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:
	pushq	%rbp
	.seh_pushreg %rbp
	pushq	%rsi
	.seh_pushreg %rsi
	pushq	%rdi
	.seh_pushreg %rdi
	pushq	%rbx
	.seh_pushreg %rbx
	subq	$312, %rsp                      # imm = 0x138
	.seh_stackalloc 312
	leaq	128(%rsp), %rbp
	.seh_setframe %rbp, 128
	.seh_endprologue
	movq	%rdx, %rdi
	movl	%ecx, %ebx
	movl	$20000000, %esi                 # imm = 0x1312D00
	callq	__main
	cmpl	$2, %ebx
	jl	.LBB0_2
# %bb.1:
	movq	8(%rdi), %rcx
	callq	atol
	movl	%eax, %esi
.LBB0_2:
	leaq	.L__const.main.bs(%rip), %rdx
	leaq	-96(%rbp), %rdi
	movl	$280, %r8d                      # imm = 0x118
	movq	%rdi, %rcx
	callq	memcpy
	movdqa	.LCPI0_0(%rip), %xmm0           # xmm0 = [-3.8766340719874267E-4,-3.2753590371765707E-3]
	movdqu	%xmm0, -72(%rbp)
	movabsq	$4537685806907361905, %rax      # imm = 0x3EF919331F0B8A71
	movq	%rax, -56(%rbp)
	movq	%rdi, %rcx
	callq	energy
	leaq	.L.str(%rip), %rbx
	movq	%rbx, %rcx
	movdqa	%xmm0, %xmm1
	movq	%xmm0, %rdx
	callq	printf
	movq	%rdi, %rcx
	movl	%esi, %edx
	callq	simulate
	movq	%rdi, %rcx
	callq	energy
	movq	%rbx, %rcx
	movdqa	%xmm0, %xmm1
	movq	%xmm0, %rdx
	callq	printf
	leaq	.L.str.1(%rip), %rcx
	callq	getenv
	testq	%rax, %rax
	je	.LBB0_6
# %bb.3:
	movabsq	$1469598103934665603, %rdx      # imm = 0x14650FB0739D0383
	movl	$4, %eax
	movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
	.p2align	4
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	movzbl	-100(%rbp,%rax), %r8d
	xorq	%rdx, %r8
	imulq	%rcx, %r8
	movzbl	-99(%rbp,%rax), %edx
	xorq	%r8, %rdx
	imulq	%rcx, %rdx
	movzbl	-98(%rbp,%rax), %r8d
	xorq	%rdx, %r8
	imulq	%rcx, %r8
	movzbl	-97(%rbp,%rax), %r9d
	xorq	%r8, %r9
	imulq	%rcx, %r9
	movzbl	-96(%rbp,%rax), %edx
	xorq	%r9, %rdx
	imulq	%rcx, %rdx
	addq	$5, %rax
	cmpq	$284, %rax                      # imm = 0x11C
	jne	.LBB0_4
# %bb.5:
	leaq	.L.str.2(%rip), %rcx
	callq	printf
.LBB0_6:
	xorl	%eax, %eax
	.seh_startepilogue
	addq	$312, %rsp                      # imm = 0x138
	popq	%rbx
	popq	%rdi
	popq	%rsi
	popq	%rbp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	energy;
	.scl	3;
	.type	32;
	.endef
	.section	.rdata,"dr"
	.p2align	3, 0x0                          # -- Begin function energy
.LCPI1_0:
	.quad	0x3fe0000000000000              # double 0.5
	.text
	.p2align	4
energy:                                 # @energy
.seh_proc energy
# %bb.0:
	subq	$248, %rsp
	.seh_stackalloc 248
	movaps	%xmm15, 224(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm15, 224
	movaps	%xmm14, 208(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm14, 208
	movaps	%xmm13, 192(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm13, 192
	movaps	%xmm12, 176(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm12, 176
	movaps	%xmm11, 160(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm11, 160
	movaps	%xmm10, 144(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm10, 144
	movaps	%xmm9, 128(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm9, 128
	movaps	%xmm8, 112(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm8, 112
	movaps	%xmm7, 96(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm7, 96
	movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
	.seh_savexmm %xmm6, 80
	.seh_endprologue
	movsd	104(%rcx), %xmm5                # xmm5 = mem[0],zero
	movsd	160(%rcx), %xmm14               # xmm14 = mem[0],zero
	movapd	%xmm14, 48(%rsp)                # 16-byte Spill
	movsd	48(%rcx), %xmm2                 # xmm2 = mem[0],zero
	movapd	%xmm2, %xmm0
	mulsd	.LCPI1_0(%rip), %xmm0
	movsd	24(%rcx), %xmm1                 # xmm1 = mem[0],zero
	mulsd	%xmm1, %xmm1
	movsd	32(%rcx), %xmm3                 # xmm3 = mem[0],zero
	mulsd	%xmm3, %xmm3
	addsd	%xmm1, %xmm3
	movsd	40(%rcx), %xmm1                 # xmm1 = mem[0],zero
	mulsd	%xmm1, %xmm1
	addsd	%xmm3, %xmm1
	mulsd	%xmm0, %xmm1
	xorpd	%xmm4, %xmm4
	addsd	%xmm1, %xmm4
	movapd	%xmm2, %xmm6
	mulsd	%xmm5, %xmm6
	movsd	56(%rcx), %xmm11                # xmm11 = mem[0],zero
	movsd	(%rcx), %xmm3                   # xmm3 = mem[0],zero
	movsd	8(%rcx), %xmm1                  # xmm1 = mem[0],zero
	movapd	%xmm3, %xmm0
	subsd	%xmm11, %xmm0
	mulsd	%xmm0, %xmm0
	movsd	64(%rcx), %xmm10                # xmm10 = mem[0],zero
	movapd	%xmm1, %xmm7
	subsd	%xmm10, %xmm7
	mulsd	%xmm7, %xmm7
	addsd	%xmm0, %xmm7
	movsd	16(%rcx), %xmm0                 # xmm0 = mem[0],zero
	movsd	72(%rcx), %xmm12                # xmm12 = mem[0],zero
	movapd	%xmm0, %xmm8
	subsd	%xmm12, %xmm8
	mulsd	%xmm8, %xmm8
	addsd	%xmm7, %xmm8
	xorps	%xmm7, %xmm7
	sqrtsd	%xmm8, %xmm7
	divsd	%xmm7, %xmm6
	subsd	%xmm6, %xmm4
	movsd	112(%rcx), %xmm7                # xmm7 = mem[0],zero
	movapd	%xmm3, %xmm8
	subsd	%xmm7, %xmm8
	mulsd	%xmm8, %xmm8
	movsd	120(%rcx), %xmm6                # xmm6 = mem[0],zero
	movapd	%xmm1, %xmm9
	subsd	%xmm6, %xmm9
	mulsd	%xmm9, %xmm9
	addsd	%xmm8, %xmm9
	movsd	128(%rcx), %xmm8                # xmm8 = mem[0],zero
	movapd	%xmm0, %xmm13
	subsd	%xmm8, %xmm13
	mulsd	%xmm13, %xmm13
	addsd	%xmm9, %xmm13
	movapd	%xmm2, %xmm9
	mulsd	%xmm14, %xmm9
	sqrtsd	%xmm13, %xmm13
	divsd	%xmm13, %xmm9
	subsd	%xmm9, %xmm4
	movupd	216(%rcx), %xmm14
	movapd	%xmm14, %xmm9
	unpcklpd	%xmm2, %xmm9                    # xmm9 = xmm9[0],xmm2[0]
	movsd	272(%rcx), %xmm13               # xmm13 = mem[0],zero
	movapd	%xmm13, 32(%rsp)                # 16-byte Spill
	unpcklpd	%xmm13, %xmm2                   # xmm2 = xmm2[0],xmm13[0]
	mulpd	%xmm9, %xmm2
	unpcklpd	%xmm3, %xmm3                    # xmm3 = xmm3[0,0]
	movupd	168(%rcx), %xmm15
	movapd	%xmm14, %xmm9
	movsd	%xmm15, %xmm9                   # xmm9 = xmm15[0],xmm9[1]
	movapd	%xmm9, 16(%rsp)                 # 16-byte Spill
	subpd	%xmm9, %xmm3
	mulpd	%xmm3, %xmm3
	unpcklpd	%xmm1, %xmm1                    # xmm1 = xmm1[0,0]
	movupd	232(%rcx), %xmm13
	movapd	%xmm15, %xmm9
	shufpd	$1, %xmm13, %xmm9               # xmm9 = xmm9[1],xmm13[0]
	movapd	%xmm9, (%rsp)                   # 16-byte Spill
	subpd	%xmm9, %xmm1
	mulpd	%xmm1, %xmm1
	addpd	%xmm3, %xmm1
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	movsd	184(%rcx), %xmm3                # xmm3 = mem[0],zero
	movapd	%xmm3, 64(%rsp)                 # 16-byte Spill
	movsd	%xmm3, %xmm13                   # xmm13 = xmm3[0],xmm13[1]
	subpd	%xmm13, %xmm0
	mulpd	%xmm0, %xmm0
	addpd	%xmm1, %xmm0
	sqrtpd	%xmm0, %xmm0
	divpd	%xmm0, %xmm2
	subsd	%xmm2, %xmm4
	unpckhpd	%xmm2, %xmm2                    # xmm2 = xmm2[1,1]
	subsd	%xmm2, %xmm4
	movsd	80(%rcx), %xmm1                 # xmm1 = mem[0],zero
	mulsd	%xmm1, %xmm1
	movupd	88(%rcx), %xmm0
	mulpd	%xmm0, %xmm0
	addsd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	addsd	%xmm1, %xmm0
	movapd	%xmm5, %xmm1
	mulsd	.LCPI1_0(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	addsd	%xmm4, %xmm0
	movapd	%xmm11, %xmm1
	unpcklpd	%xmm12, %xmm1                   # xmm1 = xmm1[0],xmm12[0]
	movapd	%xmm7, %xmm2
	unpcklpd	%xmm8, %xmm2                    # xmm2 = xmm2[0],xmm8[0]
	subpd	%xmm2, %xmm1
	movapd	%xmm10, %xmm2
	subsd	%xmm6, %xmm2
	mulsd	%xmm2, %xmm2
	mulpd	%xmm1, %xmm1
	addsd	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	addsd	%xmm2, %xmm1
	movapd	%xmm5, %xmm2
	movapd	48(%rsp), %xmm4                 # 16-byte Reload
	mulsd	%xmm4, %xmm2
	sqrtsd	%xmm1, %xmm1
	divsd	%xmm1, %xmm2
	subsd	%xmm2, %xmm0
	movapd	%xmm14, %xmm1
	unpcklpd	%xmm5, %xmm1                    # xmm1 = xmm1[0],xmm5[0]
	movapd	32(%rsp), %xmm3                 # 16-byte Reload
	unpcklpd	%xmm3, %xmm5                    # xmm5 = xmm5[0],xmm3[0]
	mulpd	%xmm1, %xmm5
	unpcklpd	%xmm11, %xmm11                  # xmm11 = xmm11[0,0]
	movapd	16(%rsp), %xmm9                 # 16-byte Reload
	subpd	%xmm9, %xmm11
	mulpd	%xmm11, %xmm11
	unpcklpd	%xmm10, %xmm10                  # xmm10 = xmm10[0,0]
	subpd	(%rsp), %xmm10                  # 16-byte Folded Reload
	mulpd	%xmm10, %xmm10
	addpd	%xmm11, %xmm10
	unpcklpd	%xmm12, %xmm12                  # xmm12 = xmm12[0,0]
	subpd	%xmm13, %xmm12
	mulpd	%xmm12, %xmm12
	addpd	%xmm10, %xmm12
	sqrtpd	%xmm12, %xmm1
	divpd	%xmm1, %xmm5
	subsd	%xmm5, %xmm0
	unpckhpd	%xmm5, %xmm5                    # xmm5 = xmm5[1,1]
	subsd	%xmm5, %xmm0
	movsd	136(%rcx), %xmm2                # xmm2 = mem[0],zero
	mulsd	%xmm2, %xmm2
	movupd	144(%rcx), %xmm1
	mulpd	%xmm1, %xmm1
	addsd	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	addsd	%xmm2, %xmm1
	movapd	%xmm4, %xmm2
	movsd	.LCPI1_0(%rip), %xmm10          # xmm10 = [5.0E-1,0.0E+0]
	mulsd	%xmm10, %xmm2
	mulsd	%xmm2, %xmm1
	addsd	%xmm0, %xmm1
	unpcklpd	%xmm4, %xmm4                    # xmm4 = xmm4[0,0]
	movapd	%xmm14, %xmm0
	unpcklpd	%xmm3, %xmm0                    # xmm0 = xmm0[0],xmm3[0]
	movapd	%xmm3, %xmm5
	mulpd	%xmm4, %xmm0
	unpcklpd	%xmm7, %xmm7                    # xmm7 = xmm7[0,0]
	subpd	%xmm9, %xmm7
	unpcklpd	%xmm6, %xmm6                    # xmm6 = xmm6[0,0]
	subpd	(%rsp), %xmm6                   # 16-byte Folded Reload
	mulpd	%xmm7, %xmm7
	mulpd	%xmm6, %xmm6
	addpd	%xmm7, %xmm6
	unpcklpd	%xmm8, %xmm8                    # xmm8 = xmm8[0,0]
	subpd	%xmm13, %xmm8
	mulpd	%xmm8, %xmm8
	addpd	%xmm6, %xmm8
	sqrtpd	%xmm8, %xmm2
	divpd	%xmm2, %xmm0
	subsd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	subsd	%xmm0, %xmm1
	movsd	192(%rcx), %xmm0                # xmm0 = mem[0],zero
	mulsd	%xmm0, %xmm0
	movupd	200(%rcx), %xmm2
	mulpd	%xmm2, %xmm2
	addsd	%xmm2, %xmm0
	unpckhpd	%xmm2, %xmm2                    # xmm2 = xmm2[1,1]
	addsd	%xmm0, %xmm2
	movapd	%xmm14, %xmm0
	mulsd	%xmm10, %xmm0
	mulsd	%xmm0, %xmm2
	addsd	%xmm1, %xmm2
	unpcklpd	64(%rsp), %xmm15                # 16-byte Folded Reload
                                        # xmm15 = xmm15[0],mem[0]
	movsd	224(%rcx), %xmm0                # xmm0 = mem[0],zero
	movhpd	240(%rcx), %xmm0                # xmm0 = xmm0[0],mem[0]
	subpd	%xmm0, %xmm15
	movsd	176(%rcx), %xmm0                # xmm0 = mem[0],zero
	subsd	232(%rcx), %xmm0
	mulsd	%xmm0, %xmm0
	mulpd	%xmm15, %xmm15
	addsd	%xmm15, %xmm0
	unpckhpd	%xmm15, %xmm15                  # xmm15 = xmm15[1,1]
	addsd	%xmm0, %xmm15
	movapd	%xmm3, %xmm1
	mulsd	%xmm5, %xmm14
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm15, %xmm0
	divsd	%xmm0, %xmm14
	subsd	%xmm14, %xmm2
	mulsd	%xmm10, %xmm1
	movapd	%xmm1, %xmm3
	movsd	248(%rcx), %xmm1                # xmm1 = mem[0],zero
	mulsd	%xmm1, %xmm1
	movupd	256(%rcx), %xmm0
	mulpd	%xmm0, %xmm0
	addsd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	addsd	%xmm1, %xmm0
	mulsd	%xmm3, %xmm0
	addsd	%xmm2, %xmm0
	movaps	80(%rsp), %xmm6                 # 16-byte Reload
	movaps	96(%rsp), %xmm7                 # 16-byte Reload
	movaps	112(%rsp), %xmm8                # 16-byte Reload
	movaps	128(%rsp), %xmm9                # 16-byte Reload
	movaps	144(%rsp), %xmm10               # 16-byte Reload
	movaps	160(%rsp), %xmm11               # 16-byte Reload
	movaps	176(%rsp), %xmm12               # 16-byte Reload
	movaps	192(%rsp), %xmm13               # 16-byte Reload
	movaps	208(%rsp), %xmm14               # 16-byte Reload
	movaps	224(%rsp), %xmm15               # 16-byte Reload
	.seh_startepilogue
	addq	$248, %rsp
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.def	simulate;
	.scl	3;
	.type	32;
	.endef
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # -- Begin function simulate
.LCPI2_0:
	.quad	0x3f847ae147ae147b              # double 0.01
	.quad	0x3f847ae147ae147b              # double 0.01
.LCPI2_1:
	.quad	0x3f847ae147ae147b              # double 0.01
	.text
	.p2align	4
simulate:                               # @simulate
.seh_proc simulate
# %bb.0:
	subq	$840, %rsp                      # imm = 0x348
	.seh_stackalloc 840
	movapd	%xmm15, 816(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm15, 816
	movapd	%xmm14, 800(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm14, 800
	movapd	%xmm13, 784(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm13, 784
	movapd	%xmm12, 768(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm12, 768
	movapd	%xmm11, 752(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm11, 752
	movapd	%xmm10, 736(%rsp)               # 16-byte Spill
	.seh_savexmm %xmm10, 736
	movapd	%xmm9, 720(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm9, 720
	movapd	%xmm8, 704(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm8, 704
	movapd	%xmm7, 688(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm7, 688
	movapd	%xmm6, 672(%rsp)                # 16-byte Spill
	.seh_savexmm %xmm6, 672
	.seh_endprologue
	testl	%edx, %edx
	jle	.LBB2_4
# %bb.1:
	movsd	48(%rcx), %xmm0                 # xmm0 = mem[0],zero
	movsd	104(%rcx), %xmm1                # xmm1 = mem[0],zero
	movsd	160(%rcx), %xmm2                # xmm2 = mem[0],zero
	movsd	216(%rcx), %xmm3                # xmm3 = mem[0],zero
	movsd	16(%rcx), %xmm6                 # xmm6 = mem[0],zero
	movsd	72(%rcx), %xmm4                 # xmm4 = mem[0],zero
	movaps	%xmm4, 64(%rsp)                 # 16-byte Spill
	movsd	40(%rcx), %xmm4                 # xmm4 = mem[0],zero
	movaps	%xmm4, 32(%rsp)                 # 16-byte Spill
	movups	80(%rcx), %xmm4
	movaps	%xmm4, 48(%rsp)                 # 16-byte Spill
	movsd	96(%rcx), %xmm13                # xmm13 = mem[0],zero
	movaps	%xmm2, %xmm4
	movlhps	%xmm2, %xmm4                    # xmm4 = xmm4[0],xmm2[0]
	movaps	%xmm4, 448(%rsp)                # 16-byte Spill
	movaps	%xmm3, %xmm4
	movlhps	%xmm3, %xmm4                    # xmm4 = xmm4[0],xmm3[0]
	movaps	%xmm4, 432(%rsp)                # 16-byte Spill
	movsd	272(%rcx), %xmm4                # xmm4 = mem[0],zero
	movlhps	%xmm4, %xmm4                    # xmm4 = xmm4[0,0]
	movaps	%xmm4, 240(%rsp)                # 16-byte Spill
	movaps	%xmm1, %xmm4
	movlhps	%xmm1, %xmm4                    # xmm4 = xmm4[0],xmm1[0]
	movaps	%xmm4, 416(%rsp)                # 16-byte Spill
	movaps	%xmm3, 464(%rsp)                # 16-byte Spill
	movaps	%xmm2, 480(%rsp)                # 16-byte Spill
	movlhps	%xmm2, %xmm3                    # xmm3 = xmm3[0],xmm2[0]
	movaps	%xmm3, 400(%rsp)                # 16-byte Spill
	movaps	%xmm1, 496(%rsp)                # 16-byte Spill
	movlhps	%xmm0, %xmm1                    # xmm1 = xmm1[0],xmm0[0]
	movaps	%xmm1, 384(%rsp)                # 16-byte Spill
	movaps	%xmm0, 512(%rsp)                # 16-byte Spill
	movlhps	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	movaps	%xmm0, 368(%rsp)                # 16-byte Spill
	movsd	128(%rcx), %xmm7                # xmm7 = mem[0],zero
	movsd	152(%rcx), %xmm15               # xmm15 = mem[0],zero
	movsd	184(%rcx), %xmm0                # xmm0 = mem[0],zero
	movsd	208(%rcx), %xmm12               # xmm12 = mem[0],zero
	movupd	(%rcx), %xmm1
	movupd	56(%rcx), %xmm3
	movupd	24(%rcx), %xmm8
	movupd	112(%rcx), %xmm2
	movupd	168(%rcx), %xmm11
	movups	224(%rcx), %xmm4
	movaps	%xmm4, 80(%rsp)                 # 16-byte Spill
	movsd	240(%rcx), %xmm9                # xmm9 = mem[0],zero
	movups	136(%rcx), %xmm4
	movaps	%xmm4, 176(%rsp)                # 16-byte Spill
	movupd	192(%rcx), %xmm10
	movupd	248(%rcx), %xmm4
	movapd	%xmm4, 160(%rsp)                # 16-byte Spill
	movsd	264(%rcx), %xmm14               # xmm14 = mem[0],zero
	movapd	%xmm14, 192(%rsp)               # 16-byte Spill
	movapd	%xmm13, 16(%rsp)                # 16-byte Spill
	movapd	%xmm13, (%rsp)                  # 16-byte Spill
	.p2align	4
.LBB2_2:                                # =>This Inner Loop Header: Depth=1
	movapd	%xmm10, 528(%rsp)               # 16-byte Spill
	movapd	%xmm8, 624(%rsp)                # 16-byte Spill
	unpcklpd	%xmm15, %xmm12                  # xmm12 = xmm12[0],xmm15[0]
	movapd	%xmm12, 112(%rsp)               # 16-byte Spill
	movapd	%xmm3, 336(%rsp)                # 16-byte Spill
	movapd	%xmm1, 208(%rsp)                # 16-byte Spill
	subpd	%xmm3, %xmm1
	movapd	%xmm1, 352(%rsp)                # 16-byte Spill
	mulpd	%xmm1, %xmm1
	movapd	%xmm1, %xmm5
	unpckhpd	%xmm1, %xmm5                    # xmm5 = xmm5[1],xmm1[1]
	addsd	%xmm1, %xmm5
	movapd	%xmm5, 144(%rsp)                # 16-byte Spill
	movapd	%xmm0, %xmm10
	unpcklpd	%xmm7, %xmm10                   # xmm10 = xmm10[0],xmm7[0]
	movapd	%xmm9, %xmm4
	unpcklpd	%xmm9, %xmm4                    # xmm4 = xmm4[0],xmm9[0]
	movapd	%xmm6, %xmm5
	unpcklpd	%xmm6, %xmm5                    # xmm5 = xmm5[0],xmm6[0]
	subpd	%xmm10, %xmm5
	movapd	%xmm5, 224(%rsp)                # 16-byte Spill
	movapd	%xmm6, %xmm3
	movapd	%xmm6, %xmm5
	movapd	%xmm6, 608(%rsp)                # 16-byte Spill
	movapd	64(%rsp), %xmm6                 # 16-byte Reload
	subsd	%xmm6, %xmm3
	movapd	%xmm3, 128(%rsp)                # 16-byte Spill
	movapd	%xmm7, 96(%rsp)                 # 16-byte Spill
	movapd	%xmm7, %xmm8
	unpcklpd	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0]
	movapd	%xmm7, 656(%rsp)                # 16-byte Spill
	movapd	%xmm6, %xmm7
	subpd	%xmm4, %xmm10
	movapd	%xmm10, 544(%rsp)               # 16-byte Spill
	unpcklpd	%xmm5, %xmm7                    # xmm7 = xmm7[0],xmm5[0]
	movapd	%xmm7, %xmm1
	subpd	%xmm4, %xmm1
	movapd	%xmm1, 256(%rsp)                # 16-byte Spill
	movapd	96(%rsp), %xmm1                 # 16-byte Reload
	unpcklpd	%xmm1, %xmm1                    # xmm1 = xmm1[0,0]
	movapd	%xmm7, %xmm4
	subpd	%xmm1, %xmm4
	movapd	%xmm4, 560(%rsp)                # 16-byte Spill
	movapd	%xmm2, %xmm15
	movapd	208(%rsp), %xmm5                # 16-byte Reload
	movapd	%xmm5, %xmm12
	subpd	%xmm2, %xmm12
	movapd	%xmm12, 304(%rsp)               # 16-byte Spill
	movapd	336(%rsp), %xmm3                # 16-byte Reload
	movapd	%xmm3, %xmm2
	subpd	%xmm15, %xmm2
	movapd	%xmm2, 272(%rsp)                # 16-byte Spill
	movapd	%xmm2, %xmm14
	unpcklpd	%xmm12, %xmm14                  # xmm14 = xmm14[0],xmm12[0]
	unpckhpd	%xmm12, %xmm2                   # xmm2 = xmm2[1],xmm12[1]
	mulpd	%xmm14, %xmm14
	mulpd	%xmm2, %xmm2
	addpd	%xmm14, %xmm2
	mulpd	%xmm4, %xmm4
	addpd	%xmm4, %xmm2
	sqrtpd	%xmm2, %xmm1
	mulpd	%xmm2, %xmm1
	movapd	.LCPI2_0(%rip), %xmm13          # xmm13 = [1.0E-2,1.0E-2]
	movapd	%xmm13, %xmm6
	divpd	%xmm1, %xmm6
	subsd	%xmm0, %xmm8
	movapd	%xmm8, 592(%rsp)                # 16-byte Spill
	unpcklpd	%xmm0, %xmm9                    # xmm9 = xmm9[0],xmm0[0]
	movapd	%xmm9, 640(%rsp)                # 16-byte Spill
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	subpd	%xmm0, %xmm7
	movapd	%xmm7, 288(%rsp)                # 16-byte Spill
	movapd	%xmm5, %xmm9
	subpd	%xmm11, %xmm9
	movapd	%xmm9, 320(%rsp)                # 16-byte Spill
	movapd	%xmm3, %xmm12
	movapd	%xmm3, %xmm2
	subpd	%xmm11, %xmm12
	movapd	%xmm11, %xmm5
	movapd	%xmm11, 64(%rsp)                # 16-byte Spill
	movapd	%xmm12, %xmm0
	unpcklpd	%xmm9, %xmm0                    # xmm0 = xmm0[0],xmm9[0]
	movapd	%xmm12, %xmm1
	unpckhpd	%xmm9, %xmm1                    # xmm1 = xmm1[1],xmm9[1]
	mulpd	%xmm0, %xmm0
	mulpd	%xmm1, %xmm1
	addpd	%xmm0, %xmm1
	mulpd	%xmm7, %xmm7
	addpd	%xmm7, %xmm1
	sqrtpd	%xmm1, %xmm0
	mulpd	%xmm1, %xmm0
	movapd	128(%rsp), %xmm4                # 16-byte Reload
	movapd	%xmm4, %xmm1
	mulsd	%xmm4, %xmm1
	addsd	144(%rsp), %xmm1                # 16-byte Folded Reload
	divpd	%xmm0, %xmm13
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm1, %xmm0
	mulsd	%xmm1, %xmm0
	movsd	.LCPI2_1(%rip), %xmm3           # xmm3 = [1.0E-2,0.0E+0]
	divsd	%xmm0, %xmm3
	movapd	512(%rsp), %xmm8                # 16-byte Reload
	mulsd	%xmm3, %xmm8
	mulsd	496(%rsp), %xmm3                # 16-byte Folded Reload
	movapd	%xmm3, 576(%rsp)                # 16-byte Spill
	movapd	%xmm8, %xmm1
	unpcklpd	%xmm4, %xmm1                    # xmm1 = xmm1[0],xmm4[0]
	unpcklpd	%xmm3, %xmm4                    # xmm4 = xmm4[0],xmm3[0]
	mulpd	%xmm1, %xmm4
	movapd	%xmm13, %xmm11
	unpckhpd	%xmm6, %xmm11                   # xmm11 = xmm11[1],xmm6[1]
	mulpd	368(%rsp), %xmm11               # 16-byte Folded Reload
	movapd	224(%rsp), %xmm1                # 16-byte Reload
	mulpd	%xmm11, %xmm1
	addpd	112(%rsp), %xmm1                # 16-byte Folded Reload
	movapd	%xmm1, 224(%rsp)                # 16-byte Spill
	movapd	(%rsp), %xmm14                  # 16-byte Reload
	unpcklpd	32(%rsp), %xmm14                # 16-byte Folded Reload
                                        # xmm14 = xmm14[0],mem[0]
	movapd	80(%rsp), %xmm7                 # 16-byte Reload
	movapd	%xmm5, %xmm3
	subpd	%xmm7, %xmm3
	movapd	%xmm3, 144(%rsp)                # 16-byte Spill
	xorpd	%xmm1, %xmm1
	shufpd	$2, %xmm7, %xmm1                # xmm1 = xmm1[0],xmm7[1]
	movapd	%xmm3, %xmm5
	movapd	%xmm15, 96(%rsp)                # 16-byte Spill
	unpckhpd	%xmm15, %xmm5                   # xmm5 = xmm5[1],xmm15[1]
	subpd	%xmm1, %xmm5
	movapd	%xmm5, 32(%rsp)                 # 16-byte Spill
	subpd	%xmm7, %xmm15
	movapd	%xmm15, (%rsp)                  # 16-byte Spill
	movapd	%xmm3, %xmm1
	unpcklpd	%xmm15, %xmm1                   # xmm1 = xmm1[0],xmm15[0]
	mulpd	%xmm1, %xmm1
	unpckhpd	%xmm5, %xmm3                    # xmm3 = xmm3[1],xmm5[1]
	mulpd	%xmm5, %xmm3
	addpd	%xmm1, %xmm3
	movapd	16(%rsp), %xmm0                 # 16-byte Reload
	addpd	%xmm4, %xmm0
	movapd	%xmm0, 16(%rsp)                 # 16-byte Spill
	subpd	%xmm4, %xmm14
	movapd	%xmm2, %xmm9
	subpd	%xmm7, %xmm9
	movapd	208(%rsp), %xmm2                # 16-byte Reload
	subpd	%xmm7, %xmm2
	movapd	%xmm9, %xmm1
	unpcklpd	%xmm2, %xmm1                    # xmm1 = xmm1[0],xmm2[0]
	mulpd	%xmm1, %xmm1
	movapd	%xmm9, %xmm5
	unpckhpd	%xmm2, %xmm5                    # xmm5 = xmm5[1],xmm2[1]
	movapd	%xmm2, 128(%rsp)                # 16-byte Spill
	mulpd	%xmm5, %xmm5
	addpd	%xmm1, %xmm5
	movapd	256(%rsp), %xmm15               # 16-byte Reload
	movapd	%xmm15, %xmm1
	mulpd	%xmm15, %xmm1
	addpd	%xmm5, %xmm1
	movapd	%xmm10, %xmm5
	mulpd	%xmm10, %xmm5
	addpd	%xmm3, %xmm5
	sqrtpd	%xmm5, %xmm10
	mulpd	%xmm5, %xmm10
	sqrtpd	%xmm1, %xmm3
	mulpd	%xmm1, %xmm3
	movapd	.LCPI2_0(%rip), %xmm5           # xmm5 = [1.0E-2,1.0E-2]
	movapd	%xmm5, %xmm7
	divpd	%xmm3, %xmm7
	unpcklpd	%xmm8, %xmm8                    # xmm8 = xmm8[0,0]
	mulpd	352(%rsp), %xmm8                # 16-byte Folded Reload
	addpd	48(%rsp), %xmm8                 # 16-byte Folded Reload
	movapd	%xmm14, %xmm4
	movapd	448(%rsp), %xmm14               # 16-byte Reload
	mulpd	%xmm6, %xmm14
	movapd	432(%rsp), %xmm0                # 16-byte Reload
	mulpd	%xmm13, %xmm0
	movapd	%xmm0, 48(%rsp)                 # 16-byte Spill
	unpcklpd	%xmm6, %xmm13                   # xmm13 = xmm13[0],xmm6[0]
	movapd	240(%rsp), %xmm1                # 16-byte Reload
	mulpd	%xmm7, %xmm1
	movapd	%xmm1, 112(%rsp)                # 16-byte Spill
	mulpd	384(%rsp), %xmm7                # 16-byte Folded Reload
	movapd	%xmm7, %xmm6
	unpckhpd	%xmm7, %xmm6                    # xmm6 = xmm6[1],xmm7[1]
	mulpd	%xmm2, %xmm6
	addpd	160(%rsp), %xmm6                # 16-byte Folded Reload
	movapd	%xmm5, %xmm3
	divpd	%xmm10, %xmm3
	movapd	%xmm11, %xmm10
	unpcklpd	%xmm11, %xmm10                  # xmm10 = xmm10[0],xmm11[0]
	mulpd	320(%rsp), %xmm10               # 16-byte Folded Reload
	addpd	528(%rsp), %xmm10               # 16-byte Folded Reload
	movapd	%xmm14, %xmm2
	unpcklpd	%xmm14, %xmm2                   # xmm2 = xmm2[0],xmm14[0]
	mulpd	272(%rsp), %xmm2                # 16-byte Folded Reload
	subpd	%xmm2, %xmm8
	mulpd	416(%rsp), %xmm13               # 16-byte Folded Reload
	movapd	%xmm0, %xmm5
	unpcklpd	%xmm0, %xmm5                    # xmm5 = xmm5[0],xmm0[0]
	mulpd	%xmm12, %xmm5
	movapd	%xmm13, %xmm2
	unpcklpd	%xmm13, %xmm2                   # xmm2 = xmm2[0],xmm13[0]
	mulpd	%xmm12, %xmm2
	movlpd	16(%rsp), %xmm4                 # 16-byte Folded Reload
                                        # xmm4 = mem[0],xmm4[1]
	addpd	%xmm10, %xmm2
	movapd	%xmm15, %xmm12
	mulpd	%xmm7, %xmm12
	movapd	%xmm12, %xmm10
	unpckhpd	%xmm12, %xmm10                  # xmm10 = xmm10[1],xmm12[1]
	addsd	192(%rsp), %xmm10               # 16-byte Folded Reload
	unpcklpd	%xmm1, %xmm1                    # xmm1 = xmm1[0,0]
	mulpd	%xmm9, %xmm1
	unpcklpd	%xmm7, %xmm7                    # xmm7 = xmm7[0,0]
	mulpd	%xmm9, %xmm7
	subpd	%xmm5, %xmm8
	movapd	288(%rsp), %xmm15               # 16-byte Reload
	movapd	560(%rsp), %xmm5                # 16-byte Reload
	unpcklpd	%xmm5, %xmm15                   # xmm15 = xmm15[0],xmm5[0]
	mulpd	%xmm14, %xmm5
	subpd	%xmm5, %xmm4
	addpd	%xmm6, %xmm7
	addsd	%xmm12, %xmm10
	movapd	%xmm10, 16(%rsp)                # 16-byte Spill
	mulpd	%xmm13, %xmm15
	addpd	224(%rsp), %xmm15               # 16-byte Folded Reload
	movapd	96(%rsp), %xmm5                 # 16-byte Reload
	subpd	64(%rsp), %xmm5                 # 16-byte Folded Reload
	movapd	%xmm5, %xmm6
	mulpd	%xmm5, %xmm6
	movapd	%xmm6, %xmm12
	unpckhpd	%xmm6, %xmm12                   # xmm12 = xmm12[1],xmm6[1]
	addsd	%xmm6, %xmm12
	movapd	592(%rsp), %xmm9                # 16-byte Reload
	movapd	%xmm9, %xmm6
	mulsd	%xmm9, %xmm6
	addsd	%xmm6, %xmm12
	unpckhpd	%xmm11, %xmm11                  # xmm11 = xmm11[1,1]
	mulpd	304(%rsp), %xmm11               # 16-byte Folded Reload
	addpd	176(%rsp), %xmm11               # 16-byte Folded Reload
	unpckhpd	%xmm13, %xmm13                  # xmm13 = xmm13[1,1]
	mulpd	272(%rsp), %xmm13               # 16-byte Folded Reload
	addpd	%xmm11, %xmm13
	xorps	%xmm6, %xmm6
	sqrtsd	%xmm12, %xmm6
	mulsd	%xmm12, %xmm6
	subpd	%xmm1, %xmm8
	movapd	624(%rsp), %xmm1                # 16-byte Reload
	movsd	.LCPI2_1(%rip), %xmm0           # xmm0 = [1.0E-2,0.0E+0]
	divsd	%xmm6, %xmm0
	movapd	480(%rsp), %xmm6                # 16-byte Reload
	mulsd	%xmm0, %xmm6
	mulsd	464(%rsp), %xmm0                # 16-byte Folded Reload
	movapd	%xmm6, %xmm10
	unpcklpd	%xmm9, %xmm6                    # xmm6 = xmm6[0],xmm9[0]
	unpcklpd	%xmm0, %xmm9                    # xmm9 = xmm9[0],xmm0[0]
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	unpcklpd	%xmm10, %xmm10                  # xmm10 = xmm10[0,0]
	mulpd	%xmm5, %xmm0
	mulpd	%xmm5, %xmm10
	addpd	%xmm2, %xmm10
	mulpd	%xmm6, %xmm9
	subpd	%xmm0, %xmm13
	movapd	288(%rsp), %xmm0                # 16-byte Reload
	movapd	48(%rsp), %xmm5                 # 16-byte Reload
	mulpd	%xmm5, %xmm0
	subpd	%xmm0, %xmm4
	movapd	%xmm15, %xmm0
	addpd	%xmm9, %xmm0
	subpd	%xmm9, %xmm15
	movapd	32(%rsp), %xmm9                 # 16-byte Reload
	movlpd	(%rsp), %xmm9                   # 16-byte Folded Reload
                                        # xmm9 = mem[0],xmm9[1]
	movapd	256(%rsp), %xmm2                # 16-byte Reload
	movapd	112(%rsp), %xmm11               # 16-byte Reload
	mulpd	%xmm11, %xmm2
	subpd	%xmm2, %xmm4
	movapd	576(%rsp), %xmm2                # 16-byte Reload
	unpcklpd	%xmm2, %xmm2                    # xmm2 = xmm2[0,0]
	mulpd	352(%rsp), %xmm2                # 16-byte Folded Reload
	subpd	%xmm2, %xmm1
	movsd	%xmm0, %xmm15                   # xmm15 = xmm0[0],xmm15[1]
	unpckhpd	%xmm14, %xmm14                  # xmm14 = xmm14[1,1]
	mulpd	304(%rsp), %xmm14               # 16-byte Folded Reload
	subpd	%xmm14, %xmm1
	movapd	%xmm4, (%rsp)                   # 16-byte Spill
	unpckhpd	%xmm4, %xmm4                    # xmm4 = xmm4[1,1]
	movapd	%xmm4, 32(%rsp)                 # 16-byte Spill
	movapd	%xmm4, %xmm6
	mulsd	.LCPI2_1(%rip), %xmm6
	addsd	608(%rsp), %xmm6                # 16-byte Folded Reload
	movapd	%xmm5, %xmm0
	unpckhpd	%xmm5, %xmm0                    # xmm0 = xmm0[1],xmm5[1]
	mulpd	320(%rsp), %xmm0                # 16-byte Folded Reload
	subpd	%xmm0, %xmm1
	movapd	240(%rsp), %xmm0                # 16-byte Reload
	mulpd	%xmm3, %xmm0
	movapd	544(%rsp), %xmm5                # 16-byte Reload
	movapd	%xmm5, %xmm2
	mulpd	%xmm0, %xmm2
	subpd	%xmm2, %xmm15
	movapd	%xmm11, %xmm2
	unpckhpd	%xmm11, %xmm2                   # xmm2 = xmm2[1],xmm11[1]
	mulpd	128(%rsp), %xmm2                # 16-byte Folded Reload
	subpd	%xmm2, %xmm1
	movapd	640(%rsp), %xmm14               # 16-byte Reload
	mulpd	400(%rsp), %xmm3                # 16-byte Folded Reload
	mulpd	%xmm3, %xmm5
	movapd	%xmm5, %xmm4
	movapd	%xmm5, %xmm11
	unpckhpd	%xmm5, %xmm4                    # xmm4 = xmm4[1],xmm5[1]
	addsd	16(%rsp), %xmm4                 # 16-byte Folded Reload
	movapd	%xmm8, %xmm12
	movapd	%xmm0, %xmm2
	unpckhpd	%xmm0, %xmm2                    # xmm2 = xmm2[1],xmm0[1]
	mulpd	%xmm9, %xmm2
	movapd	%xmm3, %xmm5
	unpckhpd	%xmm3, %xmm5                    # xmm5 = xmm5[1],xmm3[1]
	mulpd	%xmm9, %xmm5
	addpd	%xmm7, %xmm5
	addsd	%xmm11, %xmm4
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	movapd	144(%rsp), %xmm9                # 16-byte Reload
	mulpd	%xmm9, %xmm0
	subpd	%xmm0, %xmm10
	movapd	%xmm13, %xmm0
	movapd	656(%rsp), %xmm7                # 16-byte Reload
	unpcklpd	%xmm3, %xmm3                    # xmm3 = xmm3[0,0]
	mulpd	%xmm9, %xmm3
	movapd	%xmm3, %xmm13
	subpd	%xmm2, %xmm0
	movapd	%xmm1, %xmm8
	movapd	.LCPI2_0(%rip), %xmm9           # xmm9 = [1.0E-2,1.0E-2]
	mulpd	%xmm9, %xmm1
	addpd	208(%rsp), %xmm1                # 16-byte Folded Reload
	addpd	%xmm5, %xmm13
	movapd	%xmm12, 48(%rsp)                # 16-byte Spill
	movapd	%xmm12, %xmm3
	mulpd	%xmm9, %xmm3
	addpd	336(%rsp), %xmm3                # 16-byte Folded Reload
	movapd	%xmm0, 176(%rsp)                # 16-byte Spill
	movapd	%xmm0, %xmm2
	mulpd	%xmm9, %xmm2
	movapd	%xmm10, %xmm11
	mulpd	%xmm9, %xmm11
	addpd	64(%rsp), %xmm11                # 16-byte Folded Reload
	movapd	%xmm13, 160(%rsp)               # 16-byte Spill
	movapd	%xmm4, 192(%rsp)                # 16-byte Spill
	movapd	%xmm4, %xmm0
	unpcklpd	%xmm15, %xmm0                   # xmm0 = xmm0[0],xmm15[0]
	addpd	96(%rsp), %xmm2                 # 16-byte Folded Reload
	movapd	%xmm15, %xmm5
	movapd	(%rsp), %xmm4                   # 16-byte Reload
	shufpd	$1, %xmm4, %xmm5                # xmm5 = xmm5[1],xmm4[0]
	mulpd	%xmm9, %xmm5
	mulpd	%xmm9, %xmm13
	mulpd	%xmm9, %xmm0
	addpd	%xmm5, %xmm7
	addpd	%xmm0, %xmm14
	addpd	80(%rsp), %xmm13                # 16-byte Folded Reload
	movapd	%xmm13, 80(%rsp)                # 16-byte Spill
	movapd	%xmm7, %xmm0
	unpckhpd	%xmm7, %xmm0                    # xmm0 = xmm0[1],xmm7[1]
	movapd	%xmm0, 64(%rsp)                 # 16-byte Spill
	movapd	%xmm14, %xmm9
	movapd	%xmm14, %xmm0
	unpckhpd	%xmm14, %xmm0                   # xmm0 = xmm0[1],xmm14[1]
	movapd	%xmm15, %xmm12
	unpckhpd	%xmm15, %xmm15                  # xmm15 = xmm15[1,1]
	movapd	%xmm4, 16(%rsp)                 # 16-byte Spill
	decl	%edx
	jne	.LBB2_2
# %bb.3:
	movupd	%xmm1, (%rcx)
	movupd	%xmm3, 56(%rcx)
	movsd	%xmm6, 16(%rcx)
	movhpd	%xmm7, 72(%rcx)
	movupd	%xmm8, 24(%rcx)
	movaps	32(%rsp), %xmm0                 # 16-byte Reload
	movsd	%xmm0, 40(%rcx)
	movaps	48(%rsp), %xmm0                 # 16-byte Reload
	movups	%xmm0, 80(%rcx)
	movaps	(%rsp), %xmm0                   # 16-byte Reload
	movlps	%xmm0, 96(%rcx)
	movupd	%xmm2, 112(%rcx)
	movlpd	%xmm7, 128(%rcx)
	movaps	176(%rsp), %xmm0                # 16-byte Reload
	movups	%xmm0, 136(%rcx)
	movhpd	%xmm12, 152(%rcx)
	movupd	%xmm11, 168(%rcx)
	movhpd	%xmm9, 184(%rcx)
	movupd	%xmm10, 192(%rcx)
	movlpd	%xmm12, 208(%rcx)
	movaps	80(%rsp), %xmm0                 # 16-byte Reload
	movups	%xmm0, 224(%rcx)
	movlpd	%xmm9, 240(%rcx)
	movaps	160(%rsp), %xmm0                # 16-byte Reload
	movups	%xmm0, 248(%rcx)
	movaps	192(%rsp), %xmm0                # 16-byte Reload
	movsd	%xmm0, 264(%rcx)
.LBB2_4:
	movaps	672(%rsp), %xmm6                # 16-byte Reload
	movaps	688(%rsp), %xmm7                # 16-byte Reload
	movaps	704(%rsp), %xmm8                # 16-byte Reload
	movaps	720(%rsp), %xmm9                # 16-byte Reload
	movaps	736(%rsp), %xmm10               # 16-byte Reload
	movaps	752(%rsp), %xmm11               # 16-byte Reload
	movaps	768(%rsp), %xmm12               # 16-byte Reload
	movaps	784(%rsp), %xmm13               # 16-byte Reload
	movaps	800(%rsp), %xmm14               # 16-byte Reload
	movaps	816(%rsp), %xmm15               # 16-byte Reload
	.seh_startepilogue
	addq	$840, %rsp                      # imm = 0x348
	.seh_endepilogue
	retq
	.seh_endproc
                                        # -- End function
	.section	.rdata,"dr"
	.p2align	4, 0x0                          # @__const.main.bs
.L__const.main.bs:
	.quad	0x0000000000000000              # double 0
	.quad	0x0000000000000000              # double 0
	.quad	0x0000000000000000              # double 0
	.quad	0x0000000000000000              # double 0
	.quad	0x0000000000000000              # double 0
	.quad	0x0000000000000000              # double 0
	.quad	0x4043bd3cc9be45de              # double 39.478417604357432
	.quad	0x40135da0343cd92c              # double 4.8414314424647209
	.quad	0xbff290abc01fdb7c              # double -1.1603200440274284
	.quad	0xbfba86f96c25ebf0              # double -0.10362204447112311
	.quad	0x3fe367069b93ccbc              # double 0.60632639299583202
	.quad	0x40067ef2f57d949b              # double 2.8119868449162602
	.quad	0xbf99d2d79a5a0715              # double -0.025218361659887629
	.quad	0x3fa34c95d9ab33d8              # double 0.037693674870389493
	.quad	0x4020afcdc332ca67              # double 8.3433667182445799
	.quad	0x40107fcb31de01b0              # double 4.1247985641243048
	.quad	0xbfd9d353e1eb467c              # double -0.40352341711432138
	.quad	0xbff02c21b8879442              # double -1.0107743461787924
	.quad	0x3ffd35e9bf1f8f13              # double 1.8256623712304119
	.quad	0x3f813c485f1123b4              # double 0.0084157613765841535
	.quad	0x3f871d490d07c637              # double 0.011286326131968767
	.quad	0x4029c9eacea7d9cf              # double 12.894369562139131
	.quad	0xc02e38e8d626667e              # double -15.111151401698631
	.quad	0xbfcc9557be257da0              # double -0.22330757889265573
	.quad	0x3ff1531ca9911bef              # double 1.0827910064415354
	.quad	0x3febcc7f3e54bbc5              # double 0.86871301816960822
	.quad	0xbf862f6bfaf23e7c              # double -0.010832637401363636
	.quad	0x3f5c3dd29cf41eb3              # double 0.0017237240570597112
	.quad	0x402ec267a905572a              # double 15.379697114850917
	.quad	0xc039eb5833c8a220              # double -25.919314609987964
	.quad	0x3fc6f1f393abe540              # double 0.17925877295037118
	.quad	0x3fef54b61659bc4a              # double 0.97909073224389798
	.quad	0x3fe307c631c4fba3              # double 0.59469899864767617
	.quad	0xbfa1cb88587665f6              # double -0.034755955504078104
	.quad	0x3f60a8f3531799ac              # double 0.0020336868699246304

.L.str:                                 # @.str
	.asciz	"%.9f\n"

.L.str.1:                               # @.str.1
	.asciz	"DUMP"

.L.str.2:                               # @.str.2
	.asciz	"state %016llx\n"

	.section	.debug$S,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	.long	241
	.long	.Ltmp1-.Ltmp0                   # Subsection size
.Ltmp0:
	.short	.Ltmp3-.Ltmp2                   # Record length
.Ltmp2:
	.short	4353                            # Record kind: S_OBJNAME
	.long	0                               # Signature
	.byte	0                               # Object name
	.p2align	2, 0x0
.Ltmp3:
	.short	.Ltmp5-.Ltmp4                   # Record length
.Ltmp4:
	.short	4412                            # Record kind: S_COMPILE3
	.long	0                               # Flags and language
	.short	208                             # CPUType
	.short	22                              # Frontend version
	.short	1
	.short	8
	.short	0
	.short	22018                           # Backend version
	.short	0
	.short	0
	.short	0
	.asciz	"clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)" # Null-terminated compiler version string
	.p2align	2, 0x0
.Ltmp5:
.Ltmp1:
	.p2align	2, 0x0
	.addrsig
