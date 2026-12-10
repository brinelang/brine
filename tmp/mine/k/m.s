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
	subq	$360, %rsp
	.seh_stackalloc	360
	movaps	%xmm6, 192(%rsp)
	.seh_savexmm	%xmm6, 192
	movaps	%xmm7, 208(%rsp)
	.seh_savexmm	%xmm7, 208
	movaps	%xmm8, 224(%rsp)
	.seh_savexmm	%xmm8, 224
	movaps	%xmm9, 240(%rsp)
	.seh_savexmm	%xmm9, 240
	movaps	%xmm10, 256(%rsp)
	.seh_savexmm	%xmm10, 256
	movaps	%xmm11, 272(%rsp)
	.seh_savexmm	%xmm11, 272
	movaps	%xmm12, 288(%rsp)
	.seh_savexmm	%xmm12, 288
	movaps	%xmm13, 304(%rsp)
	.seh_savexmm	%xmm13, 304
	movaps	%xmm14, 320(%rsp)
	.seh_savexmm	%xmm14, 320
	movaps	%xmm15, 336(%rsp)
	.seh_savexmm	%xmm15, 336
	.seh_endprologue
	xorl	%ebp, %ebp
	movl	%ecx, %ebx
	movq	%rdx, %rsi
	call	__main
	movq	%rsi, %rdx
	movl	%ebx, %ecx
	call	brine_rt_init
	movq	%rbp, 136(%rsp)
	xorl	%eax, %eax
.L2:
	pxor	%xmm0, %xmm0
	movq	%rax, 152(%rsp)
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	divsd	.LC1(%rip), %xmm0
	subsd	.LC2(%rip), %xmm0
	movq	$0, 144(%rsp)
	movsd	%xmm0, 56(%rsp)
.L3:
	pxor	%xmm0, %xmm0
	movb	$1, 79(%rsp)
	pxor	%xmm1, %xmm1
	xorl	%r12d, %r12d
	movq	144(%rsp), %rdi
	movl	$1, %r15d
	movapd	%xmm1, %xmm8
	movq	$0x000000000, 64(%rsp)
	movq	$0, 48(%rsp)
	movl	$1, %r14d
	movapd	%xmm1, %xmm9
	movapd	%xmm1, %xmm11
	cvtsi2sdq	%rdi, %xmm0
	addsd	%xmm0, %xmm0
	leaq	1(%rdi), %rax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm1, 104(%rsp)
	xorl	%ebp, %ebp
	movapd	%xmm1, %xmm10
	movl	$1, %r13d
	movl	$1, %r11d
	movl	$1, %r9d
	movl	$1, %ecx
	movapd	%xmm1, %xmm14
	movapd	%xmm1, %xmm13
	movapd	%xmm1, %xmm12
	movsd	%xmm1, 40(%rsp)
	movsd	%xmm0, 80(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	leaq	2(%rdi), %rax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm1, 112(%rsp)
	movsd	%xmm0, 88(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	leaq	3(%rdi), %rax
	xorl	%edi, %edi
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm0, 96(%rsp)
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	movl	$1, %eax
	divsd	.LC1(%rip), %xmm0
	subsd	.LC3(%rip), %xmm0
	movsd	%xmm0, 128(%rsp)
	.p2align 4
	.p2align 3
.L5:
	movapd	%xmm10, %xmm2
	movapd	%xmm11, %xmm15
	movapd	%xmm9, %xmm3
	mulsd	%xmm10, %xmm2
	movapd	%xmm1, %xmm0
	mulsd	%xmm11, %xmm15
	mulsd	%xmm9, %xmm3
	mulsd	%xmm1, %xmm0
	movapd	%xmm2, %xmm4
	movapd	%xmm15, %xmm6
	subsd	%xmm14, %xmm4
	addsd	80(%rsp), %xmm4
	movapd	%xmm3, %xmm5
	subsd	%xmm13, %xmm6
	addsd	88(%rsp), %xmm6
	subsd	%xmm12, %xmm5
	addsd	96(%rsp), %xmm5
	testb	%al, %al
	jne	.L11
	testb	%cl, %cl
	jne	.L12
	testb	%r9b, %r9b
	jne	.L13
	testb	%r11b, %r11b
	je	.L15
	addsd	%xmm1, %xmm1
	mulsd	64(%rsp), %xmm1
	movsd	56(%rsp), %xmm5
	movapd	%xmm0, %xmm4
	subsd	40(%rsp), %xmm4
	addsd	128(%rsp), %xmm4
	movapd	%xmm4, %xmm0
	addsd	%xmm1, %xmm5
	mulsd	%xmm4, %xmm0
	movapd	%xmm4, %xmm1
	movsd	%xmm5, 64(%rsp)
	mulsd	%xmm5, %xmm5
	movsd	%xmm5, 40(%rsp)
	.p2align 4
	.p2align 3
.L15:
.L26:
.L27:
.L28:
	addsd	%xmm14, %xmm2
	comisd	.LC4(%rip), %xmm2
	addsd	%xmm13, %xmm15
	addsd	%xmm12, %xmm3
	addsd	40(%rsp), %xmm0
	seta	%r10b
	comisd	.LC4(%rip), %xmm15
	movl	%r10d, %esi
	seta	%r8b
	comisd	.LC4(%rip), %xmm3
	seta	%dl
	comisd	.LC4(%rip), %xmm0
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
	andb	%sil, 79(%rsp)
	cmpb	$1, %r10b
	sbbq	$-1, %rdi
	cmpb	$1, %r8b
	sbbq	$-1, %rbp
	cmpb	$1, %dl
	sbbq	$-1, %r12
	andb	%bl, %r11b
	je	.L6
	addq	$1, 48(%rsp)
	cmpq	$49, 48(%rsp)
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
	movq	136(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 136(%rsp)
.L10:
	testb	%r14b, %r14b
	je	.L33
	movq	136(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 136(%rsp)
.L33:
	testb	%r15b, %r15b
	je	.L36
	movq	136(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 136(%rsp)
.L36:
	cmpb	$0, 79(%rsp)
	je	.L39
	movq	136(%rsp), %rax
	addq	$1, %rax
	jo	.L32
	movq	%rax, 136(%rsp)
.L39:
	addq	$4, 144(%rsp)
	cmpq	$4000, 144(%rsp)
	jne	.L3
	movq	152(%rsp), %rax
	addq	$1, %rax
	cmpq	$4000, %rax
	jne	.L2
	movq	136(%rsp), %rbp
	leaq	160(%rsp), %rcx
	call	brine_sb_init
	leaq	160(%rsp), %rcx
	movq	%rbp, %rdx
	call	brine_sb_i64
	movl	$1, %r8d
	leaq	br_caf63c74c8601c8dd(%rip), %rdx
	leaq	160(%rsp), %rcx
	call	brine_sb_cat
	leaq	160(%rsp), %rcx
	call	brine_out_sb
	call	brine_rt_shutdown
	nop
	movaps	192(%rsp), %xmm6
	movaps	208(%rsp), %xmm7
	xorl	%eax, %eax
	movaps	224(%rsp), %xmm8
	movaps	240(%rsp), %xmm9
	movaps	256(%rsp), %xmm10
	movaps	272(%rsp), %xmm11
	movaps	288(%rsp), %xmm12
	movaps	304(%rsp), %xmm13
	movaps	320(%rsp), %xmm14
	movaps	336(%rsp), %xmm15
	addq	$360, %rsp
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
.L12:
	movapd	%xmm11, %xmm13
	movsd	112(%rsp), %xmm7
	addsd	%xmm11, %xmm13
	mulsd	%xmm13, %xmm7
	addsd	56(%rsp), %xmm7
	movsd	%xmm7, 112(%rsp)
	mulsd	%xmm7, %xmm7
	movapd	%xmm7, %xmm13
	testb	%r9b, %r9b
	jne	.L16
	testb	%r11b, %r11b
	jne	.L17
	testb	%al, %al
	jne	.L74
	movapd	%xmm6, %xmm15
	movapd	%xmm6, %xmm11
	mulsd	%xmm6, %xmm15
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L11:
	movapd	%xmm10, %xmm14
	addsd	%xmm10, %xmm14
	mulsd	104(%rsp), %xmm14
	addsd	56(%rsp), %xmm14
	movsd	%xmm14, 104(%rsp)
	mulsd	%xmm14, %xmm14
	testb	%cl, %cl
	jne	.L12
	testb	%r9b, %r9b
	jne	.L16
	testb	%r11b, %r11b
	jne	.L17
	movapd	%xmm4, %xmm2
	movapd	%xmm4, %xmm10
	mulsd	%xmm4, %xmm2
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L17:
	addsd	%xmm1, %xmm1
	mulsd	64(%rsp), %xmm1
	subsd	40(%rsp), %xmm0
	addsd	128(%rsp), %xmm0
	addsd	56(%rsp), %xmm1
	movapd	%xmm1, %xmm7
	movsd	%xmm0, 120(%rsp)
	movapd	%xmm0, %xmm1
	movsd	%xmm7, 64(%rsp)
	mulsd	%xmm7, %xmm7
	mulsd	%xmm0, %xmm0
	movsd	%xmm7, 40(%rsp)
	testb	%al, %al
	je	.L75
	movapd	%xmm4, %xmm2
	mulsd	%xmm4, %xmm2
	testb	%cl, %cl
	jne	.L24
	testb	%r9b, %r9b
	je	.L71
	movapd	%xmm5, %xmm3
	movsd	120(%rsp), %xmm1
	movapd	%xmm5, %xmm9
	movapd	%xmm4, %xmm10
	mulsd	%xmm5, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L16:
	movapd	%xmm9, %xmm12
	addsd	%xmm9, %xmm12
	mulsd	%xmm12, %xmm8
	addsd	56(%rsp), %xmm8
	movapd	%xmm8, %xmm12
	mulsd	%xmm8, %xmm12
	testb	%r11b, %r11b
	jne	.L17
	testb	%al, %al
	je	.L20
	movapd	%xmm4, %xmm2
	mulsd	%xmm4, %xmm2
	testb	%cl, %cl
	jne	.L25
	movapd	%xmm5, %xmm3
	movapd	%xmm5, %xmm9
	movapd	%xmm4, %xmm10
	mulsd	%xmm5, %xmm3
	jmp	.L15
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
	je	.L23
	movapd	%xmm6, %xmm15
	mulsd	%xmm6, %xmm15
	testb	%r9b, %r9b
	jne	.L70
	movsd	120(%rsp), %xmm1
	movapd	%xmm6, %xmm11
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L24:
	movapd	%xmm6, %xmm15
	mulsd	%xmm6, %xmm15
	testb	%r9b, %r9b
	je	.L48
	movapd	%xmm5, %xmm3
	movsd	120(%rsp), %xmm1
	movapd	%xmm5, %xmm9
	movapd	%xmm6, %xmm11
	mulsd	%xmm5, %xmm3
	movapd	%xmm4, %xmm10
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L20:
	testb	%cl, %cl
	je	.L67
	movapd	%xmm6, %xmm15
	mulsd	%xmm6, %xmm15
.L70:
	movapd	%xmm5, %xmm3
	movapd	%xmm5, %xmm9
	movapd	%xmm6, %xmm11
	mulsd	%xmm5, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L48:
	movapd	%xmm6, %xmm11
.L71:
	movapd	%xmm4, %xmm10
.L72:
	movsd	120(%rsp), %xmm1
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L13:
	movapd	%xmm9, %xmm12
	addsd	%xmm9, %xmm12
	mulsd	%xmm12, %xmm8
	addsd	56(%rsp), %xmm8
	movapd	%xmm8, %xmm12
	mulsd	%xmm8, %xmm12
	testb	%r11b, %r11b
	jne	.L17
.L67:
	movapd	%xmm5, %xmm3
	movapd	%xmm5, %xmm9
	mulsd	%xmm5, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L25:
	movapd	%xmm6, %xmm15
	movapd	%xmm5, %xmm3
	movapd	%xmm5, %xmm9
	mulsd	%xmm6, %xmm15
	movapd	%xmm6, %xmm11
	movapd	%xmm4, %xmm10
	mulsd	%xmm5, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L23:
	testb	%r9b, %r9b
	je	.L72
	movapd	%xmm5, %xmm3
	movsd	120(%rsp), %xmm1
	movapd	%xmm5, %xmm9
	mulsd	%xmm5, %xmm3
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L74:
	movapd	%xmm4, %xmm2
	movapd	%xmm6, %xmm15
	movapd	%xmm6, %xmm11
	mulsd	%xmm4, %xmm2
	movapd	%xmm4, %xmm10
	mulsd	%xmm6, %xmm15
	jmp	.L15
.L32:
	leaq	br_c1f081283c9b6417f(%rip), %rdx
	leaq	.LC5(%rip), %rcx
	call	brine_panic_ovf
	nop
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
