;;;; -f bin -w+all
bits 64
nop 0x1f, eax, [rax]
nop 0x0d, ax, bx
nop 0x18, rax, [r8]
nop 0x20, eax, eax
nop 0x0d1f, eax, [rax]
nop 0x0f1f, eax, [rax]
nop 0x0f0d, r9, [rax]
nop 0x0f25, eax, [rax]
nop 0x1f1f, eax, [rax]
hint_nop 0x19, ecx, [rcx]
hint_nop 0x17, ecx, [rcx]
hint_nop5 eax
hint_nop63 [rax]
nop eax
nop word [rax+rax*1+5]
;;;; -f elf64 -w+all
extern number
nop number, eax, [rax]
int number
push byte number
;;;; -f bin -w+all
bits 64
vblendvpd xmm1, xmm2, xmm3, xmm4
vblendvpd xmm1, xmm2, [rax], xmm14
vfmaddps xmm1, xmm2, xmm3, xmm9
vfmaddps xmm1, xmm2, xmm3, [r9]
vpcmov ymm1, ymm2, ymm3, [rax+r10*4]
vpcmov ymm1, ymm2, [rax], ymm15
vpmacswd xmm1, xmm2, xmm3, xmm4
vprotb xmm1, xmm2, 5
vprotb xmm1, [rax], xmm3
vpcomb xmm1, xmm2, [r8], 5
;;;; -f bin -w+all
bits 64
vaddps zmm17, zmm2, zmm3
vaddps zmm1, zmm18, zmm3
vaddps zmm1, zmm2, zmm19
vaddps zmm1, zmm2, zmm27
vaddps zmm9, zmm10, zmm11
vaddps zmm25, zmm26, zmm27
vaddpd zmm1{k7}, zmm2, zmm3
vaddpd zmm1{k1}{z}, zmm2, [r9+r10*8]
vaddpd zmm1, zmm2, [r17+r18*8]
vaddpd zmm1, zmm2, [rax+0x40]
vaddpd zmm1, zmm2, [rax+0x2000]
vaddpd zmm1, zmm2, [rax-0x2000]
vaddpd zmm1, zmm2, [rax+0x1fc0]
vaddsd xmm1, xmm2, [rax+0x3f8]
vaddsd xmm17, xmm2, [rax+0x3f8]
vaddsd xmm17, xmm2, [rax+0x400]
vpbroadcastb zmm1, [rax+127]
vpbroadcastw zmm1, [rax+254]
vpbroadcastd zmm1, [rax+508]
vpbroadcastq zmm1, [rax+1016]
vbroadcasti32x2 zmm1, [rax+1016]
vbroadcasti32x4 zmm1, [rax+2032]
vbroadcasti64x4 zmm1, [rax+4064]
vpmovzxbq zmm1, [rax+1016]
vpmovzxbd zmm1, [rax+2032]
vpmovzxbw zmm1, [rax+4064]
vmovddup xmm17, [rax+1016]
vmovddup ymm17, [rax+4064]
vmovddup zmm17, [rax+8128]
vpsrad zmm1, zmm2, [rax+2032]
vpcompressb [rax+127], zmm1
vpcompressd [rax+508], zmm1
vpcompressq [rax+1016], zmm1
vcvtps2ph [rax+4064], zmm1, 5
vpgatherdd zmm1{k1}, [rax+zmm2*4+508]
vgatherdpd zmm17{k1}, [r9+ymm18*8+1016]
kmovw k1, k2
kmovq rax, k7
kmovq k1, [r9]
;;;; -f bin -w+all
bits 64
vpgatherdd xmm1, [xmm2], xmm3
vpgatherdd xmm1, [xmm2*4], xmm3
vpgatherdd xmm1, [xmm2+rax], xmm3
vpgatherdd xmm1, [rax+xmm2], xmm3
vpgatherdd xmm1, [rax+xmm2*8+5], xmm3
vpgatherdd xmm1, [eax+xmm2*2], xmm3
vpgatherdd ymm1, [rbp+ymm12*4], ymm3
vpgatherdd ymm1, [r13+ymm12*4], ymm3
vpgatherqd xmm1, [rsp+ymm12*4], xmm3
vpgatherdd xmm1, [xmm2+0x1000], xmm3
vpgatherdd xmm1, [xmm2*1], xmm3
;;;; -f bin -w+all
bits 64
vpgatherdd xmm1, [xmm2*4+xmm3], xmm3
vpgatherdd xmm1, [xmm2+xmm3], xmm3
vpgatherdd xmm1, [rax*2+xmm3], xmm3
vpgatherdd xmm1, [ax+xmm3], xmm3
vpgatherdd xmm1, [rip+xmm3], xmm3
vpgatherdd xmm1, [rax+xmm3*3], xmm3
vpgatherdd xmm1, [rax+ymm3], xmm3
vpgatherdd xmm1, [rax], xmm3
vpgatherdd xmm1, [rax+rbx], xmm3
mov eax, [xmm1]
mov eax, [rax+xmm1]
vpgatherdd xmm1, [qword xmm3+5], xmm3
vpgatherdd xmm1, [word xmm3+5], xmm3
;;;; -f bin -w+all
bits 32
vpgatherdd xmm1, [xmm2], xmm3
vpgatherdd xmm1, [ebp+xmm2*4], xmm3
vpgatherdd xmm1, [a32 ebp+xmm2*4], xmm3
;;;; -f bin -w+all
bits 16
vpgatherdd xmm1, [ebp+xmm2*4], xmm3
;;;; -f bin -w+all
bits 16
vpgatherdd xmm1, [xmm2*4], xmm3
;;;; -f bin -w+all
bits 16
vpgatherdd xmm1, [bp+xmm2*4], xmm3
vpgatherdd xmm1, [a16 xmm2*4], xmm3
;;;; -f bin -w+all
bits 64
mov eax, [rax*1]
mov eax, [rax*2]
mov eax, [rax*3]
mov eax, [rax*4]
mov eax, [rax*5]
mov eax, [rax*8]
mov eax, [rax*9]
mov eax, [nosplit rax*2]
mov eax, [nosplit rax*1]
mov eax, [nosplit rax]
mov eax, [nosplit rax+5]
mov eax, [nosplit rsp]
mov eax, [nosplit r12]
mov eax, [rax+rbx]
mov eax, [rbx+rax]
mov eax, [rax*1+rbx]
mov eax, [rbx*1+rax]
mov eax, [rax+rbx*1]
mov eax, [rsp+rax]
mov eax, [rax+rsp]
mov eax, [rax+rsp*1]
mov eax, [rsp*1]
mov eax, [rsp*1+rax]
mov eax, [rax+rax]
mov eax, [rax*2+rax]
mov eax, [rax+rax*8]
mov eax, [r12]
mov eax, [r13]
mov eax, [r12*1]
mov eax, [r12*2]
mov eax, [r12*4]
mov eax, [r12*3]
mov eax, [rbp]
mov eax, [rbp+rax]
mov eax, [rax+rbp]
mov eax, [rax*1+rbp]
mov eax, [rbp*2]
mov eax, [rbp*3]
mov eax, [byte rax]
mov eax, [dword rax]
mov eax, [byte rax+5]
mov eax, [r16]
mov eax, [r20+r28*2]
mov eax, [r29]
mov eax, [rax+127]
mov eax, [rax+128]
mov eax, [rax-128]
mov eax, [rax-129]
mov eax, [ebx+0xffffffff]
mov eax, [rax+0x7fffffff]
;;;; -f bin -w+all
bits 64
mov eax, [strict rax+rbx]
mov eax, [sib rax]
mov eax, [sib rax+5]
mov eax, [sib rbp]
mov eax, [sib 5]
mov eax, [sib r8d]
;;;; -f bin -w+all
bits 64
mov eax, [rax+0x80000000]
mov eax, [rax-0x80000001]
;;;; -f bin -w+all
bits 64
mov eax, [rax+ebx]
mov eax, [eax+rbx]
mov eax, [rax*6]
mov eax, [rax*7]
mov eax, [rax*16]
mov eax, [rax+rbx*3]
mov eax, [rsp*2]
mov eax, [rax+rsp*2]
mov eax, [rsp+rsp]
mov eax, [rip]
mov eax, [rax+ax]
mov eax, [al]
mov eax, [al+rbx]
mov eax, [cs+rbx]
mov eax, [cr0]
mov eax, [rax+cr0]
mov eax, [xmm0+cr0]
mov eax, [word rax+5]
mov eax, [qword rax+5]
mov eax, [ax]
mov eax, [bx+rax]
mov eax, [rax+bx]
mov eax, [ax+bx]
;;;; -f bin -w+all
bits 64
default rel
mov eax, [5]
mov eax, [abs 5]
mov eax, [rel 5]
mov eax, [rel rax]
mov eax, [rel start]
mov eax, [abs start]
mov eax, [start]
mov eax, [start+rax]
mov eax, [dword start]
mov eax, [qword start]
mov eax, [fs:start]
mov eax, [fs:rel start]
lea rax, [start]
lea rax, [rel 5]
mov eax, [rel $$+5]
cmp dword [start], 5
cmp dword [rel start], strict dword 5
default abs
mov eax, [start]
mov eax, [rel start]
start:
;;;; -f bin -w+all
bits 64
default rel
mov eax, [byte 5]
mov eax, [byte start]
mov eax, [a32 start]
mov eax, [a32 rel start]
default abs
mov ebx, [byte 5]
mov ebx, [a32 5]
start:
;;;; -f bin -w+all
bits 64
default rel
mov eax, [word 5]
mov eax, [word start]
mov eax, [sib start]
mov eax, [abs sib start]
default abs
mov ebx, [word 5]
mov ebx, [sib 5]
mov ebx, [sib start]
mov ebx, [rel sib start]
start:
;;;; -f bin -w+all
bits 32
mov ebx, [5]
mov ebx, [byte 5]
mov ebx, [word 5]
mov ebx, [dword 5]
mov ebx, [a16 5]
mov ebx, [rel 5]
mov ebx, [bx]
mov ebx, [bp]
mov ebx, [bp+si]
mov ebx, [si+bp]
mov ebx, [bp+di+127]
mov ebx, [bp+di+128]
mov ebx, [bx+di-129]
mov ebx, [byte bx]
mov ebx, [word bx]
mov ebx, [si]
mov ebx, [di+5]
mov ebx, [bx+0xffff]
;;;; -f bin -w+all
bits 32
mov ebx, [sib 5]
;;;; -f bin -w+all
bits 32
mov ebx, [bx+bp]
mov ebx, [si+di]
mov ebx, [ax]
mov ebx, [bx*2]
mov ebx, [bx+si*2]
mov ebx, [dword bx]
mov ebx, [sib bx]
mov ebx, [r8d]
mov ebx, [r17]
mov ebx, [sp]
mov ebx, [bx+ebx]
;;;; -f bin -w+all
bits 16
mov bx, [5]
mov bx, [byte 5]
mov bx, [word 5]
mov bx, [dword 5]
mov bx, [a32 5]
mov bx, [ebx]
mov bx, [esp]
mov bx, [bp]
mov bx, [bx+si+0x7f]
mov bx, [bx+si+0x80]
mov bx, [byte bx+si]
mov bx, [word bx+si]
;;;; -f bin -w+all
bits 64
bndldx bnd0, [rax]
bndldx bnd0, [rax*1]
bndldx bnd0, [rax*2]
bndldx bnd0, [rax+rbx]
bndldx bnd0, [rax+5,rbx]
bndldx bnd0, [rbx*1+rax]
bndldx bnd0, [rax+rax]
bndldx bnd0, [rax+rsp]
bndstx [rax], bnd0
bndstx [rax+5], rbx, bnd0
bndstx [,rcx*1], bnd0
bndmk bnd1, [rax]
bndmk bnd1, [rax*1]
bndmk bnd1, [rbx+rax*4]
bndcl bnd1, rax
bndcl bnd1, [rax]
;;;; -f bin -w+all
bits 64
bndmk bnd1, [rel 5]
tilezero tmm1
tileloadd tmm1, [rax]
tileloadd tmm1, [rax+rbx]
tileloadd tmm1, [rax+rbx*4]
;;;; -f bin -w+all
bits 64
bndmk bnd1, rax
bndldx bnd0, [rax+rsp*2]
tileloadd tmm1, [rel 5]
vaddps zmm1, zmm2, [rax], {rn-sae}
vaddps zmm1, zmm2, [rax]{sae}
vaddps zmm1, zmm2, zmm3{1to16}
;;;; -f bin -w+all
bits 16
jmp 5:6
jmp 0x1234:0x5678
call 5:6
jmp dword 5:0x12345678
call word 5:6
jmp far [bx]
call far [bx]
jmp far dword [bx]
;;;; -f obj -w+all
segment code use16
extern away
jmp away
jmp word away
jmp far away
call far away
call seg away:away
call start wrt code
mov ax, seg away
start:
jmp far start
;;;; -f bin -w+all
bits 16
aam
aam 5
aad
aad 16
call near $+3
call strict word $+3
call dword $+6
jmp strict word $+3
jmp dword $+6
xbegin $+4
jne strict near $+4
jne dword $+7
;;;; -f bin -w+all
bits 64
jrcxz $+200
;;;; -f bin -w+all
bits 64
jrcxz $+129
loop $-126
;;;; -f bin -w+all
bits 64
loop $-127
;;;; -f bin -w+all
bits 64
cmpeqps xmm0, xmm1
cmpps xmm0, xmm1, 200
int 300
enter 5, 6
enter 70000, 300
add eax, byte 200
add eax, byte -200
add rax, 0xffffffff
add rax, 0x80000000
add rax, -0x80000000
push 0x80000000
push -129
imul eax, ebx, 200
in al, 300
out 200, eax
mov al, 256
mov al, -129
mov byte [rax], 300
mov word [rax], 70000
mov dword [rax], 0x123456789
mov qword [rax], 0x80000000
mov qword [rax], -0x80000000
mov rax, 0x80000000
mov rax, 0xffffffff
mov rax, 0x100000000
mov rax, -1
mov eax, -1
shl eax, 256
psrlw xmm0, 300
retn 70000
