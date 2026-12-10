	.file	"v5h_heap.c"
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
	.section .rdata,"dr"
.LC0:
	.ascii "x\0"
.LC3:
	.ascii "addition\0"
.LC4:
	.ascii "subtraction\0"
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
	subq	$200, %rsp
	.seh_stackalloc	200
	.seh_endprologue
	xorl	%r15d, %r15d
	movl	$15, %ebp
	movq	%rdx, %rsi
	movl	%ecx, %ebx
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	leaq	.LC0(%rip), %rsi
	call	brine_rt_init
	movq	%rsi, 32(%rsp)
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$1, %edx
	movl	$16, %ecx
	call	brine_arr_new
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$1, %edx
	movq	$11, 8(%rax)
	movl	$16, %ecx
	movq	%rax, %r12
	movq	%rsi, 32(%rsp)
	call	brine_arr_new
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$8, %edx
	movq	$11, 8(%rax)
	movl	$16, %ecx
	movq	%rax, %rdi
	movq	%rsi, 32(%rsp)
	call	brine_arr_new
	movl	$2312, %r11d
	movq	%r12, 80(%rsp)
	movabsq	$506097522914230528, %rcx
	movq	%rax, %rsi
	movq	%rdi, 88(%rsp)
	movl	$80, %r8d
	movl	$10, %r9d
	movq	$11, 8(%rax)
	movq	48(%rax), %rax
	movq	48(%r12), %rdx
	movq	48(%rdi), %r14
	movq	$0, 64(%rsp)
	movq	$0, 56(%rsp)
	movq	%rcx, (%rdx)
	movq	%rdx, %rdi
	movl	$11, %ecx
	movw	%r11w, 8(%rdx)
	movb	$10, 10(%rdx)
	movq	$11, 80(%rax)
.L7:
	movq	%r9, -8(%rax,%r8)
	leaq	-2(%rcx), %rdx
	cmpq	$3, %rcx
	je	.L121
	movq	%rdx, -16(%rax,%r8)
	leaq	-3(%rcx), %rdx
	cmpq	$4, %rcx
	je	.L121
	movq	%rdx, -24(%rax,%r8)
	leaq	-4(%rcx), %rdx
	cmpq	$5, %rcx
	je	.L121
	movq	%rdx, -32(%rax,%r8)
	leaq	-5(%rcx), %rdx
	cmpq	$6, %rcx
	je	.L121
	movq	%rdx, -40(%rax,%r8)
	leaq	-6(%rcx), %rdx
	cmpq	$7, %rcx
	je	.L121
	movq	%rdx, -48(%rax,%r8)
	leaq	-7(%rcx), %rdx
	cmpq	$8, %rcx
	je	.L121
	movq	%rdx, -56(%rax,%r8)
	leaq	-8(%rcx), %rdx
	cmpq	$9, %rcx
	je	.L121
	movq	%rdx, -64(%rax,%r8)
	cmpq	$10, %rcx
	je	.L121
	movq	$2, -72(%rax,%r8)
	movq	%rax, %r11
	movq	%rsi, %r13
	jmp	.L30
.L121:
	movq	%rax, %r11
	movq	%rsi, %r13
.L30:
	movq	(%rdi), %rcx
	movq	8(%rdi), %r8
	movl	$1, %ebx
	xorl	%esi, %esi
	movq	%rcx, %r12
	movq	%rcx, %rax
	movq	%r8, %rdx
	andl	$255, %r12d
	je	.L124
	movq	%rdi, 72(%rsp)
	movq	%r11, %rdi
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%r8, %r12
	andl	$255, %r12d
	je	.L15
	addq	$1, %rbx
	jo	.L125
.L16:
	movq	%r8, %rax
	movq	%r9, %rdx
.L11:
	movq	$-1, %r8
	leaq	1(%r12), %rcx
	movq	%r8, %r9
	cmpq	$15, %rcx
	jg	.L13
	sall	$3, %ecx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	testb	$64, %cl
	sete	%r8b
	setne	%r9b
	salq	%cl, %r8
	salq	%cl, %r9
	addq	$-1, %r8
	adcq	$-1, %r9
.L13:
	movq	%rax, %r10
	movq	%rdx, %rcx
	bswap	%r10
	bswap	%rcx
	movq	%r10, %r11
	movq	%rcx, %r10
	movq	%rbp, %rcx
	subq	%r12, %rcx
	xorl	%r12d, %r12d
	sall	$3, %ecx
	shrdq	%cl, %r11, %r10
	shrq	%cl, %r11
	testb	$64, %cl
	cmovne	%r11, %r10
	cmovne	%r12, %r11
	xorq	%rax, %r10
	xorq	%rdx, %r11
	andq	%r10, %r8
	andq	%r11, %r9
	xorq	%rax, %r8
	xorq	%rdx, %r9
	testq	%rsi, %rsi
	je	.L14
	movq	%r8, (%r14)
	leaq	br_c6871a66c799af751(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	movq	%r9, 8(%r14)
	call	brine_panic_ovf
.L15:
	movq	%r8, (%r14)
	movq	%rdi, %r11
	movq	72(%rsp), %rdi
	movq	%rbx, %r12
	movq	%r9, 8(%r14)
.L12:
	movq	56(%rsp), %rax
	testb	$1, 64(%rsp)
	jne	.L18
	addq	%r12, %rax
	jo	.L20
.L123:
	movdqu	(%rdi), %xmm1
	movdqa	.LC5(%rip), %xmm2
	movq	%rax, 56(%rsp)
	cmpq	%r12, %r15
	movdqa	.LC6(%rip), %xmm3
	cmovl	%r12, %r15
	movdqa	%xmm1, %xmm0
	psrldq	$1, %xmm0
	pand	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pslldq	$1, %xmm2
	pand	%xmm3, %xmm2
	por	%xmm2, %xmm0
	movdqa	.LC7(%rip), %xmm2
	pxor	%xmm1, %xmm0
	pand	%xmm2, %xmm0
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movq	8(%r11), %rax
	subq	$1, %rax
	movq	%rax, 8(%r11)
	testq	%rax, %rax
	jg	.L126
	movdqu	(%rdi), %xmm1
	movdqa	.LC8(%rip), %xmm3
	movdqa	%xmm1, %xmm0
	psrldq	$1, %xmm0
	pand	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pslldq	$2, %xmm2
	pand	%xmm3, %xmm2
	por	%xmm2, %xmm0
	movdqa	.LC9(%rip), %xmm2
	pxor	%xmm1, %xmm0
	pand	%xmm2, %xmm0
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movq	16(%r11), %rax
	subq	$1, %rax
	movq	%rax, 16(%r11)
	testq	%rax, %rax
	jg	.L127
	movq	(%rdi), %r12
	movq	%r13, %rsi
	movq	8(%rdi), %r13
	movq	%r11, %rax
	movl	$4278190080, %r10d
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	movq	%r12, %rcx
	movq	%r12, %r8
	movq	%r13, %r9
	shrdq	$8, %r13, %rcx
	shldq	$24, %r12, %r9
	salq	$24, %r8
	andq	%r11, %r9
	andl	$16777215, %ecx
	xorl	%r11d, %r11d
	andq	%r10, %r8
	orq	%r9, %rbx
	movl	$4294967295, %r10d
	orq	%r8, %rcx
	xorq	%r13, %rbx
	xorq	%r12, %rcx
	andq	%r11, %rbx
	andq	%r10, %rcx
	xorq	%r13, %rbx
	xorq	%r12, %rcx
	movq	%rbx, 8(%rdi)
	movq	%rcx, (%rdi)
	movq	24(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 24(%rax)
	testq	%rdx, %rdx
	jg	.L128
	movq	(%rdi), %r12
	movq	8(%rdi), %r13
	movq	%r12, %rcx
	movq	%r13, %rbx
	movq	%r12, %r8
	movq	%r13, %r9
	shrdq	$8, %r13, %rcx
	shrq	$8, %rbx
	shldq	$32, %r12, %r9
	andq	%r10, %rcx
	andq	%r11, %rbx
	salq	$32, %r8
	movabsq	$1095216660480, %r10
	xorl	%r11d, %r11d
	andq	%r10, %r8
	andq	%r11, %r9
	xorl	%r11d, %r11d
	movabsq	$1099511627775, %r10
	orq	%r8, %rcx
	orq	%r9, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	andq	%r10, %rcx
	andq	%r11, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	movq	%rcx, (%rdi)
	movq	%rbx, 8(%rdi)
	movq	32(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 32(%rax)
	testq	%rdx, %rdx
	jg	.L129
	movq	(%rdi), %r12
	movq	8(%rdi), %r13
	movq	%r12, %rcx
	movq	%r13, %rbx
	movq	%r12, %r8
	movq	%r13, %r9
	shrdq	$8, %r13, %rcx
	shrq	$8, %rbx
	shldq	$40, %r12, %r9
	andq	%r10, %rcx
	andq	%r11, %rbx
	salq	$40, %r8
	movabsq	$280375465082880, %r10
	xorl	%r11d, %r11d
	andq	%r10, %r8
	andq	%r11, %r9
	xorl	%r11d, %r11d
	movabsq	$281474976710655, %r10
	orq	%r8, %rcx
	orq	%r9, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	andq	%r10, %rcx
	andq	%r11, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	movq	%rcx, (%rdi)
	movq	%rbx, 8(%rdi)
	movq	40(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 40(%rax)
	testq	%rdx, %rdx
	jg	.L130
	movq	(%rdi), %r12
	movq	8(%rdi), %r13
	movq	%r12, %rcx
	movq	%r13, %rbx
	movq	%r12, %r8
	movq	%r13, %r9
	shrdq	$8, %r13, %rcx
	shrq	$8, %rbx
	shldq	$48, %r12, %r9
	andq	%r10, %rcx
	andq	%r11, %rbx
	salq	$48, %r8
	movabsq	$71776119061217280, %r10
	xorl	%r11d, %r11d
	andq	%r10, %r8
	andq	%r11, %r9
	xorl	%r11d, %r11d
	movabsq	$72057594037927935, %r10
	orq	%r8, %rcx
	orq	%r9, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	andq	%r10, %rcx
	andq	%r11, %rbx
	xorq	%r12, %rcx
	xorq	%r13, %rbx
	movq	%rcx, (%rdi)
	movq	%rbx, 8(%rdi)
	movq	48(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 48(%rax)
	testq	%rdx, %rdx
	jg	.L131
	movq	(%rdi), %rcx
	movq	8(%rdi), %rbx
	xorl	%r13d, %r13d
	movq	%rcx, %r12
	movq	%rcx, %r8
	xorq	%rbx, %r13
	shrdq	$8, %rbx, %r12
	salq	$56, %r8
	movq	%r13, 8(%rdi)
	andq	%r10, %r12
	movabsq	$-72057594037927936, %r10
	andq	%r10, %r8
	orq	%r8, %r12
	xorq	%rcx, %r12
	xorq	%rcx, %r12
	movq	%r12, (%rdi)
	movq	56(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 56(%rax)
	testq	%rdx, %rdx
	jg	.L132
	movdqu	(%rdi), %xmm1
	movdqa	.LC10(%rip), %xmm2
	movdqa	.LC11(%rip), %xmm3
	movdqa	%xmm1, %xmm0
	psrldq	$1, %xmm0
	pand	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pslldq	$8, %xmm2
	pand	%xmm3, %xmm2
	por	%xmm2, %xmm0
	movdqa	.LC12(%rip), %xmm2
	pxor	%xmm1, %xmm0
	pand	%xmm2, %xmm0
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movq	64(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 64(%rax)
	testq	%rdx, %rdx
	jg	.L55
	movdqu	(%rdi), %xmm1
	movdqa	.LC13(%rip), %xmm3
	movdqa	%xmm1, %xmm0
	psrldq	$1, %xmm0
	pand	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pslldq	$9, %xmm2
	pand	%xmm3, %xmm2
	por	%xmm2, %xmm0
	movdqa	.LC14(%rip), %xmm2
	pxor	%xmm1, %xmm0
	pand	%xmm2, %xmm0
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movq	72(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 72(%rax)
	testq	%rdx, %rdx
	jg	.L133
	movdqu	(%rdi), %xmm1
	movdqa	.LC15(%rip), %xmm3
	movdqa	%xmm1, %xmm0
	psrldq	$1, %xmm0
	pand	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	pslldq	$10, %xmm2
	pand	%xmm3, %xmm2
	por	%xmm2, %xmm0
	movdqa	.LC16(%rip), %xmm2
	pxor	%xmm1, %xmm0
	pand	%xmm2, %xmm0
	pxor	%xmm1, %xmm0
	movups	%xmm0, (%rdi)
	movq	80(%rax), %rdx
	subq	$1, %rdx
	movq	%rdx, 80(%rax)
	testq	%rdx, %rdx
	jg	.L134
	movq	64(%rsp), %rax
	movq	80(%rsp), %r12
	movq	88(%rsp), %rdi
	addq	$1, %rax
	jo	.L29
	movq	%rsi, %rcx
	call	brine_arr_release
	movq	%rdi, %rcx
	call	brine_arr_release
	movq	%r12, %rcx
	call	brine_arr_release
	leaq	96(%rsp), %rcx
	call	brine_sb_init
	movq	56(%rsp), %rdx
	leaq	96(%rsp), %rcx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	96(%rsp), %rcx
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	call	brine_sb_cat
	leaq	96(%rsp), %rcx
	call	brine_out_sb
	leaq	128(%rsp), %rcx
	call	brine_sb_init
	movl	$12, %r8d
	leaq	br_c4447c364f294752a(%rip), %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_cat
	movl	$11, %edx
	leaq	128(%rsp), %rcx
	call	brine_sb_i64
	movl	$4, %r8d
	leaq	br_c98f927ae95f9dfb9(%rip), %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_cat
	movq	%r15, %rdx
	leaq	128(%rsp), %rcx
	call	brine_sb_i64
	leaq	128(%rsp), %rcx
	call	brine_sb_finish
	leaq	160(%rsp), %rcx
	movq	%rax, %rbx
	call	brine_sb_init
	movq	%rbx, %rdx
	leaq	160(%rsp), %rcx
	call	brine_sb_str
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	160(%rsp), %rcx
	call	brine_sb_cat
	leaq	160(%rsp), %rcx
	call	brine_out_sb
	movq	(%rbx), %rax
	testq	%rax, %rax
	js	.L67
	subq	$1, %rax
	je	.L68
	lock subq	$1, (%rbx)
	jne	.L67
.L68:
	movq	%rbx, %rcx
	call	brine_str_free
.L67:
	call	brine_rt_shutdown
	xorl	%eax, %eax
	addq	$200, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L18:
	subq	%r12, %rax
	jno	.L123
	leaq	br_cc9a16cb30712cee2(%rip), %rdx
	leaq	.LC4(%rip), %rcx
	call	brine_panic_ovf
.L124:
	movq	%rcx, (%r14)
	movq	%r8, 8(%r14)
	jmp	.L12
.L126:
	movq	64(%rsp), %rax
	addq	$1, %rax
	movq	%rax, 64(%rsp)
	jno	.L30
.L29:
	leaq	br_c4c08da3d1009cc8e(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L20:
	leaq	br_c2893e4e322cb54d0(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L127:
	movq	64(%rsp), %rax
	addq	$1, %rax
	movq	%rax, 64(%rsp)
	jo	.L29
	movq	$2, 8(%r11)
	jmp	.L30
.L128:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$3, 16(%rax)
	movl	$16, %r8d
	movl	$2, %r9d
	movl	$3, %ecx
	jmp	.L7
.L129:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$4, 24(%rax)
	movl	$24, %r8d
	movl	$3, %r9d
	movl	$4, %ecx
	jmp	.L7
.L130:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$5, 32(%rax)
	movl	$32, %r8d
	movl	$4, %r9d
	movl	$5, %ecx
	jmp	.L7
.L131:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$6, 40(%rax)
	movl	$40, %r8d
	movl	$5, %r9d
	movl	$6, %ecx
	jmp	.L7
.L132:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$7, 48(%rax)
	movl	$48, %r8d
	movl	$6, %r9d
	movl	$7, %ecx
	jmp	.L7
.L55:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$8, 56(%rax)
	movl	$56, %r8d
	movl	$7, %r9d
	movl	$8, %ecx
	jmp	.L7
.L133:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$9, 64(%rax)
	movl	$64, %r8d
	movl	$8, %r9d
	movl	$9, %ecx
	jmp	.L7
.L134:
	movq	64(%rsp), %rdx
	addq	$1, %rdx
	movq	%rdx, 64(%rsp)
	jo	.L29
	movq	$10, 72(%rax)
	movl	$72, %r8d
	movl	$9, %r9d
	movl	$10, %ecx
	jmp	.L7
.L125:
	movl	$1, %esi
	jmp	.L16
	.seh_endproc
	.data
br_c98f927ae95f9dfb9:
	.ascii ") = \0"
br_c4447c364f294752a:
	.ascii "Pfannkuchen(\0"
br_caf63c74c8601c8dd:
	.ascii "\12\0"
br_c4c08da3d1009cc8e:
	.ascii "bench/fannkuch.br:52:9\0"
br_cc9a16cb30712cee2:
	.ascii "bench/fannkuch.br:35:13\0"
br_c2893e4e322cb54d0:
	.ascii "bench/fannkuch.br:33:13\0"
br_c6871a66c799af751:
	.ascii "bench/fannkuch.br:29:13\0"
	.section .rdata,"dr"
	.align 16
.LC5:
	.quad	255
	.quad	0
	.align 16
.LC6:
	.quad	65280
	.quad	0
	.align 16
.LC7:
	.quad	65535
	.quad	0
	.align 16
.LC8:
	.quad	16711680
	.quad	0
	.align 16
.LC9:
	.quad	16777215
	.quad	0
	.align 16
.LC10:
	.quad	-1
	.quad	0
	.align 16
.LC11:
	.quad	0
	.quad	255
	.align 16
.LC12:
	.quad	-1
	.quad	255
	.align 16
.LC13:
	.quad	0
	.quad	65280
	.align 16
.LC14:
	.quad	-1
	.quad	65535
	.align 16
.LC15:
	.quad	0
	.quad	16711680
	.align 16
.LC16:
	.quad	-1
	.quad	16777215
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_arr_new;	.scl	2;	.type	32;	.endef
	.def	brine_panic_ovf;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_i64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_sb_finish;	.scl	2;	.type	32;	.endef
	.def	brine_sb_str;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
