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
	movl	$2312, %r15d
	xorl	%edi, %edi
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	xorl	%esi, %esi
	call	brine_rt_init
	leaq	br_cc7d53a367c3dab16(%rip), %rdx
	movl	$11, %ecx
	call	brine_bytes_new
	movabsq	$506097522914230528, %rcx
	movq	%rax, %rdx
	movq	48(%rax), %rax
	movq	%rcx, (%rax)
	movl	$11, %ecx
	movw	%r15w, 8(%rax)
	movb	$10, 10(%rax)
	movq	%rdx, 96(%rsp)
	leaq	br_c05950b3ce7ce2170(%rip), %rdx
	call	brine_bytes_new
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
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
	movq	8(%rax), %rbp
	movq	48(%rax), %r14
	call	brine_arr_unique
	movq	128(%rsp), %rax
	leaq	96(%rsp), %rcx
	movq	8(%rax), %rbx
	movq	48(%rax), %r12
	call	brine_arr_unique
	movq	96(%rsp), %rax
	xorl	%r11d, %r11d
	movl	$11, %r8d
	movq	8(%rax), %r10
	movq	48(%rax), %r15
.L108:
	cmpq	$1, %r8
	je	.L110
.L8:
	movq	%r8, %rcx
	subq	$1, %rcx
	jo	.L15
	cmpq	%rbp, %rcx
	jnb	.L111
	movq	%r8, (%r14,%rcx,8)
	subq	$1, %r8
	cmpq	$1, %r8
	jne	.L8
.L110:
	cmpq	$10, %r10
	jle	.L74
	cmpq	$10, %rbx
	jle	.L74
	cmpq	$11, %rbx
	jne	.L12
	movq	(%r15), %rdx
	movq	8(%r15), %rax
	movq	%rdx, (%r12)
	movq	%rax, 8(%r12)
	jmp	.L13
.L15:
	leaq	br_c25ca007ab7288ba3(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L111:
	leaq	br_c25ca0a7ab7289ca1(%rip), %r8
	movq	%rbp, %rdx
	call	brine_panic_idx
.L74:
	xorl	%eax, %eax
.L11:
	movzbl	(%r15,%rax), %edx
	movb	%dl, (%r12,%rax)
	addq	$1, %rax
	cmpq	$11, %rax
	jne	.L11
.L18:
	testq	%rbx, %rbx
	je	.L112
.L13:
	movzbl	(%r12), %ecx
	testq	%rcx, %rcx
	je	.L19
	movq	%rdi, 56(%rsp)
	xorl	%r8d, %r8d
	movq	%rsi, %rdi
	movq	%r10, %r13
	leaq	br_low_tab(%rip), %r9
	vmovq	%rbp, %xmm1
	vmovq	%r14, %xmm3
	movq	%r11, %rsi
	vmovq	%r15, %xmm4
	jmp	.L24
.L114:
	cmpq	$15, %rcx
	jg	.L76
	movq	8(%r12), %r11
	movbeq	(%r12), %rax
	movl	$15, %r14d
	leaq	1(%rcx), %rbp
	subq	%rcx, %r14
	movq	(%r12), %r10
	movq	%r11, %rdx
	leal	0(,%r14,8), %ecx
	xorl	%r14d, %r14d
	bswap	%rdx
	xchgq	%rdx, %rax
	shrdq	%cl, %rdx, %rax
	testb	$64, %cl
	shrx	%rcx, %rdx, %rdx
	movq	%rbp, %rcx
	cmovne	%rdx, %rax
	cmovne	%r14, %rdx
	salq	$4, %rcx
	addq	%r9, %rcx
	movq	(%rcx), %r14
	movq	8(%rcx), %r15
	xorq	%r10, %rax
	xorq	%r11, %rdx
	andq	%r14, %rax
	andq	%r15, %rdx
	xorq	%r10, %rax
	xorq	%r11, %rdx
	addq	$1, %r8
	movq	%rax, (%r12)
	movq	%rax, %rcx
	movq	%rdx, 8(%r12)
	jo	.L28
	andl	$255, %ecx
	je	.L113
.L24:
	cmpq	%rcx, %rbx
	jg	.L114
.L76:
	movq	%rsi, %r11
	movq	%rdi, %rsi
	movq	56(%rsp), %rdi
	movq	%r13, %r10
	movq	%rcx, %rax
	vmovq	%xmm1, %rbp
	xorl	%r9d, %r9d
	movq	%r8, %rcx
	movq	%rdi, %r13
	vmovq	%xmm3, %r14
	vmovq	%xmm4, %r15
	movq	%rsi, %rdi
	movq	%r11, %rsi
	movq	%r10, %r11
.L32:
	cmpq	%rax, %r9
	jl	.L25
	addq	$1, %rcx
	jo	.L28
	movzbl	(%r12), %eax
	testq	%rax, %rax
	je	.L115
	xorl	%r10d, %r10d
.L30:
	cmpq	%rbx, %rax
	jnb	.L116
	movzbl	(%r12,%rax), %r9d
	kmovb	(%r12,%r10), %k0
	movb	%r9b, (%r12,%r10)
	kmovb	%k0, (%r12,%rax)
	leaq	1(%r10), %r9
	subq	$1, %rax
	jmp	.L32
.L28:
	leaq	br_c6871a66c799af751(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L25:
	movq	%r9, %r10
	cmpq	%rbx, %r9
	jb	.L30
	leaq	br_c3ba44ac8b80b8c29(%rip), %r8
	movq	%rbx, %rdx
	movq	%r9, %rcx
	call	brine_panic_idx
.L12:
	movq	(%r15), %rax
	movq	%rax, (%r12)
	movl	7(%r15), %eax
	movl	%eax, 7(%r12)
	jmp	.L13
.L113:
	movq	%rsi, %r11
	movq	%rdi, %rsi
	movq	56(%rsp), %rdi
	movq	%r13, %r10
	vmovq	%xmm1, %rbp
	vmovq	%xmm3, %r14
	vmovq	%xmm4, %r15
	movq	%r8, %rcx
.L19:
	testb	$1, %dil
	jne	.L117
	addq	%rcx, %rsi
	jo	.L118
.L42:
	cmpq	%rcx, %r11
	movq	%rbx, 56(%rsp)
	leaq	br_low_tab(%rip), %r13
	movl	$1, %r8d
	cmovl	%rcx, %r11
.L51:
	movzbl	(%r15), %r9d
	cmpq	%r8, %r10
	jle	.L119
	cmpq	$15, %r8
	jg	.L45
	movq	(%r15), %rax
	movq	8(%r15), %rdx
	vmovq	%rax, %xmm0
	movq	16(%r13), %rax
	vpinsrq	$1, %rdx, %xmm0, %xmm0
	movq	24(%r13), %rdx
	vpextrq	$1, %xmm0, %rbx
	vmovq	%xmm0, %rcx
	shrdq	$8, %rbx, %rcx
	shrq	$8, %rbx
	andq	%rcx, %rax
	vmovq	%xmm0, %rcx
	andq	%rbx, %rdx
	xorl	%ebx, %ebx
	andl	$255, %ecx
	vmovq	%rax, %xmm5
	vpinsrq	$1, %rdx, %xmm5, %xmm5
	movq	%rcx, %rax
	movq	%rbx, %rdx
	xorl	%ebx, %ebx
	leal	0(,%r8,8), %ecx
	shldq	%cl, %rax, %rdx
	testb	$64, %cl
	shlx	%rcx, %rax, %rax
	vmovq	%xmm5, %rcx
	cmovne	%rax, %rdx
	cmovne	%rbx, %rax
	vpextrq	$1, %xmm5, %rbx
	orq	%rax, %rcx
	orq	%rdx, %rbx
	movq	%rcx, %rax
	movq	%rbx, %rdx
	vmovq	%xmm0, %rcx
	vpextrq	$1, %xmm0, %rbx
	xorq	%rcx, %rax
	movq	32(%r13), %rcx
	xorq	%rbx, %rdx
	movq	40(%r13), %rbx
	andq	%rcx, %rax
	vmovq	%xmm0, %rcx
	andq	%rbx, %rdx
	vpextrq	$1, %xmm0, %rbx
	xorq	%rcx, %rax
	xorq	%rbx, %rdx
	movq	%rax, (%r15)
	movq	%rdx, 8(%r15)
.L46:
	movq	(%r14,%r8,8), %rax
	subq	$1, %rax
	jo	.L60
	movq	%rax, (%r14,%r8,8)
	testq	%rax, %rax
	jle	.L120
	movq	56(%rsp), %rbx
.L50:
	addq	$1, %rdi
	jno	.L108
.L66:
	leaq	br_c4c08da3d1009cc8e(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L120:
	addq	$1, %r8
	addq	$16, %r13
	cmpq	$11, %r8
	jne	.L51
.L100:
	addq	$1, %rdi
	jo	.L66
	movq	160(%rsp), %rcx
	movq	%r11, 56(%rsp)
	call	brine_arr_release
	movq	128(%rsp), %rcx
	call	brine_arr_release
	movq	96(%rsp), %rcx
	call	brine_arr_release
	leaq	96(%rsp), %rcx
	call	brine_sb_init
	movq	%rsi, %rdx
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
	movq	56(%rsp), %rdx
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
.L119:
	movq	56(%rsp), %rbx
	movzbl	%r9b, %eax
.L44:
	xorl	%ecx, %ecx
	jmp	.L53
.L57:
	movzbl	(%r15,%rdx), %r9d
	movb	%r9b, -1(%r15,%rdx)
.L53:
	cmpq	%r8, %rcx
	jge	.L121
	leaq	1(%rcx), %rdx
	movq	%rdx, %rcx
	cmpq	%r10, %rdx
	jb	.L57
	leaq	br_cee1abdf18759882a(%rip), %r8
	movq	%r10, %rdx
	call	brine_panic_idx
.L45:
	leaq	1(%r15), %rdx
	movq	%r15, %rcx
	movb	%r9b, 95(%rsp)
	movq	%r11, 80(%rsp)
	movq	%r10, 72(%rsp)
	movq	%r8, 64(%rsp)
	call	memmove
	movq	64(%rsp), %r8
	movzbl	95(%rsp), %r9d
	movq	80(%rsp), %r11
	movq	72(%rsp), %r10
	movb	%r9b, (%r15,%r8)
	jmp	.L46
.L112:
	leaq	br_cf7462cd6f4248a3c(%rip), %r8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	call	brine_panic_idx
.L60:
	leaq	br_cef3dbb0331d58441(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L117:
	subq	%rcx, %rsi
	jno	.L42
	leaq	br_cc9a16cb30712cee2(%rip), %rdx
	leaq	.LC2(%rip), %rcx
	call	brine_panic_ovf
.L116:
	leaq	br_cbe49e2cf4a8527c6(%rip), %r8
	movq	%rbx, %rdx
	movq	%rax, %rcx
	call	brine_panic_idx
.L121:
	cmpq	%r10, %r8
	jnb	.L122
	movb	%al, (%r15,%r8)
	movq	(%r14,%r8,8), %rax
	subq	$1, %rax
	jo	.L60
	movq	%rax, (%r14,%r8,8)
	testq	%rax, %rax
	jg	.L50
	addq	$1, %r8
	cmpq	$11, %r8
	je	.L100
	movzbl	(%r15), %eax
	jmp	.L44
.L118:
	leaq	br_c2893e4e322cb54d0(%rip), %rdx
	leaq	.LC3(%rip), %rcx
	call	brine_panic_ovf
.L115:
	movq	%r11, %r10
	movq	%rsi, %r11
	movq	%rdi, %rsi
	movq	%r13, %rdi
	jmp	.L19
.L122:
	movq	%r8, %rcx
	movq	%r10, %rdx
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
