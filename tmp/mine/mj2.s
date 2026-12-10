	.file	"mandel_jam2.c"
	.text
	.section .rdata,"dr"
.LC5:
	.ascii "%lld\12\0"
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
	subq	$216, %rsp
	.seh_stackalloc	216
	movaps	%xmm6, 48(%rsp)
	.seh_savexmm	%xmm6, 48
	movaps	%xmm7, 64(%rsp)
	.seh_savexmm	%xmm7, 64
	movaps	%xmm8, 80(%rsp)
	.seh_savexmm	%xmm8, 80
	movaps	%xmm9, 96(%rsp)
	.seh_savexmm	%xmm9, 96
	movaps	%xmm10, 112(%rsp)
	.seh_savexmm	%xmm10, 112
	movaps	%xmm11, 128(%rsp)
	.seh_savexmm	%xmm11, 128
	movaps	%xmm12, 144(%rsp)
	.seh_savexmm	%xmm12, 144
	movaps	%xmm13, 160(%rsp)
	.seh_savexmm	%xmm13, 160
	movaps	%xmm14, 176(%rsp)
	.seh_savexmm	%xmm14, 176
	movaps	%xmm15, 192(%rsp)
	.seh_savexmm	%xmm15, 192
	.seh_endprologue
	call	__main
	xorl	%edx, %edx
	movq	$0, 32(%rsp)
	movsd	.LC3(%rip), %xmm14
.L28:
	pxor	%xmm0, %xmm0
	movq	%rdx, 40(%rsp)
	xorl	%r15d, %r15d
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
	divsd	.LC1(%rip), %xmm0
	movapd	%xmm0, %xmm9
	subsd	.LC2(%rip), %xmm9
	.p2align 4
	.p2align 3
.L2:
	leaq	1(%r15), %rax
	pxor	%xmm12, %xmm12
	pxor	%xmm11, %xmm11
	xorl	%ebp, %ebp
	cvtsi2sdq	%rax, %xmm12
	leaq	2(%r15), %rax
	pxor	%xmm13, %xmm13
	pxor	%xmm10, %xmm10
	cvtsi2sdq	%rax, %xmm11
	leaq	3(%r15), %rax
	addsd	%xmm12, %xmm12
	cvtsi2sdq	%r15, %xmm13
	cvtsi2sdq	%rax, %xmm10
	addsd	%xmm13, %xmm13
	xorl	%edi, %edi
	xorl	%esi, %esi
	addsd	%xmm11, %xmm11
	addsd	%xmm10, %xmm10
	divsd	.LC1(%rip), %xmm13
	divsd	.LC1(%rip), %xmm12
	divsd	.LC1(%rip), %xmm11
	pxor	%xmm8, %xmm8
	divsd	.LC1(%rip), %xmm10
	subsd	.LC4(%rip), %xmm13
	subsd	.LC4(%rip), %xmm12
	xorl	%ebx, %ebx
	movl	$1, %r9d
	movl	$1, %r8d
	movl	$1, %ecx
	movl	$1, %eax
	movapd	%xmm8, %xmm7
	movapd	%xmm8, %xmm6
	movapd	%xmm8, %xmm15
	movapd	%xmm8, %xmm5
	movapd	%xmm8, %xmm4
	movapd	%xmm8, %xmm3
	movapd	%xmm8, %xmm2
	subsd	.LC4(%rip), %xmm11
	subsd	.LC4(%rip), %xmm10
.L3:
	testb	%al, %al
	jne	.L62
.L12:
	movzbl	%al, %r12d
	movl	%eax, %r14d
	movapd	%xmm15, %xmm1
	xorl	%edx, %edx
	movapd	%xmm2, %xmm0
.L14:
	testb	%cl, %cl
	je	.L17
.L67:
	movapd	%xmm6, %xmm15
	movapd	%xmm3, %xmm2
	mulsd	%xmm6, %xmm15
	mulsd	%xmm3, %xmm2
	subsd	%xmm15, %xmm2
	movapd	%xmm3, %xmm15
	addsd	%xmm3, %xmm15
	addsd	%xmm12, %xmm2
	mulsd	%xmm6, %xmm15
	addsd	%xmm9, %xmm15
	cmpq	$49, %rsi
	jg	.L17
	movapd	%xmm15, %xmm6
	movapd	%xmm2, %xmm3
	mulsd	%xmm15, %xmm6
	mulsd	%xmm2, %xmm3
	addsd	%xmm6, %xmm3
	comisd	%xmm14, %xmm3
	ja	.L33
	addq	$1, %rsi
	movapd	%xmm15, %xmm6
	movapd	%xmm2, %xmm3
	movl	$1, %r11d
	cmpq	$50, %rsi
	setne	%r10b
	orl	%r10d, %edx
.L19:
	testb	%r8b, %r8b
	je	.L20
.L68:
	movapd	%xmm7, %xmm15
	movapd	%xmm4, %xmm2
	mulsd	%xmm7, %xmm15
	mulsd	%xmm4, %xmm2
	subsd	%xmm15, %xmm2
	movapd	%xmm4, %xmm15
	addsd	%xmm4, %xmm15
	addsd	%xmm11, %xmm2
	mulsd	%xmm7, %xmm15
	addsd	%xmm9, %xmm15
	cmpq	$49, %rdi
	jg	.L20
	movapd	%xmm15, %xmm7
	movapd	%xmm2, %xmm4
	mulsd	%xmm15, %xmm7
	mulsd	%xmm2, %xmm4
	addsd	%xmm7, %xmm4
	comisd	%xmm14, %xmm4
	ja	.L34
	addq	$1, %rdi
	movapd	%xmm15, %xmm7
	movapd	%xmm2, %xmm4
	cmpq	$50, %rdi
	setne	%r10b
	orl	%r10d, %edx
	movl	$1, %r10d
.L22:
	testb	%r9b, %r9b
	je	.L23
.L69:
	movapd	%xmm8, %xmm15
	movapd	%xmm5, %xmm2
	mulsd	%xmm8, %xmm15
	mulsd	%xmm5, %xmm2
	subsd	%xmm15, %xmm2
	movapd	%xmm5, %xmm15
	addsd	%xmm5, %xmm15
	addsd	%xmm10, %xmm2
	mulsd	%xmm8, %xmm15
	addsd	%xmm9, %xmm15
	cmpq	$49, %rbp
	jg	.L23
	movapd	%xmm15, %xmm8
	movapd	%xmm2, %xmm5
	mulsd	%xmm15, %xmm8
	mulsd	%xmm2, %xmm5
	addsd	%xmm8, %xmm5
	comisd	.LC3(%rip), %xmm5
	ja	.L35
	addq	$1, %rbp
	movapd	%xmm15, %xmm8
	movapd	%xmm2, %xmm5
	cmpq	$50, %rbp
	setne	%r13b
	orl	%r13d, %edx
	movl	$1, %r13d
.L25:
	testb	%dl, %dl
	je	.L11
	testb	%al, %al
	jne	.L29
	movsd	.LC3(%rip), %xmm2
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L64:
	movapd	%xmm6, %xmm1
	movapd	%xmm3, %xmm0
	mulsd	%xmm6, %xmm1
	mulsd	%xmm3, %xmm0
	subsd	%xmm1, %xmm0
	movapd	%xmm3, %xmm1
	addsd	%xmm3, %xmm1
	addsd	%xmm12, %xmm0
	mulsd	%xmm6, %xmm1
	addsd	%xmm9, %xmm1
	cmpq	$49, %rsi
	jg	.L4
	movapd	%xmm0, %xmm6
	movapd	%xmm1, %xmm3
	mulsd	%xmm0, %xmm6
	mulsd	%xmm1, %xmm3
	addsd	%xmm6, %xmm3
	comisd	%xmm2, %xmm3
	ja	.L30
	addq	$1, %rsi
	movapd	%xmm1, %xmm6
	movapd	%xmm0, %xmm3
	movl	$1, %r11d
	cmpq	$50, %rsi
	setne	%al
.L5:
	testb	%r8b, %r8b
	je	.L6
.L65:
	movapd	%xmm7, %xmm1
	movapd	%xmm4, %xmm0
	mulsd	%xmm7, %xmm1
	mulsd	%xmm4, %xmm0
	subsd	%xmm1, %xmm0
	movapd	%xmm4, %xmm1
	addsd	%xmm4, %xmm1
	addsd	%xmm11, %xmm0
	mulsd	%xmm7, %xmm1
	addsd	%xmm9, %xmm1
	cmpq	$49, %rdi
	jg	.L6
	movapd	%xmm0, %xmm7
	movapd	%xmm1, %xmm4
	mulsd	%xmm0, %xmm7
	mulsd	%xmm1, %xmm4
	addsd	%xmm7, %xmm4
	comisd	%xmm2, %xmm4
	ja	.L31
	addq	$1, %rdi
	movapd	%xmm1, %xmm7
	movapd	%xmm0, %xmm4
	movl	$1, %r10d
	cmpq	$50, %rdi
	setne	%dl
	orl	%edx, %eax
.L7:
	testb	%r9b, %r9b
	je	.L8
.L66:
	movapd	%xmm8, %xmm1
	movapd	%xmm5, %xmm0
	mulsd	%xmm8, %xmm1
	mulsd	%xmm5, %xmm0
	subsd	%xmm1, %xmm0
	movapd	%xmm5, %xmm1
	addsd	%xmm5, %xmm1
	addsd	%xmm10, %xmm0
	mulsd	%xmm8, %xmm1
	addsd	%xmm9, %xmm1
	cmpq	$49, %rbp
	jg	.L8
	movapd	%xmm0, %xmm8
	movapd	%xmm1, %xmm5
	mulsd	%xmm0, %xmm8
	mulsd	%xmm1, %xmm5
	addsd	%xmm8, %xmm5
	comisd	%xmm2, %xmm5
	ja	.L32
	addq	$1, %rbp
	movapd	%xmm1, %xmm8
	movapd	%xmm0, %xmm5
	movl	$1, %r13d
	cmpq	$50, %rbp
	setne	%dl
	orl	%edx, %eax
.L9:
	testb	%al, %al
	je	.L63
.L10:
	testb	%cl, %cl
	jne	.L64
.L4:
	movzbl	%cl, %r11d
	xorl	%eax, %eax
	testb	%r8b, %r8b
	jne	.L65
.L6:
	movzbl	%r8b, %r10d
	testb	%r9b, %r9b
	jne	.L66
.L8:
	movzbl	%r9b, %r13d
	testb	%al, %al
	jne	.L10
.L63:
	movzbl	%r14b, %r12d
.L11:
	addq	32(%rsp), %r12
	addq	$4, %r15
	addq	%r12, %r11
	addq	%r11, %r10
	leaq	0(%r13,%r10), %rax
	movq	%rax, 32(%rsp)
	cmpq	$4000, %r15
	jne	.L2
	movq	40(%rsp), %rdx
	addq	$1, %rdx
	cmpq	$4000, %rdx
	jne	.L28
	movq	%rax, %rdx
	leaq	.LC5(%rip), %rcx
	call	printf
	nop
	movaps	48(%rsp), %xmm6
	movaps	64(%rsp), %xmm7
	xorl	%eax, %eax
	movaps	80(%rsp), %xmm8
	movaps	96(%rsp), %xmm9
	movaps	128(%rsp), %xmm11
	movaps	112(%rsp), %xmm10
	movaps	144(%rsp), %xmm12
	movaps	160(%rsp), %xmm13
	movaps	176(%rsp), %xmm14
	movaps	192(%rsp), %xmm15
	addq	$216, %rsp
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
.L62:
	movapd	%xmm15, %xmm1
	movapd	%xmm2, %xmm0
	mulsd	%xmm15, %xmm1
	mulsd	%xmm2, %xmm0
	subsd	%xmm1, %xmm0
	movapd	%xmm2, %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm13, %xmm0
	mulsd	%xmm15, %xmm1
	addsd	%xmm9, %xmm1
	cmpq	$49, %rbx
	jg	.L12
	movapd	%xmm1, %xmm15
	movapd	%xmm0, %xmm2
	mulsd	%xmm1, %xmm15
	mulsd	%xmm0, %xmm2
	addsd	%xmm15, %xmm2
	comisd	%xmm14, %xmm2
	jbe	.L60
	xorl	%r14d, %r14d
	xorl	%edx, %edx
	xorl	%r12d, %r12d
	testb	%cl, %cl
	jne	.L67
.L17:
	movzbl	%cl, %r11d
	testb	%r8b, %r8b
	jne	.L68
.L20:
	movzbl	%r8b, %r10d
	testb	%r9b, %r9b
	jne	.L69
.L23:
	movzbl	%r9b, %r13d
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L60:
	addq	$1, %rbx
	movl	%eax, %r14d
	movl	$1, %r12d
	cmpq	$50, %rbx
	setne	%dl
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L29:
	movl	%r14d, %eax
	movapd	%xmm1, %xmm15
	movapd	%xmm0, %xmm2
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L30:
	xorl	%ecx, %ecx
	movapd	%xmm1, %xmm6
	movapd	%xmm0, %xmm3
	xorl	%eax, %eax
	xorl	%r11d, %r11d
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L31:
	xorl	%r8d, %r8d
	movapd	%xmm1, %xmm7
	movapd	%xmm0, %xmm4
	xorl	%r10d, %r10d
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L32:
	xorl	%r9d, %r9d
	movapd	%xmm1, %xmm8
	movapd	%xmm0, %xmm5
	xorl	%r13d, %r13d
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L33:
	movapd	%xmm15, %xmm6
	movapd	%xmm2, %xmm3
	xorl	%ecx, %ecx
	xorl	%r11d, %r11d
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L34:
	movapd	%xmm15, %xmm7
	movapd	%xmm2, %xmm4
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L35:
	movapd	%xmm15, %xmm8
	movapd	%xmm2, %xmm5
	xorl	%r9d, %r9d
	xorl	%r13d, %r13d
	jmp	.L25
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC1:
	.long	0
	.long	1085227008
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC3:
	.long	0
	.long	1074790400
	.align 8
.LC4:
	.long	0
	.long	1073217536
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	printf;	.scl	2;	.type	32;	.endef
