;;;; -f bin -w+all
bits 64
jmp short $+2
jmp byte $+2
jmp near $+5
jmp $+5
jmp strict near $+5
jne short $+2
jne byte $+2
jne near $+6
jne $+6
call near $+5
call $+5
loop byte $
xbegin $+6
push byte 1
push word 1
add eax, byte 1
add rax, dword 1
add rax, strict dword 1
add ax, strict word 1
imul rax, rbx, byte 5
imul rax, rbx, dword 5
mov rax, dword 5
mov rax, strict qword 5
test al, byte 1
;;;; -f bin -w+all
bits 64
push dword 1
;;;; -f bin -w+all
bits 64
jmp byte far 5
;;;; -f bin -w+all
bits 64
vp2intersectd k1, zmm1, zmm2
vp2intersectd k2, ymm1, ymm2
vp4dpwssd zmm0, zmm4, [rax]
vp4dpwssd zmm0, zmm4+3, [rax]
v4fmaddps zmm0, zmm8+3, [rax]
;;;; -f bin -w+all
bits 64
vp2intersectd k1+1, zmm1, zmm2
vpaddd ymm1, ymm2, [rax]{1to8}
;;;; -f bin -w+all
bits 64
vp4dpwssd zmm0, zmm4+1, [rax]
vaddps zmm0, zmm4+3, zmm1
vp2intersectd k1+3, zmm1, zmm2
vaddps zmm0{k1}, zmm1, zmm2{k1}
mov eax{k1}, ebx
mov eax{z}, ebx
vaddps zmm1, zmm2, zmm3, {sae}
vsqrtss xmm1, xmm2, xmm3, {sae}
vpaddd zmm1, zmm2, [rax]{1to8}
vpaddd xmm1, xmm2, [rax]{1to8}
vpaddb zmm1, zmm2, [rax]{1to16}
vaddpd zmm1, zmm2, [rax]{1to16}
;;;; -f bin -w+all
bits 64
rex mov ah, bl
;;;; -f bin -w+all
bits 64
mov ah, [r8]
mov ah, sil
movzx rax, ah
add ah, r8b
;;;; -f bin -w+all
bits 64
{rex} mov al, bl
{rex2} mov al, bl
;;;; -f bin -w+all
bits 64
{rex} mov ah, bl
{rex2} mov ah, bl
;;;; -f bin -w+all
bits 64
mov [rax], 1
add [rax], 1
shl [rax], 1
shl [rax], cl
movsx eax, dword [rax]
inc [rax]
not [rax]
push [rax]
call [rax]
fld [rax]
fild [rax]
imul [rax]
imul eax, [rax], 5
xchg eax, [rax]
xadd [rax], eax
cmpxchg [rax], eax
lea eax, [rax]
lea ax, qword [rax]
movd xmm0, [rax]
movq xmm0, [rax]
cvtsi2sd xmm0, [rax]
cvtsi2sd xmm0, dword [rax]
cvtsi2sd xmm0, qword [rax]
bt [rax], 5
bt [rax], eax
shld [rax], eax, 5
shld [rax], eax, cl
pinsrw xmm0, [rax], 1
pextrw [rax], xmm0, 1
insertps xmm0, [rax], 1
vinsertf128 ymm0, ymm0, [rax], 1
;;;; -f bin -w+all
bits 64
mov word [rax], eax
mov eax, bx
add eax, rbx
add byte [rax], bx
movzx eax, [rax]
;;;; -f bin -w+all
bits 16
mov eax, [bx+si]
mov eax, [ebx+esi*2]
mov ax, [a32 5]
a32 mov ax, [5]
a16 mov ax, [5]
asp mov ax, [5]
o32 push 5
osp push 5
o16 push 5
push dword 5
a32 loop $
a16 loop $
loop $, ecx
loop $, cx
mov ax, [dword 5]
mov ax, [word 5]
mov [dword 5], al
o32 ret
o16 iret
iretd
iretw
pushad
pushaw
jecxz $
jcxz $
a32 movsb
a32 rep movsd
o32 jmp $
o32 call $
ss mov ax, [bx]
es mov ax, [bx]
;;;; -f bin -w+all
bits 16
[ss:bx] equ 5
;;;; -f bin -w+all
bits 16
mov ax, [ss:bx]
mov ax, [es:bp+di+5]
mov ax, [cs:5]
mov ax, [ds:0x1234]
mov ax, [fs:ebx]
mov ax, [gs:bx]
wait fninit
fwait
lock add [bx], ax
rep movsb
repne scasb
repz cmpsb
;;;; -f bin -w+all
bits 32
mov eax, [bx+si]
mov eax, [ebx+esi*2]
mov eax, [a16 5]
a16 mov eax, [5]
a32 mov eax, [5]
asp mov eax, [5]
o16 push 5
osp push 5
o32 push 5
a16 loop $
a32 loop $
loop $, cx
mov eax, [word 5]
mov eax, [dword 5]
mov [word 5], al
o16 ret
a16 movsb
ss mov eax, [ebx]
;;;; -f bin -w+all
bits 64
mov eax, [ebx]
mov eax, [rbx+rsi*2]
mov eax, [a32 5]
a32 mov eax, [5]
a64 mov eax, [5]
asp mov eax, [5]
mov eax, [qword 5]
mov eax, [dword 5]
mov [qword 5], al
a32 loop $
loop $, ecx
loop $, rcx
jecxz $
jrcxz $
o64 push 5
o16 push 5
osp push rax
o64 mov eax, ebx
o64 ret
o16 ret
o64 iret
a32 movsb
a32 rep stosq
mov eax, [fs:5]
mov eax, [gs:rbx]
;;;; -f bin -w+all
bits 64
o32 push 5
o32 push rax
ss mov eax, [rbx]
es mov eax, [rbx]
mov eax, [ds:rbx]
;;;; -f bin -w+all
bits 64
a16 mov eax, [5]
mov eax, [bx]
a16 loop $
;;;; -f bin -w+all
bits 32
mov cr8, eax
mov eax, cr8
;;;; -f bin -w+all
bits 32
o64 mov eax, ebx
a64 mov eax, [ebx]
mov eax, [rbx]
mov eax, [ebx+si]
mov eax, [a16 ebx]
{rex} mov eax, ebx
{rex2} mov eax, ebx
mov rax, 5
mov r8d, 5
lock mov cr8, eax
mov spl, 5
;;;; -f bin -w+all
bits 16
mov cr8, eax
;;;; -f bin -w+all
bits 16
o64 mov ax, bx
a64 mov ax, [bx]
{rex} mov ax, bx
mov xmm8, xmm1
;;;; -f bin -w+all
bits 32
cpu 386
mov cr8, eax
vaddps xmm0, xmm1, xmm2
cmovz eax, ebx
;;;; -f bin -w+all
bits 64
{vex} vaddps xmm0, xmm1, xmm2
{vex2} vaddps xmm0, xmm1, xmm2
{vex3} vaddps xmm0, xmm1, xmm2
{evex} vaddps xmm0, xmm1, xmm2
{vex} vpdpbusd xmm0, xmm1, xmm2
{evex} vpdpbusd xmm0, xmm1, xmm2
vpdpbusd xmm0, xmm1, xmm2
{vex3} vaddps xmm0, xmm1, xmm10
{evex} vaddps xmm0, xmm1, [rax+64]
{evex} vaddps xmm0, xmm1, [rax+65]
;;;; -f bin -w+all
bits 64
{rex} mov r16, rax
{rex2} sysret
{rex} in al, dx
;;;; -f bin -w+all
bits 64
{vex2} vaddps xmm0, xmm1, xmm10
{vex} vaddps xmm16, xmm1, xmm2
{vex} vaddps zmm0, zmm1, zmm2
{vex} addps xmm0, xmm1
{evex} addps xmm0, xmm1
{evex} mov eax, ebx
{rex} vaddps xmm0, xmm1, xmm2
{rex2} vaddps xmm0, xmm1, xmm2
{evex} vzeroupper
{vex} vpaddd xmm0, xmm1, [rax]{1to4}
{rex2} vaddps xmm17, xmm1, xmm2
;;;; -f bin -w+all
bits 32
vaddps xmm0, xmm1, xmm2
{evex} vaddps xmm0, xmm1, xmm2
vpgatherdd xmm1, [eax+xmm2*4], xmm3
;;;; -f bin -w+all
bits 32
vaddps xmm8, xmm1, xmm2
vaddps xmm0, xmm9, xmm2
vaddps xmm0, xmm1, xmm18
vpgatherdd xmm1, [eax+xmm9*4], xmm3
;;;; -f bin -w+all
bits 64
vaddps zmm1, zmm2, zmm3, {rn-sae}
vaddps zmm1, zmm2, zmm3, {rd-sae}
vaddps zmm1, zmm2, zmm3, {ru-sae}
vaddps zmm1, zmm2, zmm3, {rz-sae}
vcmpps k1, zmm2, zmm3, {sae}, 5
vaddss xmm1, xmm2, xmm3, {ru-sae}
vcvttps2dq zmm1, zmm2, {sae}
vaddps zmm1, zmm2, [rax]{1to16}
vaddps ymm1, ymm2, [rax]{1to8}
vaddps xmm1, xmm2, [rax]{1to4}
vaddps zmm1{k3}{z}, zmm2, zmm3, {rz-sae}
;;;; -f bin -w+all
bits 64
vaddps ymm1, ymm2, ymm3, {rn-sae}
vaddps xmm1, xmm2, xmm3, {rz-sae}
vcmpps k1, ymm2, ymm3, {sae}, 5
;;;; -f bin -w+all
bits 64
cs jne $+3
ds jne $+3
{pt} jne $+3
{pn} jne $+3
{pt} jmp $+3
{pn} mov eax, ebx
bnd jmp $+3
bnd jne $+3
bnd call $+5
bnd ret
nobnd ret
rep ret
;;;; -f bin -w+all
bits 64
jne $+2, cs
bnd jmp short $+3
repne ret
bnd mov eax, ebx
nobnd mov eax, ebx
;;;; -f bin -w+all
default bnd
bits 64
jmp $+3
jmp short $+3
nobnd jmp $+3
ret
nobnd ret
call $+5
;;;; -f bin -w+all
default bnd
bits 64
repne ret
;;;; -f bin -w+all
bits 64
rep addps xmm0, xmm1
repne addps xmm0, xmm1
o16 addps xmm0, xmm1
osp addps xmm0, xmm1
rep addpd xmm0, xmm1
repne movss xmm0, xmm1
o16 movss xmm0, xmm1
rep vaddps xmm0, xmm1, xmm2
o16 vaddps xmm0, xmm1, xmm2
rep crc32 eax, bl
o16 crc32 eax, bl
rep popcnt eax, ebx
repne popcnt eax, ebx
o16 movbe eax, [rax]
o16 adcx eax, ebx
rep rdrand eax
o16 rdrand eax
repne umonitor rax
a32 umonitor rax
umonitor eax
a32 monitor
movdir64b eax, [ebx]
invpcid rax, [rbx]
o16 invpcid rax, [rbx]
rep nop
pause
rep pause
;;;; -f bin -w+all
bits 64
a32 movdir64b rax, [rbx]
;;;; -f bin -w+all
bits 32
umonitor ax
umonitor eax
a16 umonitor eax
movdir64b ax, [bx]
movdir64b eax, [ebx]
o16 rdpid eax
monitor ax, ecx, edx
monitor eax, ecx, edx
clzero ax
clzero eax
;;;; -f bin -w+all
bits 32
enqcmd eax, [ebx]
;;;; -f bin -w+all
bits 64
mov eax, r16d
add r16, r17
lar r16, r17
movaps xmm0, [r16]
vaddps xmm0, xmm1, [r16]
{rex} add r16, r17
jmp r16
jmpabs 0x123456789
push r16
push2 rax, rbx
pushp rax
pop2p rax, rbx
add rax, rbx, rcx
{nf} add rax, rbx
{nf} add rax, rbx, rcx
{zu} setz al
;;;; -f bin -w+all
bits 64
mov ah, r16b
xsave [r16]
setzu al
{zu} setz [rax]
{zu} mov eax, ebx
;;;; -f bin -w+all -O0
bits 64
jmp $+3
jne $+3
add eax, 1
push 1
mov rax, 5
;;;; -f bin -w+all -O1
bits 64
jmp $+3
jne $+3
add eax, 1
push 1
mov rax, 5
;;;; -f bin -w+all
bits 32
start:
jne near_one
jmp near_one
times 100 nop
near_one:
jne start
jmp start
times 20 nop
far_one:
jne start
jmp start
jne far_two
jmp far_two
times 121 nop
far_two:
jmp far_three
times 127 nop
far_three:
jmp far_four
times 128 nop
far_four:
times 126 nop
jmp far_four
times 124 nop
back:
times 125 nop
bnd jmp back
back2:
times 126 nop
jne back2
back3:
times 127 nop
jne back3
;;;; -f as86 -w+all
section .text
extern printf
extern one, two
common area 40
global start
start:
dw 5
dw start
dd start+3
dd printf+4
dw printf-300
dd two+70000
dd two+0x1000000
dd two-1
call printf
call one+5
mov ax, [data1]
mov ax, [bss1+3]
times 200 db 7
section .data
data1: dw 7
dd data1
dd bss1
dd area
section .bss
bss1: resb 300
bss2: resw 5
