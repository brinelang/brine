0000000140001760 <__brx_text>:
   140001760:	push   rbp
   140001761:	push   rbx
   140001762:	push   rsi
   140001763:	push   rdi
   140001764:	push   r12
   140001766:	push   r13
   140001768:	push   r14
   14000176a:	push   r15
   14000176c:	sub    rsp,0x8
   140001770:	lea    rbp,[rsp+0x40]
   140001775:	sub    rsp,0x650
   14000177c:	movups XMMWORD PTR [rbp-0x5d0],xmm6
   140001783:	movups XMMWORD PTR [rbp-0x5e0],xmm7
   14000178a:	movups XMMWORD PTR [rbp-0x5f0],xmm8
   140001792:	movups XMMWORD PTR [rbp-0x600],xmm9
   14000179a:	movups XMMWORD PTR [rbp-0x610],xmm10
   1400017a2:	movups XMMWORD PTR [rbp-0x620],xmm11
   1400017aa:	movups XMMWORD PTR [rbp-0x630],xmm12
   1400017b2:	movups XMMWORD PTR [rbp-0x640],xmm13
   1400017ba:	movups XMMWORD PTR [rbp-0x650],xmm14
   1400017c2:	movups XMMWORD PTR [rbp-0x660],xmm15
   1400017ca:	xorps  xmm0,xmm0
   1400017cd:	mov    eax,0xfa0
   1400017d2:	cvtsi2sd xmm0,rax
   1400017d7:	movsd  QWORD PTR [rbp-0x70],xmm0
   1400017dc:	mov    QWORD PTR [rbp-0x48],0x0
   1400017e4:	xor    r8d,r8d
   1400017e7:	xor    esi,esi
   1400017e9:	xor    r12d,r12d
   1400017ec:	xor    r13d,r13d
   1400017ef:	xor    ebx,ebx
   1400017f1:	jmp    140001e3f <__brx_text+0x6df>
   1400017f6:	xorps  xmm0,xmm0
   1400017f9:	cvtsi2sd xmm0,QWORD PTR [rbp-0x48]
   1400017ff:	movaps xmm2,xmm0
   140001802:	movsd  xmm3,QWORD PTR [rip+0x3c866]        # 14003e070 <__brx_f0>
   14000180a:	mulsd  xmm3,xmm2
   14000180e:	movaps xmm10,xmm3
   140001812:	divsd  xmm10,QWORD PTR [rbp-0x70]
   140001818:	subsd  xmm10,QWORD PTR [rip+0x3c857]        # 14003e078 <__brx_f1>
   140001821:	xor    edi,edi
   140001823:	mov    QWORD PTR [rbp-0x88],r8
   14000182a:	mov    QWORD PTR [rbp-0x90],rsi
   140001831:	mov    QWORD PTR [rbp-0x98],r12
   140001838:	mov    QWORD PTR [rbp-0xa0],r13
   14000183f:	mov    QWORD PTR [rbp-0xa8],rbx
   140001846:	jmp    140001d27 <__brx_text+0x5c7>
   14000184b:	mov    rax,rdi
   14000184e:	mov    r8,rax
   140001851:	mov    r9d,0xfa0
   140001857:	sub    r9,r8
   14000185a:	cmp    r9,0x4
   14000185e:	jb     140001d34 <__brx_text+0x5d4>
   140001864:	mov    r8,rdi
   140001867:	add    r8,0x1
   14000186b:	mov    r9,rdi
   14000186e:	add    r9,0x2
   140001872:	mov    rbx,rdi
   140001875:	add    rbx,0x3
   140001879:	xorps  xmm0,xmm0
   14000187c:	mov    rax,rdi
   14000187f:	cvtsi2sd xmm0,rax
   140001884:	movaps xmm2,xmm0
   140001887:	movsd  xmm3,QWORD PTR [rip+0x3c7e1]        # 14003e070 <__brx_f0>
   14000188f:	mulsd  xmm3,xmm2
   140001893:	divsd  xmm3,QWORD PTR [rbp-0x70]
   140001898:	movaps xmm0,xmm3
   14000189b:	subsd  xmm0,QWORD PTR [rip+0x3c7dd]        # 14003e080 <__brx_f2>
   1400018a3:	movsd  QWORD PTR [rbp-0xd8],xmm0
   1400018ab:	xorps  xmm0,xmm0
   1400018ae:	mov    rax,r8
   1400018b1:	cvtsi2sd xmm0,rax
   1400018b6:	movaps xmm2,xmm0
   1400018b9:	movsd  xmm3,QWORD PTR [rip+0x3c7af]        # 14003e070 <__brx_f0>
   1400018c1:	mulsd  xmm3,xmm2
   1400018c5:	divsd  xmm3,QWORD PTR [rbp-0x70]
   1400018ca:	movaps xmm0,xmm3
   1400018cd:	subsd  xmm0,QWORD PTR [rip+0x3c7ab]        # 14003e080 <__brx_f2>
   1400018d5:	movsd  QWORD PTR [rbp-0xf8],xmm0
   1400018dd:	xorps  xmm0,xmm0
   1400018e0:	mov    rax,r9
   1400018e3:	cvtsi2sd xmm0,rax
   1400018e8:	movaps xmm2,xmm0
   1400018eb:	movsd  xmm3,QWORD PTR [rip+0x3c77d]        # 14003e070 <__brx_f0>
   1400018f3:	mulsd  xmm3,xmm2
   1400018f7:	divsd  xmm3,QWORD PTR [rbp-0x70]
   1400018fc:	movaps xmm0,xmm3
   1400018ff:	subsd  xmm0,QWORD PTR [rip+0x3c779]        # 14003e080 <__brx_f2>
   140001907:	movsd  QWORD PTR [rbp-0x118],xmm0
   14000190f:	xorps  xmm0,xmm0
   140001912:	mov    rax,rbx
   140001915:	cvtsi2sd xmm0,rax
   14000191a:	movaps xmm2,xmm0
   14000191d:	movsd  xmm3,QWORD PTR [rip+0x3c74b]        # 14003e070 <__brx_f0>
   140001925:	mulsd  xmm3,xmm2
   140001929:	divsd  xmm3,QWORD PTR [rbp-0x70]
   14000192e:	movaps xmm0,xmm3
   140001931:	subsd  xmm0,QWORD PTR [rip+0x3c747]        # 14003e080 <__brx_f2>
   140001939:	movsd  QWORD PTR [rbp-0x138],xmm0
   140001941:	mov    r8d,0x1
   140001947:	mov    r9d,0x1
   14000194d:	mov    ebx,0x1
   140001952:	mov    esi,0x1
   140001957:	movsd  xmm2,QWORD PTR [rip+0x3c729]        # 14003e088 <__brx_f3>
   14000195f:	movsd  xmm3,QWORD PTR [rip+0x3c721]        # 14003e088 <__brx_f3>
   140001967:	movsd  xmm4,QWORD PTR [rip+0x3c719]        # 14003e088 <__brx_f3>
   14000196f:	movsd  xmm5,QWORD PTR [rip+0x3c711]        # 14003e088 <__brx_f3>
   140001977:	movsd  xmm6,QWORD PTR [rip+0x3c709]        # 14003e088 <__brx_f3>
   14000197f:	movsd  xmm7,QWORD PTR [rip+0x3c701]        # 14003e088 <__brx_f3>
   140001987:	movsd  xmm8,QWORD PTR [rip+0x3c6f8]        # 14003e088 <__brx_f3>
   140001990:	movsd  xmm9,QWORD PTR [rip+0x3c6ef]        # 14003e088 <__brx_f3>
   140001999:	xor    r12d,r12d
   14000199c:	xor    r13d,r13d
   14000199f:	xor    r14d,r14d
   1400019a2:	xor    r15d,r15d
   1400019a5:	mov    QWORD PTR [rbp-0x180],0x1
   1400019b0:	mov    QWORD PTR [rbp-0x188],0x1
   1400019bb:	mov    QWORD PTR [rbp-0x190],0x1
   1400019c6:	mov    QWORD PTR [rbp-0x198],0x1
   1400019d1:	jmp    140001c1a <__brx_text+0x4ba>
   1400019d6:	movaps xmm11,xmm2
   1400019da:	mulsd  xmm11,xmm2
   1400019df:	movaps xmm12,xmm6
   1400019e3:	mulsd  xmm12,xmm6
   1400019e8:	subsd  xmm11,xmm12
   1400019ed:	addsd  xmm11,QWORD PTR [rbp-0xd8]
   1400019f6:	movaps xmm12,xmm3
   1400019fa:	mulsd  xmm12,xmm3
   1400019ff:	movaps xmm13,xmm7
   140001a03:	mulsd  xmm13,xmm7
   140001a08:	subsd  xmm12,xmm13
   140001a0d:	addsd  xmm12,QWORD PTR [rbp-0xf8]
   140001a16:	movaps xmm13,xmm4
   140001a1a:	mulsd  xmm13,xmm4
   140001a1f:	movaps xmm14,xmm8
   140001a23:	mulsd  xmm14,xmm8
   140001a28:	subsd  xmm13,xmm14
   140001a2d:	addsd  xmm13,QWORD PTR [rbp-0x118]
   140001a36:	movaps xmm14,xmm5
   140001a3a:	mulsd  xmm14,xmm5
   140001a3f:	movaps xmm15,xmm9
   140001a43:	mulsd  xmm15,xmm9
   140001a48:	subsd  xmm14,xmm15
   140001a4d:	addsd  xmm14,QWORD PTR [rbp-0x138]
   140001a56:	movsd  xmm15,QWORD PTR [rip+0x3c611]        # 14003e070 <__brx_f0>
   140001a5f:	mulsd  xmm15,xmm2
   140001a64:	mulsd  xmm15,xmm6
   140001a69:	addsd  xmm15,xmm10
   140001a6e:	test   r8b,r8b
   140001a71:	je     140001eef <__brx_text+0x78f>
   140001a77:	movaps xmm6,xmm15
   140001a7b:	jmp    140001eef <__brx_text+0x78f>
   140001a80:	movaps xmm7,xmm15
   140001a84:	jmp    140001f10 <__brx_text+0x7b0>
   140001a89:	movaps xmm8,xmm15
   140001a8d:	jmp    140001f30 <__brx_text+0x7d0>
   140001a92:	movaps xmm9,xmm15
   140001a96:	jmp    140001f51 <__brx_text+0x7f1>
   140001a9b:	movaps xmm2,xmm11
   140001a9f:	jmp    140001f5a <__brx_text+0x7fa>
   140001aa4:	movaps xmm3,xmm12
   140001aa8:	jmp    140001f63 <__brx_text+0x803>
   140001aad:	movaps xmm4,xmm13
   140001ab1:	jmp    140001f6b <__brx_text+0x80b>
   140001ab6:	movaps xmm5,xmm14
   140001aba:	jmp    140001f74 <__brx_text+0x814>
   140001abf:	mov    QWORD PTR [rbp-0x398],0x0
   140001aca:	jmp    140002087 <__brx_text+0x927>
   140001acf:	mov    QWORD PTR [rbp-0x3a0],0x0
   140001ada:	jmp    1400020a2 <__brx_text+0x942>
   140001adf:	mov    QWORD PTR [rbp-0x3a8],0x0
   140001aea:	jmp    1400020bd <__brx_text+0x95d>
   140001aef:	mov    QWORD PTR [rbp-0x3b0],0x0
   140001afa:	mov    rax,QWORD PTR [rbp-0x318]
   140001b01:	xor    eax,0x1
   140001b04:	mov    QWORD PTR [rbp-0x3b8],rax
   140001b0b:	mov    rax,r8
   140001b0e:	and    rax,QWORD PTR [rbp-0x3b8]
   140001b15:	mov    QWORD PTR [rbp-0x3c0],rax
   140001b1c:	mov    rax,QWORD PTR [rbp-0x340]
   140001b23:	xor    eax,0x1
   140001b26:	mov    QWORD PTR [rbp-0x3c8],rax
   140001b2d:	mov    rax,r9
   140001b30:	and    rax,QWORD PTR [rbp-0x3c8]
   140001b37:	mov    QWORD PTR [rbp-0x3d0],rax
   140001b3e:	mov    rax,QWORD PTR [rbp-0x368]
   140001b45:	xor    eax,0x1
   140001b48:	mov    QWORD PTR [rbp-0x3d8],rax
   140001b4f:	mov    rax,rbx
   140001b52:	and    rax,QWORD PTR [rbp-0x3d8]
   140001b59:	mov    QWORD PTR [rbp-0x3e0],rax
   140001b60:	mov    rax,QWORD PTR [rbp-0x390]
   140001b67:	xor    eax,0x1
   140001b6a:	mov    QWORD PTR [rbp-0x3e8],rax
   140001b71:	mov    rax,rsi
   140001b74:	and    rax,QWORD PTR [rbp-0x3e8]
   140001b7b:	mov    QWORD PTR [rbp-0x3f0],rax
   140001b82:	and    r8,QWORD PTR [rbp-0x3c0]
   140001b89:	and    r9,QWORD PTR [rbp-0x3d0]
   140001b90:	and    rbx,QWORD PTR [rbp-0x3e0]
   140001b97:	and    rsi,QWORD PTR [rbp-0x3f0]
   140001b9e:	test   r8b,r8b
   140001ba1:	je     1400020dd <__brx_text+0x97d>
   140001ba7:	add    r12,0x1
   140001bab:	jmp    1400020dd <__brx_text+0x97d>
   140001bb0:	add    r13,0x1
   140001bb4:	jmp    1400020e6 <__brx_text+0x986>
   140001bb9:	add    r14,0x1
   140001bbd:	jmp    1400020ee <__brx_text+0x98e>
   140001bc2:	add    r15,0x1
   140001bc6:	mov    r8,QWORD PTR [rbp-0x3c0]
   140001bcd:	mov    r9,QWORD PTR [rbp-0x3d0]
   140001bd4:	mov    rbx,QWORD PTR [rbp-0x3e0]
   140001bdb:	mov    rsi,QWORD PTR [rbp-0x3f0]
   140001be2:	mov    rax,QWORD PTR [rbp-0x398]
   140001be9:	mov    QWORD PTR [rbp-0x180],rax
   140001bf0:	mov    rax,QWORD PTR [rbp-0x3a0]
   140001bf7:	mov    QWORD PTR [rbp-0x188],rax
   140001bfe:	mov    rax,QWORD PTR [rbp-0x3a8]
   140001c05:	mov    QWORD PTR [rbp-0x190],rax
   140001c0c:	mov    rax,QWORD PTR [rbp-0x3b0]
   140001c13:	mov    QWORD PTR [rbp-0x198],rax
   140001c1a:	cmp    r12,0x32
   140001c1e:	setl   al
   140001c21:	movzx  eax,al
   140001c24:	and    r8,rax
   140001c27:	cmp    r13,0x32
   140001c2b:	setl   al
   140001c2e:	movzx  eax,al
   140001c31:	and    r9,rax
   140001c34:	cmp    r14,0x32
   140001c38:	setl   al
   140001c3b:	movzx  eax,al
   140001c3e:	and    rbx,rax
   140001c41:	cmp    r15,0x32
   140001c45:	setl   al
   140001c48:	movzx  eax,al
   140001c4b:	and    rsi,rax
   140001c4e:	mov    rax,r8
   140001c51:	or     rax,r9
   140001c54:	or     rax,rbx
   140001c57:	or     rax,rsi
   140001c5a:	test   al,al
   140001c5c:	jne    1400019d6 <__brx_text+0x276>
   140001c62:	cmp    BYTE PTR [rbp-0x180],0x0
   140001c69:	je     1400020fc <__brx_text+0x99c>
   140001c6f:	mov    r12d,0x1
   140001c75:	mov    r8d,0x1
   140001c7b:	jmp    140002106 <__brx_text+0x9a6>
   140001c80:	mov    r13d,0x1
   140001c86:	mov    r9d,0x1
   140001c8c:	jmp    14000211d <__brx_text+0x9bd>
   140001c91:	mov    r14d,0x1
   140001c97:	mov    ebx,0x1
   140001c9c:	jmp    140002134 <__brx_text+0x9d4>
   140001ca1:	mov    r15d,0x1
   140001ca7:	mov    esi,0x1
   140001cac:	jmp    14000214b <__brx_text+0x9eb>
   140001cb1:	mov    rax,QWORD PTR [rbp-0xa8]
   140001cb8:	add    rax,r8
   140001cbb:	jo     14000218d <__brx_text+0xa2d>
   140001cc1:	mov    r12,rax
   140001cc4:	jmp    14000215b <__brx_text+0x9fb>
   140001cc9:	mov    rax,r12
   140001ccc:	add    rax,r9
   140001ccf:	jo     1400021a3 <__brx_text+0xa43>
   140001cd5:	mov    r12,rax
   140001cd8:	jmp    140002164 <__brx_text+0xa04>
   140001cdd:	mov    rax,r12
   140001ce0:	add    rax,rbx
   140001ce3:	jo     1400021b9 <__brx_text+0xa59>
   140001ce9:	mov    r12,rax
   140001cec:	jmp    14000216d <__brx_text+0xa0d>
   140001cf1:	mov    rax,r12
   140001cf4:	add    rax,rsi
   140001cf7:	jo     1400021cf <__brx_text+0xa6f>
   140001cfd:	mov    r12,rax
   140001d00:	add    rdi,0x4
   140001d04:	mov    QWORD PTR [rbp-0x88],r8
   140001d0b:	mov    QWORD PTR [rbp-0x90],r9
   140001d12:	mov    QWORD PTR [rbp-0x98],rbx
   140001d19:	mov    QWORD PTR [rbp-0xa0],rsi
   140001d20:	mov    QWORD PTR [rbp-0xa8],r12
   140001d27:	cmp    rdi,0xfa0
   140001d2e:	jl     14000184b <__brx_text+0xeb>
   140001d34:	mov    r8,rdi
   140001d37:	mov    r9,QWORD PTR [rbp-0xa8]
   140001d3e:	jmp    140001e00 <__brx_text+0x6a0>
   140001d43:	xorps  xmm0,xmm0
   140001d46:	mov    rax,r8
   140001d49:	cvtsi2sd xmm0,rax
   140001d4e:	movaps xmm2,xmm0
   140001d51:	movsd  xmm3,QWORD PTR [rip+0x3c317]        # 14003e070 <__brx_f0>
   140001d59:	mulsd  xmm3,xmm2
   140001d5d:	divsd  xmm3,QWORD PTR [rbp-0x70]
   140001d62:	movaps xmm5,xmm3
   140001d65:	subsd  xmm5,QWORD PTR [rip+0x3c313]        # 14003e080 <__brx_f2>
   140001d6d:	movsd  xmm2,QWORD PTR [rip+0x3c313]        # 14003e088 <__brx_f3>
   140001d75:	movsd  xmm3,QWORD PTR [rip+0x3c30b]        # 14003e088 <__brx_f3>
   140001d7d:	xor    ebx,ebx
   140001d7f:	jmp    140001de0 <__brx_text+0x680>
   140001d84:	movaps xmm4,xmm2
   140001d87:	mulsd  xmm4,xmm2
   140001d8b:	movaps xmm6,xmm3
   140001d8e:	mulsd  xmm6,xmm3
   140001d92:	subsd  xmm4,xmm6
   140001d96:	addsd  xmm4,xmm5
   140001d9a:	movsd  xmm6,QWORD PTR [rip+0x3c2ce]        # 14003e070 <__brx_f0>
   140001da2:	mulsd  xmm6,xmm2
   140001da6:	mulsd  xmm6,xmm3
   140001daa:	movaps xmm3,xmm6
   140001dad:	addsd  xmm3,xmm10
   140001db2:	movaps xmm2,xmm4
   140001db5:	mulsd  xmm2,xmm4
   140001db9:	movaps xmm6,xmm3
   140001dbc:	mulsd  xmm6,xmm3
   140001dc0:	addsd  xmm2,xmm6
   140001dc4:	ucomisd xmm2,QWORD PTR [rip+0x3c2c4]        # 14003e090 <__brx_f4>
   140001dcc:	jbe    140001dd9 <__brx_text+0x679>
   140001dd2:	xor    ebx,ebx
   140001dd4:	jmp    140002180 <__brx_text+0xa20>
   140001dd9:	add    rbx,0x1
   140001ddd:	movaps xmm2,xmm4
   140001de0:	cmp    rbx,0x32
   140001de4:	jge    14000217b <__brx_text+0xa1b>
   140001dea:	jmp    140001d84 <__brx_text+0x624>
   140001dec:	mov    rax,r9
   140001def:	add    rax,0x1
   140001df3:	jo     1400021e5 <__brx_text+0xa85>
   140001df9:	mov    r9,rax
   140001dfc:	add    r8,0x1
   140001e00:	cmp    r8,0xfa0
   140001e07:	jge    140001e14 <__brx_text+0x6b4>
   140001e0d:	jmp    140001d43 <__brx_text+0x5e3>
   140001e12:	jmp    140001dfc <__brx_text+0x69c>
   140001e14:	mov    r8,QWORD PTR [rbp-0x48]
   140001e18:	add    r8,0x1
   140001e1c:	mov    QWORD PTR [rbp-0x48],r8
   140001e20:	mov    r8,QWORD PTR [rbp-0x88]
   140001e27:	mov    rsi,QWORD PTR [rbp-0x90]
   140001e2e:	mov    r12,QWORD PTR [rbp-0x98]
   140001e35:	mov    r13,QWORD PTR [rbp-0xa0]
   140001e3c:	mov    rbx,r9
   140001e3f:	mov    rax,QWORD PTR [rbp-0x48]
   140001e43:	cmp    rax,0xfa0
   140001e4a:	jl     1400017f6 <__brx_text+0x96>
   140001e50:	lea    rcx,[rbp-0x5c0]
   140001e57:	call   140018dc0 <brine_sb_init>
   140001e5c:	lea    rcx,[rbp-0x5c0]
   140001e63:	mov    rdx,rbx
   140001e66:	call   14001a200 <brine_sb_i64>
   140001e6b:	lea    rcx,[rbp-0x5c0]
   140001e72:	lea    rdx,[rip+0x3c1f1]        # 14003e06a <br_caf63c74c8601c8dd>
   140001e79:	mov    r8d,0x1
   140001e7f:	call   140018e70 <brine_sb_cat>
   140001e84:	lea    rcx,[rbp-0x5c0]
   140001e8b:	call   14001dcb0 <brine_out_sb>
   140001e90:	movups xmm6,XMMWORD PTR [rbp-0x5d0]
   140001e97:	movups xmm7,XMMWORD PTR [rbp-0x5e0]
   140001e9e:	movups xmm8,XMMWORD PTR [rbp-0x5f0]
   140001ea6:	movups xmm9,XMMWORD PTR [rbp-0x600]
   140001eae:	movups xmm10,XMMWORD PTR [rbp-0x610]
   140001eb6:	movups xmm11,XMMWORD PTR [rbp-0x620]
   140001ebe:	movups xmm12,XMMWORD PTR [rbp-0x630]
   140001ec6:	movups xmm13,XMMWORD PTR [rbp-0x640]
   140001ece:	movups xmm14,XMMWORD PTR [rbp-0x650]
   140001ed6:	movups xmm15,XMMWORD PTR [rbp-0x660]
   140001ede:	lea    rsp,[rbp-0x38]
   140001ee2:	pop    r15
   140001ee4:	pop    r14
   140001ee6:	pop    r13
   140001ee8:	pop    r12
   140001eea:	pop    rdi
   140001eeb:	pop    rsi
   140001eec:	pop    rbx
   140001eed:	pop    rbp
   140001eee:	ret
   140001eef:	movsd  xmm15,QWORD PTR [rip+0x3c178]        # 14003e070 <__brx_f0>
   140001ef8:	mulsd  xmm15,xmm3
   140001efd:	mulsd  xmm15,xmm7
   140001f02:	addsd  xmm15,xmm10
   140001f07:	test   r9b,r9b
   140001f0a:	jne    140001a80 <__brx_text+0x320>
   140001f10:	movsd  xmm15,QWORD PTR [rip+0x3c157]        # 14003e070 <__brx_f0>
   140001f19:	mulsd  xmm15,xmm4
   140001f1e:	mulsd  xmm15,xmm8
   140001f23:	addsd  xmm15,xmm10
   140001f28:	test   bl,bl
   140001f2a:	jne    140001a89 <__brx_text+0x329>
   140001f30:	movsd  xmm15,QWORD PTR [rip+0x3c137]        # 14003e070 <__brx_f0>
   140001f39:	mulsd  xmm15,xmm5
   140001f3e:	mulsd  xmm15,xmm9
   140001f43:	addsd  xmm15,xmm10
   140001f48:	test   sil,sil
   140001f4b:	jne    140001a92 <__brx_text+0x332>
   140001f51:	test   r8b,r8b
   140001f54:	jne    140001a9b <__brx_text+0x33b>
   140001f5a:	test   r9b,r9b
   140001f5d:	jne    140001aa4 <__brx_text+0x344>
   140001f63:	test   bl,bl
   140001f65:	jne    140001aad <__brx_text+0x34d>
   140001f6b:	test   sil,sil
   140001f6e:	jne    140001ab6 <__brx_text+0x356>
   140001f74:	movaps xmm11,xmm2
   140001f78:	mulsd  xmm11,xmm2
   140001f7d:	movaps xmm12,xmm6
   140001f81:	mulsd  xmm12,xmm6
   140001f86:	addsd  xmm11,xmm12
   140001f8b:	ucomisd xmm11,QWORD PTR [rip+0x3c0fc]        # 14003e090 <__brx_f4>
   140001f94:	seta   al
   140001f97:	movzx  eax,al
   140001f9a:	mov    QWORD PTR [rbp-0x310],rax
   140001fa1:	mov    rax,r8
   140001fa4:	and    rax,QWORD PTR [rbp-0x310]
   140001fab:	mov    QWORD PTR [rbp-0x318],rax
   140001fb2:	movaps xmm11,xmm3
   140001fb6:	mulsd  xmm11,xmm3
   140001fbb:	movaps xmm12,xmm7
   140001fbf:	mulsd  xmm12,xmm7
   140001fc4:	addsd  xmm11,xmm12
   140001fc9:	ucomisd xmm11,QWORD PTR [rip+0x3c0be]        # 14003e090 <__brx_f4>
   140001fd2:	seta   al
   140001fd5:	movzx  eax,al
   140001fd8:	mov    QWORD PTR [rbp-0x338],rax
   140001fdf:	mov    rax,r9
   140001fe2:	and    rax,QWORD PTR [rbp-0x338]
   140001fe9:	mov    QWORD PTR [rbp-0x340],rax
   140001ff0:	movaps xmm11,xmm4
   140001ff4:	mulsd  xmm11,xmm4
   140001ff9:	movaps xmm12,xmm8
   140001ffd:	mulsd  xmm12,xmm8
   140002002:	addsd  xmm11,xmm12
   140002007:	ucomisd xmm11,QWORD PTR [rip+0x3c080]        # 14003e090 <__brx_f4>
   140002010:	seta   al
   140002013:	movzx  eax,al
   140002016:	mov    QWORD PTR [rbp-0x360],rax
   14000201d:	mov    rax,rbx
   140002020:	and    rax,QWORD PTR [rbp-0x360]
   140002027:	mov    QWORD PTR [rbp-0x368],rax
   14000202e:	movaps xmm11,xmm5
   140002032:	mulsd  xmm11,xmm5
   140002037:	movaps xmm12,xmm9
   14000203b:	mulsd  xmm12,xmm9
   140002040:	addsd  xmm11,xmm12
   140002045:	ucomisd xmm11,QWORD PTR [rip+0x3c042]        # 14003e090 <__brx_f4>
   14000204e:	seta   al
   140002051:	movzx  eax,al
   140002054:	mov    QWORD PTR [rbp-0x388],rax
   14000205b:	mov    rax,rsi
   14000205e:	and    rax,QWORD PTR [rbp-0x388]
   140002065:	mov    QWORD PTR [rbp-0x390],rax
   14000206c:	cmp    BYTE PTR [rbp-0x318],0x0
   140002073:	jne    140001abf <__brx_text+0x35f>
   140002079:	mov    rax,QWORD PTR [rbp-0x180]
   140002080:	mov    QWORD PTR [rbp-0x398],rax
   140002087:	cmp    BYTE PTR [rbp-0x340],0x0
   14000208e:	jne    140001acf <__brx_text+0x36f>
   140002094:	mov    rax,QWORD PTR [rbp-0x188]
   14000209b:	mov    QWORD PTR [rbp-0x3a0],rax
   1400020a2:	cmp    BYTE PTR [rbp-0x368],0x0
   1400020a9:	jne    140001adf <__brx_text+0x37f>
   1400020af:	mov    rax,QWORD PTR [rbp-0x190]
   1400020b6:	mov    QWORD PTR [rbp-0x3a8],rax
   1400020bd:	cmp    BYTE PTR [rbp-0x390],0x0
   1400020c4:	jne    140001aef <__brx_text+0x38f>
   1400020ca:	mov    rax,QWORD PTR [rbp-0x198]
   1400020d1:	mov    QWORD PTR [rbp-0x3b0],rax
   1400020d8:	jmp    140001afa <__brx_text+0x39a>
   1400020dd:	test   r9b,r9b
   1400020e0:	jne    140001bb0 <__brx_text+0x450>
   1400020e6:	test   bl,bl
   1400020e8:	jne    140001bb9 <__brx_text+0x459>
   1400020ee:	test   sil,sil
   1400020f1:	jne    140001bc2 <__brx_text+0x462>
   1400020f7:	jmp    140001bc6 <__brx_text+0x466>
   1400020fc:	xor    r12d,r12d
   1400020ff:	mov    r8,QWORD PTR [rbp-0x88]
   140002106:	cmp    BYTE PTR [rbp-0x188],0x0
   14000210d:	jne    140001c80 <__brx_text+0x520>
   140002113:	xor    r13d,r13d
   140002116:	mov    r9,QWORD PTR [rbp-0x90]
   14000211d:	cmp    BYTE PTR [rbp-0x190],0x0
   140002124:	jne    140001c91 <__brx_text+0x531>
   14000212a:	xor    r14d,r14d
   14000212d:	mov    rbx,QWORD PTR [rbp-0x98]
   140002134:	cmp    BYTE PTR [rbp-0x198],0x0
   14000213b:	jne    140001ca1 <__brx_text+0x541>
   140002141:	xor    r15d,r15d
   140002144:	mov    rsi,QWORD PTR [rbp-0xa0]
   14000214b:	test   r12b,r12b
   14000214e:	jne    140001cb1 <__brx_text+0x551>
   140002154:	mov    r12,QWORD PTR [rbp-0xa8]
   14000215b:	test   r13b,r13b
   14000215e:	jne    140001cc9 <__brx_text+0x569>
   140002164:	test   r14b,r14b
   140002167:	jne    140001cdd <__brx_text+0x57d>
   14000216d:	test   r15b,r15b
   140002170:	jne    140001cf1 <__brx_text+0x591>
   140002176:	jmp    140001d00 <__brx_text+0x5a0>
   14000217b:	mov    ebx,0x1
   140002180:	test   bl,bl
   140002182:	je     140001e12 <__brx_text+0x6b2>
   140002188:	jmp    140001dec <__brx_text+0x68c>
   14000218d:	lea    r11,[rip+0x3bebc]        # 14003e050 <br_c1f081283c9b6417f>
   140002194:	lea    rcx,[rip+0x3befd]        # 14003e098 <__brx_ovf_addition>
   14000219b:	mov    rdx,r11
   14000219e:	call   14000ee10 <brine_panic_ovf>
   1400021a3:	lea    r11,[rip+0x3bea6]        # 14003e050 <br_c1f081283c9b6417f>
   1400021aa:	lea    rcx,[rip+0x3bee7]        # 14003e098 <__brx_ovf_addition>
   1400021b1:	mov    rdx,r11
   1400021b4:	call   14000ee10 <brine_panic_ovf>
   1400021b9:	lea    r11,[rip+0x3be90]        # 14003e050 <br_c1f081283c9b6417f>
   1400021c0:	lea    rcx,[rip+0x3bed1]        # 14003e098 <__brx_ovf_addition>
   1400021c7:	mov    rdx,r11
   1400021ca:	call   14000ee10 <brine_panic_ovf>
   1400021cf:	lea    r11,[rip+0x3be7a]        # 14003e050 <br_c1f081283c9b6417f>
   1400021d6:	lea    rcx,[rip+0x3bebb]        # 14003e098 <__brx_ovf_addition>
   1400021dd:	mov    rdx,r11
   1400021e0:	call   14000ee10 <brine_panic_ovf>
   1400021e5:	lea    r11,[rip+0x3be64]        # 14003e050 <br_c1f081283c9b6417f>
   1400021ec:	lea    rcx,[rip+0x3bea5]        # 14003e098 <__brx_ovf_addition>
   1400021f3:	mov    rdx,r11
   1400021f6:	call   14000ee10 <brine_panic_ovf>
   1400021fb:	int3
   1400021fc:	int3
   1400021fd:	int3
   1400021fe:	int3
   1400021ff:	int3

0000000140002200 <main>:
