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
	.ascii "subtraction\0"
.LC3:
	.ascii "addition\0"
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
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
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
	movq	%rdx, 96(%rsp)
	leaq	br_c05950b3ce7ce2170(%rip), %rdx
	call	brine_bytes_new
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$8, %edx
	movq	%rax, 128(%rsp)
	leaq	br_cbac60245db09ae60(%rip), %rax
	movl	$11, %ecx
	movq	%rax, 32(%rsp)
	call	brine_arr_new
	leaq	160(%rsp), %rcx
	movq	%rax, 160(%rsp)
	call	brine_arr_unique
	movq	160(%rsp), %rax
	leaq	128(%rsp), %rcx
	movq	8(%rax), %rsi
	movq	48(%rax), %rdi
	call	brine_arr_unique
	movq	128(%rsp), %rax
	leaq	96(%rsp), %rcx
	movq	8(%rax), %r12
	movq	48(%rax), %rbx
	call	brine_arr_unique
	movq	96(%rsp), %rax
	movl	$11, %r9d
	movq	$0, 64(%rsp)
	movq	8(%rax), %r13
	movq	48(%rax), %r11
	movq	%r13, %r8
	movq	%r11, %rbp
.L108:
	cmpq	$1, %r9
	je	.L111
.L8:
	movq	%r9, %rcx
	subq	$1, %rcx
	jo	.L15
	cmpq	%rsi, %rcx
	jnb	.L112
	movq	%r9, (%rdi,%rcx,8)
	subq	$1, %r9
	cmpq	$1, %r9
	jne	.L8
.L111:
	cmpq	$10, %r8
	jle	.L74
	cmpq	$10, %r12
	jle	.L74
	cmpq	$11, %r12
	jne	.L12
	movq	0(%rbp), %rdx
	movq	8(%rbp), %rax
	movq	%rdx, (%rbx)
	movq	%rax, 8(%rbx)
	jmp	.L13
.L15:
	leaq	br_c25ca007ab7288ba3(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L112:
	leaq	br_c25ca0a7ab7289ca1(%rip), %r8
	movq	%rsi, %rdx
	call	brine_panic_idx
.L74:
	xorl	%eax, %eax
.L11:
	movzbl	0(%rbp,%rax), %edx
	movb	%dl, (%rbx,%rax)
	addq	$1, %rax
	cmpq	$11, %rax
	jne	.L11
.L18:
	testq	%r12, %r12
	je	.L113
.L13:
	movzbl	(%rbx), %r11d
	testq	%r11, %r11
	je	.L19
	movq	%rsi, 48(%rsp)
	xorl	%r13d, %r13d
	movq	%rdi, 72(%rsp)
	movq	%r8, 80(%rsp)
	jmp	.L24
.L115:
	cmpq	$15, %r11
	jg	.L76
	movq	8(%rbx), %r9
	movq	(%rbx), %rax
	movl	$15, %ecx
	leaq	1(%r11), %r10
	subq	%r11, %rcx
	xorl	%r11d, %r11d
	leaq	br_low_tab(%rip), %rdi
	movq	%r9, %rdx
	movq	%rax, %r8
	sall	$3, %ecx
	bswap	%rax
	bswap	%rdx
	xchgq	%rdx, %rax
	shrdq	%cl, %rdx, %rax
	shrq	%cl, %rdx
	testb	$64, %cl
	cmovne	%rdx, %rax
	cmovne	%r11, %rdx
	salq	$4, %r10
	addq	%rdi, %r10
	movq	(%r10), %rsi
	movq	8(%r10), %rdi
	xorq	%r8, %rax
	xorq	%r9, %rdx
	andq	%rsi, %rax
	andq	%rdi, %rdx
	xorq	%r8, %rax
	xorq	%r9, %rdx
	addq	$1, %r13
	movq	%rax, (%rbx)
	movq	%rax, %r11
	movq	%rdx, 8(%rbx)
	jo	.L28
	andl	$255, %r11d
	je	.L114
.L24:
	cmpq	%r11, %r12
	jg	.L115
.L76:
	movq	72(%rsp), %rdi
	movq	80(%rsp), %r8
	movq	%r11, %rax
	xorl	%r9d, %r9d
	movq	48(%rsp), %rsi
	movq	%r13, %r11
.L32:
	cmpq	%rax, %r9
	jl	.L25
	addq	$1, %r11
	jo	.L28
	movzbl	(%rbx), %eax
	testq	%rax, %rax
	je	.L19
	xorl	%edx, %edx
.L30:
	cmpq	%r12, %rax
	jnb	.L116
	movzbl	(%rbx,%rax), %r13d
	movzbl	(%rbx,%rdx), %r10d
	leaq	1(%rdx), %r9
	movb	%r13b, (%rbx,%rdx)
	movb	%r10b, (%rbx,%rax)
	subq	$1, %rax
	jmp	.L32
.L28:
	leaq	br_c6871a66c799af751(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L25:
	movq	%r9, %rdx
	cmpq	%r12, %r9
	jb	.L30
	leaq	br_c3ba44ac8b80b8c29(%rip), %r8
	movq	%r12, %rdx
	movq	%r9, %rcx
	call	brine_panic_idx
.L12:
	movq	0(%rbp), %rax
	movq	%rax, (%rbx)
	movl	7(%rbp), %eax
	movl	%eax, 7(%rbx)
	jmp	.L13
.L114:
	movq	72(%rsp), %rdi
	movq	80(%rsp), %r8
	movq	%r13, %r11
	movq	48(%rsp), %rsi
.L19:
	movq	%r15, %rax
	testb	$1, 64(%rsp)
	jne	.L117
	addq	%r11, %rax
	jo	.L40
.L109:
.L42:
	cmpq	%r11, %r14
	movq	%r8, %r10
	movq	%rax, %r15
	movl	$1, %r8d
	cmovl	%r11, %r14
	leaq	br_low_tab(%rip), %r13
	movq	%r12, %r9
.L51:
	movzbl	0(%rbp), %r11d
	cmpq	%r8, %r10
	jle	.L118
	cmpq	$15, %r8
	jg	.L45
	movq	0(%rbp), %rax
	movq	8(%rbp), %rdx
	leal	0(,%r8,8), %ecx
	movq	%rax, 48(%rsp)
	movq	16(%r13), %rax
	movq	%rdx, 56(%rsp)
	movq	24(%r13), %rdx
	movq	%rax, %r11
	movq	48(%rsp), %rax
	movq	%rdx, %r12
	movq	56(%rsp), %rdx
	shrdq	$8, %rdx, %rax
	shrq	$8, %rdx
	andq	%r11, %rax
	andq	%r12, %rdx
	movq	%rax, %r11
	movq	48(%rsp), %rax
	movq	%rdx, %r12
	xorl	%edx, %edx
	andl	$255, %eax
	shldq	%cl, %rax, %rdx
	salq	%cl, %rax
	testb	$64, %cl
	je	.L122
	movq	%rax, %rdx
	xorl	%eax, %eax
.L122:
	orq	%r11, %rax
	orq	%r12, %rdx
	movq	32(%r13), %r11
	movq	40(%r13), %r12
	xorq	48(%rsp), %rax
	xorq	56(%rsp), %rdx
	andq	%r11, %rax
	andq	%r12, %rdx
	xorq	48(%rsp), %rax
	xorq	56(%rsp), %rdx
	movq	%rax, 0(%rbp)
	movq	%rdx, 8(%rbp)
.L46:
	movq	(%rdi,%r8,8), %rax
	subq	$1, %rax
	jo	.L60
	movq	%rax, (%rdi,%r8,8)
	testq	%rax, %rax
	jle	.L119
	movq	%r9, %r12
	movq	%r8, %r9
	movq	%r10, %r8
.L50:
	movq	64(%rsp), %rax
	addq	$1, %rax
	jo	.L66
	movq	%rax, 64(%rsp)
	jmp	.L108
.L119:
	addq	$1, %r8
	addq	$16, %r13
	cmpq	$11, %r8
	jne	.L51
.L100:
	movq	64(%rsp), %rax
	addq	$1, %rax
	jo	.L66
	movq	160(%rsp), %rcx
	call	brine_arr_release
	movq	128(%rsp), %rcx
	call	brine_arr_release
	movq	96(%rsp), %rcx
	call	brine_arr_release
	leaq	96(%rsp), %rcx
	call	brine_sb_init
	movq	%r15, %rdx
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
	movq	%r14, %rdx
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
	js	.L9
	subq	$1, %rax
	je	.L63
	lock subq	$1, (%rbx)
	jne	.L9
.L63:
	movq	%rbx, %rcx
	call	brine_str_free
.L9:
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
.L118:
	movq	%r9, %r12
	movzbl	%r11b, %r13d
	movq	%r8, %r9
	movq	%r10, %r8
.L44:
	xorl	%ecx, %ecx
	jmp	.L53
.L57:
	movzbl	0(%rbp,%rax), %edx
	movb	%dl, -1(%rbp,%rax)
.L53:
	cmpq	%r9, %rcx
	jge	.L120
	leaq	1(%rcx), %rax
	movq	%rax, %rcx
	cmpq	%r8, %rax
	jb	.L57
	movq	%r8, %rdx
	leaq	br_cee1abdf18759882a(%rip), %r8
	call	brine_panic_idx
.L45:
	leaq	1(%rbp), %rdx
	movq	%rbp, %rcx
	movb	%r11b, 95(%rsp)
	movq	%r10, 80(%rsp)
	movq	%r9, 72(%rsp)
	movq	%r8, 48(%rsp)
	call	memmove
	movq	48(%rsp), %r8
	movzbl	95(%rsp), %r11d
	movq	80(%rsp), %r10
	movq	72(%rsp), %r9
	movb	%r11b, 0(%rbp,%r8)
	jmp	.L46
.L113:
	leaq	br_cf7462cd6f4248a3c(%rip), %r8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	call	brine_panic_idx
.L60:
	leaq	br_cef3dbb0331d58441(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L117:
	subq	%r11, %rax
	jno	.L109
	leaq	br_cc9a16cb30712cee2(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L116:
	leaq	br_cbe49e2cf4a8527c6(%rip), %r8
	movq	%r12, %rdx
	movq	%rax, %rcx
	call	brine_panic_idx
.L120:
	cmpq	%r8, %r9
	jnb	.L121
	movb	%r13b, 0(%rbp,%r9)
	movq	(%rdi,%r9,8), %rax
	subq	$1, %rax
	jo	.L60
	movq	%rax, (%rdi,%r9,8)
	testq	%rax, %rax
	jg	.L50
	addq	$1, %r9
	cmpq	$11, %r9
	je	.L100
	movzbl	0(%rbp), %r13d
	jmp	.L44
.L40:
	leaq	br_c2893e4e322cb54d0(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L66:
	leaq	br_c4c08da3d1009cc8e(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L121:
	movq	%r8, %rdx
	movq	%r9, %rcx
	leaq	br_c17e110fa2b61b9bc(%rip), %r8
	call	brine_panic_idx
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
br_c17e110fa2b61b9bc:
	.ascii "bench/fannkuch.br:46:17\0"
br_cee1abdf18759882a:
	.ascii "bench/fannkuch.br:45:32\0"
br_cef3dbb0331d58441:
	.ascii "bench/fannkuch.br:47:17\0"
br_cc9a16cb30712cee2:
	.ascii "bench/fannkuch.br:35:13\0"
br_c2893e4e322cb54d0:
	.ascii "bench/fannkuch.br:33:13\0"
br_cbe49e2cf4a8527c6:
	.ascii "bench/fannkuch.br:25:27\0"
br_c3ba44ac8b80b8c29:
	.ascii "bench/fannkuch.br:24:25\0"
br_c6871a66c799af751:
	.ascii "bench/fannkuch.br:29:13\0"
br_cf7462cd6f4248a3c:
	.ascii "bench/fannkuch.br:19:17\0"
br_c25ca0a7ab7289ca1:
	.ascii "bench/fannkuch.br:14:13\0"
br_c25ca007ab7288ba3:
	.ascii "bench/fannkuch.br:14:19\0"
br_cbac60245db09ae60:
	.ascii "bench/fannkuch.br:6:17\0"
br_c05950b3ce7ce2170:
	.ascii "bench/fannkuch.br:5:16\0"
br_cc7d53a367c3dab16:
	.ascii "bench/fannkuch.br:4:17\0"
	.section .rdata,"dr"
	.align 32
br_low_tab:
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
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_bytes_new;	.scl	2;	.type	32;	.endef
	.def	brine_arr_new;	.scl	2;	.type	32;	.endef
	.def	brine_arr_unique;	.scl	2;	.type	32;	.endef
	.def	brine_panic_ovf;	.scl	2;	.type	32;	.endef
	.def	brine_panic_idx;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_i64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_sb_finish;	.scl	2;	.type	32;	.endef
	.def	brine_sb_str;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
	.def	memmove;	.scl	2;	.type	32;	.endef
