	.file	"wordfreq.c"
	.text
	.section .rdata,"dr"
.LC0:
	.ascii "abcdefgh\0"
.LC1:
	.ascii "%lld %lld %lld\12\0"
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
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movl	$42, %ebx
	leaq	.LC0(%rip), %rbp
	movabsq	$1099511628211, %rsi
	call	__main
	movq	cap(%rip), %r15
	movl	$16, %edx
	movq	%r15, %rcx
	call	calloc
	movq	$3000000, 40(%rsp)
	movq	%rax, slots(%rip)
	movq	%rax, %rdi
	movq	used(%rip), %rax
	movq	%rax, 32(%rsp)
	.p2align 4
	.p2align 3
.L17:
	imulq	$1103515245, %rbx, %rcx
	leaq	48(%rsp), %rax
	addq	$12345, %rcx
	movq	%rcx, %rbx
	andl	$3, %ecx
	andl	$2147483647, %ebx
	leaq	51(%rsp,%rcx), %r8
	.p2align 6
	.p2align 4
	.p2align 3
.L2:
	imulq	$1103515245, %rbx, %rbx
	addq	$1, %rax
	addq	$12345, %rbx
	andl	$2147483647, %ebx
	movq	%rbx, %rdx
	sarq	$16, %rdx
	andl	$7, %edx
	movzbl	0(%rbp,%rdx), %edx
	movb	%dl, -1(%rax)
	cmpq	%r8, %rax
	jne	.L2
	movzbl	48(%rsp), %eax
	movb	$0, 51(%rsp,%rcx)
	testb	%al, %al
	je	.L21
	movabsq	$1469598103934665603, %r12
	leaq	48(%rsp), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L4:
	addq	$1, %rdx
	xorq	%rax, %r12
	movzbl	(%rdx), %eax
	imulq	%rsi, %r12
	testb	%al, %al
	jne	.L4
.L3:
	leaq	-1(%r15), %r14
	andq	%r14, %r12
	movq	%r12, %rdx
	salq	$4, %rdx
	leaq	(%rdi,%rdx), %r13
	movq	0(%r13), %rcx
	testq	%rcx, %rcx
	jne	.L8
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L6:
	addq	$1, %r12
	andq	%r14, %r12
	movq	%r12, %r13
	salq	$4, %r13
	addq	%rdi, %r13
	movq	0(%r13), %rcx
	testq	%rcx, %rcx
	je	.L5
.L8:
	leaq	48(%rsp), %rdx
	call	strcmp
	testl	%eax, %eax
	jne	.L6
	addq	$1, 8(%r13)
.L7:
	subq	$1, 40(%rsp)
	je	.L16
.L39:
	movq	slots(%rip), %rdi
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L5:
	leaq	48(%rsp), %rcx
	call	strdup
	addq	$1, 32(%rsp)
	movq	%rax, 0(%r13)
	movq	32(%rsp), %rax
	movq	$1, 8(%r13)
	movq	%rax, used(%rip)
	addq	%rax, %rax
	cmpq	%r15, %rax
	jle	.L7
	leaq	(%r15,%r15), %r12
	movl	$16, %edx
	movq	%r12, %rcx
	movq	%r12, cap(%rip)
	call	calloc
	movq	%rax, slots(%rip)
	movq	%rax, %rcx
	testq	%r15, %r15
	jle	.L9
	salq	$4, %r15
	movq	%rdi, %rdx
	leaq	-1(%r12), %r8
	addq	%rdi, %r15
	jmp	.L15
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L10:
	addq	$16, %rdx
	cmpq	%r15, %rdx
	je	.L9
.L15:
	movq	(%rdx), %r10
	testq	%r10, %r10
	je	.L10
	movabsq	$1469598103934665603, %rax
	movzbl	(%r10), %r9d
	testb	%r9b, %r9b
	je	.L11
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
	addq	$1, %r10
	xorq	%r9, %rax
	movzbl	(%r10), %r9d
	imulq	%rsi, %rax
	testb	%r9b, %r9b
	jne	.L12
	jmp	.L11
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L38:
	addq	$1, %rax
.L11:
	andq	%r8, %rax
	movq	%rax, %r9
	salq	$4, %r9
	addq	%rcx, %r9
	cmpq	$0, (%r9)
	jne	.L38
	movdqu	(%rdx), %xmm0
	addq	$16, %rdx
	movups	%xmm0, (%r9)
	cmpq	%r15, %rdx
	jne	.L15
.L9:
	movq	%rdi, %rcx
	movq	%r12, %r15
	call	free
	subq	$1, 40(%rsp)
	jne	.L39
.L16:
	testq	%r15, %r15
	jle	.L23
	movq	slots(%rip), %rdx
	movq	%r15, %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	salq	$4, %rax
	addq	%rdx, %rax
.L20:
	cmpq	$0, (%rdx)
	je	.L19
	movq	8(%rdx), %rcx
	movq	%rcx, %r10
	imulq	%rcx, %r10
	addq	%r10, %r8
	cmpq	%rcx, %r9
	cmovl	%rcx, %r9
.L19:
	addq	$16, %rdx
	cmpq	%rdx, %rax
	jne	.L20
.L18:
	movq	32(%rsp), %rdx
	leaq	.LC1(%rip), %rcx
	call	printf
	xorl	%eax, %eax
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movabsq	$1469598103934665603, %r12
	jmp	.L3
.L23:
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	jmp	.L18
	.seh_endproc
.lcomm used,8,8
	.data
	.align 8
cap:
	.quad	1024
.lcomm slots,8,8
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	calloc;	.scl	2;	.type	32;	.endef
	.def	strcmp;	.scl	2;	.type	32;	.endef
	.def	strdup;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
