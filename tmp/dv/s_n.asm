0000000140001760 <__brx_text>:
push   rbp
push   rbx
push   rsi
push   rdi
push   r12
push   r13
sub    rsp,0x8
lea    rbp,[rsp+0x30]
sub    rsp,0xb0
mov    ecx,0x5f5e101
mov    edx,0x1
lea    r8,[rip+0x3b8c7]        # 14003d050 <br_c6d620de3ba381f29>
call   140015630 <brine_bits_new>
mov    r8,rax
mov    QWORD PTR [rbp-0x70],r8
mov    r8,QWORD PTR [r8+0x30]
mov    r9,QWORD PTR [r8]
and    r9,0xfffffffffffffffe
mov    QWORD PTR [r8],r9
mov    r8,QWORD PTR [rbp-0x70]
mov    r8,QWORD PTR [r8+0x30]
mov    r9,QWORD PTR [r8]
and    r9,0xfffffffffffffffd
mov    QWORD PTR [r8],r9
mov    rax,QWORD PTR [rbp-0x70]
cmp    QWORD PTR [rax],0x1
je     1400017cc <__brx_text+0x6c>
lea    rcx,[rbp-0x70]
call   140015810 <brine_arr_unique>
mov    r8,QWORD PTR [rbp-0x70]
mov    r13,QWORD PTR [r8+0x8]
mov    rbx,QWORD PTR [r8+0x30]
mov    r12d,0x2
jmp    140001860 <__brx_text+0x100>
cmp    r12,r13
jae    14000193e <__brx_text+0x1de>
mov    r8,r12
sar    r8,0x6
mov    r9,r12
and    r9,0x3f
mov    r8,QWORD PTR [rbx+r8*8]
mov    rcx,r9
shr    r8,cl
and    r8,0x1
test   r8,r8
je     14000185c <__brx_text+0xfc>
mov    rax,r12
imul   rax,r12
mov    r8,rax
jmp    140001853 <__brx_text+0xf3>
cmp    r8,r13
jae    140001959 <__brx_text+0x1f9>
mov    r9,r8
sar    r9,0x6
mov    rsi,r8
and    rsi,0x3f
mov    rdi,QWORD PTR [rbx+r9*8]
mov    rcx,rsi
mov    esi,0x1
shl    rsi,cl
not    rsi
and    rdi,rsi
mov    QWORD PTR [rbx+r9*8],rdi
add    r8,r12
cmp    r8,0x5f5e100
jle    140001820 <__brx_text+0xc0>
add    r12,0x1
mov    rax,r12
imul   rax,r12
jo     140001974 <__brx_text+0x214>
mov    r8,rax
cmp    r8,0x5f5e100
jle    1400017e3 <__brx_text+0x83>
mov    r8,QWORD PTR [rbp-0x70]
mov    rsi,QWORD PTR [r8+0x30]
xor    r8d,r8d
xor    ebx,ebx
jmp    1400018bc <__brx_text+0x15c>
mov    r9,r8
sar    r9,0x6
mov    rdi,r8
and    rdi,0x3f
mov    r9,QWORD PTR [rsi+r9*8]
mov    rcx,rdi
shr    r9,cl
and    r9,0x1
test   r9,r9
je     1400018cb <__brx_text+0x16b>
add    rbx,0x1
add    r8,0x1
cmp    r8,0x5f5e101
jge    1400018cd <__brx_text+0x16d>
jmp    14000188f <__brx_text+0x12f>
jmp    1400018b8 <__brx_text+0x158>
lea    rcx,[rbp-0xa8]
call   140018540 <brine_sb_init>
lea    rcx,[rbp-0xa8]
mov    rdx,rbx
call   140019980 <brine_sb_i64>
lea    rcx,[rbp-0xa8]
lea    rdx,[rip+0x3b7ac]        # 14003d0a2 <br_caf63c74c8601c8dd>
mov    r8d,0x1
call   1400185f0 <brine_sb_cat>
lea    rcx,[rbp-0xa8]
call   14001d430 <brine_out_sb>
mov    rbx,QWORD PTR [rbp-0x70]
cmp    DWORD PTR [rip+0x4d768],0x0        # 14004f080 <brine_mt>
jne    14000191f <__brx_text+0x1bf>
dec    QWORD PTR [rbx]
jmp    140001923 <__brx_text+0x1c3>
lock dec QWORD PTR [rbx]
jne    140001931 <__brx_text+0x1d1>
mov    rcx,rbx
call   140012450 <brine_arr_free>
lea    rsp,[rbp-0x28]
pop    r13
pop    r12
pop    rdi
pop    rsi
pop    rbx
pop    rbp
ret
mov    rax,r12
mov    r10,r13
lea    r11,[rip+0x3b72d]        # 14003d078 <br_cf0dbb6e834d92672>
mov    rcx,rax
mov    rdx,r10
mov    r8,r11
call   14000e570 <brine_panic_idx>
mov    rax,r8
mov    r10,r13
lea    r11,[rip+0x3b727]        # 14003d08d <br_c5b22f1cda905ff9a>
mov    rcx,rax
mov    rdx,r10
mov    r8,r11
call   14000e570 <brine_panic_idx>
lea    r11,[rip+0x3b6e9]        # 14003d064 <br_caca664c0894f6241>
lea    rcx,[rip+0x3b722]        # 14003d0a4 <__brx_ovf_multiplication>
mov    rdx,r11
call   14000e590 <brine_panic_ovf>
int3
int3
int3
int3
int3
int3

