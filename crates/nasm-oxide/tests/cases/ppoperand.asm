;;;; -t -f bin -w+all
bits 32
mov [byte ebx], 1
mov [word ebx], 1
mov [dword ebx], 1
fld [tword ebx]
fld [qword ebx]
movdqa xmm0, [oword ebx]
inc [long ebx]
;;;; -t -f bin -w+all
bits 32
mov eax, [near ebx]
;;;; -f bin -w+all
bits 32
mov eax, [a16 a16 bx]
mov eax, [a32 a32 ebx]
mov eax, [byte ebx+1]
mov eax, [dword ebx+1]
mov eax, [nosplit ebx*2]
mov eax, [word 5]
mov eax, [dword 5]
;;;; -f bin -w+all
bits 32
mov eax, [a16 a32 ebx]
mov eax, [word ebx+1]
mov eax, [qword ebx+1]
mov eax, [near ebx]
mov eax, [tword ebx]
;;;; -f bin -w+all
bits 64
vaddps zmm1{k1}{z}, zmm2, [rax]{1to16}
vaddps zmm1, zmm2, [rax]{1to16}{1to8}
vaddps zmm1, zmm2, [rax]{1to16}{1to16}
vaddps zmm1, zmm2, zmm3, {rn-sae}
vcmpps k1, zmm2, zmm3, {sae}, 5
vcvtps2pd xmm1, [rax]{1to2}
vcvtps2pd ymm1, [rax]{1to4}
vcvtps2pd zmm1, [rax]{1to8}
vcvtqq2ps xmm1, [rax]{1to2}
vaddph zmm1, zmm2, [rax]{1to32}
vaddph xmm1, xmm2, [rax]{1to8}
vaddpd xmm1, xmm2, [rax]{1to2}
vfpclassps k1, [rax]{1to16}, 5
;;;; -f bin -w+all
bits 64
vaddps zmm1{k1}{k2}, zmm2, zmm3
vaddps zmm1, zmm2, [rax]{k1}
vaddps zmm1{sae}, zmm2, zmm3
vaddps zmm1, zmm2, zmm3, {sae}
vaddps zmm1, zmm2, zmm3{rz-sae}
vaddps {z}, zmm1, zmm2
vaddps zmm1, zmm2, {z}
vaddps zmm1{5}, zmm2, zmm3
vaddps zmm1{k1} zmm2, zmm3
vcvtps2pd ymm1, [rax]{1to2}
vcvtps2pd zmm1, [rax]{1to16}
vmovaps zmm1, [rax]{1to16}
mov eax, ebx{k1}
mov eax, [rbx]{1to4}
vpaddb zmm1, zmm2, [rax]{1to16}
;;;; -f bin -w+all
bits 32
mov eax, [ebx*0+ecx]
mov eax, [esp*1]
mov eax, [esp*2]
mov eax, [ebx+esp]
mov eax, [ebx*3]
mov eax, [ebx*7]
mov eax, [ax]
mov eax, [bx+cx]
mov eax, [{1to16}]
mov eax, [[ebx]]
mov eax, [ebx
mov eax, [ebx, ecx
mov eax, [ebx] ecx, edx
mov eax, ebx ecx, edx
mov eax, [ebx]]
mov eax, []
mov eax, [,]
;;;; -f bin -w+all
bits 32
mov eax, [ebx*2+ecx*2]
mov eax, [eax+ebx+ecx]
mov eax, [eax+ebx+ecx+edx]
mov eax, [eax+ebx*2+ecx]
mov eax, [cr0]
mov eax, [cr0+cr1]
mov eax, [cr0+cr1+cr2]
mov eax, [ebx*2+cr0]
;;;; --reproducible -f elf32 -w+all
extern ext
extern far_ext
section .data
other: dd 1
section .text
x: nop
mov eax, [ext-$]
mov eax, [ext-$$]
mov eax, [ext-x]
mov eax, [other-x]
mov eax, [ext wrt ..got]
mov eax, [ext+ebx wrt ..gotoff]
mov eax, ext-$
lea eax, [ext-$+ebx]
;;;; --reproducible -f elf32 -w+all
extern ext
extern far_ext
section .data
other: dd 1
section .text
x: nop
mov eax, [ext-other]
mov eax, [ext-$-$]
mov eax, [ext+far_ext]
mov eax, [ext*2]
mov eax, [-ext]
mov eax, [x-other]
mov eax, ext-other
mov eax, ext+far_ext
mov eax, ext*2
mov eax, -ext
mov eax, ext-$-$
mov eax, seg ext
dd ext-$, ext-other, ext+far_ext, ext*2, -ext, other-$, x-other
dd ext-$-$, ext wrt ..got, other-other, x-x, $-x
dd eax, eax+ebx, eax*2, {1to16}
;;;; -f bin -w+all
bits 32
a equ 0x10:7
b equ 0x40000010:5
mov eax, a
mov eax, a+b
mov eax, a-a
mov eax, a*2
mov eax, [a]
mov eax, [a+b]
dd a, a+b, a-b, a*2, -a
dw a, b
;;;; -f bin -w+all
bits 32
strict add eax, 1
strict mov eax, 1
strict strict add eax, 1
cs
cs nop
cs cs nop
rep rep movsb
add strict eax, 1
add eax, strict 1
add eax, strict dword 1
add eax, strict byte 1
add eax, dword 1
add eax, byte 1
add eax, byte 300
push strict dword 1
push strict 1
push dword 1
imul eax, ebx, strict dword 1
jmp strict short $
jmp strict near $
jmp strict $
;;;; -f bin -w+all
bits 32
eax add eax, 1
eax
cs ds nop
rep repne movsb
;;;; -f bin -w+all
bits 32
nop eax,
mov eax, dword word 1
mov dword word eax, 1
mov byte al, 1
mov word eax, 1
mov dword eax, 1
mov eax, word ebx
mov near eax, ebx
mov abs eax, ebx
fadd to st1
fadd st1
jmp far eax
jmp near eax
jmp short eax
jmp dword eax
jmp word ax
jmp far [ebx]
jmp far dword [ebx]
jmp far word [ebx]
jmp near [ebx]
jmp near dword [ebx]
;;;; -f bin -w+all
bits 32
mov eax, 1, 2, 3, 4, 5, 6
vpermil2ps xmm1, xmm2, xmm3, xmm4, 1
vpermil2ps xmm1, xmm2, xmm3, xmm4, 1, 2
mov far eax, ebx
mov eax, far ebx
mov eax, far 5
mov to eax, ebx
mov nosplit eax, ebx
;;;; -f bin -w+all
bits 32
start:
jmp near start
jmp short start
jmp start
jmp byte start
jmp abs start
jmp short near start
jmp near short start
jne near start
jne short start
jne start
jne byte start
jne abs start
jecxz start
jecxz near start
jecxz short start
loop start
loop near start
loop byte start
call start
call near start
call abs start
jmp near dword start
jmp near word start
jmp word start
jmp dword start
bits 64
jrcxz start
jrcxz near start
jmpabs 0x123456789
jmp near qword start
;;;; -f bin -w+all
bits 32
start:
jmp far start
jne far start
jecxz far start
loop far start
call short start
call far start
call byte start
bits 64
jrcxz far start
loop abs start
;;;; -f bin -w+all
bits 16
cpu 8086
start:
jne done
jne near done
jmp done
times 200 db 0
done:
jne start
jmp start
;;;; -f bin -w+all
bits 16
cpu 8086
start:
jne short done
jne byte done
jmp short done
times 200 db 0
done:
;;;; -f bin -w+all
bits 32
%assign n 110
%rep 24
start%+n:
times n db 0
jmp start%+n
start2%+n:
times n db 0
jne start2%+n
start3%+n:
times n db 0
bnd jmp start3%+n
jmp end%+n
times n db 0
end%+n:
jne end2%+n
times n db 0
end2%+n:
%assign n n+1
%endrep
;;;; -f bin -w+all -O0
bits 32
a: jmp a
jne a
jmp b
jne b
add eax, 1
add eax, c
push 1
push c
imul eax, ebx, 5
shl eax, 1
shl eax, c
mov eax, [ebx+c]
b: ret
c equ 1
;;;; -f bin -w+all -O1
bits 32
a: jmp a
jmp b
add eax, c
push c
shl eax, c
mov eax, [ebx+c]
b: ret
c equ 1
;;;; -f bin -w+all
bits 32
add eax, c
add ebx, c
add bx, c
add ebx, d
add bx, d
push c
push d
shl eax, c
shl eax, d
add ebx, strict c
add ebx, strict dword c
add ebx, strict byte c
int e
imul eax, ebx, c
bits 64
mov rax, c
mov rax, f
mov rax, g
mov rax, h
add rax, c
add rax, f
add rax, g
c equ 1
d equ 200
e equ 3
f equ 0xffffffff
g equ -0x80000000
h equ 0x123456789
;;;; -f bin -w+all
%use masm
bits 32
mov eax, [flat:ebx]
mov eax, ds:[flat:x]
mov eax, dword ptr flat:x
mov eax, dword ptr [ebx]
mov eax, dword ptr 4[ebx]
mov eax, offset x
x: ret
;;;; -f bin -w+all
%use masm
bits 32
mov eax, flat:[ebx]
mov eax, dword ptr flat x
mov eax, offset flat:x
x: ret
;;;; -f bin -w+all
bits 64
bndldx bnd0, [rax+8, rbx]
bndldx bnd0, [rax, rbx*1]
bndldx bnd0, [rax, rbx*2]
bndldx bnd0, [rax+rbx]
bndldx bnd0, [rax+rbx*1]
bndldx bnd0, [8, rbx]
bndldx bnd0, [8]
bndldx bnd0, [8, 0]
bndldx bnd0, [rax, 0]
bndldx bnd0, [rbx, rax]
bndstx [rax+8, rbx], bnd0
bndmk bnd0, [rax, rbx]
bndmk bnd0, [rax+rbx*4]
tileloadd tmm0, [rax, rbx]
tileloadd tmm0, [rax+rbx*4]
tileloadd tmm0, [rax]
tileloadd tmm0, dword [rax+rbx*4]
tileloadd tmm0, zword [rax+rbx*4]
tilestored [rax+rbx*4], tmm0
tilestored qword [rax+rbx*4], tmm0
mov eax, [rax, rbx]
mov eax, [rax, 0]
x: ret
;;;; -f bin -w+all
bits 64
bndldx bnd0, [rax, 4]
bndldx bnd0, [rax, rbx+rcx]
bndldx bnd0, [rax, rbx+rcx*1]
bndldx bnd0, [rax+rbx*2, rcx]
bndldx bnd0, [rax+rbx, rcx]
bndldx bnd0, [rax, x]
bndldx bnd0, [rax, rbx+x]
bndldx bnd0, [rax, rbx wrt x]
x: ret
;;;; --reproducible -f elf64 -w+all
extern ext
bndldx bnd0, [ext, rax]
;;;; --reproducible -f elf64 -w+all
extern ext
bndldx bnd0, [rax, ext]
bndldx bnd0, [rax, rbx+ext]
bndldx bnd0, [rax, ext wrt ..got]
bndldx bnd0, [rax, ext-$]
;;;; -f bin -w+all
bits 32
mov eax, 4[ebx]
mov eax, x[ebx*2]
mov eax, ebx[4]
mov eax, ds:[ebx]
mov eax, ds:ebx
mov eax, ds:5
mov eax, es:x
mov eax, [es:ebx]
mov eax, [fs:ebx]
mov eax, [gs:ebx]
fs mov eax, [ebx]
mov [fs:ebx], eax
mov eax, [ds:ebx]
mov eax, [ss:ebp]
mov eax, [cs:5]
x: ret
bits 64
default rel
mov eax, [x]
mov eax, [fs:x]
mov eax, [gs:x]
mov eax, [es:x]
mov eax, [abs x]
mov eax, [rel x]
default abs
mov eax, [x]
mov eax, [rel fs:x]
default rel, fs:rel
mov eax, [fs:x]
mov eax, [gs:x]
default gs:rel
mov eax, [gs:x]
default fs:abs, gs:abs
mov eax, [fs:x]
;;;; -f bin -w+all
bits 32
mov eax, [4][ebx]
mov eax, [ebx][4]
mov eax, 4[ebx][ecx]
mov eax, eax:[ebx]
mov eax, [eax:ebx]
mov eax, [es+1:ebx]
mov eax, es+1:[ebx]
mov eax, es*2:[ebx]
mov eax, [es*2:ebx]
mov eax, [es:fs:ebx]
mov eax, es:fs:[ebx]
mov eax, [5:ebx]
mov eax, 5:[ebx]
fs mov eax, [gs:ebx]
mov eax, es:
mov eax, [es:]
x: ret
bits 64
default rel
default abs
default rel, fs:rel
default gs:rel
default fs:abs, gs:abs
;;;; -f bin
bits 32
mov [ebx], x
x equ 5
;;;; -f bin
bits 32
add [ebx], x
x equ 5
;;;; -f bin
bits 32
mov dword [ebx], x
mov [ebx], eax
mov eax, x
push x
shld [eax], ebx, x
imul eax, [ebx], x
shl dword [ebx], x
bits 64
x equ 5
;;;; -f bin
bits 32
mov [ebx], dword x
bits 64
vextractf128 [rax], ymm1, x
x equ 5
;;;; -f bin
bits 32
shl [ebx], x
x equ 5
;;;; -f bin
bits 32
test [ebx], x
x equ 5
;;;; -f bin
bits 32
mov [ebx], 5
add [ebx], 5
shl [ebx], 1
inc [ebx]
push [ebx]
jmp [ebx]
call [ebx]
fld [ebx]
movsx eax, byte [ebx]
movzx eax, word [ebx]
movzx ax, byte [ebx]
movzx ax, word [ebx]
movzx eax, bl
movzx eax, bx
movzx eax, ebx
movsx ax, bx
movzx ax, ebx
cvtsi2ss xmm0, [ebx]
cvtsi2ss xmm0, dword [ebx]
cvtsi2sd xmm0, [ebx]
bits 64
cvtsi2ss xmm0, [rbx]
cvtsi2ss xmm0, dword [rbx]
cvtsi2ss xmm0, qword [rbx]
cvtsi2sd xmm0, qword [rbx]
cvtsi2ss xmm0, rbx
movsx rax, dword [rbx]
movsxd rax, [rbx]
movsxd rax, ebx
movzx rax, dword [rbx]
movzx rax, ebx
push [rbx]
push word [rbx]
push qword [rbx]
jmp far [rbx]
call far [rbx]
jmp far dword [rbx]
jmp far qword [rbx]
o32 call far [rbx]
o64 call far [rbx]
;;;; -f bin
bits 32
movzx eax, [ebx]
cvtsi2ss xmm0, qword [ebx]
bits 64
cvtsi2sd xmm0, word [rbx]
movsx rax, [rbx]
movzx eax, dword [rbx]
push dword [rbx]
o16 jmp far [rbx]
;;;; -f bin
bits 32
jmp 5:6
jmp dword 5:6
jmp word 5:6
jmp 5:dword 6
jmp 5:word 6
jmp word 5:dword 6
jmp far 5:6
jmp far dword 5:6
call 5:6
call word 5:6
call dword 5:6
call far word 5:6
o16 jmp 5:6
o32 jmp 5:6
bits 16
jmp 5:6
jmp dword 5:6
jmp word 5:6
call 5:dword 6
bits 64
;;;; -f bin
bits 32
jmp dword 5:word 6
jmp byte 5:6
jmp 5:byte 6
jmp qword 5:6
mov 5:6, eax
mov eax:5, 6
mov eax:ebx, 6
add 5, 6
bits 16
bits 64
jmp 5:6
;;;; -f bin
bits 64
v4fmaddps zmm1, zmm4+3, [rax]
v4fmaddps zmm1{k1}, zmm4+3, [rax]
v4fmaddps zmm1, zmm4, [rax]
v4fmaddps zmm1, zmm4+0, [rax]
v4fmaddps zmm1, zmm4-1, [rax]
v4fmaddps zmm1, zmm5+3, [rax]
vp2intersectd k2+1, zmm1, zmm2
vp2intersectd k2, zmm1, zmm2
mov eax, ebx-ebx
mov eax, ebx+x-x
x: ret
;;;; -f bin
bits 64
v4fmaddps zmm1, zmm4+1, [rax]
v4fmaddps zmm1, zmm4+2, [rax]
v4fmaddps zmm1, zmm4+7, [rax]
v4fmaddps zmm1, zmm4+15, [rax]
v4fmaddps zmm1, zmm4+31, [rax]
v4fmaddps zmm1, zmm4+32, [rax]
v4fmaddps zmm1, zmm4+63, [rax]
vp2intersectd k2+3, zmm1, zmm2
vaddps zmm1, zmm2+1, zmm3
vaddps zmm1, zmm2+3, zmm3
mov eax, ebx+1
mov eax, ebx+2
mov eax, ebx*2
mov eax, ebx+ecx
mov eax, ebx+x
mov eax, -ebx
mov eax+1, ebx
x: ret
;;;; -f bin -w+all
bits 64
mov ah, bl
rex mov ah, bl
rex.w mov eax, ebx
rex2 mov eax, ebx
{rex} mov al, bl
{rex2} mov eax, ebx
{vex} vaddps xmm1, xmm2, xmm3
{vex2} vaddps xmm1, xmm2, xmm3
{vex3} vaddps xmm1, xmm2, xmm3
{evex} vaddps xmm1, xmm2, xmm3
{evex} add eax, ebx
{evex} add eax, ebx, ecx
{vex} vpdpbusd xmm1, xmm2, xmm3
vpdpbusd xmm1, xmm2, xmm3
{evex} vpdpbusd xmm1, xmm2, xmm3
{nf} add eax, ebx
{nf} mov eax, ebx
{zu} setc al
{zu} imul eax, ebx, 5
mov r16d, eax
push2 rax, rbx
cpu x64
mov r16d, eax
bits 32
;;;; -f bin -w+all
bits 64
mov ah, r8b
mov r8b, ah
mov ah, sil
rex mov al, bl
rex2 mov ah, bl
{rex} vaddps xmm1, xmm2, xmm3
{rex} vaddps zmm1, zmm2, zmm3
{rex2} vaddps xmm1, xmm2, xmm3
{rex2} vaddps zmm1, zmm2, zmm3
{vex} vaddps zmm1, zmm2, zmm3
{vex2} vaddps xmm1, xmm2, xmm13
{vex} mov eax, ebx
{evex} mov eax, ebx
{nf} strict mov eax, ebx
strict {nf} mov eax, ebx
{nf} adc eax, ebx
{zu} setc [rax]
{zu} mov eax, ebx
cpu x64
vaddps xmm1, xmm2, xmm3
vaddps zmm1, zmm2, zmm3
{vex} vaddps xmm1, xmm2, xmm3
{evex} vaddps xmm1, xmm2, xmm3
vpdpbusd xmm1, xmm2, xmm3
cpu x64 avx
vaddps xmm1, xmm2, xmm3
vpdpbusd xmm1, xmm2, xmm3
vaddps zmm1, zmm2, zmm3
cpu x64 avx512f
vpdpbusd xmm1, xmm2, xmm3
bits 32
rex2 mov eax, ebx
{rex} mov al, bl
{rex2} mov eax, ebx
mov r8d, eax
;;;; -f bin -w+all
bits 32
bnd jmp $
bnd ret
bnd call $
nobnd jmp $
repne jmp $
rep ret
xacquire mov [ebx], eax
xrelease mov [ebx], eax
xacquire lock add [ebx], eax
xacquire add eax, ebx
xrelease mov eax, ebx
lock add eax, ebx
lock add [ebx], eax
lock mov [ebx], eax
default bnd
jmp $
nobnd jmp $
ret
default nobnd
ret
wait nop
ss mov eax, [ebx]
ss nop
ds nop
es nop
{pt} jne $
{pn} jne $
{pt} nop
{pn} jmp $
bits 64
ss nop
ss mov eax, [rbx]
;;;; -f bin -w+all
bits 32
bnd nop
nobnd nop
repne ret
repnz call $
default bnd
default nobnd
bits 64
;;;; -f bin -w+all
bits 16
o16 nop
o32 nop
osp nop
a16 nop
a32 nop
asp nop
osp mov ax, bx
osp push 1
o32 push 1
a16 mov ax, [bx]
asp mov ax, [ebx]
asp movsb
a32 movsb
a16 movsb
bits 32
o16 nop
o32 nop
osp nop
a16 nop
a32 nop
asp nop
osp mov eax, ebx
osp push 1
o16 push 1
a32 mov eax, [ebx]
asp mov eax, [bx]
a16 mov eax, [bx]
a16 mov eax, [5]
a32 mov eax, [5]
asp movsb
a16 movsb
mov eax, [word 5]
mov eax, [byte 5]
bits 64
o16 nop
o32 nop
o64 nop
osp nop
a32 nop
a64 nop
asp nop
o64 push 1
o16 push 1
o32 push 1
o64 ret
o16 ret
a32 mov eax, [ebx]
a64 mov eax, [rbx]
asp mov eax, [ebx]
a32 mov eax, [5]
mov eax, [dword 5]
mov eax, [qword 5]
mov rax, [qword 5]
a32 movsb
a64 movsb
o64 add eax, ebx
o16 add eax, ebx
o32 add ax, bx
;;;; -f bin -w+all
bits 16
o64 nop
a64 nop
a32 mov ax, [bx]
asp mov ax, [bx]
bits 32
o64 nop
a64 nop
a16 mov eax, [ebx]
asp mov eax, [ebx]
mov eax, [qword 5]
bits 64
a16 nop
a32 mov eax, [rbx]
a16 mov eax, [bx]
mov eax, [word 5]
;;;; -f bin -w+all
bits 64
mov eax, 5 * __?float32?__(1.0)
dq (1+2)*(3+4)
mov eax, y*z
dd y*z
dd ~y
x: ret
y equ 5
z equ 6
;;;; -f bin -w+all
bits 64
mov eax, x*x
dd ~eax, !eax, ~x
x: ret
y equ 5
z equ 6
;;;; -E
%assign a $
%assign b $$
%assign c label
%if $ > 5
%endif
%if $$ > 5
%endif
%if label > 5
%endif
;;;; --reproducible -f elf32 -w+all
uppercase
osabi 5
;;;; --reproducible -f elf32 -w+all
org 5
export x
safeseh x
map all
group g x
import x y
;;;; -f bin -w+all
org 5
uppercase
;;;; -f bin -w+all
export x
osabi 5
safeseh x
group g x
import x y
;;;; --reproducible -f win32 -w+all
global x
x: ret
export x
safeseh x
uppercase
;;;; --reproducible -f win32 -w+all
org 5
global x
x: ret
osabi 5
map all
;;;; --reproducible -f win64 -w+all
global x
x: ret
export x
;;;; --reproducible -f win64 -w+all
global x
x: ret
safeseh x
org 5
;;;; --reproducible -f coff -w+all
global x
x: ret
export x
;;;; --reproducible -f coff -w+all
global x
x: ret
safeseh x
osabi 5
;;;; --reproducible -f obj -w+all
segment one
global x
x: ret
export x
uppercase
import y dll y
group g one
;;;; --reproducible -f obj -w+all
segment one
global x
x: ret
org 5
osabi 5
;;;; --reproducible -f ieee -w+all
uppercase
;;;; --reproducible -f ieee -w+all
segment one
export x
group g one
org 5
;;;; -f ith -w+all
map all
export x
;;;; -f srec -w+all
osabi 5
;;;; --reproducible -f elf64 -w+all
osabi 5
%pragma elf64 foo
%pragma elf foo
%pragma output foo
%pragma xyzzy foo
%pragma
nop
;;;; --reproducible -f elf64 -w+all
export x
%pragma elf64 foo
%pragma elf foo
%pragma output foo
%pragma xyzzy foo
%pragma
;;;; -f bin -w+all
%pragma bin foo
%pragma xyzzy foo
%pragma output foo
%pragma asm foo
%pragma
nop
