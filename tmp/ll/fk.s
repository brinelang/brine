0000000140001760 <__brx_text>:
140001760: push %rbp
140001761: push %rbx
140001762: push %rsi
140001763: push %rdi
140001764: push %r12
140001766: push %r13
140001768: push %r14
14000176a: push %r15
14000176c: sub $0x8,%rsp
140001770: lea 0x40(%rsp),%rbp
140001775: sub $0x410,%rsp
14000177c: mov %rcx,0x10(%rbp)
140001780: mov %rdx,%rdi
140001783: cmp $0x100,%rdi
14000178a: setle %al
14000178d: movzbl %al,%eax
140001790: mov %rax,%r8
140001793: test %r8b,%r8b
140001796: je 140001ed3 <__brx_text+0x773>
14000179c: mov %rdi,%rax
14000179f: mov %rax,%r8
1400017a2: xor %eax,%eax
1400017a4: cmp %rdi,%rax
1400017a7: jge 1400025ac <__brx_text+0xe4c>
1400017ad: movabs $0x7fffffffffffffff,%rcx
1400017b7: cmp %rcx,%r8
1400017ba: jbe 1400017d8 <__brx_text+0x78>
1400017c0: lea 0x3c889(%rip),%rcx # 14003e050 <br_cc7d53a367c3dab16>
1400017c7: lea 0x3c899(%rip),%rdx # 14003e067 <br_c0fb05b96e4696334>
1400017ce: call 14000dfa0 <brine_panic_at>
1400017d3: call 14000f650 <brine_unreachable>
1400017d8: mov %r8,%rax
1400017db: mov %rax,%rbx
1400017de: mov %rbx,%rcx
1400017e1: lea 0x3c868(%rip),%rdx # 14003e050 <br_cc7d53a367c3dab16>
1400017e8: call 140016530 <brine_bytes_new>
1400017ed: mov %rax,%r12
1400017f0: mov 0x30(%r12),%rbx
1400017f5: xor %r8d,%r8d
1400017f8: xor %r9d,%r9d
1400017fb: jmp 140001815 <__brx_text+0xb5>
140001800: mov %r9,%rax
140001803: movzbl %al,%eax
140001806: mov %rax,%rsi
140001809: mov %sil,(%rbx,%r8,1)
14000180d: add $0x1,%r8
140001811: add $0x1,%r9
140001815: cmp %rdi,%r9
140001818: jl 140001800 <__brx_text+0xa0>
14000181a: mov %r12,-0x2c8(%rbp)
140001821: mov %rdi,%rcx
140001824: lea 0x3c858(%rip),%rdx # 14003e083 <br_c05950b3ce7ce2170>
14000182b: call 140016530 <brine_bytes_new>
140001830: mov %rax,%r8
140001833: mov %r8,-0x2d0(%rbp)
14000183a: lea 0x3c859(%rip),%rax # 14003e09a <br_cbac60245db09ae60>
140001841: mov %rax,0x20(%rsp)
140001846: mov %rdi,%rcx
140001849: mov $0x8,%edx
14000184e: xor %r8d,%r8d
140001851: xor %r9d,%r9d
140001854: call 140015be0 <brine_arr_new>
140001859: mov %rax,%r8
14000185c: mov %r8,-0x2d8(%rbp)
140001863: mov -0x2d8(%rbp),%rax
14000186a: cmpq $0x1,(%rax)
14000186e: je 140001880 <__brx_text+0x120>
140001874: lea -0x2d8(%rbp),%rcx
14000187b: call 140016850 <brine_arr_unique>
140001880: mov -0x2d8(%rbp),%r8
140001887: mov 0x8(%r8),%rax
14000188b: mov %rax,-0x68(%rbp)
14000188f: mov 0x30(%r8),%r13
140001893: mov -0x2d0(%rbp),%rax
14000189a: cmpq $0x1,(%rax)
14000189e: je 1400018b0 <__brx_text+0x150>
1400018a4: lea -0x2d0(%rbp),%rcx
1400018ab: call 140016850 <brine_arr_unique>
1400018b0: mov -0x2d0(%rbp),%r8
1400018b7: mov 0x8(%r8),%rax
1400018bb: mov %rax,-0x70(%rbp)
1400018bf: mov 0x30(%r8),%rbx
1400018c3: mov -0x2c8(%rbp),%rax
1400018ca: cmpq $0x1,(%rax)
1400018ce: je 1400018e0 <__brx_text+0x180>
1400018d4: lea -0x2c8(%rbp),%rcx
1400018db: call 140016850 <brine_arr_unique>
1400018e0: mov -0x2c8(%rbp),%r8
1400018e7: mov 0x8(%r8),%rax
1400018eb: mov %rax,-0x78(%rbp)
1400018ef: mov 0x30(%r8),%r12
1400018f3: xor %r14d,%r14d
1400018f6: xor %r15d,%r15d
1400018f9: mov %rdi,%rsi
1400018fc: movq $0x0,-0x80(%rbp)
140001904: movq $0x0,-0x88(%rbp)
14000190f: jmp 140001d44 <__brx_text+0x5e4>
140001914: mov %rsi,%rax
140001917: sub $0x1,%rax
14000191b: jo 1400025d4 <__brx_text+0xe74>
140001921: mov %rax,%r8
140001924: cmp -0x68(%rbp),%r8
140001928: jae 1400025ea <__brx_text+0xe8a>
14000192e: mov %rsi,0x0(%r13,%r8,8)
140001933: sub $0x1,%rsi
140001937: cmp $0x1,%rsi
14000193b: jne 140001914 <__brx_text+0x1b4>
14000193d: xor %eax,%eax
14000193f: mov %rdi,%rdx
140001942: cmp %rdx,%rax
140001945: jge 14000199c <__brx_text+0x23c>
14000194b: test %rax,%rax
14000194e: js 1400019a3 <__brx_text+0x243>
140001954: mov -0x78(%rbp),%r11
140001958: cmp %r11,%rdx
14000195b: jg 1400019a3 <__brx_text+0x243>
140001961: mov -0x70(%rbp),%r11
140001965: cmp %r11,%rdx
140001968: jg 1400019a3 <__brx_text+0x243>
14000196e: jne 1400019ad <__brx_text+0x24d>
140001974: mov %rdx,%rcx
140001977: sub %rax,%rcx
14000197a: cmp $0x10,%rcx
14000197e: jg 1400019ad <__brx_text+0x24d>
140001984: mov %r12,%r10
140001987: mov %rbx,%r11
14000198a: mov (%r10,%rax,1),%rcx
14000198e: mov %rcx,(%r11,%rax,1)
140001992: mov 0x8(%r10,%rax,1),%rcx
140001997: mov %rcx,0x8(%r11,%rax,1)
14000199c: mov $0x1,%eax
1400019a1: jmp 1400019a5 <__brx_text+0x245>
1400019a3: xor %eax,%eax
1400019a5: mov %rax,%r8
1400019a8: jmp 1400019d5 <__brx_text+0x275>
1400019ad: xor %eax,%eax
1400019af: mov %rax,0x20(%rsp)
1400019b4: mov %rdi,%rax
1400019b7: mov %rax,0x28(%rsp)
1400019bc: mov %rbx,%rcx
1400019bf: mov -0x70(%rbp),%rdx
1400019c3: mov %r12,%r8
1400019c6: mov -0x78(%rbp),%r9
1400019ca: call 14002f5c0 <brine_x_bytes_copy>
1400019cf: movzbl %al,%eax
1400019d2: mov %rax,%r8
1400019d5: test %r8b,%r8b
1400019d8: je 140001a00 <__brx_text+0x2a0>
1400019de: xor %eax,%eax
1400019e0: cmp -0x70(%rbp),%rax
1400019e4: jae 140002606 <__brx_text+0xea6>
1400019ea: mov %rax,%r8
1400019ed: movzbl (%rbx,%r8,1),%r8d
1400019f2: mov %r8,%rax
1400019f5: mov %rax,%r8
1400019f8: xor %r9d,%r9d
1400019fb: jmp 140001af5 <__brx_text+0x395>
140001a00: xor %r8d,%r8d
140001a03: jmp 140001a24 <__brx_text+0x2c4>
140001a08: movzbl (%r12,%r8,1),%r9d
140001a0d: mov %r9,%rax
140001a10: mov %rax,%r9
140001a13: mov %r9,%rax
140001a16: movzbl %al,%eax
140001a19: mov %rax,%r9
140001a1c: mov %r9b,(%rbx,%r8,1)
140001a20: add $0x1,%r8
140001a24: cmp %rdi,%r8
140001a27: jge 1400019de <__brx_text+0x27e>
140001a29: jmp 140001a08 <__brx_text+0x2a8>
140001a2b: xor %ecx,%ecx
140001a2d: mov %r8,%rdx
140001a30: mov %rbx,%r10
140001a33: mov -0x70(%rbp),%r11
140001a37: cmp %rdx,%rcx
140001a3a: jge 140001abc <__brx_text+0x35c>
140001a40: test %rcx,%rcx
140001a43: js 140001ac3 <__brx_text+0x363>
140001a49: cmp %r11,%rdx
140001a4c: jge 140001ac3 <__brx_text+0x363>
140001a52: sub %rcx,%rdx
140001a55: cmp $0x10,%rdx
140001a59: jge 140001ac3 <__brx_text+0x363>
140001a5f: add %rcx,%r10
140001a62: mov $0xf,%ecx
140001a67: sub %rdx,%rcx
140001a6a: shl $0x3,%rcx
140001a6e: mov 0x8(%r10),%rax
140001a72: bswap %rax
140001a75: mov (%r10),%rdx
140001a78: bswap %rdx
140001a7b: shrd %cl,%rdx,%rax
140001a7f: shr %cl,%rdx
140001a82: mov $0xffffffffffffffff,%r11
140001a89: shr %cl,%r11
140001a8c: not %r11
140001a8f: test $0x40,%cl
140001a92: mov 0x8(%r10),%rcx
140001a96: cmovne (%r10),%rcx
140001a9a: and %rcx,%r11
140001a9d: or %rdx,%r11
140001aa0: mov %r8,%rcx
140001aa3: xor %edx,%edx
140001aa5: sub %rdx,%rcx
140001aa8: cmp $0x8,%rcx
140001aac: cmovl %r11,%rax
140001ab0: cmovl 0x8(%r10),%r11
140001ab5: mov %rax,(%r10)
140001ab8: mov %r11,0x8(%r10)
140001abc: mov $0x1,%eax
140001ac1: jmp 140001ac5 <__brx_text+0x365>
140001ac3: xor %eax,%eax
140001ac5: test %al,%al
140001ac7: je 140001b5e <__brx_text+0x3fe>
140001acd: xor %eax,%eax
140001acf: cmp %r8,%rax
140001ad2: setl %al
140001ad5: movzbl %al,%eax
140001ad8: mov %rax,%r8
140001adb: mov %r9,%rax
140001ade: add $0x1,%rax
140001ae2: jo 140002621 <__brx_text+0xec1>
140001ae8: mov %rax,%r9
140001aeb: movzbl (%rbx),%r8d
140001aef: mov %r8,%rax
140001af2: mov %rax,%r8
140001af5: test %r8,%r8
140001af8: jne 140001a2b <__brx_text+0x2cb>
140001afe: mov %r9,%r8
140001b01: cmp %r8,%r14
140001b04: jle 1400025b4 <__brx_text+0xe54>
140001b0a: mov %r14,-0x100(%rbp)
140001b11: mov -0x80(%rbp),%r9
140001b15: and $0x1,%r9
140001b19: test %r9,%r9
140001b1c: jne 140001bd4 <__brx_text+0x474>
140001b22: mov %r15,%rax
140001b25: add %r8,%rax
140001b28: jo 140002637 <__brx_text+0xed7>
140001b2e: mov %rax,%r8
140001b31: mov %r8,-0x110(%rbp)
140001b38: mov -0x88(%rbp),%r14
140001b3f: mov $0x1,%r15d
140001b45: jmp 140001c01 <__brx_text+0x4a1>
140001b4a: test %r9,%r9
140001b4d: je 140001b01 <__brx_text+0x3a1>
140001b4f: mov %r8,-0xb0(%rbp)
140001b56: xor %r8d,%r8d
140001b59: jmp 140001bac <__brx_text+0x44c>
140001b5e: mov %r9,-0xb0(%rbp)
140001b65: mov %r8,%r9
140001b68: jmp 140001b56 <__brx_text+0x3f6>
140001b6a: cmp -0x70(%rbp),%r8
140001b6e: jae 14000264d <__brx_text+0xeed>
140001b74: movzbl (%rbx,%r8,1),%eax
140001b79: mov %rax,-0xc8(%rbp)
140001b80: cmp -0x70(%rbp),%r9
140001b84: jae 140002669 <__brx_text+0xf09>
140001b8a: movzbl (%rbx,%r9,1),%eax
140001b8f: movzbl %al,%eax
140001b92: mov %al,(%rbx,%r8,1)
140001b96: mov -0xc8(%rbp),%rax
140001b9d: movzbl %al,%eax
140001ba0: mov %al,(%rbx,%r9,1)
140001ba4: add $0x1,%r8
140001ba8: sub $0x1,%r9
140001bac: cmp %r9,%r8
140001baf: jl 140001b6a <__brx_text+0x40a>
140001bb1: mov -0xb0(%rbp),%rax
140001bb8: add $0x1,%rax
140001bbc: jo 140002685 <__brx_text+0xf25>
140001bc2: mov %rax,%r8
140001bc5: movzbl (%rbx),%r9d
140001bc9: mov %r9,%rax
140001bcc: mov %rax,%r9
140001bcf: jmp 140001b4a <__brx_text+0x3ea>
140001bd4: mov %r15,%rax
140001bd7: sub %r8,%rax
140001bda: jo 14000269b <__brx_text+0xf3b>
140001be0: mov %rax,%r8
140001be3: mov %r8,-0x110(%rbp)
140001bea: jmp 140001b38 <__brx_text+0x3d8>
140001bef: cmp %rdi,%rsi
140001bf2: jne 140001c0c <__brx_text+0x4ac>
140001bf8: mov $0x1,%r14d
140001bfe: rex.RB
140001bff: .byte 0x31
