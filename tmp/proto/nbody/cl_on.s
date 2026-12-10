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
	movabsq	$4537685806907361906, %rax      # imm = 0x3EF919331F0B8A72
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
	movsd	160(%rcx), %xmm4                # xmm4 = mem[0],zero
	movsd	272(%rcx), %xmm0                # xmm0 = mem[0],zero
	movapd	%xmm0, 32(%rsp)                 # 16-byte Spill
	movsd	.LCPI1_0(%rip), %xmm6           # xmm6 = [5.0E-1,0.0E+0]
	mulsd	%xmm6, %xmm0
	movsd	264(%rcx), %xmm3                # xmm3 = mem[0],zero
	movsd	248(%rcx), %xmm1                # xmm1 = mem[0],zero
	movsd	256(%rcx), %xmm2                # xmm2 = mem[0],zero
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm3, %xmm3
	addsd	%xmm1, %xmm3
	mulsd	%xmm0, %xmm3
	movsd	%xmm3, 24(%rsp)                 # 8-byte Spill
	movsd	208(%rcx), %xmm2                # xmm2 = mem[0],zero
	movsd	192(%rcx), %xmm0                # xmm0 = mem[0],zero
	movsd	200(%rcx), %xmm1                # xmm1 = mem[0],zero
	mulsd	%xmm1, %xmm1
	mulsd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	mulsd	%xmm2, %xmm2
	addsd	%xmm0, %xmm2
	movsd	%xmm2, 16(%rsp)                 # 8-byte Spill
	movapd	%xmm4, %xmm0
	movapd	%xmm4, %xmm8
	movapd	%xmm4, 64(%rsp)                 # 16-byte Spill
	mulsd	%xmm6, %xmm0
	movsd	152(%rcx), %xmm3                # xmm3 = mem[0],zero
	movsd	136(%rcx), %xmm1                # xmm1 = mem[0],zero
	movsd	144(%rcx), %xmm2                # xmm2 = mem[0],zero
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm3, %xmm3
	addsd	%xmm1, %xmm3
	mulsd	%xmm0, %xmm3
	movsd	%xmm3, 8(%rsp)                  # 8-byte Spill
	movapd	%xmm5, %xmm0
	mulsd	%xmm6, %xmm0
	movsd	96(%rcx), %xmm15                # xmm15 = mem[0],zero
	movsd	80(%rcx), %xmm1                 # xmm1 = mem[0],zero
	movsd	88(%rcx), %xmm2                 # xmm2 = mem[0],zero
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm15, %xmm15
	addsd	%xmm1, %xmm15
	mulsd	%xmm0, %xmm15
	movsd	48(%rcx), %xmm3                 # xmm3 = mem[0],zero
	movapd	%xmm3, %xmm0
	mulsd	%xmm6, %xmm0
	movsd	40(%rcx), %xmm1                 # xmm1 = mem[0],zero
	movsd	24(%rcx), %xmm2                 # xmm2 = mem[0],zero
	movsd	32(%rcx), %xmm4                 # xmm4 = mem[0],zero
	mulsd	%xmm4, %xmm4
	mulsd	%xmm2, %xmm2
	addsd	%xmm4, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm0, %xmm1
	xorpd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	movsd	56(%rcx), %xmm11                # xmm11 = mem[0],zero
	movsd	(%rcx), %xmm2                   # xmm2 = mem[0],zero
	movsd	8(%rcx), %xmm4                  # xmm4 = mem[0],zero
	movapd	%xmm2, %xmm6
	subsd	%xmm11, %xmm6
	movsd	64(%rcx), %xmm13                # xmm13 = mem[0],zero
	movapd	%xmm4, %xmm1
	subsd	%xmm13, %xmm1
	mulsd	%xmm1, %xmm1
	mulsd	%xmm6, %xmm6
	addsd	%xmm1, %xmm6
	movsd	16(%rcx), %xmm1                 # xmm1 = mem[0],zero
	movsd	72(%rcx), %xmm14                # xmm14 = mem[0],zero
	movapd	%xmm1, %xmm7
	subsd	%xmm14, %xmm7
	mulsd	%xmm7, %xmm7
	addsd	%xmm6, %xmm7
	movapd	%xmm3, %xmm6
	mulsd	%xmm5, %xmm6
	sqrtsd	%xmm7, %xmm7
	divsd	%xmm7, %xmm6
	subsd	%xmm6, %xmm0
	movsd	112(%rcx), %xmm9                # xmm9 = mem[0],zero
	movapd	%xmm2, %xmm6
	subsd	%xmm9, %xmm6
	movsd	120(%rcx), %xmm10               # xmm10 = mem[0],zero
	movapd	%xmm4, %xmm7
	subsd	%xmm10, %xmm7
	mulsd	%xmm7, %xmm7
	mulsd	%xmm6, %xmm6
	addsd	%xmm7, %xmm6
	movsd	128(%rcx), %xmm12               # xmm12 = mem[0],zero
	movapd	%xmm1, %xmm7
	subsd	%xmm12, %xmm7
	mulsd	%xmm7, %xmm7
	addsd	%xmm6, %xmm7
	movapd	%xmm3, %xmm6
	mulsd	%xmm8, %xmm6
	sqrtsd	%xmm7, %xmm7
	divsd	%xmm7, %xmm6
	subsd	%xmm6, %xmm0
	movupd	216(%rcx), %xmm8
	movapd	%xmm8, %xmm6
	unpcklpd	%xmm3, %xmm6                    # xmm6 = xmm6[0],xmm3[0]
	unpcklpd	32(%rsp), %xmm3                 # 16-byte Folded Reload
                                        # xmm3 = xmm3[0],mem[0]
	mulpd	%xmm6, %xmm3
	unpcklpd	%xmm2, %xmm2                    # xmm2 = xmm2[0,0]
	movupd	168(%rcx), %xmm7
	movapd	%xmm8, %xmm6
	movsd	%xmm7, %xmm6                    # xmm6 = xmm7[0],xmm6[1]
	movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
	subpd	%xmm6, %xmm2
	unpcklpd	%xmm4, %xmm4                    # xmm4 = xmm4[0,0]
	movupd	232(%rcx), %xmm6
	shufpd	$1, %xmm6, %xmm7                # xmm7 = xmm7[1],xmm6[0]
	subpd	%xmm7, %xmm4
	mulpd	%xmm4, %xmm4
	mulpd	%xmm2, %xmm2
	addpd	%xmm4, %xmm2
	unpcklpd	%xmm1, %xmm1                    # xmm1 = xmm1[0,0]
	movsd	184(%rcx), %xmm4                # xmm4 = mem[0],zero
	movsd	%xmm4, %xmm6                    # xmm6 = xmm4[0],xmm6[1]
	subpd	%xmm6, %xmm1
	mulpd	%xmm1, %xmm1
	addpd	%xmm2, %xmm1
	sqrtpd	%xmm1, %xmm1
	divpd	%xmm1, %xmm3
	subsd	%xmm3, %xmm0
	unpckhpd	%xmm3, %xmm3                    # xmm3 = xmm3[1,1]
	subsd	%xmm3, %xmm0
	addsd	%xmm15, %xmm0
	movapd	%xmm11, %xmm1
	subsd	%xmm9, %xmm1
	movapd	%xmm13, %xmm2
	subsd	%xmm10, %xmm2
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	movapd	%xmm14, %xmm2
	subsd	%xmm12, %xmm2
	mulsd	%xmm2, %xmm2
	addsd	%xmm1, %xmm2
	movapd	%xmm5, %xmm1
	movapd	64(%rsp), %xmm3                 # 16-byte Reload
	mulsd	%xmm3, %xmm1
	sqrtsd	%xmm2, %xmm2
	divsd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
	movapd	%xmm8, %xmm1
	unpcklpd	%xmm5, %xmm1                    # xmm1 = xmm1[0],xmm5[0]
	movapd	32(%rsp), %xmm2                 # 16-byte Reload
	unpcklpd	%xmm2, %xmm5                    # xmm5 = xmm5[0],xmm2[0]
	mulpd	%xmm1, %xmm5
	unpcklpd	%xmm11, %xmm11                  # xmm11 = xmm11[0,0]
	movapd	48(%rsp), %xmm15                # 16-byte Reload
	subpd	%xmm15, %xmm11
	unpcklpd	%xmm13, %xmm13                  # xmm13 = xmm13[0,0]
	subpd	%xmm7, %xmm13
	mulpd	%xmm13, %xmm13
	mulpd	%xmm11, %xmm11
	addpd	%xmm13, %xmm11
	unpcklpd	%xmm14, %xmm14                  # xmm14 = xmm14[0,0]
	subpd	%xmm6, %xmm14
	mulpd	%xmm14, %xmm14
	addpd	%xmm11, %xmm14
	sqrtpd	%xmm14, %xmm1
	divpd	%xmm1, %xmm5
	subsd	%xmm5, %xmm0
	unpckhpd	%xmm5, %xmm5                    # xmm5 = xmm5[1,1]
	subsd	%xmm5, %xmm0
	addsd	8(%rsp), %xmm0                  # 8-byte Folded Reload
	movsd	.LCPI1_0(%rip), %xmm5           # xmm5 = [5.0E-1,0.0E+0]
	mulsd	%xmm8, %xmm5
	mulsd	16(%rsp), %xmm5                 # 8-byte Folded Reload
	movapd	%xmm3, %xmm11
	unpcklpd	%xmm3, %xmm11                   # xmm11 = xmm11[0],xmm3[0]
	movapd	%xmm8, %xmm1
	unpcklpd	%xmm2, %xmm1                    # xmm1 = xmm1[0],xmm2[0]
	movapd	%xmm2, %xmm3
	mulpd	%xmm11, %xmm1
	unpcklpd	%xmm12, %xmm12                  # xmm12 = xmm12[0,0]
	subpd	%xmm6, %xmm12
	unpcklpd	%xmm9, %xmm9                    # xmm9 = xmm9[0,0]
	subpd	%xmm15, %xmm9
	unpcklpd	%xmm10, %xmm10                  # xmm10 = xmm10[0,0]
	subpd	%xmm7, %xmm10
	mulpd	%xmm10, %xmm10
	mulpd	%xmm9, %xmm9
	addpd	%xmm10, %xmm9
	mulpd	%xmm12, %xmm12
	addpd	%xmm9, %xmm12
	sqrtpd	%xmm12, %xmm2
	divpd	%xmm2, %xmm1
	subsd	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	subsd	%xmm1, %xmm0
	addsd	%xmm5, %xmm0
	mulsd	%xmm3, %xmm8
	subsd	240(%rcx), %xmm4
	movsd	168(%rcx), %xmm1                # xmm1 = mem[0],zero
	subsd	224(%rcx), %xmm1
	movsd	176(%rcx), %xmm2                # xmm2 = mem[0],zero
	subsd	232(%rcx), %xmm2
	mulsd	%xmm2, %xmm2
	mulsd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulsd	%xmm4, %xmm4
	addsd	%xmm1, %xmm4
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm4, %xmm1
	divsd	%xmm1, %xmm8
	subsd	%xmm8, %xmm0
	addsd	24(%rsp), %xmm0                 # 8-byte Folded Reload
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
	.zero	8
.LCPI2_1:
	.quad	0x8000000000000000              # double -0
	.quad	0x8000000000000000              # double -0
.LCPI2_2:
	.quad	0x3f847ae147ae147b              # double 0.01
	.quad	0x3f847ae147ae147b              # double 0.01
.LCPI2_3:
	.quad	0x3f847ae147ae147b              # double 0.01
	.zero	8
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
	movupd	80(%rcx), %xmm10
	movups	40(%rcx), %xmm4
	movsd	48(%rcx), %xmm0                 # xmm0 = mem[0],zero
	movsd	%xmm0, 152(%rsp)                # 8-byte Spill
	movups	96(%rcx), %xmm5
	movsd	104(%rcx), %xmm0                # xmm0 = mem[0],zero
	movsd	%xmm0, 144(%rsp)                # 8-byte Spill
	movupd	208(%rcx), %xmm2
	movsd	216(%rcx), %xmm6                # xmm6 = mem[0],zero
	movupd	264(%rcx), %xmm7
	movsd	272(%rcx), %xmm8                # xmm8 = mem[0],zero
	movsd	184(%rcx), %xmm1                # xmm1 = mem[0],zero
	movhpd	240(%rcx), %xmm1                # xmm1 = xmm1[0],mem[0]
	movapd	%xmm2, %xmm0
	movsd	16(%rcx), %xmm3                 # xmm3 = mem[0],zero
	movhpd	72(%rcx), %xmm3                 # xmm3 = xmm3[0],mem[0]
	unpcklpd	%xmm7, %xmm0                    # xmm0 = xmm0[0],xmm7[0]
	movaps	%xmm4, %xmm9
	movlhps	%xmm5, %xmm9                    # xmm9 = xmm9[0],xmm5[0]
	movaps	%xmm9, 64(%rsp)                 # 16-byte Spill
	unpckhpd	%xmm2, %xmm7                    # xmm7 = xmm7[1],xmm2[1]
	movapd	%xmm7, 336(%rsp)                # 16-byte Spill
	movsd	160(%rcx), %xmm2                # xmm2 = mem[0],zero
	movlhps	%xmm2, %xmm2                    # xmm2 = xmm2[0,0]
	movaps	%xmm2, 160(%rsp)                # 16-byte Spill
	movaps	%xmm8, 320(%rsp)                # 16-byte Spill
	movlhps	%xmm8, %xmm8                    # xmm8 = xmm8[0,0]
	movaps	%xmm8, 304(%rsp)                # 16-byte Spill
	movapd	%xmm6, 352(%rsp)                # 16-byte Spill
	unpcklpd	%xmm6, %xmm6                    # xmm6 = xmm6[0,0]
	movapd	%xmm6, 288(%rsp)                # 16-byte Spill
	movaps	%xmm5, %xmm2
	unpckhpd	%xmm4, %xmm2                    # xmm2 = xmm2[1],xmm4[1]
	movaps	%xmm2, 272(%rsp)                # 16-byte Spill
	movhlps	%xmm4, %xmm4                    # xmm4 = xmm4[1,1]
	movaps	%xmm4, 384(%rsp)                # 16-byte Spill
	movhlps	%xmm5, %xmm5                    # xmm5 = xmm5[1,1]
	movaps	%xmm5, 368(%rsp)                # 16-byte Spill
	movups	144(%rcx), %xmm2
	movaps	%xmm2, 48(%rsp)                 # 16-byte Spill
	movupd	128(%rcx), %xmm14
	movupd	192(%rcx), %xmm11
	movupd	(%rcx), %xmm5
	movupd	56(%rcx), %xmm15
	movups	24(%rcx), %xmm2
	movaps	%xmm2, 80(%rsp)                 # 16-byte Spill
	movupd	112(%rcx), %xmm8
	movupd	168(%rcx), %xmm4
	movupd	224(%rcx), %xmm2
	movupd	248(%rcx), %xmm9
	movapd	%xmm9, (%rsp)                   # 16-byte Spill
	.p2align	4
.LBB2_2:                                # =>This Inner Loop Header: Depth=1
	movapd	%xmm10, 640(%rsp)               # 16-byte Spill
	movapd	%xmm11, 32(%rsp)                # 16-byte Spill
	movapd	%xmm14, 128(%rsp)               # 16-byte Spill
	movapd	%xmm14, %xmm7
	movapd	%xmm3, %xmm14
	movapd	%xmm15, 256(%rsp)               # 16-byte Spill
	movapd	%xmm5, %xmm9
	subpd	%xmm15, %xmm5
	movapd	%xmm5, 656(%rsp)                # 16-byte Spill
	movapd	%xmm5, %xmm3
	mulpd	%xmm5, %xmm3
	unpckhpd	%xmm3, %xmm3                    # xmm3 = xmm3[1,1]
	mulsd	%xmm5, %xmm5
	addsd	%xmm3, %xmm5
	movapd	%xmm14, %xmm3
	unpckhpd	%xmm14, %xmm3                   # xmm3 = xmm3[1],xmm14[1]
	movapd	%xmm3, 112(%rsp)                # 16-byte Spill
	movapd	%xmm14, %xmm6
	subpd	%xmm3, %xmm6
	movapd	%xmm6, %xmm13
	movapd	.LCPI2_1(%rip), %xmm3           # xmm3 = [-0.0E+0,-0.0E+0]
	xorpd	%xmm3, %xmm13
	unpcklpd	%xmm6, %xmm13                   # xmm13 = xmm13[0],xmm6[0]
	movapd	%xmm13, 624(%rsp)               # 16-byte Spill
	mulsd	%xmm6, %xmm6
	addsd	%xmm5, %xmm6
	xorps	%xmm3, %xmm3
	sqrtsd	%xmm6, %xmm3
	mulsd	%xmm6, %xmm3
	movsd	.LCPI2_0(%rip), %xmm15          # xmm15 = [1.0E-2,0.0E+0]
	divsd	%xmm3, %xmm15
	movapd	%xmm1, %xmm3
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	movapd	%xmm7, %xmm5
	subsd	%xmm1, %xmm5
	movapd	%xmm5, 16(%rsp)                 # 16-byte Spill
	movapd	%xmm3, %xmm6
	subsd	%xmm1, %xmm6
	movapd	%xmm4, %xmm10
	movapd	%xmm2, %xmm11
	subpd	%xmm2, %xmm4
	movapd	%xmm4, 224(%rsp)                # 16-byte Spill
	movapd	%xmm4, %xmm1
	mulpd	%xmm4, %xmm1
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	mulsd	%xmm4, %xmm4
	addsd	%xmm1, %xmm4
	movapd	%xmm9, 240(%rsp)                # 16-byte Spill
	movapd	%xmm9, %xmm5
	subpd	%xmm10, %xmm5
	movapd	%xmm5, 208(%rsp)                # 16-byte Spill
	subpd	%xmm2, %xmm9
	movapd	%xmm9, 176(%rsp)                # 16-byte Spill
	movapd	%xmm5, %xmm1
	unpckhpd	%xmm9, %xmm1                    # xmm1 = xmm1[1],xmm9[1]
	mulpd	%xmm1, %xmm1
	movapd	%xmm5, %xmm2
	unpcklpd	%xmm9, %xmm2                    # xmm2 = xmm2[0],xmm9[0]
	mulpd	%xmm2, %xmm2
	addpd	%xmm1, %xmm2
	movapd	%xmm14, 192(%rsp)               # 16-byte Spill
	movapd	%xmm14, %xmm13
	unpcklpd	%xmm14, %xmm13                  # xmm13 = xmm13[0],xmm14[0]
	movapd	%xmm3, %xmm9
	subpd	%xmm3, %xmm13
	movapd	%xmm13, %xmm1
	mulpd	%xmm13, %xmm1
	addpd	%xmm2, %xmm1
	sqrtpd	%xmm1, %xmm2
	mulpd	%xmm1, %xmm2
	movapd	.LCPI2_2(%rip), %xmm14          # xmm14 = [1.0E-2,1.0E-2]
	divpd	%xmm2, %xmm14
	movapd	%xmm14, %xmm1
	movapd	%xmm14, 592(%rsp)               # 16-byte Spill
	movapd	112(%rsp), %xmm14               # 16-byte Reload
	subpd	%xmm3, %xmm14
	movapd	%xmm3, 576(%rsp)                # 16-byte Spill
	movapd	%xmm13, %xmm2
	unpcklpd	%xmm14, %xmm2                   # xmm2 = xmm2[0],xmm14[0]
	movapd	%xmm2, 608(%rsp)                # 16-byte Spill
	movapd	%xmm14, %xmm2
	movapd	%xmm14, 96(%rsp)                # 16-byte Spill
	movhlps	%xmm13, %xmm14                  # xmm14 = xmm13[1],xmm14[1]
	movaps	%xmm14, 112(%rsp)               # 16-byte Spill
	movapd	384(%rsp), %xmm3                # 16-byte Reload
	mulpd	%xmm1, %xmm3
	mulpd	%xmm3, %xmm13
	addpd	%xmm0, %xmm13
	movapd	%xmm6, %xmm0
	xorpd	.LCPI2_1(%rip), %xmm0
	unpcklpd	%xmm6, %xmm0                    # xmm0 = xmm0[0],xmm6[0]
	movapd	%xmm0, 528(%rsp)                # 16-byte Spill
	mulsd	%xmm6, %xmm6
	addsd	%xmm4, %xmm6
	xorps	%xmm0, %xmm0
	sqrtsd	%xmm6, %xmm0
	mulsd	%xmm6, %xmm0
	movsd	.LCPI2_0(%rip), %xmm6           # xmm6 = [1.0E-2,0.0E+0]
	divsd	%xmm0, %xmm6
	movapd	%xmm8, %xmm4
	shufpd	$1, %xmm7, %xmm4                # xmm4 = xmm4[1],xmm7[0]
	movapd	%xmm10, %xmm1
	movapd	%xmm10, %xmm0
	shufpd	$1, %xmm9, %xmm0                # xmm0 = xmm0[1],xmm9[0]
	subpd	%xmm0, %xmm4
	movapd	%xmm4, %xmm10
	movapd	256(%rsp), %xmm5                # 16-byte Reload
	movapd	%xmm5, %xmm12
	movapd	%xmm11, 560(%rsp)               # 16-byte Spill
	subpd	%xmm11, %xmm12
	movapd	%xmm5, %xmm9
	subpd	%xmm1, %xmm9
	movapd	%xmm9, 464(%rsp)                # 16-byte Spill
	movapd	%xmm1, %xmm4
	movapd	%xmm1, 544(%rsp)                # 16-byte Spill
	movapd	%xmm9, %xmm0
	unpckhpd	%xmm12, %xmm0                   # xmm0 = xmm0[1],xmm12[1]
	mulpd	%xmm0, %xmm0
	movapd	%xmm9, %xmm1
	unpcklpd	%xmm12, %xmm1                   # xmm1 = xmm1[0],xmm12[0]
	movapd	%xmm12, %xmm14
	movapd	%xmm12, 416(%rsp)               # 16-byte Spill
	mulpd	%xmm1, %xmm1
	addpd	%xmm0, %xmm1
	mulpd	%xmm2, %xmm2
	addpd	%xmm1, %xmm2
	sqrtpd	%xmm2, %xmm0
	mulpd	%xmm2, %xmm0
	movapd	.LCPI2_2(%rip), %xmm2           # xmm2 = [1.0E-2,1.0E-2]
	movapd	%xmm2, %xmm7
	divpd	%xmm0, %xmm7
	movapd	%xmm7, 400(%rsp)                # 16-byte Spill
	movapd	%xmm8, %xmm1
	subpd	%xmm4, %xmm1
	movapd	%xmm1, 448(%rsp)                # 16-byte Spill
	movapd	%xmm8, %xmm4
	movapd	%xmm8, %xmm9
	subpd	%xmm11, %xmm4
	movapd	%xmm4, %xmm0
	movapd	%xmm10, 432(%rsp)               # 16-byte Spill
	movsd	%xmm10, %xmm0                   # xmm0 = xmm10[0],xmm0[1]
	mulpd	%xmm0, %xmm0
	unpcklpd	%xmm4, %xmm1                    # xmm1 = xmm1[0],xmm4[0]
	mulpd	%xmm1, %xmm1
	addpd	%xmm0, %xmm1
	movapd	%xmm4, %xmm8
	movapd	%xmm4, 496(%rsp)                # 16-byte Spill
	movapd	16(%rsp), %xmm0                 # 16-byte Reload
	shufpd	$1, %xmm0, %xmm8                # xmm8 = xmm8[1],xmm0[0]
	movapd	%xmm8, 512(%rsp)                # 16-byte Spill
	movapd	%xmm10, %xmm8
	shufpd	$1, %xmm0, %xmm8                # xmm8 = xmm8[1],xmm0[0]
	movapd	%xmm8, 16(%rsp)                 # 16-byte Spill
	movapd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm0
	addpd	%xmm1, %xmm0
	sqrtpd	%xmm0, %xmm1
	mulpd	%xmm0, %xmm1
	movapd	%xmm2, %xmm12
	divpd	%xmm1, %xmm12
	movapd	%xmm3, %xmm0
	unpckhpd	%xmm3, %xmm0                    # xmm0 = xmm0[1],xmm3[1]
	mulpd	176(%rsp), %xmm0                # 16-byte Folded Reload
	addpd	(%rsp), %xmm0                   # 16-byte Folded Reload
	movapd	368(%rsp), %xmm10               # 16-byte Reload
	mulpd	%xmm7, %xmm10
	movapd	%xmm10, %xmm1
	unpckhpd	%xmm10, %xmm1                   # xmm1 = xmm1[1],xmm10[1]
	mulpd	%xmm14, %xmm1
	addpd	%xmm0, %xmm1
	unpcklpd	%xmm3, %xmm3                    # xmm3 = xmm3[0,0]
	mulpd	208(%rsp), %xmm3                # 16-byte Folded Reload
	addpd	32(%rsp), %xmm3                 # 16-byte Folded Reload
	movapd	%xmm3, 32(%rsp)                 # 16-byte Spill
	movapd	160(%rsp), %xmm11               # 16-byte Reload
	mulpd	%xmm12, %xmm11
	movapd	%xmm11, %xmm0
	unpckhpd	%xmm11, %xmm0                   # xmm0 = xmm0[1],xmm11[1]
	mulpd	%xmm4, %xmm0
	addpd	%xmm1, %xmm0
	movapd	%xmm6, %xmm14
	unpcklpd	%xmm6, %xmm14                   # xmm14 = xmm14[0],xmm6[0]
	mulpd	336(%rsp), %xmm14               # 16-byte Folded Reload
	movapd	%xmm14, (%rsp)                  # 16-byte Spill
	unpckhpd	%xmm14, %xmm14                  # xmm14 = xmm14[1,1]
	mulpd	224(%rsp), %xmm14               # 16-byte Folded Reload
	addpd	%xmm0, %xmm14
	movapd	96(%rsp), %xmm0                 # 16-byte Reload
	mulpd	%xmm10, %xmm0
	addpd	%xmm13, %xmm0
	movapd	%xmm0, 96(%rsp)                 # 16-byte Spill
	unpcklpd	%xmm15, %xmm15                  # xmm15 = xmm15[0,0]
	mulpd	272(%rsp), %xmm15               # 16-byte Folded Reload
	movapd	624(%rsp), %xmm13               # 16-byte Reload
	mulpd	%xmm15, %xmm13
	addpd	64(%rsp), %xmm13                # 16-byte Folded Reload
	movapd	128(%rsp), %xmm0                # 16-byte Reload
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	movapd	192(%rsp), %xmm8                # 16-byte Reload
	subpd	%xmm0, %xmm8
	movapd	240(%rsp), %xmm4                # 16-byte Reload
	movapd	%xmm9, 480(%rsp)                # 16-byte Spill
	subpd	%xmm9, %xmm4
	movapd	%xmm5, %xmm7
	subpd	%xmm9, %xmm7
	movapd	%xmm4, %xmm0
	unpckhpd	%xmm7, %xmm0                    # xmm0 = xmm0[1],xmm7[1]
	mulpd	%xmm0, %xmm0
	movapd	%xmm4, %xmm1
	unpcklpd	%xmm7, %xmm1                    # xmm1 = xmm1[0],xmm7[0]
	mulpd	%xmm1, %xmm1
	addpd	%xmm0, %xmm1
	movapd	%xmm8, %xmm0
	mulpd	%xmm8, %xmm0
	addpd	%xmm1, %xmm0
	sqrtpd	%xmm0, %xmm1
	mulpd	%xmm0, %xmm1
	movapd	%xmm2, %xmm3
	divpd	%xmm1, %xmm3
	movapd	128(%rsp), %xmm1                # 16-byte Reload
	unpckhpd	%xmm1, %xmm1                    # xmm1 = xmm1[1,1]
	movsd	152(%rsp), %xmm2                # 8-byte Reload
                                        # xmm2 = mem[0],zero
	mulsd	%xmm3, %xmm2
	movapd	%xmm4, %xmm6
	mulsd	%xmm2, %xmm6
	addsd	%xmm1, %xmm6
	movapd	%xmm15, %xmm1
	unpcklpd	%xmm15, %xmm1                   # xmm1 = xmm1[0],xmm15[0]
	movapd	656(%rsp), %xmm9                # 16-byte Reload
	mulpd	%xmm9, %xmm1
	movapd	80(%rsp), %xmm5                 # 16-byte Reload
	subpd	%xmm1, %xmm5
	movapd	160(%rsp), %xmm0                # 16-byte Reload
	mulpd	%xmm3, %xmm0
	movapd	%xmm0, %xmm1
	unpcklpd	%xmm0, %xmm1                    # xmm1 = xmm1[0],xmm0[0]
	mulpd	%xmm4, %xmm1
	subpd	%xmm1, %xmm5
	unpckhpd	%xmm15, %xmm15                  # xmm15 = xmm15[1,1]
	mulpd	%xmm9, %xmm15
	addpd	640(%rsp), %xmm15               # 16-byte Folded Reload
	movapd	%xmm8, %xmm1
	mulpd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	mulpd	%xmm7, %xmm0
	subpd	%xmm0, %xmm15
	subpd	%xmm1, %xmm13
	unpckhpd	%xmm3, %xmm3                    # xmm3 = xmm3[1,1]
	mulsd	144(%rsp), %xmm3                # 8-byte Folded Reload
	shufpd	$1, %xmm8, %xmm4                # xmm4 = xmm4[1],xmm8[0]
	movhlps	%xmm7, %xmm8                    # xmm8 = xmm7[1],xmm8[1]
	movapd	%xmm7, %xmm1
	mulsd	%xmm3, %xmm1
	addsd	%xmm6, %xmm1
	unpcklpd	%xmm2, %xmm2                    # xmm2 = xmm2[0,0]
	mulpd	%xmm4, %xmm2
	addpd	48(%rsp), %xmm2                 # 16-byte Folded Reload
	unpcklpd	%xmm3, %xmm3                    # xmm3 = xmm3[0,0]
	mulpd	%xmm8, %xmm3
	movapd	128(%rsp), %xmm7                # 16-byte Reload
	addpd	%xmm2, %xmm3
	movapd	592(%rsp), %xmm4                # 16-byte Reload
	movapd	%xmm4, %xmm0
	movapd	400(%rsp), %xmm2                # 16-byte Reload
	unpckhpd	%xmm2, %xmm0                    # xmm0 = xmm0[1],xmm2[1]
	unpcklpd	%xmm2, %xmm4                    # xmm4 = xmm4[0],xmm2[0]
	mulpd	288(%rsp), %xmm4                # 16-byte Folded Reload
	movapd	%xmm4, %xmm2
	movapd	%xmm4, %xmm6
	unpcklpd	%xmm4, %xmm2                    # xmm2 = xmm2[0],xmm4[0]
	mulpd	208(%rsp), %xmm2                # 16-byte Folded Reload
	subpd	%xmm2, %xmm5
	mulpd	304(%rsp), %xmm0                # 16-byte Folded Reload
	movapd	%xmm0, %xmm2
	unpcklpd	%xmm0, %xmm2                    # xmm2 = xmm2[0],xmm0[0]
	mulpd	176(%rsp), %xmm2                # 16-byte Folded Reload
	subpd	%xmm2, %xmm5
	movapd	%xmm5, 80(%rsp)                 # 16-byte Spill
	mulpd	.LCPI2_2(%rip), %xmm5
	addpd	240(%rsp), %xmm5                # 16-byte Folded Reload
	movapd	608(%rsp), %xmm2                # 16-byte Reload
	mulpd	%xmm4, %xmm2
	subpd	%xmm2, %xmm13
	movapd	112(%rsp), %xmm2                # 16-byte Reload
	mulpd	%xmm0, %xmm2
	movapd	%xmm13, %xmm4
	subpd	%xmm2, %xmm4
	unpckhpd	%xmm6, %xmm6                    # xmm6 = xmm6[1,1]
	movapd	464(%rsp), %xmm8                # 16-byte Reload
	mulpd	%xmm8, %xmm6
	subpd	%xmm6, %xmm15
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	mulpd	416(%rsp), %xmm0                # 16-byte Folded Reload
	subpd	%xmm0, %xmm15
	movapd	%xmm12, %xmm0
	mulsd	352(%rsp), %xmm12               # 16-byte Folded Reload
	movapd	448(%rsp), %xmm6                # 16-byte Reload
	movapd	%xmm6, %xmm2
	mulsd	%xmm12, %xmm2
	subsd	%xmm2, %xmm1
	unpcklpd	%xmm12, %xmm12                  # xmm12 = xmm12[0,0]
	movapd	432(%rsp), %xmm2                # 16-byte Reload
	mulpd	%xmm2, %xmm12
	subpd	%xmm12, %xmm3
	unpcklpd	%xmm10, %xmm10                  # xmm10 = xmm10[0,0]
	mulpd	%xmm8, %xmm10
	addpd	32(%rsp), %xmm10                # 16-byte Folded Reload
	unpcklpd	%xmm2, %xmm6                    # xmm6 = xmm6[0],xmm2[0]
	movapd	16(%rsp), %xmm2                 # 16-byte Reload
	mulpd	%xmm11, %xmm2
	unpcklpd	%xmm11, %xmm11                  # xmm11 = xmm11[0,0]
	mulpd	%xmm6, %xmm11
	addpd	%xmm10, %xmm11
	movapd	%xmm14, %xmm9
	addpd	96(%rsp), %xmm2                 # 16-byte Folded Reload
	movapd	%xmm2, %xmm6
	unpckhpd	%xmm0, %xmm0                    # xmm0 = xmm0[1,1]
	mulsd	320(%rsp), %xmm0                # 16-byte Folded Reload
	movapd	.LCPI2_3(%rip), %xmm2           # xmm2 = [1.0E-2,u]
	unpcklpd	%xmm0, %xmm2                    # xmm2 = xmm2[0],xmm0[0]
	unpcklpd	%xmm0, %xmm0                    # xmm0 = xmm0[0,0]
	mulpd	512(%rsp), %xmm0                # 16-byte Folded Reload
	movapd	%xmm3, %xmm12
	subpd	%xmm0, %xmm12
	movapd	528(%rsp), %xmm0                # 16-byte Reload
	movapd	(%rsp), %xmm3                   # 16-byte Reload
	mulpd	%xmm3, %xmm0
	addpd	%xmm6, %xmm0
	unpcklpd	%xmm3, %xmm3                    # xmm3 = xmm3[0,0]
	mulpd	224(%rsp), %xmm3                # 16-byte Folded Reload
	subpd	%xmm3, %xmm11
	movapd	%xmm15, %xmm10
	movapd	.LCPI2_2(%rip), %xmm13          # xmm13 = [1.0E-2,1.0E-2]
	mulpd	%xmm13, %xmm15
	addpd	256(%rsp), %xmm15               # 16-byte Folded Reload
	movapd	%xmm4, 64(%rsp)                 # 16-byte Spill
	movapd	%xmm4, %xmm3
	mulpd	%xmm13, %xmm3
	addpd	192(%rsp), %xmm3                # 16-byte Folded Reload
	movapd	496(%rsp), %xmm8                # 16-byte Reload
	xorpd	.LCPI2_1(%rip), %xmm8
	movapd	%xmm12, %xmm4
	shufpd	$1, %xmm8, %xmm4                # xmm4 = xmm4[1],xmm8[0]
	mulpd	%xmm4, %xmm2
	unpcklpd	%xmm1, %xmm7                    # xmm7 = xmm7[0],xmm1[0]
	addpd	%xmm2, %xmm7
	movapd	%xmm7, %xmm14
	movapd	%xmm7, %xmm8
	movapd	%xmm12, 48(%rsp)                # 16-byte Spill
	shufpd	$1, %xmm12, %xmm8               # xmm8 = xmm8[1],xmm12[0]
	mulpd	%xmm13, %xmm8
	addpd	480(%rsp), %xmm8                # 16-byte Folded Reload
	movapd	%xmm11, %xmm4
	mulpd	%xmm13, %xmm4
	addpd	544(%rsp), %xmm4                # 16-byte Folded Reload
	movapd	%xmm9, (%rsp)                   # 16-byte Spill
	movapd	%xmm9, %xmm2
	mulpd	%xmm13, %xmm2
	addpd	560(%rsp), %xmm2                # 16-byte Folded Reload
	movapd	%xmm0, %xmm1
	mulpd	%xmm13, %xmm1
	addpd	576(%rsp), %xmm1                # 16-byte Folded Reload
	decl	%edx
	jne	.LBB2_2
# %bb.3:
	movupd	%xmm5, (%rcx)
	movupd	%xmm15, 56(%rcx)
	movlpd	%xmm3, 16(%rcx)
	movhpd	%xmm3, 72(%rcx)
	movaps	80(%rsp), %xmm3                 # 16-byte Reload
	movups	%xmm3, 24(%rcx)
	movaps	64(%rsp), %xmm3                 # 16-byte Reload
	movlps	%xmm3, 40(%rcx)
	movupd	%xmm10, 80(%rcx)
	movhps	%xmm3, 96(%rcx)
	movupd	%xmm8, 112(%rcx)
	movupd	%xmm14, 128(%rcx)
	movaps	48(%rsp), %xmm3                 # 16-byte Reload
	movups	%xmm3, 144(%rcx)
	movupd	%xmm4, 168(%rcx)
	movlpd	%xmm1, 184(%rcx)
	movupd	%xmm11, 192(%rcx)
	movlpd	%xmm0, 208(%rcx)
	movupd	%xmm2, 224(%rcx)
	movhpd	%xmm1, 240(%rcx)
	movaps	(%rsp), %xmm1                   # 16-byte Reload
	movups	%xmm1, 248(%rcx)
	movhpd	%xmm0, 264(%rcx)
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
