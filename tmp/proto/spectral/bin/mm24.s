	.file	"mm_2_4_r.c"
	.text
	.p2align 4
	.def	brine_arr_release;	.scl	3;	.type	32;	.endef
	.seh_proc	brine_arr_release
brine_arr_release:
	.seh_endprologue
	movq	(%rcx), %rax
	cmpq	$1, %rax
	je	.L3
	lock subq	$1, (%rcx)
	jne	.L5
.L3:
	jmp	brine_arr_free
.L5:
	ret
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
	subq	$296, %rsp
	.seh_stackalloc	296
	movaps	%xmm6, 160(%rsp)
	.seh_savexmm	%xmm6, 160
	movaps	%xmm7, 176(%rsp)
	.seh_savexmm	%xmm7, 176
	movaps	%xmm8, 192(%rsp)
	.seh_savexmm	%xmm8, 192
	movaps	%xmm9, 208(%rsp)
	.seh_savexmm	%xmm9, 208
	movaps	%xmm10, 224(%rsp)
	.seh_savexmm	%xmm10, 224
	movaps	%xmm11, 240(%rsp)
	.seh_savexmm	%xmm11, 240
	movaps	%xmm12, 256(%rsp)
	.seh_savexmm	%xmm12, 256
	movaps	%xmm13, 272(%rsp)
	.seh_savexmm	%xmm13, 272
	.seh_endprologue
	xorl	%ebp, %ebp
	xorl	%edi, %edi
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	movabsq	$-1085102592571150095, %rsi
	call	brine_rt_init
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$8, %edx
	leaq	br_c84a7611b47c6a4d5(%rip), %rax
	movl	$640000, %ecx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$8, %edx
	movq	%rax, 72(%rsp)
	leaq	br_c455e9703316385fe(%rip), %rax
	movl	$640000, %ecx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	leaq	72(%rsp), %rcx
	movq	%rax, 80(%rsp)
	call	brine_arr_unique
	movq	72(%rsp), %rax
	leaq	80(%rsp), %rcx
	movq	48(%rax), %rbx
	call	brine_arr_unique
	movq	80(%rsp), %rax
	movsd	.LC1(%rip), %xmm2
	movsd	.LC2(%rip), %xmm1
	movq	%rbx, %r10
	movabsq	$5675921253449092805, %rbx
	movq	48(%rax), %r11
.L10:
	movq	%rbp, %r9
	movq	%rdi, %r8
	xorl	%ecx, %ecx
	.p2align 4
	.p2align 3
.L7:
	movq	%r8, %rax
	pxor	%xmm0, %xmm0
	mulq	%rsi
	movq	%rdx, %rax
	andq	$-16, %rdx
	shrq	$4, %rax
	addq	%rdx, %rax
	movq	%r8, %rdx
	addq	$3, %r8
	subq	%rax, %rdx
	movq	%r9, %rax
	cvtsi2sdq	%rdx, %xmm0
	divsd	%xmm2, %xmm0
	mulq	%rbx
	shrq	$2, %rdx
	leaq	(%rdx,%rdx,2), %rax
	leaq	(%rdx,%rax,4), %rdx
	movq	%r9, %rax
	addq	$11, %r9
	subq	%rdx, %rax
	movsd	%xmm0, (%r10,%rcx,8)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	divsd	%xmm1, %xmm0
	movsd	%xmm0, (%r11,%rcx,8)
	addq	$1, %rcx
	cmpq	$800, %rcx
	jne	.L7
	addq	$7, %rdi
	addq	$5, %rbp
	addq	$6400, %r10
	addq	$6400, %r11
	cmpq	$5600, %rdi
	jne	.L10
	leaq	br_c2fae8461d1ca2622(%rip), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ebp, %ebp
	movq	%rax, 32(%rsp)
	movl	$8, %edx
	movl	$640000, %ecx
	call	brine_arr_new
	leaq	88(%rsp), %rcx
	movq	%rax, 88(%rsp)
	movq	72(%rsp), %rax
	movq	48(%rax), %r12
	call	brine_arr_unique
	movq	88(%rsp), %rax
	xorl	%r10d, %r10d
	movq	48(%rax), %r13
	movq	80(%rsp), %rax
	movq	48(%rax), %r11
	leaq	6400(%r13), %r14
	leaq	5126400(%r11), %rdi
	movq	%r11, %rbx
	addq	$6400, %r11
.L8:
	movq	%r12, 48(%rsp)
	leaq	(%r12,%rbp), %rsi
	movq	%rbx, %r9
	movq	%r11, %r8
	leaq	0(,%r10,8), %rcx
	movq	%r13, 56(%rsp)
	leaq	(%rcx,%r13), %rdx
	addq	%r14, %rcx
	leaq	6392(%rdx), %r15
	.p2align 4
	.p2align 3
.L15:
	movq	%r15, %rax
	movsd	(%rsi), %xmm2
	movsd	8(%rsi), %xmm3
	subq	%r9, %rax
	movsd	16(%rsi), %xmm4
	movsd	24(%rsi), %xmm5
	movsd	6400(%rsi), %xmm6
	movsd	6408(%rsi), %xmm7
	movsd	6416(%rsi), %xmm8
	movsd	6424(%rsi), %xmm9
	cmpq	$19200, %rax
	jbe	.L22
	movq	%r15, %rax
	subq	%r8, %rax
	cmpq	$19200, %rax
	jbe	.L22
	unpcklpd	%xmm2, %xmm2
	unpcklpd	%xmm3, %xmm3
	unpcklpd	%xmm4, %xmm4
	xorl	%eax, %eax
	leaq	6400(%r8), %r13
	unpcklpd	%xmm5, %xmm5
	leaq	12800(%r8), %r12
	unpcklpd	%xmm6, %xmm6
	unpcklpd	%xmm7, %xmm7
	unpcklpd	%xmm8, %xmm8
	unpcklpd	%xmm9, %xmm9
	.p2align 4
	.p2align 3
.L13:
	movupd	(%r9,%rax), %xmm0
	movupd	(%r8,%rax), %xmm12
	movupd	(%rdx,%rax), %xmm13
	movupd	0(%r13,%rax), %xmm11
	movapd	%xmm0, %xmm1
	movupd	(%r12,%rax), %xmm10
	mulpd	%xmm2, %xmm1
	mulpd	%xmm6, %xmm0
	addpd	%xmm13, %xmm1
	movapd	%xmm12, %xmm13
	mulpd	%xmm3, %xmm13
	mulpd	%xmm7, %xmm12
	addpd	%xmm13, %xmm1
	movapd	%xmm11, %xmm13
	mulpd	%xmm4, %xmm13
	mulpd	%xmm8, %xmm11
	addpd	%xmm13, %xmm1
	movapd	%xmm10, %xmm13
	mulpd	%xmm5, %xmm13
	mulpd	%xmm9, %xmm10
	addpd	%xmm13, %xmm1
	movups	%xmm1, (%rdx,%rax)
	movupd	(%rcx,%rax), %xmm1
	addpd	%xmm1, %xmm0
	addpd	%xmm12, %xmm0
	addpd	%xmm11, %xmm0
	addpd	%xmm10, %xmm0
	movups	%xmm0, (%rcx,%rax)
	addq	$16, %rax
	cmpq	$6400, %rax
	jne	.L13
.L14:
	addq	$25600, %r8
	addq	$32, %rsi
	addq	$25600, %r9
	cmpq	%r8, %rdi
	jne	.L15
	addq	$1600, %r10
	movq	48(%rsp), %r12
	movq	56(%rsp), %r13
	addq	$12800, %rbp
	cmpq	$640000, %r10
	jne	.L8
	movq	88(%rsp), %rax
	pxor	%xmm1, %xmm1
	movq	48(%rax), %rax
	leaq	5126400(%rax), %rdx
.L17:
	addsd	(%rax), %xmm1
	addq	$12816, %rax
	addsd	-6408(%rax), %xmm1
	cmpq	%rax, %rdx
	jne	.L17
	leaq	96(%rsp), %rcx
	movsd	%xmm1, 48(%rsp)
	call	brine_sb_init
	movsd	48(%rsp), %xmm1
	movl	$102, %r9d
	movl	$6, %r8d
	leaq	96(%rsp), %rcx
	call	brine_sb_fmt_f64
	leaq	96(%rsp), %rcx
	call	brine_sb_finish
	leaq	128(%rsp), %rcx
	movq	%rax, %rbx
	call	brine_sb_init
	movq	%rbx, %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_str
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_cat
	leaq	128(%rsp), %rcx
	call	brine_out_sb
	movq	(%rbx), %rax
	testq	%rax, %rax
	js	.L18
	cmpq	$1, %rax
	je	.L20
	lock subq	$1, (%rbx)
	jne	.L18
.L20:
	movq	%rbx, %rcx
	call	brine_str_free
.L18:
	movq	88(%rsp), %rcx
	call	brine_arr_release
	movq	80(%rsp), %rcx
	call	brine_arr_release
	movq	72(%rsp), %rcx
	call	brine_arr_release
	call	brine_rt_shutdown
	nop
	movaps	160(%rsp), %xmm6
	movaps	176(%rsp), %xmm7
	xorl	%eax, %eax
	movaps	192(%rsp), %xmm8
	movaps	208(%rsp), %xmm9
	movaps	224(%rsp), %xmm10
	movaps	240(%rsp), %xmm11
	movaps	256(%rsp), %xmm12
	movaps	272(%rsp), %xmm13
	addq	$296, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L22:
	movq	%rdx, %r12
	movq	%r9, %rax
	.p2align 4
	.p2align 3
.L12:
	movsd	(%rax), %xmm0
	movapd	%xmm2, %xmm1
	addq	$8, %rax
	addq	$8, %r12
	movsd	6392(%rax), %xmm12
	movapd	%xmm3, %xmm13
	movsd	12792(%rax), %xmm11
	movsd	19192(%rax), %xmm10
	mulsd	%xmm0, %xmm1
	mulsd	%xmm12, %xmm13
	addsd	-8(%r12), %xmm1
	mulsd	%xmm7, %xmm12
	mulsd	%xmm6, %xmm0
	addsd	6392(%r12), %xmm0
	addsd	%xmm13, %xmm1
	movapd	%xmm4, %xmm13
	mulsd	%xmm11, %xmm13
	addsd	%xmm12, %xmm0
	mulsd	%xmm8, %xmm11
	addsd	%xmm13, %xmm1
	movapd	%xmm5, %xmm13
	mulsd	%xmm10, %xmm13
	addsd	%xmm11, %xmm0
	mulsd	%xmm9, %xmm10
	addsd	%xmm13, %xmm1
	addsd	%xmm10, %xmm0
	movsd	%xmm1, -8(%r12)
	movsd	%xmm0, 6392(%r12)
	cmpq	%r8, %rax
	jne	.L12
	jmp	.L14
	.seh_endproc
	.data
br_caf63c74c8601c8dd:
	.ascii "\12\0"
br_c2fae8461d1ca2622:
	.ascii "bench/matmul.br:11:13\0"
br_c455e9703316385fe:
	.ascii "bench/matmul.br:6:13\0"
br_c84a7611b47c6a4d5:
	.ascii "bench/matmul.br:5:13\0"
	.section .rdata,"dr"
	.align 8
.LC1:
	.long	0
	.long	1076953088
	.align 8
.LC2:
	.long	0
	.long	1076494336
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_arr_new;	.scl	2;	.type	32;	.endef
	.def	brine_arr_unique;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_fmt_f64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_finish;	.scl	2;	.type	32;	.endef
	.def	brine_sb_str;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
