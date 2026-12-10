	.file	"mandelbrot.c"
	.text
	.section .rdata,"dr"
.LC5:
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
	subq	$344, %rsp
	.seh_stackalloc	344
	movaps	%xmm6, 176(%rsp)
	.seh_savexmm	%xmm6, 176
	movaps	%xmm7, 192(%rsp)
	.seh_savexmm	%xmm7, 192
	movaps	%xmm8, 208(%rsp)
	.seh_savexmm	%xmm8, 208
	movaps	%xmm9, 224(%rsp)
	.seh_savexmm	%xmm9, 224
	movaps	%xmm10, 240(%rsp)
	.seh_savexmm	%xmm10, 240
	movaps	%xmm11, 256(%rsp)
	.seh_savexmm	%xmm11, 256
	movaps	%xmm12, 272(%rsp)
	.seh_savexmm	%xmm12, 272
	movaps	%xmm13, 288(%rsp)
	.seh_savexmm	%xmm13, 288
	movaps	%xmm14, 304(%rsp)
	.seh_savexmm	%xmm14, 304
	movaps	%xmm15, 320(%rsp)
	.seh_savexmm	%xmm15, 320
	.seh_endprologue
	xorl	%ebp, %ebp
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	movq	%rbp, 120(%rsp)
	xorl	%eax, %eax
.L2:
	pxor	%xmm0, %xmm0
	movq	%rax, 136(%rsp)
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	divsd	.LC1(%rip), %xmm0
	subsd	.LC2(%rip), %xmm0
	movq	$0, 128(%rsp)
	movsd	%xmm0, 40(%rsp)
.L3:
	movb	$1, 87(%rsp)
	movl	$1, %r15d
	xorl	%r12d, %r12d
	xorl	%ebp, %ebp
	pxor	%xmm0, %xmm0
	movl	$1, %r14d
	movq	128(%rsp), %rdi
	movq	$0x000000000, 32(%rsp)
	movq	$0, 64(%rsp)
	movl	$1, %r13d
	movl	$1, %ecx
	movl	$1, %r11d
	cvtsi2sdq	%rdi, %xmm0
	addsd	%xmm0, %xmm0
	leaq	1(%rdi), %rax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movl	$1, %r9d
	movsd	%xmm0, 88(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	leaq	2(%rdi), %rax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm0, 96(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	leaq	3(%rdi), %rax
	xorl	%edi, %edi
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm0, 104(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	movl	$1, %eax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm0, 112(%rsp)
	pxor	%xmm0, %xmm0
	movsd	%xmm0, 72(%rsp)
	movapd	%xmm0, %xmm9
	movapd	%xmm0, %xmm4
	movapd	%xmm0, %xmm11
	movapd	%xmm0, %xmm3
	movapd	%xmm0, %xmm10
	movapd	%xmm0, %xmm15
	movsd	%xmm0, 48(%rsp)
	movapd	%xmm0, %xmm13
	movapd	%xmm0, %xmm12
	.p2align 4
	.p2align 3
.L5:
	movapd	%xmm10, %xmm2
	movapd	%xmm9, %xmm5
	movapd	%xmm0, %xmm1
	mulsd	%xmm10, %xmm2
	mulsd	%xmm9, %xmm5
	mulsd	%xmm0, %xmm1
	movapd	%xmm2, %xmm6
	subsd	%xmm15, %xmm6
	addsd	88(%rsp), %xmm6
	movapd	%xmm5, %xmm7
	subsd	%xmm12, %xmm7
	addsd	104(%rsp), %xmm7
	movsd	%xmm6, 56(%rsp)
	movapd	%xmm11, %xmm6
	mulsd	%xmm11, %xmm6
	movapd	%xmm6, %xmm8
	subsd	%xmm13, %xmm8
	addsd	96(%rsp), %xmm8
	testb	%al, %al
	je	.L75
	movapd	%xmm10, %xmm14
	addsd	%xmm10, %xmm14
	mulsd	%xmm14, %xmm3
	addsd	40(%rsp), %xmm3
	movapd	%xmm3, %xmm15
	mulsd	%xmm3, %xmm15
	testb	%cl, %cl
	je	.L76
.L12:
	movapd	%xmm11, %xmm13
	addsd	%xmm11, %xmm13
	mulsd	%xmm13, %xmm4
	addsd	40(%rsp), %xmm4
	movapd	%xmm4, %xmm13
	mulsd	%xmm4, %xmm13
	testb	%r9b, %r9b
	je	.L77
.L16:
	movapd	%xmm9, %xmm12
	addsd	%xmm9, %xmm12
	mulsd	72(%rsp), %xmm12
	addsd	40(%rsp), %xmm12
	movsd	%xmm12, 72(%rsp)
	mulsd	%xmm12, %xmm12
	testb	%r11b, %r11b
	je	.L21
.L17:
	addsd	%xmm0, %xmm0
	mulsd	32(%rsp), %xmm0
	subsd	48(%rsp), %xmm1
	addsd	40(%rsp), %xmm0
	addsd	112(%rsp), %xmm1
	movsd	%xmm0, 32(%rsp)
	mulsd	%xmm0, %xmm0
	movapd	%xmm1, %xmm14
	mulsd	%xmm1, %xmm1
	movsd	%xmm0, 48(%rsp)
	testb	%al, %al
	je	.L78
	movsd	56(%rsp), %xmm0
	movapd	%xmm0, %xmm2
	mulsd	%xmm0, %xmm2
	testb	%cl, %cl
	je	.L79
	movapd	%xmm8, %xmm6
	movapd	%xmm0, %xmm10
	mulsd	%xmm8, %xmm6
	testb	%r9b, %r9b
	je	.L48
.L71:
	movapd	%xmm7, %xmm5
	movapd	%xmm7, %xmm9
	movapd	%xmm8, %xmm11
	mulsd	%xmm7, %xmm5
	movapd	%xmm14, %xmm0
.L15:
.L26:
.L27:
.L28:
	addsd	%xmm15, %xmm2
	comisd	.LC4(%rip), %xmm2
	addsd	%xmm13, %xmm6
	addsd	%xmm12, %xmm5
	addsd	48(%rsp), %xmm1
	seta	%r10b
	comisd	.LC4(%rip), %xmm6
	movl	%r10d, %esi
	seta	%r8b
	comisd	.LC4(%rip), %xmm5
	seta	%dl
	comisd	.LC4(%rip), %xmm1
	seta	%bl
	andl	%eax, %esi
	xorl	$1, %r10d
	xorl	$1, %esi
	andl	%eax, %r10d
	andl	%esi, %r13d
	movl	%r8d, %esi
	xorl	$1, %r8d
	andl	%ecx, %esi
	andl	%ecx, %r8d
	xorl	$1, %esi
	andl	%esi, %r14d
	movl	%edx, %esi
	xorl	$1, %edx
	andl	%r9d, %esi
	andl	%r9d, %edx
	xorl	$1, %esi
	andl	%esi, %r15d
	movl	%ebx, %esi
	xorl	$1, %ebx
	andl	%r11d, %esi
	xorl	$1, %esi
	andb	%sil, 87(%rsp)
	cmpb	$1, %r10b
	sbbq	$-1, %rdi
	cmpb	$1, %r8b
	sbbq	$-1, %rbp
	cmpb	$1, %dl
	sbbq	$-1, %r12
	andb	%bl, %r11b
	je	.L6
	addq	$1, 64(%rsp)
	cmpq	$49, 64(%rsp)
	setle	%r11b
	cmpq	$49, %rdi
	setle	%al
	andl	%r10d, %eax
	cmpq	$49, %rbp
	setle	%cl
	andl	%r8d, %ecx
	cmpq	$49, %r12
	setle	%r9b
	andl	%edx, %r9d
	movl	%ecx, %edx
	orl	%eax, %edx
	orb	%r9b, %dl
	jne	.L5
	testb	%r11b, %r11b
	jne	.L5
.L29:
	testb	%r13b, %r13b
	je	.L10
	movq	120(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 120(%rsp)
.L10:
	testb	%r14b, %r14b
	je	.L33
	movq	120(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 120(%rsp)
.L33:
	testb	%r15b, %r15b
	je	.L36
	movq	120(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 120(%rsp)
.L36:
	cmpb	$0, 87(%rsp)
	je	.L39
	movq	120(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 120(%rsp)
.L39:
	addq	$4, 128(%rsp)
	cmpq	$4000, 128(%rsp)
	jne	.L3
	movq	136(%rsp), %rax
	addq	$1, %rax
	cmpq	$4000, %rax
	jne	.L2
	movq	120(%rsp), %rbp
	leaq	144(%rsp), %rcx
	call	brine_sb_init
	leaq	144(%rsp), %rcx
	movq	%rbp, %rdx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	144(%rsp), %rcx
	call	brine_sb_cat
	leaq	144(%rsp), %rcx
	call	brine_out_sb
	call	brine_rt_shutdown
	nop
	movaps	176(%rsp), %xmm6
	movaps	192(%rsp), %xmm7
	xorl	%eax, %eax
	movaps	208(%rsp), %xmm8
	movaps	224(%rsp), %xmm9
	movaps	240(%rsp), %xmm10
	movaps	256(%rsp), %xmm11
	movaps	272(%rsp), %xmm12
	movaps	288(%rsp), %xmm13
	movaps	304(%rsp), %xmm14
	movaps	320(%rsp), %xmm15
	addq	$344, %rsp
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
.L6:
.L7:
	cmpq	$49, %rdi
	setle	%al
	andl	%r10d, %eax
	cmpq	$49, %rbp
	setle	%cl
	movl	%eax, %ebx
	andl	%r8d, %ecx
	cmpq	$49, %r12
	setle	%r9b
	andl	%edx, %r9d
	orb	%cl, %bl
	jne	.L5
	testb	%r9b, %r9b
	jne	.L5
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L75:
	testb	%cl, %cl
	jne	.L12
	testb	%r9b, %r9b
	je	.L80
	movapd	%xmm9, %xmm12
	addsd	%xmm9, %xmm12
	mulsd	72(%rsp), %xmm12
	addsd	40(%rsp), %xmm12
	movsd	%xmm12, 72(%rsp)
	mulsd	%xmm12, %xmm12
	testb	%r11b, %r11b
	jne	.L17
.L67:
	movapd	%xmm7, %xmm5
	movapd	%xmm7, %xmm9
	mulsd	%xmm7, %xmm5
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L76:
	testb	%r9b, %r9b
	jne	.L16
	testb	%r11b, %r11b
	jne	.L17
	movsd	56(%rsp), %xmm10
	movapd	%xmm10, %xmm2
	mulsd	%xmm10, %xmm2
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L77:
	testb	%r11b, %r11b
	jne	.L17
	testb	%al, %al
	je	.L19
	movsd	56(%rsp), %xmm10
	movapd	%xmm8, %xmm6
	movapd	%xmm8, %xmm11
	mulsd	%xmm8, %xmm6
	movapd	%xmm10, %xmm2
	mulsd	%xmm10, %xmm2
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L21:
	testb	%al, %al
	je	.L73
	movsd	56(%rsp), %xmm5
	movapd	%xmm5, %xmm2
	movapd	%xmm5, %xmm10
	mulsd	%xmm5, %xmm2
.L73:
	testb	%cl, %cl
	je	.L67
	movapd	%xmm8, %xmm6
	movapd	%xmm7, %xmm5
	movapd	%xmm7, %xmm9
	mulsd	%xmm8, %xmm6
	movapd	%xmm8, %xmm11
	mulsd	%xmm7, %xmm5
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L78:
	testb	%cl, %cl
	je	.L23
	movapd	%xmm8, %xmm6
	mulsd	%xmm8, %xmm6
	testb	%r9b, %r9b
	jne	.L71
.L48:
	movapd	%xmm8, %xmm11
.L70:
	movapd	%xmm14, %xmm0
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L79:
	testb	%r9b, %r9b
	je	.L47
	movapd	%xmm7, %xmm5
	movapd	%xmm0, %xmm10
	movapd	%xmm7, %xmm9
	mulsd	%xmm7, %xmm5
	movapd	%xmm14, %xmm0
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L23:
	testb	%r9b, %r9b
	je	.L70
	movapd	%xmm7, %xmm5
	movapd	%xmm7, %xmm9
	movapd	%xmm14, %xmm0
	mulsd	%xmm7, %xmm5
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L47:
	movapd	%xmm0, %xmm10
	movapd	%xmm14, %xmm0
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L80:
	testb	%r11b, %r11b
	je	.L15
	addsd	%xmm0, %xmm0
	mulsd	32(%rsp), %xmm0
	subsd	48(%rsp), %xmm1
	addsd	40(%rsp), %xmm0
	movsd	112(%rsp), %xmm7
	addsd	%xmm1, %xmm7
	movsd	%xmm0, 32(%rsp)
	mulsd	%xmm0, %xmm0
	movapd	%xmm7, %xmm1
	mulsd	%xmm7, %xmm1
	movsd	%xmm0, 48(%rsp)
	movapd	%xmm7, %xmm0
	jmp	.L15
.L32:
	leaq	br_c1f081283c9b6417f(%rip), %rdx
	leaq	.LC5(%rip), %rcx
	call	brine_panic_ovf
	.p2align 4,,10
	.p2align 3
.L19:
	movapd	%xmm8, %xmm6
	movapd	%xmm8, %xmm11
	mulsd	%xmm8, %xmm6
	jmp	.L15
	.seh_endproc
	.data
br_caf63c74c8601c8dd:
	.ascii "\12\0"
br_c1f081283c9b6417f:
	.ascii "bench/mandelbrot.br:23:17\0"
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
	.long	1073217536
	.align 8
.LC4:
	.long	0
	.long	1074790400
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r1) 16.2.0"
	.def	brine_rt_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_init;	.scl	2;	.type	32;	.endef
	.def	brine_sb_i64;	.scl	2;	.type	32;	.endef
	.def	brine_sb_cat;	.scl	2;	.type	32;	.endef
	.def	brine_out_sb;	.scl	2;	.type	32;	.endef
	.def	brine_rt_shutdown;	.scl	2;	.type	32;	.endef
	.def	brine_panic_ovf;	.scl	2;	.type	32;	.endef
