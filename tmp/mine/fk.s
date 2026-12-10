	.file	"fannkuch.c"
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
.LC2:
	.ascii "addition\0"
.LC3:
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
	subq	$184, %rsp
	.seh_stackalloc	184
	.seh_endprologue
	movl	$11, %r12d
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	leaq	br_cc7d53a367c3dab16(%rip), %rdx
	movl	$11, %ecx
	call	brine_bytes_new
	movabsq	$506097522914230528, %rcx
	movq	%rax, %rdx
	movq	48(%rax), %rax
	movq	%rcx, (%rax)
	movl	$2312, %ecx
	movw	%cx, 8(%rax)
	movl	$11, %ecx
	movb	$10, 10(%rax)
	movq	%rdx, 80(%rsp)
	leaq	br_c05950b3ce7ce2170(%rip), %rdx
	call	brine_bytes_new
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$8, %edx
	movq	%rax, 112(%rsp)
	leaq	br_cbac60245db09ae60(%rip), %rax
	movl	$11, %ecx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	leaq	144(%rsp), %rcx
	movq	%rax, 144(%rsp)
	call	brine_arr_unique
	movq	144(%rsp), %rax
	leaq	112(%rsp), %rcx
	movq	8(%rax), %rsi
	movq	48(%rax), %rdi
	call	brine_arr_unique
	movq	112(%rsp), %rax
	leaq	80(%rsp), %rcx
	movq	8(%rax), %rbp
	movq	48(%rax), %rbx
	call	brine_arr_unique
	movq	80(%rsp), %rax
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movq	8(%rax), %r11
	movq	48(%rax), %r10
.L7:
	cmpq	$1, %r12
	je	.L8
	leaq	-1(%r12), %rax
	cmpq	%rsi, %rax
	jnb	.L15
	movq	%r12, (%rdi,%rax,8)
	movq	%rax, %r13
	cmpq	$1, %rax
	je	.L8
	leaq	-2(%r12), %rdx
	movq	%rdx, %rax
	cmpq	%rsi, %rdx
	jnb	.L15
	subq	$1, %rax
	movq	%r13, (%rdi,%rdx,8)
	je	.L8
	leaq	-3(%r12), %r13
	movq	%r13, %rax
	cmpq	%rsi, %r13
	jnb	.L15
	subq	$1, %rax
	movq	%rdx, (%rdi,%r13,8)
	je	.L8
	leaq	-4(%r12), %rdx
	movq	%rdx, %rax
	cmpq	%rsi, %rdx
	jnb	.L15
	movq	%r13, (%rdi,%rdx,8)
	cmpq	$1, %rdx
	je	.L8
	leaq	-5(%r12), %r13
	movq	%r13, %rax
	cmpq	%rsi, %r13
	jnb	.L15
	movq	%rdx, (%rdi,%r13,8)
	cmpq	$1, %r13
	je	.L8
	leaq	-6(%r12), %rdx
	movq	%rdx, %rax
	cmpq	%rsi, %rdx
	jnb	.L15
	movq	%r13, (%rdi,%rdx,8)
	cmpq	$1, %rdx
	je	.L8
	leaq	-7(%r12), %r13
	movq	%r13, %rax
	cmpq	%rsi, %r13
	jnb	.L15
	movq	%rdx, (%rdi,%r13,8)
	cmpq	$1, %r13
	je	.L8
	leaq	-8(%r12), %rdx
	movq	%rdx, %rax
	cmpq	%rsi, %rdx
	jnb	.L15
	movq	%r13, (%rdi,%rdx,8)
	cmpq	$1, %rdx
	je	.L8
	leaq	-9(%r12), %r13
	movq	%r13, %rax
	cmpq	%rsi, %r13
	jnb	.L15
	movq	%rdx, (%rdi,%r13,8)
	cmpq	$10, %r12
	je	.L8
	cmpq	$1, %rsi
	je	.L119
	movq	$2, 8(%rdi)
.L8:
	cmpq	$10, %r11
	jle	.L57
	cmpq	$10, %rbp
	jle	.L57
	cmpq	$11, %rbp
	jne	.L13
	movq	(%r10), %rdx
	movq	8(%r10), %rax
	movq	%rdx, (%rbx)
	movq	%rax, 8(%rbx)
	jmp	.L14
.L119:
	movl	$1, %eax
.L15:
	leaq	br_c25ca0a7ab7289ca1(%rip), %r8
	movq	%rsi, %rdx
	movq	%rax, %rcx
	call	brine_panic_idx
.L57:
	xorl	%eax, %eax
.L12:
	movzbl	(%r10,%rax), %edx
	movb	%dl, (%rbx,%rax)
	addq	$1, %rax
	cmpq	$11, %rax
	jne	.L12
.L17:
	testq	%rbp, %rbp
	je	.L120
.L14:
	movq	%r9, 64(%rsp)
	movzbl	(%rbx), %r14d
	movq	%rsi, %r13
	xorl	%r15d, %r15d
	movq	%r8, 72(%rsp)
	movq	%r11, %rsi
	movq	%r10, %r11
	movq	%rcx, %r10
.L18:
	testq	%r14, %r14
	je	.L121
	cmpq	%r14, %rbp
	jle	.L22
	cmpq	$15, %r14
	jg	.L58
	movq	(%rbx), %r12
	movq	8(%rbx), %r9
	leaq	1(%r14), %rcx
	movq	%r12, %r8
	je	.L59
	sall	$3, %ecx
	xorl	%eax, %eax
	xorl	%edx, %edx
	testb	$64, %cl
	sete	%al
	setne	%dl
	salq	%cl, %rax
	salq	%cl, %rdx
	addq	$-1, %rax
	adcq	$-1, %rdx
	movq	%rax, 48(%rsp)
	movq	%rdx, 56(%rsp)
.L24:
	movl	$15, %ecx
	bswap	%r12
	movq	%r9, %rax
	movq	%r12, %rdx
	subq	%r14, %rcx
	bswap	%rax
	sall	$3, %ecx
	shrdq	%cl, %r12, %rax
	shrq	%cl, %rdx
	xorl	%r12d, %r12d
	testb	$64, %cl
	cmovne	%rdx, %rax
	cmovne	%r12, %rdx
	xorq	%r8, %rax
	xorq	%r9, %rdx
	andq	48(%rsp), %rax
	andq	56(%rsp), %rdx
	xorq	%r8, %rax
	xorq	%r9, %rdx
	movq	%rax, (%rbx)
	movq	%rdx, 8(%rbx)
.L25:
	addq	$1, %r15
	jo	.L122
	movzbl	(%rbx), %r14d
	jmp	.L18
.L22:
	xorl	%r12d, %r12d
.L26:
	cmpq	%rbp, %r14
	jnb	.L123
	movzbl	(%rbx,%r12), %eax
	movzbl	(%rbx,%r14), %edx
	movb	%dl, (%rbx,%r12)
	addq	$1, %r12
	movb	%al, (%rbx,%r14)
	subq	$1, %r14
	cmpq	%r14, %r12
	jge	.L25
	cmpq	%rbp, %r12
	jb	.L26
	leaq	br_c3ba44ac8b80b8c29(%rip), %r8
	movq	%rbp, %rdx
	movq	%r12, %rcx
	call	brine_panic_idx
.L58:
	xorl	%eax, %eax
	.p2align 5
	.p2align 4
	.p2align 3
.L23:
	movzbl	(%rbx,%rax), %edx
	movzbl	(%rbx,%r14), %ecx
	movb	%cl, (%rbx,%rax)
	addq	$1, %rax
	movb	%dl, (%rbx,%r14)
	subq	$1, %r14
	cmpq	%r14, %rax
	jl	.L23
	jmp	.L25
.L13:
	movq	(%r10), %rax
	movq	%rax, (%rbx)
	movl	7(%r10), %eax
	movl	%eax, 7(%rbx)
	jmp	.L14
.L123:
	leaq	br_cbe49e2cf4a8527c6(%rip), %r8
	movq	%rbp, %rdx
	movq	%r14, %rcx
	call	brine_panic_idx
.L122:
	leaq	br_c6871a66c799af751(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L59:
	movq	$-1, 48(%rsp)
	movq	$-1, 56(%rsp)
	jmp	.L24
.L120:
	leaq	br_cf7462cd6f4248a3c(%rip), %r8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	call	brine_panic_idx
.L121:
	movq	%r10, %rcx
	movq	64(%rsp), %r9
	movq	%r11, %r10
	movq	72(%rsp), %r8
	movq	%rsi, %r11
	movq	%r13, %rsi
	testb	$1, %cl
	jne	.L124
	movq	%r8, %rax
	addq	%r15, %rax
	jo	.L37
.L118:
.L39:
	cmpq	%r15, %r9
	movq	%rsi, 64(%rsp)
	movq	%rax, %r8
	movq	%rcx, %r13
	movq	%rbx, 72(%rsp)
	cmovl	%r15, %r9
	movl	$1, %r12d
.L40:
	movzbl	(%r10), %edx
	cmpq	%r12, %r11
	jle	.L60
	movq	(%r10), %rbx
	movq	8(%r10), %rsi
	leal	0(,%r12,8), %ecx
	xorl	%eax, %eax
	movq	%rbx, %r14
	movq	%rsi, %r15
	shrdq	$8, %rsi, %r14
	shrq	$8, %r15
	movq	%r14, 48(%rsp)
	movq	$-1, %r14
	movq	%r15, 56(%rsp)
	movq	%r14, %r15
	shldq	%cl, %r14, %r15
	salq	%cl, %r14
	testb	$64, %cl
	cmovne	%r14, %r15
	cmovne	%rax, %r14
	xorq	48(%rsp), %rbx
	xorq	56(%rsp), %rsi
	movq	%rbx, %rcx
	movq	%rsi, %rbx
	andq	%r14, %rcx
	andq	%r15, %rbx
	xorq	48(%rsp), %rcx
	xorq	56(%rsp), %rbx
	movq	%rcx, (%r10)
	movq	%rbx, 8(%r10)
.L45:
	cmpq	%r11, %r12
	jnb	.L125
	movb	%dl, (%r10,%r12)
	movq	(%rdi,%r12,8), %rax
	subq	$1, %rax
	jo	.L49
	movq	%rax, (%rdi,%r12,8)
	testq	%rax, %rax
	jle	.L126
	movq	%r13, %rax
	movq	64(%rsp), %rsi
	movq	72(%rsp), %rbx
	addq	$1, %rax
	movq	%rax, %rcx
	jno	.L7
.L43:
	leaq	br_c4c08da3d1009cc8e(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L126:
	addq	$1, %r12
	cmpq	$11, %r12
	jne	.L40
	movq	%r13, %rcx
	addq	$1, %rcx
	jo	.L43
	movq	144(%rsp), %rcx
	movq	%r9, 64(%rsp)
	movq	%r8, 48(%rsp)
	call	brine_arr_release
	movq	112(%rsp), %rcx
	call	brine_arr_release
	movq	80(%rsp), %rcx
	call	brine_arr_release
	leaq	80(%rsp), %rcx
	call	brine_sb_init
	movq	48(%rsp), %rdx
	leaq	80(%rsp), %rcx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	80(%rsp), %rcx
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	call	brine_sb_cat
	leaq	80(%rsp), %rcx
	call	brine_out_sb
	leaq	112(%rsp), %rcx
	call	brine_sb_init
	movl	$12, %r8d
	leaq	112(%rsp), %rcx
	leaq	br_c4447c364f294752a(%rip), %rdx
	call	brine_sb_cat
	movl	$11, %edx
	leaq	112(%rsp), %rcx
	call	brine_sb_i64
	movl	$4, %r8d
	leaq	112(%rsp), %rcx
	leaq	br_c98f927ae95f9dfb9(%rip), %rdx
	call	brine_sb_cat
	movq	64(%rsp), %rdx
	leaq	112(%rsp), %rcx
	call	brine_sb_i64
	leaq	112(%rsp), %rcx
	call	brine_sb_finish
	leaq	144(%rsp), %rcx
	movq	%rax, %rbx
	call	brine_sb_init
	movq	%rbx, %rdx
	leaq	144(%rsp), %rcx
	call	brine_sb_str
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	144(%rsp), %rcx
	call	brine_sb_cat
	leaq	144(%rsp), %rcx
	call	brine_out_sb
	movq	(%rbx), %rax
	testq	%rax, %rax
	js	.L10
	subq	$1, %rax
	je	.L53
	lock subq	$1, (%rbx)
	jne	.L10
.L53:
	movq	%rbx, %rcx
	call	brine_str_free
.L10:
	call	brine_rt_shutdown
	xorl	%eax, %eax
	addq	$184, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L60:
	xorl	%eax, %eax
	jmp	.L44
	.p2align 5
.L46:
	movzbl	(%r10,%rcx), %ebx
	movb	%bl, -1(%r10,%rcx)
	cmpq	%r12, %rcx
	je	.L45
.L44:
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	cmpq	%r11, %rcx
	jb	.L46
	leaq	br_cee1abdf18759882a(%rip), %r8
	movq	%r11, %rdx
	call	brine_panic_idx
.L124:
	movq	%r8, %rax
	subq	%r15, %rax
	jno	.L118
	leaq	br_cc9a16cb30712cee2(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L125:
	leaq	br_c17e110fa2b61b9bc(%rip), %r8
	movq	%r11, %rdx
	movq	%r12, %rcx
	call	brine_panic_idx
.L49:
	leaq	br_cef3dbb0331d58441(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L37:
	leaq	br_c2893e4e322cb54d0(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
	nop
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
br_cef3dbb0331d58441:
	.ascii "bench/fannkuch.br:47:17\0"
br_c17e110fa2b61b9bc:
	.ascii "bench/fannkuch.br:46:17\0"
br_cee1abdf18759882a:
	.ascii "bench/fannkuch.br:45:32\0"
br_cc9a16cb30712cee2:
	.ascii "bench/fannkuch.br:35:13\0"
br_c2893e4e322cb54d0:
	.ascii "bench/fannkuch.br:33:13\0"
br_c6871a66c799af751:
	.ascii "bench/fannkuch.br:29:13\0"
br_cbe49e2cf4a8527c6:
	.ascii "bench/fannkuch.br:25:27\0"
br_c3ba44ac8b80b8c29:
	.ascii "bench/fannkuch.br:24:25\0"
br_cf7462cd6f4248a3c:
	.ascii "bench/fannkuch.br:19:17\0"
br_c25ca0a7ab7289ca1:
	.ascii "bench/fannkuch.br:14:13\0"
br_cbac60245db09ae60:
	.ascii "bench/fannkuch.br:6:17\0"
br_c05950b3ce7ce2170:
	.ascii "bench/fannkuch.br:5:16\0"
br_cc7d53a367c3dab16:
	.ascii "bench/fannkuch.br:4:17\0"
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_bytes_new;	.scl	2;	.type	32;	.endef
	.def	brine_arr_new;	.scl	2;	.type	32;	.endef
	.def	brine_arr_unique;	.scl	2;	.type	32;	.endef
	.def	brine_panic_idx;	.scl	2;	.type	32;	.endef
	.def	brine_panic_ovf;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_i64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_sb_finish;	.scl	2;	.type	32;	.endef
	.def	brine_sb_str;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
