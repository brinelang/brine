	.file	"fk_rot.c"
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
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	movl	$2312, %ebx
	call	brine_rt_init
	leaq	br_cc7d53a367c3dab16(%rip), %rdx
	movl	$11, %ecx
	call	brine_bytes_new
	movabsq	$506097522914230528, %rcx
	movq	%rax, %rdx
	movq	48(%rax), %rax
	movq	%rcx, (%rax)
	movl	$11, %ecx
	movw	%bx, 8(%rax)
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
	xorl	%edx, %edx
	xorl	%r9d, %r9d
	movl	$11, %r10d
	xorl	%r8d, %r8d
	movq	8(%rax), %r14
	movq	48(%rax), %r13
.L7:
	cmpq	$1, %r10
	je	.L8
	leaq	-1(%r10), %rcx
	cmpq	%rsi, %rcx
	jnb	.L15
	movq	%r10, (%rdi,%rcx,8)
	movq	%rcx, %r11
	cmpq	$1, %rcx
	je	.L8
	leaq	-2(%r10), %rax
	movq	%rax, %rcx
	cmpq	%rsi, %rax
	jnb	.L15
	subq	$1, %rcx
	movq	%r11, (%rdi,%rax,8)
	je	.L8
	leaq	-3(%r10), %r11
	movq	%r11, %rcx
	cmpq	%rsi, %r11
	jnb	.L15
	subq	$1, %rcx
	movq	%rax, (%rdi,%r11,8)
	je	.L8
	leaq	-4(%r10), %rax
	movq	%rax, %rcx
	cmpq	%rsi, %rax
	jnb	.L15
	movq	%r11, (%rdi,%rax,8)
	cmpq	$1, %rax
	je	.L8
	leaq	-5(%r10), %r11
	movq	%r11, %rcx
	cmpq	%rsi, %r11
	jnb	.L15
	movq	%rax, (%rdi,%r11,8)
	cmpq	$1, %r11
	je	.L8
	leaq	-6(%r10), %rax
	movq	%rax, %rcx
	cmpq	%rsi, %rax
	jnb	.L15
	movq	%r11, (%rdi,%rax,8)
	cmpq	$1, %rax
	je	.L8
	leaq	-7(%r10), %r11
	movq	%r11, %rcx
	cmpq	%rsi, %r11
	jnb	.L15
	movq	%rax, (%rdi,%r11,8)
	cmpq	$1, %r11
	je	.L8
	leaq	-8(%r10), %rax
	movq	%rax, %rcx
	cmpq	%rsi, %rax
	jnb	.L15
	movq	%r11, (%rdi,%rax,8)
	cmpq	$1, %rax
	je	.L8
	leaq	-9(%r10), %r11
	movq	%r11, %rcx
	cmpq	%rsi, %r11
	jnb	.L15
	movq	%rax, (%rdi,%r11,8)
	cmpq	$10, %r10
	je	.L8
	cmpq	$1, %rsi
	je	.L119
	movq	$2, 8(%rdi)
.L8:
	cmpq	$10, %r14
	jle	.L59
	cmpq	$10, %rbp
	jle	.L59
	cmpq	$11, %rbp
	jne	.L13
	movq	0(%r13), %rcx
	movq	8(%r13), %rax
	movq	%rcx, (%rbx)
	movq	%rax, 8(%rbx)
	jmp	.L14
.L119:
	movl	$1, %ecx
.L15:
	leaq	br_c25ca0a7ab7289ca1(%rip), %r8
	movq	%rsi, %rdx
	call	brine_panic_idx
.L59:
	xorl	%eax, %eax
.L12:
	movzbl	0(%r13,%rax), %ecx
	movb	%cl, (%rbx,%rax)
	addq	$1, %rax
	cmpq	$11, %rax
	jne	.L12
.L17:
	testq	%rbp, %rbp
	je	.L120
.L14:
	movq	%r9, 48(%rsp)
	movzbl	(%rbx), %ecx
	movq	%rsi, %r15
	xorl	%r12d, %r12d
	movq	%r8, 64(%rsp)
	movq	%rdx, %rsi
.L18:
	testq	%rcx, %rcx
	je	.L121
	cmpq	%rcx, %rbp
	jle	.L22
	cmpq	$15, %rcx
	jg	.L60
	movq	8(%rbx), %r9
	movq	(%rbx), %rax
	movl	$15, %r11d
	leaq	1(%rcx), %r10
	subq	%rcx, %r11
	movq	%r9, %rdx
	leal	0(,%r11,8), %ecx
	movq	%rax, %r8
	bswap	%rax
	bswap	%rdx
	xchgq	%rdx, %rax
	xorl	%r11d, %r11d
	shrdq	%cl, %rdx, %rax
	shrq	%cl, %rdx
	testb	$64, %cl
	leaq	br_mask_tab(%rip), %rcx
	cmovne	%rdx, %rax
	cmovne	%r11, %rdx
	salq	$4, %r10
	addq	%r10, %rcx
	movq	(%rcx), %r10
	movq	8(%rcx), %r11
	xorq	%r8, %rax
	xorq	%r9, %rdx
	andq	%r10, %rax
	andq	%r11, %rdx
	xorq	%r8, %rax
	xorq	%r9, %rdx
	movq	%rax, (%rbx)
	movq	%rdx, 8(%rbx)
.L24:
	addq	$1, %r12
	jo	.L122
	movzbl	(%rbx), %ecx
	jmp	.L18
.L22:
	xorl	%eax, %eax
.L25:
	cmpq	%rbp, %rcx
	jnb	.L123
	movzbl	(%rbx,%rax), %edx
	movzbl	(%rbx,%rcx), %r8d
	movb	%r8b, (%rbx,%rax)
	addq	$1, %rax
	movb	%dl, (%rbx,%rcx)
	subq	$1, %rcx
	cmpq	%rcx, %rax
	jge	.L24
	cmpq	%rbp, %rax
	jb	.L25
	leaq	br_c3ba44ac8b80b8c29(%rip), %r8
	movq	%rbp, %rdx
	movq	%rax, %rcx
	call	brine_panic_idx
.L60:
	xorl	%eax, %eax
	.p2align 5
	.p2align 4
	.p2align 3
.L23:
	movzbl	(%rbx,%rax), %edx
	movzbl	(%rbx,%rcx), %r8d
	movb	%r8b, (%rbx,%rax)
	addq	$1, %rax
	movb	%dl, (%rbx,%rcx)
	subq	$1, %rcx
	cmpq	%rcx, %rax
	jl	.L23
	jmp	.L24
.L13:
	movq	0(%r13), %rax
	movq	%rax, (%rbx)
	movl	7(%r13), %eax
	movl	%eax, 7(%rbx)
	jmp	.L14
.L123:
	leaq	br_cbe49e2cf4a8527c6(%rip), %r8
	movq	%rbp, %rdx
	call	brine_panic_idx
.L122:
	leaq	br_c6871a66c799af751(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L120:
	leaq	br_cf7462cd6f4248a3c(%rip), %r8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	call	brine_panic_idx
.L121:
	movq	%rsi, %rdx
	movq	48(%rsp), %r9
	movq	64(%rsp), %r8
	movq	%r15, %rsi
	testb	$1, %dl
	jne	.L124
	movq	%r8, %rax
	addq	%r12, %rax
	jo	.L36
.L38:
	cmpq	%r12, %r9
	movq	%rsi, 64(%rsp)
	movq	%rdi, %r15
	movq	%rdx, %r8
	cmovl	%r12, %r9
	movq	%rbx, 72(%rsp)
	leaq	br_mask_tab2(%rip), %r12
	movl	$1, %r10d
	movq	%r9, %r11
	movq	%rax, %r9
.L39:
	cmpq	%r10, %r14
	jg	.L125
	movzbl	0(%r13), %edx
	xorl	%ecx, %ecx
	jmp	.L46
	.p2align 5
.L47:
	movzbl	0(%r13,%rax), %ebx
	movb	%bl, -1(%r13,%rax)
	cmpq	%r10, %rax
	je	.L126
.L46:
	leaq	1(%rcx), %rax
	movq	%rax, %rcx
	cmpq	%r14, %rax
	jb	.L47
	leaq	br_cee1abdf18759882a(%rip), %r8
	movq	%r14, %rdx
	call	brine_panic_idx
.L125:
	movq	0(%r13), %rsi
	movq	8(%r13), %rdi
	movq	16(%r12), %rcx
	movq	24(%r12), %rbx
	movq	%rdi, %rdx
	movq	%rsi, %rax
	shrdq	$8, %rdx, %rax
	shrq	$8, %rdx
	andq	%rax, %rcx
	movq	%rsi, %rax
	andq	%rdx, %rbx
	xorl	%edx, %edx
	andl	$255, %eax
	movq	%rcx, 48(%rsp)
	leal	0(,%r10,8), %ecx
	shldq	%cl, %rax, %rdx
	movq	%rbx, 56(%rsp)
	salq	%cl, %rax
	xorl	%ebx, %ebx
	testb	$64, %cl
	cmovne	%rax, %rdx
	cmovne	%rbx, %rax
	orq	56(%rsp), %rdx
	orq	48(%rsp), %rax
	xorq	%rsi, %rax
	xorq	%rdi, %rdx
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movq	32(%r12), %rax
	movq	40(%r12), %rdx
	andq	%rcx, %rax
	andq	%rbx, %rdx
	xorq	%rsi, %rax
	xorq	%rdi, %rdx
	movq	%rax, 0(%r13)
	movq	%rdx, 8(%r13)
	cmpq	%r14, %r10
	jnb	.L127
.L45:
	movq	(%r15,%r10,8), %rax
	movq	%rax, 48(%rsp)
	subq	$1, %rax
	jo	.L51
	movq	%rax, (%r15,%r10,8)
	testq	%rax, %rax
	jle	.L128
	movq	%r8, %rax
	movq	64(%rsp), %rsi
	movq	%r9, %r8
	movq	72(%rsp), %rbx
	addq	$1, %rax
	movq	%r15, %rdi
	movq	%r11, %r9
	movq	%rax, %rdx
	jno	.L7
.L42:
	leaq	br_c4c08da3d1009cc8e(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L128:
	addq	$1, %r10
	addq	$16, %r12
	cmpq	$11, %r10
	jne	.L39
	movq	%r8, %rdx
	addq	$1, %rdx
	jo	.L42
	movq	144(%rsp), %rcx
	movq	%r11, 48(%rsp)
	movq	%r9, 64(%rsp)
	call	brine_arr_release
	movq	112(%rsp), %rcx
	call	brine_arr_release
	movq	80(%rsp), %rcx
	call	brine_arr_release
	leaq	80(%rsp), %rcx
	call	brine_sb_init
	movq	64(%rsp), %rdx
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
	movq	48(%rsp), %rdx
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
	je	.L55
	lock subq	$1, (%rbx)
	jne	.L10
.L55:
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
.L126:
.L48:
	movb	%dl, 0(%r13,%r10)
	jmp	.L45
.L124:
	movq	%r8, %rax
	subq	%r12, %rax
	jno	.L38
	leaq	br_cc9a16cb30712cee2(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L127:
	leaq	br_c17e110fa2b61b9bc(%rip), %r8
	movq	%r14, %rdx
	movq	%r10, %rcx
	call	brine_panic_idx
.L51:
	leaq	br_cef3dbb0331d58441(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L36:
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
	.section .rdata,"dr"
	.align 32
br_mask_tab:
	.quad	0
	.quad	0
	.quad	255
	.quad	0
	.quad	65535
	.quad	0
	.quad	16777215
	.quad	0
	.quad	4294967295
	.quad	0
	.quad	1099511627775
	.quad	0
	.quad	281474976710655
	.quad	0
	.quad	72057594037927935
	.quad	0
	.quad	-1
	.quad	0
	.quad	-1
	.quad	255
	.quad	-1
	.quad	65535
	.quad	-1
	.quad	16777215
	.quad	-1
	.quad	4294967295
	.quad	-1
	.quad	1099511627775
	.quad	-1
	.quad	281474976710655
	.quad	-1
	.quad	72057594037927935
	.quad	-1
	.quad	-1
	.set	br_mask_tab2,br_mask_tab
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
