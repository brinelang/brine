	.file	"wf.c"
	.text
	.p2align 4
	.def	br_vq_map_str_i64;	.scl	3;	.type	32;	.endef
	.seh_proc	br_vq_map_str_i64
br_vq_map_str_i64:
	.seh_endprologue
	movq	(%rdx), %rax
	cmpq	%rax, (%rcx)
	sete	%al
	ret
	.seh_endproc
	.p2align 4
	.def	br_kf_map_str_i64;	.scl	3;	.type	32;	.endef
	.seh_proc	br_kf_map_str_i64
br_kf_map_str_i64:
	.seh_endprologue
	movq	(%rdx), %rdx
	jmp	brine_sb_repr_str
	.seh_endproc
	.p2align 4
	.def	br_kq_map_str_i64;	.scl	3;	.type	32;	.endef
	.seh_proc	br_kq_map_str_i64
br_kq_map_str_i64:
	.seh_endprologue
	movq	(%rcx), %rcx
	movq	(%rdx), %rdx
	cmpq	%rdx, %rcx
	je	.L8
	movq	8(%rcx), %r8
	cmpq	8(%rdx), %r8
	jne	.L9
	cmpq	$8, %r8
	ja	.L6
	movq	16(%rcx), %rax
	xorq	16(%rdx), %rax
	leal	0(,%r8,8), %ecx
	movq	%rax, %rdx
	movq	$-1, %rax
	salq	%cl, %rax
	notq	%rax
	andq	%rdx, %rax
	cmpq	$8, %r8
	cmovne	%rax, %rdx
	testq	%rdx, %rdx
	sete	%al
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	xorl	%eax, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movl	$1, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L6:
	jmp	brine_str_eq_long
	.seh_endproc
	.p2align 4
	.def	brine_str_release;	.scl	3;	.type	32;	.endef
	.seh_proc	brine_str_release
brine_str_release:
	.seh_endprologue
	movq	(%rcx), %rax
	testq	%rax, %rax
	js	.L12
	cmpq	$1, %rax
	je	.L15
	lock subq	$1, (%rcx)
	jne	.L12
.L15:
	jmp	brine_str_free
	.p2align 4,,10
	.p2align 3
.L12:
	ret
	.seh_endproc
	.p2align 4
	.def	br_mf_map_str_i64;	.scl	3;	.type	32;	.endef
	.seh_proc	br_mf_map_str_i64
br_mf_map_str_i64:
	pushq	%r14
	.seh_pushreg	%r14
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
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	(%rdx), %rbx
	movq	%rdx, %rbp
	movq	8(%rbx), %rdx
	movq	%rcx, %rdi
	cmpq	$7, %rdx
	ja	.L17
	leal	0(,%rdx,8), %ecx
	movq	$-1, %rax
	salq	%cl, %rax
	movq	%rax, %r10
	movq	%rdx, %rax
	salq	$56, %rax
	notq	%r10
	andq	16(%rbx), %r10
	orq	%rax, %r10
	movabsq	$-7046029254386353131, %rax
	imulq	%rax, %r10
	bswap	%r10
.L18:
	cmpq	$0, 8(%rdi)
	je	.L28
	movq	32(%rdi), %rax
	movq	80(%rdi), %rbx
	leaq	-1(%rax), %r11
	movq	%r11, %r8
	andq	%r10, %r8
	movq	(%rbx,%r8,8), %r9
	cmpq	$-1, %r9
	je	.L16
	movq	64(%rdi), %rsi
	cmpq	$7, %rdx
	jg	.L26
	jmp	.L20
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L21:
	addq	$1, %r8
	andq	%r11, %r8
	movq	(%rbx,%r8,8), %r9
	cmpq	$-1, %r9
	je	.L16
.L26:
	testq	%r9, %r9
	js	.L21
	cmpq	(%rsi,%r9,8), %r10
	jne	.L21
	movq	48(%rdi), %rax
	movq	0(%rbp), %rdx
	movq	(%rax,%r9,8), %rcx
	cmpq	%rcx, %rdx
	je	.L16
	movq	8(%rcx), %rax
	cmpq	%rax, 8(%rdx)
	jne	.L21
	cmpq	$8, %rax
	ja	.L43
	movq	16(%rdx), %rdx
	movq	$-1, %r14
	xorq	16(%rcx), %rdx
	leal	0(,%rax,8), %ecx
	salq	%cl, %r14
	movq	%r14, %rcx
	notq	%rcx
	andq	%rdx, %rcx
	cmpq	$8, %rax
	cmovne	%rcx, %rdx
	testq	%rdx, %rdx
	jne	.L21
.L16:
	movq	%r9, %rax
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L44:
	cmpq	%r10, (%rsi,%r9,8)
	je	.L16
.L27:
	addq	$1, %r8
	andq	%r11, %r8
	movq	(%rbx,%r8,8), %r9
	cmpq	$-1, %r9
	je	.L16
.L20:
	testq	%r9, %r9
	jns	.L44
	jmp	.L27
.L43:
	movq	%r9, 56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%r10, 40(%rsp)
	movq	%r11, 32(%rsp)
	call	brine_str_eq_long
	movq	32(%rsp), %r11
	movq	40(%rsp), %r10
	testb	%al, %al
	movq	48(%rsp), %r8
	movq	56(%rsp), %r9
	je	.L21
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L17:
	leaq	16(%rbx), %rcx
	call	brine_hash_long
	movq	8(%rbx), %rdx
	movq	%rax, %r10
	jmp	.L18
.L28:
	movq	$-1, %r9
	jmp	.L16
	.seh_endproc
	.p2align 4
	.def	br_hk_map_str_i64;	.scl	3;	.type	32;	.endef
	.seh_proc	br_hk_map_str_i64
br_hk_map_str_i64:
	.seh_endprologue
	movq	(%rcx), %rax
	movq	8(%rax), %rdx
	cmpq	$7, %rdx
	ja	.L50
	leal	0(,%rdx,8), %ecx
	movq	$-1, %r8
	salq	$56, %rdx
	salq	%cl, %r8
	notq	%r8
	andq	16(%rax), %r8
	movq	%r8, %rax
	orq	%rdx, %rax
	movabsq	$-7046029254386353131, %rdx
	imulq	%rdx, %rax
	bswap	%rax
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	leaq	16(%rax), %rcx
	jmp	brine_hash_long
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "addition\0"
.LC1:
	.ascii "multiplication\0"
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
	subq	$168, %rsp
	.seh_stackalloc	168
	.seh_endprologue
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	cmpq	$0, br_s25da8c1836a8d66d(%rip)
	js	.L52
	lock addq	$1, br_s25da8c1836a8d66d(%rip)
.L52:
	leaq	br_mt_map_str_i64(%rip), %rcx
	leaq	br_scbf29ce484222325(%rip), %r13
	movl	$42, %ebx
	movl	$3000000, %r15d
	call	brine_map_new
	movq	%r13, %rsi
	leaq	br_s25da8c1836a8d66d(%rip), %r12
	movq	%r13, %r14
	movq	%rax, 64(%rsp)
	jmp	.L53
	.p2align 4,,10
	.p2align 3
.L202:
	movq	%rax, (%r10)
	je	.L86
.L85:
	movq	64(%rsp), %rcx
	leaq	72(%rsp), %rdx
	movq	%rsi, 72(%rsp)
	call	br_mf_map_str_i64
	cmpq	$-1, %rax
	je	.L192
	movq	64(%rsp), %rdx
	movq	%rsi, 80(%rsp)
	movq	(%rdx), %rcx
	cmpq	$1, %rcx
	jne	.L108
	movq	56(%rdx), %rdx
	leaq	(%rdx,%rax,8), %rax
.L109:
	movq	(%rax), %rdx
	addq	$1, %rdx
	jo	.L111
.L107:
	movq	%rdx, (%rax)
	subq	$1, %r15
	je	.L193
.L53:
	imulq	$1103515245, %rbx, %rbp
	movq	8(%r13), %rdi
	movq	(%rsi), %rdx
	movq	%rsi, %r9
	addq	$12345, %rbp
	movq	%rbp, %rbx
	andl	$3, %ebp
	andl	$2147483647, %ebx
	addq	$3, %rbp
	cmpq	$1, %rdx
	jne	.L55
	movq	8(%rsi), %rax
	cmpq	$47, %rax
	jle	.L194
	leaq	17(%rax), %rcx
	bsrq	%rcx, %rcx
	subl	$2, %ecx
	salq	%cl, %rdx
	leaq	16(%rax,%rdx), %rax
	negq	%rdx
	andq	%rdx, %rax
	subq	$17, %rax
.L57:
	cmpq	%rax, %rdi
	jle	.L195
.L55:
	movq	(%rsi), %rax
	testq	%rax, %rax
	js	.L188
	cmpq	$1, %rax
	je	.L67
	lock subq	$1, (%rsi)
	je	.L67
.L188:
	movq	8(%r13), %rdi
	movq	%r14, %r9
	movq	%r14, %rsi
	leaq	br_scbf29ce484222325(%rip), %r13
.L65:
	movq	(%r9), %r8
	leaq	16(%rsi), %r10
	movq	$-1, %rdx
	movq	$-1, %r9
	movq	16(%rsi), %rax
	cmpq	$1, %r8
	je	.L196
.L68:
	leal	0(,%rdi,8), %ecx
	movq	$-1, %r8
	salq	%cl, %r8
	notq	%r8
	andq	%rax, %r8
	cmpq	$7, %rdi
	cmovbe	%r8, %rax
	imulq	$1103515245, %rbx, %rbx
	addq	$12345, %rbx
	andl	$2147483647, %ebx
	movq	%rbx, %r8
	sarq	$16, %r8
	andl	$7, %r8d
	movzbl	16(%r12,%r8), %r8d
	cmpq	%rdx, %rdi
	jge	.L197
	salq	%cl, %r8
	orq	%r8, %rax
	leaq	1(%rdi), %r8
.L73:
	imulq	$1103515245, %rbx, %rbx
	addq	$12345, %rbx
	andl	$2147483647, %ebx
	movq	%rbx, %rcx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
	cmpq	%rdx, %r8
	jge	.L75
	leal	0(,%r8,8), %ecx
	addq	$1, %r8
	salq	%cl, %r11
	orq	%r11, %rax
.L78:
	imulq	$1103515245, %rbx, %rdi
	addq	$12345, %rdi
	andl	$2147483647, %edi
	movq	%rdi, %rcx
	movq	%rdi, %rbx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
	cmpq	%rdx, %r8
	jge	.L198
	leal	0(,%r8,8), %ecx
	addq	$1, %r8
	salq	%cl, %r11
	orq	%r11, %rax
.L82:
	cmpq	$3, %rbp
	je	.L87
.L84:
	imulq	$1103515245, %rdi, %rdi
	addq	$12345, %rdi
	andl	$2147483647, %edi
	movq	%rdi, %rcx
	movq	%rdi, %rbx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
	cmpq	%r8, %rdx
	jle	.L199
	leal	0(,%r8,8), %ecx
	addq	$1, %r8
	salq	%cl, %r11
	orq	%r11, %rax
.L90:
	cmpq	$4, %rbp
	jbe	.L87
.L92:
	imulq	$1103515245, %rdi, %rdi
	addq	$12345, %rdi
	andl	$2147483647, %edi
	movq	%rdi, %rcx
	movq	%rdi, %rbx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
	cmpq	%r8, %rdx
	jle	.L200
	leal	0(,%r8,8), %ecx
	addq	$1, %r8
	salq	%cl, %r11
	orq	%r11, %rax
.L95:
	cmpq	$6, %rbp
	jne	.L87
.L97:
	imulq	$1103515245, %rdi, %rdi
	addq	$12345, %rdi
	andl	$2147483647, %edi
	movq	%rdi, %rcx
	movq	%rdi, %rbx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
	cmpq	%rdx, %r8
	jge	.L201
	leal	0(,%r8,8), %ecx
	addq	$1, %r8
	salq	%cl, %r11
	orq	%r11, %rax
.L87:
	cmpq	%r8, 8(%rsi)
	je	.L85
	movq	%r8, 8(%rsi)
	cmpq	$8, %r8
	jle	.L202
.L86:
	movb	$0, (%r10,%r8)
	jmp	.L85
	.p2align 4,,10
	.p2align 3
.L67:
	movq	%rsi, %rcx
	leaq	br_scbf29ce484222325(%rip), %rsi
	call	brine_str_free
	movq	8(%r13), %rdi
	movq	%r14, %r9
	movq	%r14, %r13
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L196:
	cmpq	$47, %rdi
	jle	.L203
	leaq	17(%rdi), %rdx
	bsrq	%rdx, %rdx
	leal	-2(%rdx), %ecx
	movq	%r8, %rdx
	salq	%cl, %rdx
	leaq	16(%rdx,%rdi), %r9
	negq	%rdx
	andq	%rdx, %r9
	movl	$8, %edx
	subq	$17, %r9
	cmpq	%rdx, %r9
	cmovle	%r9, %rdx
	imulq	$1103515245, %rbx, %rbx
	addq	$12345, %rbx
	andl	$2147483647, %ebx
	movq	%rbx, %rcx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r8d
.L70:
	cmpq	%r9, %rdi
	jge	.L74
	imulq	$1103515245, %rbx, %rbx
	movb	%r8b, (%r10,%rdi)
	leaq	1(%rdi), %r8
	addq	$12345, %rbx
	andl	$2147483647, %ebx
	movq	%rbx, %rcx
	sarq	$16, %rcx
	andl	$7, %ecx
	movzbl	16(%r12,%rcx), %r11d
.L75:
	cmpq	$8, %r8
	jle	.L79
	cmpq	%r8, %r9
	jle	.L79
	movb	%r11b, (%r10,%r8)
	addq	$1, %r8
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L192:
	cmpq	$0, (%rsi)
	js	.L106
	lock addq	$1, (%rsi)
.L106:
	leaq	96(%rsp), %rdx
	leaq	64(%rsp), %rcx
	movq	$1, 88(%rsp)
	leaq	88(%rsp), %r8
	movq	%rsi, 96(%rsp)
	call	brine_map_set
	subq	$1, %r15
	jne	.L53
.L193:
	movq	%rsi, %rcx
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
	xorl	%esi, %esi
	call	brine_str_release
	movq	64(%rsp), %rcx
	call	brine_map_keys
	movq	%rax, %r13
.L54:
	cmpq	%rsi, 8(%r13)
	jle	.L204
	movq	48(%r13), %rax
	movq	64(%rsp), %rdi
	leaq	104(%rsp), %rdx
	movq	(%rax,%rsi,8), %rax
	movq	%rdi, %rcx
	movq	%rax, 104(%rsp)
	call	br_mf_map_str_i64
	cmpq	$-1, %rax
	je	.L205
	movq	56(%rdi), %rdx
	leaq	(%rdx,%rax,8), %rax
.L119:
	movq	(%rax), %rax
	movq	%rax, %rdx
	imulq	%rax, %rdx
	jo	.L121
	addq	%rbx, %rdx
	jo	.L206
	cmpq	%rax, %rbp
	movq	%rdx, %rbx
	cmovl	%rax, %rbp
	addq	$1, %rsi
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L195:
	cmpq	$7, %rdi
	jg	.L58
	leal	0(,%rdi,8), %ecx
	movq	$-1, %rax
	movq	$-1, %rdx
	salq	%cl, %rax
	cmpq	$8, %rdi
	notq	%rax
	cmovnb	%rdx, %rax
	andq	16(%r13), %rax
	movq	%rax, 16(%rsi)
.L60:
	movq	%rdi, 8(%rsi)
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L194:
	addq	$32, %rax
	andq	$-16, %rax
	subq	$17, %rax
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L108:
	leaq	64(%rsp), %rcx
	leaq	br_c9abcf14c4d83be8c(%rip), %r9
	movq	%rax, %rdx
	leaq	80(%rsp), %r8
	call	brine_map_val_mut_slow
	jmp	.L109
	.p2align 4,,10
	.p2align 3
.L203:
	leaq	32(%rdi), %r9
	movl	$8, %edx
	andq	$-16, %r9
	subq	$17, %r9
	cmpq	%rdx, %r9
	cmovle	%r9, %rdx
	jmp	.L68
.L111:
	leaq	br_c9abcf14c4d83be8c(%rip), %rdx
	leaq	.LC0(%rip), %rcx
	call	brine_panic_ovf
	.p2align 4,,10
	.p2align 3
.L198:
	cmpq	$8, %r8
	jle	.L83
	cmpq	%r9, %r8
	jge	.L83
	movb	%r11b, (%r10,%r8)
	addq	$1, %r8
	cmpq	$3, %rbp
	jne	.L84
	cmpq	%r8, 8(%rsi)
	je	.L85
.L185:
	movq	%r8, 8(%rsi)
	jmp	.L86
	.p2align 4,,10
	.p2align 3
.L199:
	cmpq	$8, %r8
	jle	.L91
	cmpq	%r8, %r9
	jle	.L91
	movb	%r11b, (%r10,%r8)
	addq	$1, %r8
	cmpq	$4, %rbp
	ja	.L92
.L190:
	cmpq	8(%rsi), %r8
	jne	.L185
	jmp	.L85
.L58:
	cmpq	$16, %rdi
	jg	.L207
	leaq	br_scbf29ce484222325(%rip), %rax
	notq	%rax
	addq	%rsi, %rax
	cmpq	$14, %rax
	jbe	.L63
	cmpq	$16, %rdi
	jne	.L64
	movdqu	16(%r13), %xmm0
	movups	%xmm0, 16(%rsi)
.L62:
	movb	$0, 16(%rsi,%rdi)
	jmp	.L60
.L200:
	cmpq	$8, %r8
	jle	.L96
	cmpq	%r8, %r9
	jle	.L96
	movb	%r11b, (%r10,%r8)
	addq	$1, %r8
	cmpq	$6, %rbp
	je	.L97
	jmp	.L190
.L201:
	cmpq	$8, %r8
	jle	.L100
	cmpq	%r8, %r9
	jle	.L100
	movb	%r11b, (%r10,%r8)
	addq	$1, %r8
	jmp	.L190
.L64:
	movq	16(%r13), %rax
	movq	%rax, 16(%rsi)
	cmpq	$8, %rdi
	je	.L62
	movzbl	24(%r13), %eax
	movb	%al, 24(%rsi)
	cmpq	$9, %rdi
	je	.L62
	movzbl	25(%r13), %eax
	movb	%al, 25(%rsi)
	cmpq	$10, %rdi
	je	.L62
	movzbl	26(%r13), %eax
	movb	%al, 26(%rsi)
	cmpq	$11, %rdi
	je	.L62
	movzbl	27(%r13), %eax
	movb	%al, 27(%rsi)
	cmpq	$12, %rdi
	je	.L62
	movzbl	28(%r13), %eax
	movb	%al, 28(%rsi)
	cmpq	$13, %rdi
	je	.L62
	movzbl	29(%r13), %eax
	movb	%al, 29(%rsi)
	cmpq	$15, %rdi
	jne	.L62
	movzbl	30(%r13), %eax
	movb	%al, 30(%rsi)
	jmp	.L62
.L197:
	cmpq	$8, %rdi
	jg	.L70
.L74:
	movl	%r8d, 40(%rsp)
	movq	%rsi, %rdx
	movq	%rdi, %r8
	leaq	112(%rsp), %rcx
	movq	%rax, 32(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	128(%rsp), %r9
	movq	136(%rsp), %rdx
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L73
.L96:
	movq	%rax, 32(%rsp)
	movq	%rsi, %rdx
	leaq	112(%rsp), %rcx
	movl	%r11d, 40(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	128(%rsp), %r9
	movq	136(%rsp), %rdx
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L95
.L63:
	movzbl	16(%r13), %eax
	movb	%al, 16(%rsi)
	movzbl	17(%r13), %eax
	movb	%al, 17(%rsi)
	movzbl	18(%r13), %eax
	movb	%al, 18(%rsi)
	movzbl	19(%r13), %eax
	movb	%al, 19(%rsi)
	movzbl	20(%r13), %eax
	movb	%al, 20(%rsi)
	movzbl	21(%r13), %eax
	movb	%al, 21(%rsi)
	movzbl	22(%r13), %eax
	movb	%al, 22(%rsi)
	movzbl	23(%r13), %eax
	movb	%al, 23(%rsi)
	cmpq	$8, %rdi
	je	.L62
	movzbl	24(%r13), %eax
	movb	%al, 24(%rsi)
	cmpq	$9, %rdi
	je	.L62
	movzbl	25(%r13), %eax
	movb	%al, 25(%rsi)
	cmpq	$10, %rdi
	je	.L62
	movzbl	26(%r13), %eax
	movb	%al, 26(%rsi)
	cmpq	$11, %rdi
	je	.L62
	movzbl	27(%r13), %eax
	movb	%al, 27(%rsi)
	cmpq	$12, %rdi
	je	.L62
	movzbl	28(%r13), %eax
	movb	%al, 28(%rsi)
	cmpq	$13, %rdi
	je	.L62
	movzbl	29(%r13), %eax
	movb	%al, 29(%rsi)
	cmpq	$14, %rdi
	je	.L62
	movzbl	30(%r13), %eax
	movb	%al, 30(%rsi)
	cmpq	$16, %rdi
	jne	.L62
	movzbl	31(%r13), %eax
	movb	%al, 31(%rsi)
	jmp	.L62
.L100:
	movq	%rax, 32(%rsp)
	movq	%rsi, %rdx
	leaq	112(%rsp), %rcx
	movl	%r11d, 40(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L87
.L79:
	movq	%rax, 32(%rsp)
	movq	%rsi, %rdx
	leaq	112(%rsp), %rcx
	movl	%r11d, 40(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	128(%rsp), %r9
	movq	136(%rsp), %rdx
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L78
.L83:
	movq	%rax, 32(%rsp)
	movq	%rsi, %rdx
	leaq	112(%rsp), %rcx
	movl	%r11d, 40(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	128(%rsp), %r9
	movq	136(%rsp), %rdx
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L82
.L91:
	movq	%rax, 32(%rsp)
	movq	%rsi, %rdx
	leaq	112(%rsp), %rcx
	movl	%r11d, 40(%rsp)
	call	brine_app_more
	movq	112(%rsp), %rsi
	movq	120(%rsp), %r8
	movq	128(%rsp), %r9
	movq	136(%rsp), %rdx
	movq	144(%rsp), %rax
	leaq	16(%rsi), %r10
	jmp	.L90
.L207:
	leaq	16(%rsi), %rcx
	movq	%rdi, %r8
	movq	%r9, 56(%rsp)
	leaq	16+br_scbf29ce484222325(%rip), %rdx
	call	memcpy
	movq	56(%rsp), %r9
	jmp	.L62
.L121:
	leaq	br_c1f60458f928c6d5c(%rip), %rdx
	leaq	.LC1(%rip), %rcx
	call	brine_panic_ovf
.L205:
	leaq	br_c5ff926a7aa0cca6d(%rip), %r8
	leaq	104(%rsp), %rdx
	movq	%rdi, %rcx
	call	brine_map_at
	jmp	.L119
.L206:
	leaq	br_ce4b0b33e1f870e85(%rip), %rdx
	leaq	.LC0(%rip), %rcx
	call	brine_panic_ovf
.L204:
	movq	0(%r13), %rax
	subq	$1, %rax
	je	.L115
	lock subq	$1, 0(%r13)
	jne	.L116
.L115:
	movq	%r13, %rcx
	call	brine_arr_free
.L116:
	movq	64(%rsp), %rax
	leaq	112(%rsp), %rcx
	movq	8(%rax), %rsi
	call	brine_sb_init
	leaq	112(%rsp), %rcx
	movq	%rsi, %rdx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	112(%rsp), %rcx
	leaq	br_caf639d4c8601817f(%rip), %rdx
	call	brine_sb_cat
	movq	%rbx, %rdx
	leaq	112(%rsp), %rcx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	112(%rsp), %rcx
	leaq	br_caf639d4c8601817f(%rip), %rdx
	call	brine_sb_cat
	movq	%rbp, %rdx
	leaq	112(%rsp), %rcx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	112(%rsp), %rcx
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	call	brine_sb_cat
	leaq	112(%rsp), %rcx
	call	brine_out_sb
	movq	64(%rsp), %rcx
	lock subq	$1, (%rcx)
	je	.L208
.L117:
	movq	%r12, %rcx
	call	brine_str_release
	call	brine_rt_shutdown
	xorl	%eax, %eax
	addq	$168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L208:
	call	brine_map_free
	jmp	.L117
	.seh_endproc
	.data
br_caf63c74c8601c8dd:
	.ascii "\12\0"
br_caf639d4c8601817f:
	.ascii " \0"
br_ce4b0b33e1f870e85:
	.ascii "bench/wordfreq.br:22:9\0"
br_c1f60458f928c6d5c:
	.ascii "bench/wordfreq.br:22:20\0"
br_c5ff926a7aa0cca6d:
	.ascii "bench/wordfreq.br:21:17\0"
br_c9abcf14c4d83be8c:
	.ascii "bench/wordfreq.br:15:13\0"
	.align 8
br_scbf29ce484222325:
	.ascii "\377\377\377\377\377\377\377\377\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"
	.align 32
br_mt_map_str_i64:
	.quad	8
	.quad	8
	.quad	br_hk_map_str_i64
	.quad	br_kq_map_str_i64
	.quad	br_vq_map_str_i64
	.quad	br_kf_map_str_i64
	.quad	brine_rt_str
	.quad	brine_rl_str
	.quad	0
	.quad	0
	.align 8
br_s25da8c1836a8d66d:
	.ascii "\377\377\377\377\377\377\377\377\10\0\0\0\0\0\0\0abcdefgh\0\0\0\0\0\0\0\0"
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_sb_repr_str;	.scl	2;	.type	32;	.endef
	.def	brine_str_eq_long;	.scl	2;	.type	32;	.endef
	.def	brine_str_free;	.scl	2;	.type	32;	.endef
	.def	brine_hash_long;	.scl	2;	.type	32;	.endef
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_map_new;	.scl	2;	.type	32;	.endef
	.def	brine_map_set;	.scl	2;	.type	32;	.endef
	.def	brine_map_keys;	.scl	2;	.type	32;	.endef
	.def	brine_map_val_mut_slow;	.scl	2;	.type	32;	.endef
	.def	brine_panic_ovf;	.scl	2;	.type	32;	.endef
	.def	brine_app_more;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	brine_map_at;	.scl	2;	.type	32;	.endef
	.def	brine_arr_free;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_i64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
	.def	brine_map_free;	.scl	2;	.type	32;	.endef
	.def	brine_rt_str;	.scl	2;	.type	32;	.endef
	.def	brine_rl_str;	.scl	2;	.type	32;	.endef
