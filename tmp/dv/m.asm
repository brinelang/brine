0000000140001760 <__brx_text>:
   140001760:	push   %rbp
   140001761:	push   %rbx
   140001762:	push   %rsi
   140001763:	push   %rdi
   140001764:	push   %r12
   140001766:	push   %r13
   140001768:	push   %r14
   14000176a:	push   %r15
   14000176c:	sub    $0x8,%rsp
   140001770:	lea    0x40(%rsp),%rbp
   140001775:	sub    $0x650,%rsp
   14000177c:	movups %xmm6,-0x5d0(%rbp)
   140001783:	movups %xmm7,-0x5e0(%rbp)
   14000178a:	movups %xmm8,-0x5f0(%rbp)
   140001792:	movups %xmm9,-0x600(%rbp)
   14000179a:	movups %xmm10,-0x610(%rbp)
   1400017a2:	movups %xmm11,-0x620(%rbp)
   1400017aa:	movups %xmm12,-0x630(%rbp)
   1400017b2:	movups %xmm13,-0x640(%rbp)
   1400017ba:	movups %xmm14,-0x650(%rbp)
   1400017c2:	movups %xmm15,-0x660(%rbp)
   1400017ca:	xorps  %xmm0,%xmm0
   1400017cd:	mov    $0xfa0,%eax
   1400017d2:	cvtsi2sd %rax,%xmm0
   1400017d7:	movsd  %xmm0,-0x70(%rbp)
   1400017dc:	movq   $0x0,-0x48(%rbp)
   1400017e4:	xor    %r8d,%r8d
   1400017e7:	xor    %esi,%esi
   1400017e9:	xor    %r12d,%r12d
   1400017ec:	xor    %r13d,%r13d
   1400017ef:	xor    %ebx,%ebx
   1400017f1:	jmp    140001e3c <__brx_text+0x6dc>
   1400017f6:	xorps  %xmm0,%xmm0
   1400017f9:	cvtsi2sdq -0x48(%rbp),%xmm0
   1400017ff:	movaps %xmm0,%xmm2
   140001802:	movsd  0x3c866(%rip),%xmm3        # 14003e070 <__brx_f0>
   14000180a:	mulsd  %xmm2,%xmm3
   14000180e:	movaps %xmm3,%xmm10
   140001812:	divsd  -0x70(%rbp),%xmm10
   140001818:	subsd  0x3c857(%rip),%xmm10        # 14003e078 <__brx_f1>
   140001821:	xor    %edi,%edi
   140001823:	mov    %r8,-0x88(%rbp)
   14000182a:	mov    %rsi,-0x90(%rbp)
   140001831:	mov    %r12,-0x98(%rbp)
   140001838:	mov    %r13,-0xa0(%rbp)
   14000183f:	mov    %rbx,-0xa8(%rbp)
   140001846:	jmp    140001d2b <__brx_text+0x5cb>
   14000184b:	mov    %rdi,%rax
   14000184e:	mov    %rax,%r8
   140001851:	mov    $0xfa0,%r9d
   140001857:	sub    %r8,%r9
   14000185a:	cmp    $0x4,%r9
   14000185e:	jb     140001d38 <__brx_text+0x5d8>
   140001864:	mov    %rdi,%r8
   140001867:	add    $0x1,%r8
   14000186b:	mov    %rdi,%r9
   14000186e:	add    $0x2,%r9
   140001872:	mov    %rdi,%rbx
   140001875:	add    $0x3,%rbx
   140001879:	xorps  %xmm0,%xmm0
   14000187c:	mov    %rdi,%rax
   14000187f:	cvtsi2sd %rax,%xmm0
   140001884:	movaps %xmm0,%xmm2
   140001887:	movsd  0x3c7e1(%rip),%xmm3        # 14003e070 <__brx_f0>
   14000188f:	mulsd  %xmm2,%xmm3
   140001893:	divsd  -0x70(%rbp),%xmm3
   140001898:	movaps %xmm3,%xmm0
   14000189b:	subsd  0x3c7dd(%rip),%xmm0        # 14003e080 <__brx_f2>
   1400018a3:	movsd  %xmm0,-0xd8(%rbp)
   1400018ab:	xorps  %xmm0,%xmm0
   1400018ae:	mov    %r8,%rax
   1400018b1:	cvtsi2sd %rax,%xmm0
   1400018b6:	movaps %xmm0,%xmm2
   1400018b9:	movsd  0x3c7af(%rip),%xmm3        # 14003e070 <__brx_f0>
   1400018c1:	mulsd  %xmm2,%xmm3
   1400018c5:	divsd  -0x70(%rbp),%xmm3
   1400018ca:	movaps %xmm3,%xmm0
   1400018cd:	subsd  0x3c7ab(%rip),%xmm0        # 14003e080 <__brx_f2>
   1400018d5:	movsd  %xmm0,-0xf8(%rbp)
   1400018dd:	xorps  %xmm0,%xmm0
   1400018e0:	mov    %r9,%rax
   1400018e3:	cvtsi2sd %rax,%xmm0
   1400018e8:	movaps %xmm0,%xmm2
   1400018eb:	movsd  0x3c77d(%rip),%xmm3        # 14003e070 <__brx_f0>
   1400018f3:	mulsd  %xmm2,%xmm3
   1400018f7:	divsd  -0x70(%rbp),%xmm3
   1400018fc:	movaps %xmm3,%xmm0
   1400018ff:	subsd  0x3c779(%rip),%xmm0        # 14003e080 <__brx_f2>
   140001907:	movsd  %xmm0,-0x118(%rbp)
   14000190f:	xorps  %xmm0,%xmm0
   140001912:	mov    %rbx,%rax
   140001915:	cvtsi2sd %rax,%xmm0
   14000191a:	movaps %xmm0,%xmm2
   14000191d:	movsd  0x3c74b(%rip),%xmm3        # 14003e070 <__brx_f0>
   140001925:	mulsd  %xmm2,%xmm3
   140001929:	divsd  -0x70(%rbp),%xmm3
   14000192e:	movaps %xmm3,%xmm0
   140001931:	subsd  0x3c747(%rip),%xmm0        # 14003e080 <__brx_f2>
   140001939:	movsd  %xmm0,-0x138(%rbp)
   140001941:	mov    $0x1,%r8d
   140001947:	mov    $0x1,%r9d
   14000194d:	mov    $0x1,%ebx
   140001952:	mov    $0x1,%esi
   140001957:	movsd  0x3c729(%rip),%xmm2        # 14003e088 <__brx_f3>
   14000195f:	movsd  0x3c721(%rip),%xmm3        # 14003e088 <__brx_f3>
   140001967:	movsd  0x3c719(%rip),%xmm4        # 14003e088 <__brx_f3>
   14000196f:	movsd  0x3c711(%rip),%xmm5        # 14003e088 <__brx_f3>
   140001977:	movsd  0x3c709(%rip),%xmm6        # 14003e088 <__brx_f3>
   14000197f:	movsd  0x3c701(%rip),%xmm7        # 14003e088 <__brx_f3>
   140001987:	movsd  0x3c6f8(%rip),%xmm8        # 14003e088 <__brx_f3>
   140001990:	movsd  0x3c6ef(%rip),%xmm9        # 14003e088 <__brx_f3>
   140001999:	xor    %r12d,%r12d
   14000199c:	xor    %r13d,%r13d
   14000199f:	xor    %r14d,%r14d
   1400019a2:	xor    %r15d,%r15d
   1400019a5:	movq   $0x1,-0x180(%rbp)
   1400019b0:	movq   $0x1,-0x188(%rbp)
   1400019bb:	movq   $0x1,-0x190(%rbp)
   1400019c6:	movq   $0x1,-0x198(%rbp)
   1400019d1:	jmp    140001c1a <__brx_text+0x4ba>
   1400019d6:	movaps %xmm2,%xmm11
   1400019da:	mulsd  %xmm2,%xmm11
   1400019df:	movaps %xmm6,%xmm12
   1400019e3:	mulsd  %xmm6,%xmm12
   1400019e8:	subsd  %xmm12,%xmm11
   1400019ed:	addsd  -0xd8(%rbp),%xmm11
   1400019f6:	movaps %xmm3,%xmm12
   1400019fa:	mulsd  %xmm3,%xmm12
   1400019ff:	movaps %xmm7,%xmm13
   140001a03:	mulsd  %xmm7,%xmm13
   140001a08:	subsd  %xmm13,%xmm12
   140001a0d:	addsd  -0xf8(%rbp),%xmm12
   140001a16:	movaps %xmm4,%xmm13
   140001a1a:	mulsd  %xmm4,%xmm13
   140001a1f:	movaps %xmm8,%xmm14
   140001a23:	mulsd  %xmm8,%xmm14
   140001a28:	subsd  %xmm14,%xmm13
   140001a2d:	addsd  -0x118(%rbp),%xmm13
   140001a36:	movaps %xmm5,%xmm14
   140001a3a:	mulsd  %xmm5,%xmm14
   140001a3f:	movaps %xmm9,%xmm15
   140001a43:	mulsd  %xmm9,%xmm15
   140001a48:	subsd  %xmm15,%xmm14
   140001a4d:	addsd  -0x138(%rbp),%xmm14
   140001a56:	movsd  0x3c611(%rip),%xmm15        # 14003e070 <__brx_f0>
   140001a5f:	mulsd  %xmm2,%xmm15
   140001a64:	mulsd  %xmm6,%xmm15
   140001a69:	addsd  %xmm10,%xmm15
   140001a6e:	test   %r8b,%r8b
   140001a71:	je     140001eec <__brx_text+0x78c>
   140001a77:	movaps %xmm15,%xmm6
   140001a7b:	jmp    140001eec <__brx_text+0x78c>
   140001a80:	movaps %xmm15,%xmm7
   140001a84:	jmp    140001f0d <__brx_text+0x7ad>
   140001a89:	movaps %xmm15,%xmm8
   140001a8d:	jmp    140001f2d <__brx_text+0x7cd>
   140001a92:	movaps %xmm15,%xmm9
   140001a96:	jmp    140001f4e <__brx_text+0x7ee>
   140001a9b:	movaps %xmm11,%xmm2
   140001a9f:	jmp    140001f57 <__brx_text+0x7f7>
   140001aa4:	movaps %xmm12,%xmm3
   140001aa8:	jmp    140001f60 <__brx_text+0x800>
   140001aad:	movaps %xmm13,%xmm4
   140001ab1:	jmp    140001f68 <__brx_text+0x808>
   140001ab6:	movaps %xmm14,%xmm5
   140001aba:	jmp    140001f71 <__brx_text+0x811>
   140001abf:	movq   $0x0,-0x398(%rbp)
   140001aca:	jmp    140002084 <__brx_text+0x924>
   140001acf:	movq   $0x0,-0x3a0(%rbp)
   140001ada:	jmp    14000209f <__brx_text+0x93f>
   140001adf:	movq   $0x0,-0x3a8(%rbp)
   140001aea:	jmp    1400020ba <__brx_text+0x95a>
   140001aef:	movq   $0x0,-0x3b0(%rbp)
   140001afa:	mov    -0x318(%rbp),%rax
   140001b01:	xor    $0x1,%eax
   140001b04:	mov    %rax,-0x3b8(%rbp)
   140001b0b:	mov    %r8,%rax
   140001b0e:	and    -0x3b8(%rbp),%rax
   140001b15:	mov    %rax,-0x3c0(%rbp)
   140001b1c:	mov    -0x340(%rbp),%rax
   140001b23:	xor    $0x1,%eax
   140001b26:	mov    %rax,-0x3c8(%rbp)
   140001b2d:	mov    %r9,%rax
   140001b30:	and    -0x3c8(%rbp),%rax
   140001b37:	mov    %rax,-0x3d0(%rbp)
   140001b3e:	mov    -0x368(%rbp),%rax
   140001b45:	xor    $0x1,%eax
   140001b48:	mov    %rax,-0x3d8(%rbp)
   140001b4f:	mov    %rbx,%rax
   140001b52:	and    -0x3d8(%rbp),%rax
   140001b59:	mov    %rax,-0x3e0(%rbp)
   140001b60:	mov    -0x390(%rbp),%rax
   140001b67:	xor    $0x1,%eax
   140001b6a:	mov    %rax,-0x3e8(%rbp)
   140001b71:	mov    %rsi,%rax
   140001b74:	and    -0x3e8(%rbp),%rax
   140001b7b:	mov    %rax,-0x3f0(%rbp)
   140001b82:	and    -0x3c0(%rbp),%r8
   140001b89:	and    -0x3d0(%rbp),%r9
   140001b90:	and    -0x3e0(%rbp),%rbx
   140001b97:	and    -0x3f0(%rbp),%rsi
   140001b9e:	test   %r8b,%r8b
   140001ba1:	je     1400020da <__brx_text+0x97a>
   140001ba7:	add    $0x1,%r12
   140001bab:	jmp    1400020da <__brx_text+0x97a>
   140001bb0:	add    $0x1,%r13
   140001bb4:	jmp    1400020e3 <__brx_text+0x983>
   140001bb9:	add    $0x1,%r14
   140001bbd:	jmp    1400020eb <__brx_text+0x98b>
   140001bc2:	add    $0x1,%r15
   140001bc6:	mov    -0x3c0(%rbp),%r8
   140001bcd:	mov    -0x3d0(%rbp),%r9
   140001bd4:	mov    -0x3e0(%rbp),%rbx
   140001bdb:	mov    -0x3f0(%rbp),%rsi
   140001be2:	mov    -0x398(%rbp),%rax
   140001be9:	mov    %rax,-0x180(%rbp)
   140001bf0:	mov    -0x3a0(%rbp),%rax
   140001bf7:	mov    %rax,-0x188(%rbp)
   140001bfe:	mov    -0x3a8(%rbp),%rax
   140001c05:	mov    %rax,-0x190(%rbp)
   140001c0c:	mov    -0x3b0(%rbp),%rax
   140001c13:	mov    %rax,-0x198(%rbp)
   140001c1a:	cmp    $0x32,%r12
   140001c1e:	setl   %al
   140001c21:	movzbl %al,%eax
   140001c24:	and    %rax,%r8
   140001c27:	cmp    $0x32,%r13
   140001c2b:	setl   %al
   140001c2e:	movzbl %al,%eax
   140001c31:	and    %rax,%r9
   140001c34:	cmp    $0x32,%r14
   140001c38:	setl   %al
   140001c3b:	movzbl %al,%eax
   140001c3e:	and    %rax,%rbx
   140001c41:	cmp    $0x32,%r15
   140001c45:	setl   %al
   140001c48:	movzbl %al,%eax
   140001c4b:	and    %rax,%rsi
   140001c4e:	mov    %r8,%rax
   140001c51:	or     %r9,%rax
   140001c54:	or     %rbx,%rax
   140001c57:	or     %rsi,%rax
   140001c5a:	test   %al,%al
   140001c5c:	jne    1400019d6 <__brx_text+0x276>
   140001c62:	cmpb   $0x0,-0x180(%rbp)
   140001c69:	je     1400020f9 <__brx_text+0x999>
   140001c6f:	mov    $0x1,%r12d
   140001c75:	mov    $0x1,%r8d
   140001c7b:	jmp    140002103 <__brx_text+0x9a3>
   140001c80:	mov    $0x1,%r13d
   140001c86:	mov    $0x1,%r9d
   140001c8c:	jmp    14000211a <__brx_text+0x9ba>
   140001c91:	mov    $0x1,%r14d
   140001c97:	mov    $0x1,%ebx
   140001c9c:	jmp    140002131 <__brx_text+0x9d1>
   140001ca1:	mov    $0x1,%r15d
   140001ca7:	mov    $0x1,%esi
   140001cac:	test   %r12b,%r12b
   140001caf:	je     14000214d <__brx_text+0x9ed>
   140001cb5:	mov    -0xa8(%rbp),%rax
   140001cbc:	add    %r8,%rax
   140001cbf:	jo     140002186 <__brx_text+0xa26>
   140001cc5:	mov    %rax,%r12
   140001cc8:	jmp    140002154 <__brx_text+0x9f4>
   140001ccd:	mov    %r12,%rax
   140001cd0:	add    %r9,%rax
   140001cd3:	jo     14000219c <__brx_text+0xa3c>
   140001cd9:	mov    %rax,%r12
   140001cdc:	jmp    14000215d <__brx_text+0x9fd>
   140001ce1:	mov    %r12,%rax
   140001ce4:	add    %rbx,%rax
   140001ce7:	jo     1400021b2 <__brx_text+0xa52>
   140001ced:	mov    %rax,%r12
   140001cf0:	jmp    140002166 <__brx_text+0xa06>
   140001cf5:	mov    %r12,%rax
   140001cf8:	add    %rsi,%rax
   140001cfb:	jo     1400021c8 <__brx_text+0xa68>
   140001d01:	mov    %rax,%r12
   140001d04:	add    $0x4,%rdi
   140001d08:	mov    %r8,-0x88(%rbp)
   140001d0f:	mov    %r9,-0x90(%rbp)
   140001d16:	mov    %rbx,-0x98(%rbp)
   140001d1d:	mov    %rsi,-0xa0(%rbp)
   140001d24:	mov    %r12,-0xa8(%rbp)
   140001d2b:	cmp    $0xfa0,%rdi
   140001d32:	jl     14000184b <__brx_text+0xeb>
   140001d38:	mov    %rdi,%r8
   140001d3b:	mov    -0xa8(%rbp),%r9
   140001d42:	jmp    140001e04 <__brx_text+0x6a4>
   140001d47:	xorps  %xmm0,%xmm0
   140001d4a:	mov    %r8,%rax
   140001d4d:	cvtsi2sd %rax,%xmm0
   140001d52:	movaps %xmm0,%xmm2
   140001d55:	movsd  0x3c313(%rip),%xmm3        # 14003e070 <__brx_f0>
   140001d5d:	mulsd  %xmm2,%xmm3
   140001d61:	divsd  -0x70(%rbp),%xmm3
   140001d66:	movaps %xmm3,%xmm5
   140001d69:	subsd  0x3c30f(%rip),%xmm5        # 14003e080 <__brx_f2>
   140001d71:	movsd  0x3c30f(%rip),%xmm2        # 14003e088 <__brx_f3>
   140001d79:	movsd  0x3c307(%rip),%xmm3        # 14003e088 <__brx_f3>
   140001d81:	xor    %ebx,%ebx
   140001d83:	jmp    140001de4 <__brx_text+0x684>
   140001d88:	movaps %xmm2,%xmm4
   140001d8b:	mulsd  %xmm2,%xmm4
   140001d8f:	movaps %xmm3,%xmm6
   140001d92:	mulsd  %xmm3,%xmm6
   140001d96:	subsd  %xmm6,%xmm4
   140001d9a:	addsd  %xmm5,%xmm4
   140001d9e:	movsd  0x3c2ca(%rip),%xmm6        # 14003e070 <__brx_f0>
   140001da6:	mulsd  %xmm2,%xmm6
   140001daa:	mulsd  %xmm3,%xmm6
   140001dae:	movaps %xmm6,%xmm3
   140001db1:	addsd  %xmm10,%xmm3
   140001db6:	movaps %xmm4,%xmm2
   140001db9:	mulsd  %xmm4,%xmm2
   140001dbd:	movaps %xmm3,%xmm6
   140001dc0:	mulsd  %xmm3,%xmm6
   140001dc4:	addsd  %xmm6,%xmm2
   140001dc8:	ucomisd 0x3c2c0(%rip),%xmm2        # 14003e090 <__brx_f4>
   140001dd0:	jbe    140001ddd <__brx_text+0x67d>
   140001dd6:	xor    %ebx,%ebx
   140001dd8:	jmp    140002179 <__brx_text+0xa19>
   140001ddd:	add    $0x1,%rbx
   140001de1:	movaps %xmm4,%xmm2
   140001de4:	cmp    $0x32,%rbx
   140001de8:	jge    140002174 <__brx_text+0xa14>
   140001dee:	jmp    140001d88 <__brx_text+0x628>
   140001df0:	mov    %r9,%rax
   140001df3:	add    $0x1,%rax
   140001df7:	jo     1400021de <__brx_text+0xa7e>
   140001dfd:	mov    %rax,%r9
   140001e00:	add    $0x1,%r8
   140001e04:	cmp    $0xfa0,%r8
   140001e0b:	jl     140001d47 <__brx_text+0x5e7>
   140001e11:	mov    -0x48(%rbp),%r8
   140001e15:	add    $0x1,%r8
   140001e19:	mov    %r8,-0x48(%rbp)
   140001e1d:	mov    -0x88(%rbp),%r8
   140001e24:	mov    -0x90(%rbp),%rsi
   140001e2b:	mov    -0x98(%rbp),%r12
   140001e32:	mov    -0xa0(%rbp),%r13
   140001e39:	mov    %r9,%rbx
   140001e3c:	mov    -0x48(%rbp),%rax
   140001e40:	cmp    $0xfa0,%rax
   140001e47:	jl     1400017f6 <__brx_text+0x96>
   140001e4d:	lea    -0x5c0(%rbp),%rcx
   140001e54:	call   140018dc0 <brine_sb_init>
   140001e59:	lea    -0x5c0(%rbp),%rcx
   140001e60:	mov    %rbx,%rdx
   140001e63:	call   14001a200 <brine_sb_i64>
   140001e68:	lea    -0x5c0(%rbp),%rcx
   140001e6f:	lea    0x3c1f4(%rip),%rdx        # 14003e06a <br_caf63c74c8601c8dd>
   140001e76:	mov    $0x1,%r8d
   140001e7c:	call   140018e70 <brine_sb_cat>
   140001e81:	lea    -0x5c0(%rbp),%rcx
   140001e88:	call   14001dcb0 <brine_out_sb>
   140001e8d:	movups -0x5d0(%rbp),%xmm6
   140001e94:	movups -0x5e0(%rbp),%xmm7
   140001e9b:	movups -0x5f0(%rbp),%xmm8
   140001ea3:	movups -0x600(%rbp),%xmm9
   140001eab:	movups -0x610(%rbp),%xmm10
   140001eb3:	movups -0x620(%rbp),%xmm11
   140001ebb:	movups -0x630(%rbp),%xmm12
   140001ec3:	movups -0x640(%rbp),%xmm13
   140001ecb:	movups -0x650(%rbp),%xmm14
   140001ed3:	movups -0x660(%rbp),%xmm15
   140001edb:	lea    -0x38(%rbp),%rsp
   140001edf:	pop    %r15
   140001ee1:	pop    %r14
   140001ee3:	pop    %r13
   140001ee5:	pop    %r12
   140001ee7:	pop    %rdi
   140001ee8:	pop    %rsi
   140001ee9:	pop    %rbx
   140001eea:	pop    %rbp
   140001eeb:	ret
   140001eec:	movsd  0x3c17b(%rip),%xmm15        # 14003e070 <__brx_f0>
   140001ef5:	mulsd  %xmm3,%xmm15
   140001efa:	mulsd  %xmm7,%xmm15
   140001eff:	addsd  %xmm10,%xmm15
   140001f04:	test   %r9b,%r9b
   140001f07:	jne    140001a80 <__brx_text+0x320>
   140001f0d:	movsd  0x3c15a(%rip),%xmm15        # 14003e070 <__brx_f0>
   140001f16:	mulsd  %xmm4,%xmm15
   140001f1b:	mulsd  %xmm8,%xmm15
   140001f20:	addsd  %xmm10,%xmm15
   140001f25:	test   %bl,%bl
   140001f27:	jne    140001a89 <__brx_text+0x329>
   140001f2d:	movsd  0x3c13a(%rip),%xmm15        # 14003e070 <__brx_f0>
   140001f36:	mulsd  %xmm5,%xmm15
   140001f3b:	mulsd  %xmm9,%xmm15
   140001f40:	addsd  %xmm10,%xmm15
   140001f45:	test   %sil,%sil
   140001f48:	jne    140001a92 <__brx_text+0x332>
   140001f4e:	test   %r8b,%r8b
   140001f51:	jne    140001a9b <__brx_text+0x33b>
   140001f57:	test   %r9b,%r9b
   140001f5a:	jne    140001aa4 <__brx_text+0x344>
   140001f60:	test   %bl,%bl
   140001f62:	jne    140001aad <__brx_text+0x34d>
   140001f68:	test   %sil,%sil
   140001f6b:	jne    140001ab6 <__brx_text+0x356>
   140001f71:	movaps %xmm2,%xmm11
   140001f75:	mulsd  %xmm2,%xmm11
   140001f7a:	movaps %xmm6,%xmm12
   140001f7e:	mulsd  %xmm6,%xmm12
   140001f83:	addsd  %xmm12,%xmm11
   140001f88:	ucomisd 0x3c0ff(%rip),%xmm11        # 14003e090 <__brx_f4>
   140001f91:	seta   %al
   140001f94:	movzbl %al,%eax
   140001f97:	mov    %rax,-0x310(%rbp)
   140001f9e:	mov    %r8,%rax
   140001fa1:	and    -0x310(%rbp),%rax
   140001fa8:	mov    %rax,-0x318(%rbp)
   140001faf:	movaps %xmm3,%xmm11
   140001fb3:	mulsd  %xmm3,%xmm11
   140001fb8:	movaps %xmm7,%xmm12
   140001fbc:	mulsd  %xmm7,%xmm12
   140001fc1:	addsd  %xmm12,%xmm11
   140001fc6:	ucomisd 0x3c0c1(%rip),%xmm11        # 14003e090 <__brx_f4>
   140001fcf:	seta   %al
   140001fd2:	movzbl %al,%eax
   140001fd5:	mov    %rax,-0x338(%rbp)
   140001fdc:	mov    %r9,%rax
   140001fdf:	and    -0x338(%rbp),%rax
   140001fe6:	mov    %rax,-0x340(%rbp)
   140001fed:	movaps %xmm4,%xmm11
   140001ff1:	mulsd  %xmm4,%xmm11
   140001ff6:	movaps %xmm8,%xmm12
   140001ffa:	mulsd  %xmm8,%xmm12
   140001fff:	addsd  %xmm12,%xmm11
   140002004:	ucomisd 0x3c083(%rip),%xmm11        # 14003e090 <__brx_f4>
   14000200d:	seta   %al
   140002010:	movzbl %al,%eax
   140002013:	mov    %rax,-0x360(%rbp)
   14000201a:	mov    %rbx,%rax
   14000201d:	and    -0x360(%rbp),%rax
   140002024:	mov    %rax,-0x368(%rbp)
   14000202b:	movaps %xmm5,%xmm11
   14000202f:	mulsd  %xmm5,%xmm11
   140002034:	movaps %xmm9,%xmm12
   140002038:	mulsd  %xmm9,%xmm12
   14000203d:	addsd  %xmm12,%xmm11
   140002042:	ucomisd 0x3c045(%rip),%xmm11        # 14003e090 <__brx_f4>
   14000204b:	seta   %al
   14000204e:	movzbl %al,%eax
   140002051:	mov    %rax,-0x388(%rbp)
   140002058:	mov    %rsi,%rax
   14000205b:	and    -0x388(%rbp),%rax
   140002062:	mov    %rax,-0x390(%rbp)
   140002069:	cmpb   $0x0,-0x318(%rbp)
   140002070:	jne    140001abf <__brx_text+0x35f>
   140002076:	mov    -0x180(%rbp),%rax
   14000207d:	mov    %rax,-0x398(%rbp)
   140002084:	cmpb   $0x0,-0x340(%rbp)
   14000208b:	jne    140001acf <__brx_text+0x36f>
   140002091:	mov    -0x188(%rbp),%rax
   140002098:	mov    %rax,-0x3a0(%rbp)
   14000209f:	cmpb   $0x0,-0x368(%rbp)
   1400020a6:	jne    140001adf <__brx_text+0x37f>
   1400020ac:	mov    -0x190(%rbp),%rax
   1400020b3:	mov    %rax,-0x3a8(%rbp)
   1400020ba:	cmpb   $0x0,-0x390(%rbp)
   1400020c1:	jne    140001aef <__brx_text+0x38f>
   1400020c7:	mov    -0x198(%rbp),%rax
   1400020ce:	mov    %rax,-0x3b0(%rbp)
   1400020d5:	jmp    140001afa <__brx_text+0x39a>
   1400020da:	test   %r9b,%r9b
   1400020dd:	jne    140001bb0 <__brx_text+0x450>
   1400020e3:	test   %bl,%bl
   1400020e5:	jne    140001bb9 <__brx_text+0x459>
   1400020eb:	test   %sil,%sil
   1400020ee:	jne    140001bc2 <__brx_text+0x462>
   1400020f4:	jmp    140001bc6 <__brx_text+0x466>
   1400020f9:	xor    %r12d,%r12d
   1400020fc:	mov    -0x88(%rbp),%r8
   140002103:	cmpb   $0x0,-0x188(%rbp)
   14000210a:	jne    140001c80 <__brx_text+0x520>
   140002110:	xor    %r13d,%r13d
   140002113:	mov    -0x90(%rbp),%r9
   14000211a:	cmpb   $0x0,-0x190(%rbp)
   140002121:	jne    140001c91 <__brx_text+0x531>
   140002127:	xor    %r14d,%r14d
   14000212a:	mov    -0x98(%rbp),%rbx
   140002131:	cmpb   $0x0,-0x198(%rbp)
   140002138:	jne    140001ca1 <__brx_text+0x541>
   14000213e:	xor    %r15d,%r15d
   140002141:	mov    -0xa0(%rbp),%rsi
   140002148:	jmp    140001cac <__brx_text+0x54c>
   14000214d:	mov    -0xa8(%rbp),%r12
   140002154:	test   %r13b,%r13b
   140002157:	jne    140001ccd <__brx_text+0x56d>
   14000215d:	test   %r14b,%r14b
   140002160:	jne    140001ce1 <__brx_text+0x581>
   140002166:	test   %r15b,%r15b
   140002169:	jne    140001cf5 <__brx_text+0x595>
   14000216f:	jmp    140001d04 <__brx_text+0x5a4>
   140002174:	mov    $0x1,%ebx
   140002179:	test   %bl,%bl
   14000217b:	je     140001e00 <__brx_text+0x6a0>
   140002181:	jmp    140001df0 <__brx_text+0x690>
   140002186:	lea    0x3bec3(%rip),%r11        # 14003e050 <br_c1f081283c9b6417f>
   14000218d:	lea    0x3bf04(%rip),%rcx        # 14003e098 <__brx_ovf_addition>
   140002194:	mov    %r11,%rdx
   140002197:	call   14000ee10 <brine_panic_ovf>
   14000219c:	lea    0x3bead(%rip),%r11        # 14003e050 <br_c1f081283c9b6417f>
   1400021a3:	lea    0x3beee(%rip),%rcx        # 14003e098 <__brx_ovf_addition>
   1400021aa:	mov    %r11,%rdx
   1400021ad:	call   14000ee10 <brine_panic_ovf>
   1400021b2:	lea    0x3be97(%rip),%r11        # 14003e050 <br_c1f081283c9b6417f>
   1400021b9:	lea    0x3bed8(%rip),%rcx        # 14003e098 <__brx_ovf_addition>
   1400021c0:	mov    %r11,%rdx
   1400021c3:	call   14000ee10 <brine_panic_ovf>
   1400021c8:	lea    0x3be81(%rip),%r11        # 14003e050 <br_c1f081283c9b6417f>
   1400021cf:	lea    0x3bec2(%rip),%rcx        # 14003e098 <__brx_ovf_addition>
   1400021d6:	mov    %r11,%rdx
   1400021d9:	call   14000ee10 <brine_panic_ovf>
   1400021de:	lea    0x3be6b(%rip),%r11        # 14003e050 <br_c1f081283c9b6417f>
   1400021e5:	lea    0x3beac(%rip),%rcx        # 14003e098 <__brx_ovf_addition>
   1400021ec:	mov    %r11,%rdx
   1400021ef:	call   14000ee10 <brine_panic_ovf>
   1400021f4:	int3
   1400021f5:	int3
   1400021f6:	int3
   1400021f7:	int3
   1400021f8:	int3
   1400021f9:	int3
   1400021fa:	int3
   1400021fb:	int3
   1400021fc:	int3
   1400021fd:	int3
   1400021fe:	int3
   1400021ff:	int3

