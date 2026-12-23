;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
a32 vcvttsd2usi edx, xmm6
pslld xmm0, byte 256
add k2, k7, k6
fistp dword [rdi+rcx*8-0x80]
vcmpord_sps k6, zmm8, dword [cs:rcx+rcx+0x7fff]{1to16}
{evex} kxnor k2, k2, k0
vfmaddss xmm4, xmm1, [rbx+rbx+512], xmm2
{pt} lodsb
vmovaps ymm10{k1}{z}, ymm29
near2:
lodsw
vcvtph2bf8 xmm28, [fs:rcx+128]{1to8}
kortestb k3, k6
movsx r8, eax
sbb si, 0x7f
jmp $+2
xacquire vpsllw xmm15, xmm9, oword [rel r13+64]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
[bits 32]
vfnmsub132ph xmm3, xmm2, oword [gs:esp*1+64]
cs bsf bx, word [gs:di-4096]
[bits 64]
{nf} {zu} sal rsp, qword [es:rdi*1+rdi+0x12345678], r14b
ror r11d, esp, cl
fs vpshldvw xmm7, xmm28, [rbp+256]
{nf} {zu} sar rax, [rax+0x80], spl
vcvtph2ibs zmm3, zmm0
t1mskc r12, r15
rcr [rbx+0xffff], cx
{rex2} vfmsub213ps xmm7, xmm3, xmm0
near2:
{rex} fsincos
vptest ymm6, ymm15
mov k6, k0
vfmadd132ss xmm5, xmm0, dword [es:0x1234]
{evex} vsubph zmm2, zmm25,{rn-sae}, zmm10,{rz-sae}
vcmpunord_qps k6, xmm19, xmm10
times 2 vminpd ymm3, ymm0, yword [cs:rsp+0xffff]
vpcmpltd k7, xmm4, [rsi+256]{1to4}
vpmovuswb [cs:r12+0x80], xmm9
vcvtps2pd xmm6, qword [rdx+far1]
fsubr dword [rdi+rsp*1]
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
comisd xmm10, [rsi+0x8000]
vfnmsub312pd xmm11, xmm6, xmm9
rol byte [esi-0x80], 1
xor r14, 0
ortest k1, k6
tcvtrowps2bf16l zmm11, tmm1, r13d
shld k0, k1, 0x80
{evex} vpbroadcastb xmm14, r15b
{pn} vmovups zword [rdx+0x1000], zmm7
vcmpge_osps ymm14, ymm0, [es:rsp+0x7f]
near2:
a32 vmovupd zmm15, zmm3
rep sar r11w, si, rcx
iretq
{nf} {zu} ror r10d, r15d, -128
adc r15w, 255
blcic rdi, [nosplit rax+r13-0x80]
vpcmpgtud k5, ymm5, ymm24
vpackusdw xmm19, xmm7, xmm0
pavgb xmm2, xmm12
kxnor k4, k3, k5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
o32 vdivss xmm3, xmm0, [gs:0x1234]
salx edx, r14d, si
vgetexpps zmm4{k2}{z}, dword [abs gs:r10d]{1to16}
vrcp28sd xmm2, xmm2, xmm15
vorps ymm6, ymm5, ymm16
wrussd dword [rcx+0xffff], r8d
hint_nop19 esp
shrx ebx, r12d, r13w
near2:
movrs r10, qword [r9d+64]
vpmovsxbq xmm24{k1}{z}, [r13d*1+esi+0x80]
vmulph ymm2, ymm6, word [fs:r15+0x7fff]{1to16}
vptestnmd k1, zmm13, zword [gs:rdx+128]
[bits 32]
vpabsd zmm7, zword [far1]
vpcmpgtw k0, ymm6, ymm5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
sar dx, cl
vmovlps xmm3, xmm2, qword [bx+di+0x1000]
[bits 64]
fadd st0, st0
o64 vfpclasssd k4, qword [r12+rbx+0x7fff], 1
vpaddq zmm4{k5}{z}, zmm3, strict zword [r8*2+0x12345678]
near2:
vcmptrue_uspd xmm4, xmm6, strict [r10d*2+edx+8]
shr qword [es:r12+0x80], 5
notb k1, k0
vpsllvq xmm4, xmm3, oword [0]
vpshufd xmm15, oword [r12], 5
vsqrtps ymm4, [rsp+r15+512]{1to8}
psrld mm4, 0x7f
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vfmsub231ps xmm31, xmm15, [r9+r15*1+512]{1to4}
vpshufbitqmb k5, xmm23, xmm0
vfnmsub123ps xmm12, xmm12, [rdi+512]
lea r14, strict dword 0
vaesenc xmm11, xmm2, [rsi+r13-0x81]
vrangepd ymm9, ymm5, ymm2, byte 5
[bits 32]
invvpid esi, [eax*5]
xacquire vpcmpnltuw k3, zmm4, zmm1
vfmadd312sd xmm1, xmm1, xmm7
o16 vpmovsxwq xmm2, xmm1
cmpordpd xmm7, xmm6
near2:
mov cr0, esi
[bits 64]
lock rcr r11w, dx, cx
vpcmpgtq k3{k7}, xmm9, [r13*9+0x80]{1to2}
vpmullw xmm2, xmm23, xmm6
fcos
vpcmpltuw k6{k4}, zmm13, zmm2
{pt} vcvtneps2bf16 xmm1, [r12+r14*1+0x7fff]
sal rsp, qword [0x12345678], cl
pmulhuw xmm8, xmm0
cwde
resb 200
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpmaxud ymm1, ymm1, yword [bx+0xffff]
vmovdqu8 zmm4, [bx+si-8]
[bits 64]
cmpxchg16b [rel fs:0x1234]
vpabsb ymm14, ymm23
lsl si, r9w
pf2iw mm2, [rsi+128]
vcvttph2udq xmm5{k1}{z}, [edi+edi+256]
ccmpl 15, word [r9+0x80], -128
punpcklbw mm5, mm1
{pt} vcmplt_ospd k4{k2}, xmm18, xmm3
{vex} addd k3, k1, k2
near2:
vfnmadd132sh xmm7, xmm9, xmm8
{rex} rcl r11b, edx, strict dword 127
wait addps xmm3, oword [rsp*5+r10+1]
o64 vpandnd xmm6, xmm6, [rsi*4+r14]{1to4}
pcmpeqd mm2, mm0
vbroadcastsd ymm8, [rsi+256]
[bits 32]
loopew near1
vcmptrue_uqss k3, xmm3, dword [eax*2+ebp+0x80]
pmovsxbd xmm1{k2}{z}, dword [gs:edx+esp*8+0x80]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
[bits 32]
umov dx, dx
fninit
vpslld ymm3{k3}, ymm2, [esi+ebp*8+0x80]
pmulhrwc mm2, [es:ebx+edi*2-0x81]
loopd near1
vsubss xmm1, xmm1, xmm3
loopzd near2
[bits 64]
jrcxz far1+4
{rex} rdpkru
wait vandnps zmm5{k7}{z}, zmm15, zmm0
vpcompressw oword [r12+r14+1]{k6}, xmm6
near2:
cvttpd2pi mm6, xmm13
shiftl k1, k3, 127
vfnmsub132ss xmm1, xmm25, xmm1
{vex2} vpsubd xmm11, xmm7, xmm3
vsqrtps ymm8, [r11+rdx*1+far1]
unpck k3, k1, k7
vcmpnlt_usss xmm3, xmm0, qword [byte rbp+rbp*8]
vcmpneq_usps k4{k7}, zmm3, [fs:esp-4096]{1to16}
xrelease vmread qword [es:r13*9-8], r11
[bits 32]
loopnz word far1+4
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vcmpnlt_uspd ymm3, ymm14, yword [r9d*1+ecx+128]
vcmpeq_usss k7, xmm0, xmm6,{sae}
vpgatherqd xmm22, [ymm27]
vmovaps [gs:rsp+0x12345678], xmm2
o64 vpsubusw ymm3, ymm9, ymm7
xacquire shl byte [fs:r12*2+r11-0x81], cx
vpcmpltub k1, ymm7, [far1]
vpmovm2b ymm0, k6
loopzd byte 0x1000
packssdw xmm3, oword [cs:r15d+r15d-0x80]
near2:
mul r22d
vdivps ymm27, ymm6, ymm13
fmul st7
axor dword [rbp-0x81], esp
vfmadd132bf16 zmm0, zmm21, word [cs:rsp+64]{1to32}
vcvtpd2ps xmm0, ymm1
{vex} vcmpordpd xmm0, xmm5, [esi*2+r13d-4096]
adc byte [es:rbp*9+8], 5
{evex} vpmovwb xmm2{k4}{z}, ymm7
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
near1:
pand mm2, [gs:rcx+rsi-4096]
xrelease lock add r18w, r15w, 0x1
vptestnmd k4, ymm5, [nosplit rcx]
{evex} vrcpsh xmm0, xmm12, [rax+128]
times 2 vmovddup xmm2, xmm4
vmulbf16 xmm30, xmm14, word [rax-8]{1to8}
tcvtrowps2bf16l zmm1, tmm6, -128
xstore
{zu} shrd edx, dword [es:r21+r21+0x7f], ebx, cl
near2:
vprold zmm5, zmm5, 0x5
vcvtph2uqq zmm3, [rbp-4096]{1to8}
vpcmpngtud k0{k4}, zmm15, zmm8
prefetchw [rax+r15*1-0x81]
vpcmpnltuw k1, ymm17, [rax+rsi-0x81]
vcvtsh2ss xmm0{k2}, xmm11, [rdx+r11+0x80]
stc
vpgatherqq xmm3, qword [r14+xmm13*1+0xffff]
movzxb esi, bl
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
hint_nop20 r12w
vcmpfalse_oqps k6, xmm1, dword [cs:rsp+0x80]{1to4}
times 2 extrq xmm7, 0, -2147483648
vcmptruepd k2{k4}, zmm0, [dword gs:r15+rbp+64]{1to8}
vfnmsubpd xmm2, xmm7, oword [es:rsi+0xffff], xmm1
xor k0, k7, k6
fdivrp
vaddpd ymm6, ymm5, qword [r15-0x81]{1to4}
vbroadcastsd ymm15, xmm0
sar r11, r14, 1
kunpck k7, k4, k4
near2:
movd dword [$], mm6
vbroadcastf32x8 zmm3, yword [rcx+0x7f]
shr r12, qword [near1], 5
vp2intersectq k2, xmm7, [abs r15*1+rax-0x80]{1to2}
a64 vpcmpgew k1, xmm13, strict oword [gs:rsp+rbp+0xffff]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
[cpu 486]
near1:
xor r15w, [gs:near1]
near2:
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vfnmadd132bf16 ymm7, ymm7, ymm10
vpshldvd zmm0, zmm6, zword [gs:near1]
vpdpwsud xmm7, xmm6, oword [fs:rbp]
hint_nop50 sp
stgi
montmul
vcmpneq_osps k1, xmm11, [byte r9+0xffff]{1to4}
vpblendmw zmm6{k6}, zmm5, strict zword [cs:rdx+rsi]
vmovntps yword [fs:rcx*1+128], ymm18
retnw 127
vpmovsqw xmm7, ymm9
dec r10b
near2:
hint_nop22 ebp
{nf} xnorb k2, k6, k0
sfence
cs clflushopt [r15d+128]
vfmsub123sd xmm9, xmm9, strict qword [0]
vcmpltps k7{k4}, xmm7, xmm1
vpgatherqd ymm1, [r15+zmm9*8+512]
andn k0, k3, k6
vfnmsubpd ymm3, ymm11, yword [cs:edx+r10d+far1], ymm5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
ds vpcmpd k5{k3}, ymm16, ymm5, 128
vminmaxph xmm21{k6}, xmm26, xmm7, 127
vdivsd xmm7, xmm12, xmm11
times 2 vreducebf16 ymm7, word [rdi+r9*2+128]{1to16}, 0x7f
wrmsr
wait vmovdqa32 xmm5, xmm10
vcmptrue_uqpd k2, ymm3, qword [abs far1+5]{1to4}
invd
shl r23w, dx, ecx
near2:
loopzq $+2
sarx rcx, [fs:r28d*8+esp+512], r19
vreduceph ymm4{k2}{z}, ymm4, -129
vpmovswb qword [rsp+r15*8-0x81], xmm30
invpcid r10, oword [fs:r12+0x1000]
[bits 32]
pop ss
vcvttpd2uqqs xmm7{k4}, qword [es:edi+ecx+128]{1to2}
hint_nop44 edx
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
a64 vcmpneq_ospd k3, ymm7, ymm7
outsb
sub byte [rdi*9+128], r9b
mov k4, qword [fs:rcx+0x12345678]
vdivbf16 zmm12, zmm11, zmm0
vcvt2ph2bf8 xmm14, xmm24, xmm0
{rex} wrussd [0x1234], r8d
rcr word [rcx+r15*1+0x7fff], rcx
sar qword [es:rdx+rbx*4-0x80], cl
xacquire vcmplt_oqps xmm7, xmm0, oword [rbx+512]
vextractps dword [cs:edx+1], xmm5, 0x5
near2:
times 2 vmovupd xmm5, xmm7
vendscaleph ymm1, yword [rdi*2+rdi+64], ~5
vcvtps2ph xmm11{k7}, ymm1, -1
vpermpd ymm27, ymm25, [r11+rdx-0x80]{1to4}
or r15b, strict byte 127
vcvtsi2ss xmm9, xmm10, [nosplit rsi+256]
vfmaddsub231pd ymm0, ymm4, ymm4
fcmovnu st0, st5
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
fidivr dword [0x12345678]
vpdpwusds xmm7, xmm7, [$+100]
{nf} {zu} kmovb k7, k5
[bits 64]
crc32 r12, al
{nf} {zu} rol r13d, r12d, cx
vpdpwusd ymm0, ymm3, yword [r14+rax-8]
vpshldq ymm2, ymm2, yword [r10+0x12345678], -1
vcmpnlt_usps k6{k5}, xmm28, dword [es:r8d*8+esp+0x8000]{1to4}
verr bx
fnstenv [r11d+64]
vfnmadd213ps ymm2, ymm14, [es:rdx+0xffff]{1to8}
near2:
psubsw mm2, [r9+rbx*4+0x80]
times 2 hint_nop31 [rcx]
adc cx, 0x80
vpdpbusds zmm12, zmm22, [$+100]{1to16}
vpblendw xmm7, xmm4, xmm3, far1-near1
vfnmsub231pd ymm3, ymm1, qword [r8+0x7fff]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vpsraw xmm10, xmm7, oword [gs:rax*9+512]
vpsraw xmm8{k3}, xmm2, -128
vpmovqd yword [0], zmm3
vpmovsqd xmm6, ymm5
vpcmpgtud k3, zmm2, [abs 0]
outsd
ror qword [near1], 127
shl cl, spl, rcx
lfs r12, qword [rax*4+r10+far1]
vminmaxpd xmm8, xmm12, qword [es:rax+0x8000]{1to2}, 0xff
near2:
vpermb ymm1{k4}, ymm28, strict [far1]
cmppexadd dword [rbx+8], r15d, r13d
{pn} prefetchwt1 [r11-0x81]
vfpclasspd k2{k1}, oword [r8+512], ~5
vpclmulhqlqdq ymm21, ymm13, yword [rax+0x80]
{evex} axor [rcx+64], r14
sbb r31d, dword [cs:r8+rdi+far1], 0x80
fs vrcp14pd zmm12, zmm7
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vfnmadd312ps xmm1, xmm1, xmm8
[bits 32]
{vex} vucomiss xmm2, dword [fs:bp+0xffff]
vhsubpd ymm5, ymm4, ymm2
vorps xmm3, xmm3, xmm7
rep vpcmpnled k6, xmm0, xmm2
vprorvq zmm1, zmm0, [esp+esi*8+0x1000]
hint_nop34 bx
near2:
sqrtsd xmm0, qword [bp+di+512]
[bits 64]
ttcmmimfp16ps tmm2, tmm2, tmm1
vfnmadd213pd ymm11, ymm15, ymm7
shr [r11], 0x10000
vcvtph2ps xmm3, qword [r11+r11+64]
vmovsldup xmm7{k3}, oword [esp-4096]
shiftld k0, k1, -128
vcmplt_ossd k2{k7}, xmm6, xmm5,{sae}
vcvtps2ph xmm2{k3}{z}, xmm4, 0
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
movq xmm4, [r13+1]
rcr edx, r9d, rcx
[bits 32]
call di
vcmpord_spd k5, ymm2, qword [fs:ebp-8]{1to4}
rep vfnmadd321sd xmm3, xmm1, qword [ecx*3+far1]
vcmpbf16 k5{k3}, zmm7, zmm2, 0x5
vpmovswb ymm7, zmm4
vminmaxbf16 ymm2{k3}, ymm7, [cs:bp+di+0x80]{1to16}, 0x5
vmovlpd qword [ecx+esp], xmm4
vfnmadd132ss xmm6{k4}, xmm1, dword [esi-0x81]
[bits 64]
near2:
[bits 32]
dec ebx
vpdpbssds xmm6, xmm6, xmm5
vmovq qword [eax], xmm2
vfmadd231sd xmm6, xmm2, xmm2
times 2 pblendw xmm1, xmm7, -1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
[bits 32]
vpmovsxdq zmm4, yword [bp+si-0x81]
int03
[bits 64]
fs dec rax
vcvttsd2usi r13, xmm7
rcl qword [es:r15+r9+1], 1
sal edi, cx
vpmovusdw [r12+512], zmm6
vbroadcastsd ymm25, qword [r15d+r15d-8]
addq k4, k6, k7
near2:
vfmsub321sd xmm7, xmm0, xmm4
osp psrad mm0, [r13+1]
{nf} shr word [gs:0x12345678], rcx
bsf r8d, dword [fs:rbp*2+rbp+512]
adcx r15d, r11d
rcl word [rbx+0x7f], cx
vpmovmskb rsi, ymm0
times 2 vptestmb k7, zmm6, [es:rbp*2+128]
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
[cpu 386]
near1:
setno byte [far1+5]
cmp dword [fs:0x12345678], 0x0
near2:
[bits 32]
[bits 32]
jnge 0x1000
or al, 5
jmp near1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vpmovsxdq ymm26, [r11+rdi*2+512]
vcmpgt_osss xmm10, xmm0, qword [r15*2+rsi-0x80]
{evex} sarx edi, dword [rdi+128], spl
or word [0x1234], ax
rol r10, 1
xrelease lock vcompressps [fs:rdx+0x8000], xmm11
pi2fw mm2, qword [rsp]
[bits 32]
invept eax, [es:ebx+esi*1-0x81]
vpbroadcastw ymm0{k1}, word [$+100]
vmulpd ymm4, ymm4, ymm2
near2:
vpdpwssds xmm1{k1}, xmm1, oword [fs:edx-0x80]
[bits 64]
vpackssdw xmm10, xmm21, xmm3
{pt} pmvnzb mm4, [rdi*1-0x81]
vscatterpf0dps [r11d+zmm13+far1]
vpmullq ymm1, ymm4, ymm4
pabsb mm7, mm3
vmovupd ymm10, ymm8
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vbroadcastss xmm3, xmm7
vpcmpngtb k7{k4}, ymm6, yword [bx+128]
sar al, 18446744073709551615
vcmpneq_oqsd k4{k5}, xmm2, xmm7
vpmovzxbq xmm2, word [far1+5]
pfcmpgt mm2, strict [bx+di+0x12345678]
sub eax, 0x100000000
sub al, -1
[bits 64]
ds inc r24d, r17d
pavgusb mm6, mm6
vpscatterdq [xmm11+64], ymm1
near2:
vphaddw xmm0, xmm10, [rbp+rbp-0x80]
{nf} rol rcx, r20, cl
vaesdec xmm7, xmm21, oword [rax+rax-4096]
hint_nop41 dword [cs:r8*8+r13-4096]
vcmpneq_uqsd xmm13, xmm13, qword [r12+256]
{pn} ud1
vexpandps xmm4, oword [ecx+0x8000]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
fdiv st0, st5
xrelease pfcmpge mm4, mm7
{nf} mov r8d, k5
[bits 32]
sar eax, cl
wait movhpd qword [near1], xmm2
vpxor ymm2, ymm7, yword [0]
cmpeqss xmm7, dword [gs:di+0x80]
leavew
near2:
fistp [bp+si+far1]
[bits 64]
rcr bp, [gs:far1], rcx
vcmpngesd k7{k2}, xmm3, xmm10
mov k2, word [es:rax+0x8000]
vsqrtss xmm24{k6}, xmm12, dword [far1+5]
vcmpunordsd k6{k5}, xmm3, xmm0
test [es:rcx+rcx+0x1000], cl
vcvtuqq2ps xmm0, yword [gs:rbx*1+0x80]
vcmpfalsesd k1{k5}, xmm30, xmm15,{sae}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
xrelease lock vmovmskps r9, ymm0
vmxon [r12+0x12345678]
{nf} {zu} unpckw k5, k3, k1
osp vcmpltsd xmm8, xmm5, qword [rsi*1+0x7fff]
vpunpckhbw ymm1, ymm13, ymm2
vpcmpleub k7{k6}, ymm4, yword [gs:r14+rsp*1-0x81]
vcmpnle_usss k7{k6}, xmm7, dword [gs:rsi+8]
near2:
iret
vdpps xmm14, xmm12, oword [0], 0x0
shr bx, rcx
paddusw xmm7, [rel far1]
{nf} kmov k5, k3
{nf} imul rdi, qword [rsi+0x1000], far1
vcmplt_osps k0, xmm3, oword [fs:rsi+r9-4096]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
[default bnd]
near1:
vmovmskps r9d, ymm0
psrlw mm4, 2147483647
fucomi st6
tcvtrowps2phh zmm10, tmm5, -128
{vex} vcmpge_ospd xmm10, xmm3, oword [r12+0xffff]
adc r13, qword [rbx], rsi
vsubbf16 xmm14{k5}{z}, xmm1, oword [rsi+0x7fff]
vpcmpngtb k2, xmm9, oword [r12+256]
vcmpgt_oqps k5{k2}, ymm5, dword [fs:r8+0x8000]{1to8}
[bits 32]
vfnmadd231ss xmm4{k5}{z}, xmm5, xmm6
vpsllw ymm2, [ebp*3+64], 0x7f
near2:
vscatterpf0dpd [edx+ymm1-8]{k4}
{nf} vpord ymm0, ymm6, [word cs:di+128]
fs vpmovm2q ymm4, k2
vpsubq ymm3, ymm5, yword [edi+edi]
vaesenc ymm3, ymm3, ymm3
vpaddq ymm3, ymm1, ymm1
prefetchnta byte [ebx*4+0x7f]
vcmptrue_uqpd xmm3, xmm1, [bx+di]
vpermb zmm4, zmm5, [fs:0x12345678]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 32]
near1:
[bits 64]
{zu} or r8, [rdx+0x8000], 0x5
ktest k1, k2
vpclmulhqhqdq xmm2, xmm12, [rel cs:edi+edi]
vmovlps strict qword [r10+rsi*1+8], xmm0
rep kshiftr k3, k2, 0x5
kmov rdi, k7
rep vaddps xmm12, xmm4, oword [gs:0]
vfmadd231ss xmm2, xmm0, xmm26
{evex} vfixupimmpd zmm7{k6}, zmm12, zmm28,{sae}, 0x80
vmovups yword [fs:r8*3+far1], ymm1
near2:
vdpphps xmm6, xmm3, oword [es:r13+512]
vucomxsd xmm5, qword [r15*4+0x7fff]
vpdpbuuds xmm6, xmm0, xmm7
vextracti64x4 ymm10, zmm8, 127
cs vcmpeq_oqpd k7, zmm15, [far1]
vaesenclast xmm8, xmm11, xmm7
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
[default bnd]
near1:
[bits 64]
rcl bl, [rax+128], rcx
vfcmaddcph zmm20, zmm6, dword [rsp*1+0x1000]{1to16}
vcmpneqpd k1, xmm5, oword [ebp*8+0x8000]
vscatterpf0qpd [zmm17+512]
vcmplepd xmm0, xmm5, oword [r8d+64]
vprolq xmm29, oword [rdx+0x8000], near1-$
{evex} vcvtph2udq xmm17, xmm15
rcl rdx, rcx
{vex} vmaskmovpd ymm10, ymm11, yword [rsi+r15*8-0x80]
vgf2p8affineqb zmm23, zmm11, qword [rsp+rax+far1]{1to8}, -128
o32 vpdpbusds ymm3, ymm7, ymm6
near2:
vpmovusqb word [r12*1+rbx+64]{k5}, xmm5
lock vp2intersectd k2, ymm20, [edi+edi+0x7f]
vpscatterqd dword [gs:r10d+zmm4*4+1], ymm8
vpclmulhqlqdq zmm9, zmm0, zword [rax+r15*4+0x1000]
vpaddsw xmm2, xmm1, oword [abs fs:r9+rcx+128]
vcmpeqps k0, xmm2, dword [r10+far1]{1to4}
vmovq qword [edi+far1], xmm12
vmovd xmm1, strict dword [edi*4+512]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
cmpxchg dx, dx
ud2b
vpconflictd zmm6, zword [rbp+rbp-0x80]
fxrstor strict [gs:r11d+1]
rcr strict byte [gs:r15+0x80], ecx
{vex} kmovw k3, ecx
vpmovsqb xmm0, ymm8
div [rcx*8+0xffff]
ror [cs:rbp*3+512], 1
sar r13d, dword [rcx*1], cl
{evex} vpmulhuw zmm7, zmm3, zword [gs:rax]
near2:
times 2 hint_nop57 [abs $+100]
vpmovsqd ymm6, zmm0
vbmacxor16x16x16 zmm7, zmm9, zword [rbp-0x80]
vfmsubadd231ps ymm4, ymm1, yword [rdx+8]
times 2 shld bp, word [r14+r14+512], bp, 128
hint_nop far1, sp, [gs:r15+128]
{rex2} ror qword [fs:rsi+0x80], ecx
fincstp
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu x64]
near1:
minpd xmm5, oword [fs:r13+far1]
fstsw ax
shlx r13d, dword [cs:r13+0xffff], r14
near2:
[bits 32]
aad 0x7f
[bits 64]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
kmovw k3, sp
lock {nf} add rdx, rbx, -129
ror rsi, rcx
psubd xmm3, oword [r11d+r15d-0x80]
ror rcx, cl
vfmsub213pd ymm22{k3}{z}, ymm26, ymm7
shr word [r13+r13], 1
[bits 32]
jmp byte $
[bits 64]
fcmovne st2
vpscatterqq [rsp+xmm27*2-4096]{k4}, xmm1
near2:
eretu
popp rax:r19
vpshrdvd xmm1{k6}{z}, xmm6, [r13d+256]{1to4}
psubb mm2, mm2
vpmovsxdq ymm9, xmm4
loope near far1+4
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
vfixupimmps ymm31{k6}{z}, ymm7, [cs:rcx*4+256]{1to8}, 128
vcvt2ph2hf8s xmm1, xmm27, [fs:rdx-0x80]{1to8}
vcmpnlt_usss k2{k2}, xmm1, dword [rsp+1]
xorw k4, k2, k0
rol rax, rdx, 5
sbb r14, [gs:rsi+0x7fff], 5
vsha512rnds2 ymm0, ymm7, xmm14
push r11w
vpcmpgeb k6, zmm6, zword [nosplit r14*2+64]
times 2 {pt} cfcmovns r28d, r17d
near2:
vpcmpeqb k1{k2}, ymm27, yword [r10*2+rsp+0x7f]
fmul st4, st0
rcr r12w, ecx
paddq mm1, qword [r12*8]
blsmsk rcx, [cs:r14d+0x80]
enter -128, far1
vpmovswb xmm7, ymm1
vrangepd zmm3{k6}{z}, zmm3, qword [es:r8+far1]{1to8}, 0x80
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
movdqu xmm5, xmm3
vmovdqu32 zword [di+512], zmm6
retfw 0x7f
vcmpngt_uqpd ymm2, ymm1, yword [esi-8]
mov eax, cr0
vpmaxsb ymm0, ymm1, [ebx+0x7f]
subsd xmm7, [fs:ebp-0x80]
fdivrp st6
aesdecwide128kl [es:eax+0xffff]
[bits 64]
sal [r10d+eax*2+128], cl
near2:
mul r31b
vcvtuqq2ph xmm4, [rsi+rsi+0xffff]
vpaddsw ymm27, ymm1, [r15+0x7fff]
sbb ax, 0x80
vpcmpled k6{k3}, zmm25, zword [r9+r9+0x1000]
btc [fs:r9d*2+r9d-8], 0x7f
vpexpandq zmm4{k1}, zmm27
vmovaps zmm10{k1}, zmm13
xrelease vpmovm2b xmm5, k0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
vfmaddsub231ps xmm15, xmm15, strict oword [es:r13*2-0x80]
a32 loopne byte $+2
shl strict word [rbp], 127
movzxw r14w, r9w
salx r9d, dword [rbp+rdx*2+512], rdx
[bits 32]
rdshr [edi]
{evex} vcvtps2udq ymm1{k6}{z}, ymm5
[bits 64]
xrelease lock sub ax, word [0x12345678], strict word far1
wait hint_nop50 rax
vpbroadcastw ymm7, xmm15
near2:
movlps xmm5, [rsi+0x1000]
xacquire shr r18d, cl
vcmpfalse_oqsd k6, xmm14, xmm16
vfmsubadd231pd xmm5{k1}, xmm10, xmm23
vfcmaddcph ymm3, ymm4, [gs:rsi-4096]{1to8}
vcvttph2ibs xmm4, [$+100]
{vex3} vcmpngt_ussd xmm11, xmm3, xmm2
vpmovusqd [fs:rax+rax], xmm15
{evex} vminph zmm0, zmm22, [gs:r14+0x7f]{1to32}
rcr r15d, r16d, 1
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
{vex} kshiftl k1, k6, 0x5
saveprevssp
[bits 64]
ccmpnae 0, r13b, r25b
{vex3} pdep r14, rax, qword [r10+rsi*1+0x8000]
[bits 32]
xacquire loopz 0x1000
vmovshdup ymm2{k3}, [esp+ecx+1]
vpermi2q zmm3{k1}{z}, zmm2, qword [0]{1to8}
rol cl, far1
psrld xmm5, oword [cs:esi+esi+64]
imul esi, [ecx*2+eax+0x7fff], 0xff
near2:
sar dword [ebx+0xffff], 5
vpunpcklqdq xmm0, xmm1, oword [fs:eax+ebp+0x12345678]
vcmpnle_uspd k4, zmm2, [cs:edi+0x7fff]{1to8}
o32 vcmpnlt_uqps ymm5, ymm4, [esi+esi+0x7f]
[bits 64]
rcr strict qword [gs:r9+rcx+0x12345678], ax
movsd xmm24, qword [rbx]
{rex2} sar [rax+1], cx
phsubw mm2, [cs:rsi+rsi+512]
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
near1:
vpshad xmm0, xmm6, oword [bx+si]
[bits 64]
test rbx, qword [rdi-8]
times 2 or rbx, r14, rdx
ds mul r15, qword [0], 0xff
[bits 32]
bndcu bnd1, ecx
vcmpngt_uqsd xmm3, xmm4, xmm3
vcmpunord_sps ymm1, ymm7, ymm5
vrndscalesd xmm2, xmm1, xmm2, far1
o16 vpcmpltb k2, zmm5, zword [cs:edx*4+eax]
aesimc xmm7, oword [esp+0x1000]
[bits 64]
{nf} {zu} sar esp, [r14+rsi+64], cl
near2:
imul rbx
vpmovzxwq ymm29, xmm25
sal ch, byte [es:r14+0x7f], cx
vfmsub132ph xmm3, xmm4, oword [r10+rbp*1-8]
mov word [rdx*8+r11-8], 0xffff
blci rax, qword [$+100]
vcmpngeps ymm2, ymm6, [es:edx+ebx*1]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vfnmsub231pd ymm7, ymm16, yword [r8+128]
{rex} movntss dword [near1], xmm5
vpcmpleq k0, xmm6, [r10*2+rbx+0x12345678]
xacquire lock vcmpeq_uqpd xmm6, xmm11, oword [edx+edi]
repne vcmpgeps xmm1, xmm2, oword [rsi-0x81]
vpbroadcastmw2d ymm10, k2
vaddsh xmm3, xmm2, word [gs:r8+0x12345678]
vfmsub231pd xmm0, xmm13, [fs:rsp+128]
ds kandnw k3, k7, k0
vfnmadd312pd xmm11, xmm1, xmm1
vcmptrue_uspd ymm7, ymm1, [r14+64]
vcvtpd2dq xmm0, [rsi+128]
near2:
vpcmpud k2{k3}, xmm30, [cs:r10d+r10d+8]{1to4}, -128
blendvps xmm4, oword [r15d+0x7fff], xmm0
vmovq xmm31, qword [r15-4096]
xor strict byte [far1], 255
ud2a
vcmpneqsd xmm5, xmm6, qword [rsi*4-8]
vpunpckhwd zmm12, zmm22, [cs:r11+r11+0x7fff]
vcmpeq_usps k5, xmm6, [near1]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
near1:
kshiftrb k1, k6, 5
{nf} orq k1, k3, k5
vpcmpngtw k4, zmm8, [es:rdi+0xffff]
or rcx, 0x5
vfmsubadd231pd ymm4{k6}, ymm0, qword [r15+256]{1to4}
repne vpcmpistri xmm11, [fs:rcx+rcx+0xffff], 0x5
movaps xmm2, xmm13
vxorpd ymm1, ymm14, yword [rdx*8-4096]
{evex} vcvtpd2ph xmm6{k2}, [cs:r10d+r15d*1]{1to4}
fcmovne
vcvttps2udqs xmm0, xmm14
near2:
vpcmpled k5, ymm1, [byte edi]
vmovsh xmm2, xmm7, xmm2
vpackuswb zmm4, zmm8, zmm7
mov [r13+far1], k2
{evex} lzcnt ecx, dword [rbp+0x12345678]
vfmadd132ps xmm6, xmm9, [r10*2+0x8000]
vfmsub231sh xmm7, xmm0, [r13*2+64]
{vex} vcmpnleps ymm5, ymm2, yword [r15*1+r15+0x7f]
enqcmd r12, strict [fs:r13+0x1000]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
hint_nop59 bp
smsw rsp
fbstp tword [cs:$+100]
vrcpbf16 xmm13, xmm0
vcmpneq_ospd ymm2, ymm7, [r15d*1-4096]
vpcmpgeub k0, zmm0, zmm23
vsm4rnds4 ymm5, ymm1, [r10,rbp*8]
hint_nop2 r9
near2:
vpcmpb k1{k1}, zmm22, zword [rel es:rax+0x80], 0x0
{evex} vpdpwusds xmm0, xmm18, xmm7
vfmadd213pd xmm8, xmm7, [gs:rsi+rcx-0x80]{1to2}
xsave [es:r12+64]
vhaddps ymm5, ymm8, ymm0
vcvttph2uw ymm2, ymm3
vpblendmb ymm5, ymm5, ymm2
bt qword [r15+r15+0x8000], 0x7fff
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
pextrw rsp, xmm13, 2147483647
cmpsq
{evex} sub ax, 127
vfnmadd321ps ymm11, ymm10, ymm2
vpmuludq ymm3{k3}, ymm2, strict yword [r12+rsi+far1]
vpmaddubsw xmm25, xmm11, oword [fs:r15+0x7f]
vpcmpneqq k0{k4}, xmm2, qword [es:rbx+r15*2+0xffff]{1to2}
pmvlzb mm0, [byte r11+8]
vmptrld [r12*2+0x7fff]
rol r9w, 0x80
vmovddup xmm1, xmm4
near2:
times 2 mov gs, esp
a64 {vex} {nf} {zu} kxor k2, k6, k1
shld dx, sp, ax, cl
fs {vex} vaddsubps ymm12, ymm14, yword [rsi+rbp*4+0x8000]
ltr r8d
bzhi r14, qword [cs:edx+edi*2+64], rdx
vpxorq xmm11{k4}, xmm29, oword [ebp+0x1000]
fstp [0]
vgf2p8mulb zmm2, zmm0, zmm4
vbroadcastss ymm4{k7}, xmm13
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[cpu 486]
near1:
near2:
shr r30b, 1
fdivp
wait insw
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
sbb edi, dword [r12+rdx*4+0x12345678], edi
andn esp, r13d, [es:rsi+512]
{vex2} mov r12d, k2
vminbf16 ymm13, ymm7, ymm14
vcmpngt_uqss xmm7, xmm13, xmm0
vfmsubadd132ph xmm1{k1}, xmm6, xmm0
retn 0x5
{vex3} vfmadd132ps xmm3, xmm2, xmm1
xor rsi, rdi
vfnmsub213ps xmm13, xmm7, [gs:r8*5+0x7f]
near2:
vmaxsh xmm16, xmm4, xmm23
vpcmpuw k3, ymm2, strict yword [rsp+64], 0x5
vpbroadcastd xmm10, [dword gs:rdx+0x8000]
vpcmpuw k0{k6}, zmm4, zword [rax*2+0x7f], 0x80
fxam
vfmsubaddpd xmm1, xmm9, xmm1, oword [rax+rax+8]
{rex} tzcnt r9, [gs:r12+512]
vfmadd213ps xmm9, xmm2, xmm20
fldln2
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpaddb xmm13, xmm4, xmm2
vfmsubps ymm0, ymm1, ymm0, yword [r15d*2-4096]
times 2 vcmpnge_uqpd k5{k2}, ymm7, yword [ebx+0xffff]
vfmsub213bf16 zmm6{k5}, zmm1, zword [0x1234]
rdfsbase r15d
vfmaddpd xmm3, xmm5, xmm9, xmm5
vorpd xmm8, xmm23, oword [r13*9+128]
vcmpneq_uqpd k3{k2}, ymm28, [r9]{1to4}
near2:
vpblendmw xmm24, xmm2, oword [r14+far1]
fs vpdpwssd ymm1{k4}, ymm31, yword [r9+rbx+0x1000]
[bits 32]
kortestd k0, k1
vminmaxbf16 zmm6, zmm3, [near1], strict byte 128
loop strict near $+2
[bits 64]
test [cs:r14+r15*4+8], r11
vfmsubadd231ps ymm6, ymm4, yword [es:rax-0x80]
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
vfnmadd132ps xmm3{k4}{z}, xmm2, xmm4
[bits 64]
{vex3} vsubps ymm7, ymm5, yword [r14+r14*1-8]
o16 vpopcntq ymm4{k1}, yword [rdx+64]
asp psubb xmm1, xmm7
add ebx, -128
looped 0x1000
{rex2} hint_nop2 r9w
kmovw word [rdx*3-8], k7
psraw mm2, 32767
near2:
vmovsh xmm22{k5}{z}, word [edx*1-0x80]
vfnmadd231pd ymm29, ymm17, [byte es:eax+0x12345678]
vaddbf16 xmm10, xmm10, xmm9
pext r9d, r11d, dword [es:r14*2+rax+far1]
sub rbx, rax, rcx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
vpermi2w ymm6, ymm0, [es:bp+1]
sal eax, rcx
vpdpbusd ymm2, ymm7, yword [bp+256]
rep lddqu xmm0, [gs:edi+eax-0x81]
[bits 64]
sbb ebx, edx, 128
vunpcklps ymm8, ymm3, [0x1234]{1to8}
vcmpnge_usps ymm4, ymm2, yword [byte r9+128]
vmaxsd xmm0, xmm7, qword [cs:r14+0x12345678]
vpcmpnleuq k2{k5}, ymm1, ymm29
leave
vscalefph ymm10{k6}{z}, ymm17, ymm4
near2:
{rex2} pfnacc mm2, mm2
in ax, -1
vcmpngt_uqps k0{k3}, zmm1, [rsp-0x80]{1to16}
popp r21
pmulhrsw xmm5, [es:rdx*2+0x12345678]
tilerelease
vfmsub213ps ymm4, ymm25, ymm2
vpmaxsq ymm5, ymm31, qword [r12d+r12d+0x7f]{1to4}
vfrczsd xmm4, [r11*4+r11+64]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vrangepd xmm18, xmm2, [cs:rbp*8+rbx+0x1000]{1to2}, -128
{nf} rol r10b, [rax+1], 1
[bits 32]
punpckldq xmm5, xmm7
rcl al, 1
vpermt2q ymm0, ymm0, [edx+esp+0x80]
vmsave
vgf2p8affineinvqb zmm6{k7}, zmm5, qword [edx+0x8000]{1to8}, 0xff
vcvtneeph2ps ymm3, yword [di+bp+1]
vmresume
vfnmsub231sd xmm3, xmm3, [byte gs:esi+esi+8]
[bits 64]
hint_nop37 rdi
near2:
vcmpeq_oqpd k0, xmm28, qword [rax+r10+0x1000]{1to2}
hint_nop40 word [fs:0x12345678]
vpcmpnltub k5, zmm24, zmm6
adc esi, dword [rdi+r8*2+far1], -128
vscatterqpd [rdx+ymm3+8]{k6}, ymm9
mulpd xmm3, xmm0
xtest
sal r14, rcx
hint_nop5 r9
fucomp
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
vcmptrue_uqpd k3, xmm5, qword [bx+si+64]{1to2}
vfmaddss xmm5, xmm4, xmm4, xmm4
[bits 32]
vpcmpnleub k6, ymm2, yword [abs es:eax-0x80]
aesdec256kl xmm0, zword [fs:di+64]
[bits 64]
lsl rdx, ecx
vpcmpltuq k4, ymm5, [rbx+0x7fff]
[bits 32]
[bits 64]
lock sbb r9b, r15b, r15b
near2:
{zu} andb k2, k7, k5
fisttp qword [cs:r12+0x80]
kxnorw k5, k7, k2
neg [rdx+0x8000]
xacquire vsubps zmm13, zmm4, zword [rdi+rdi+0x80]
hint_nop4 r9
sar r9b, 1
vfmsubadd132pd zmm14{k3}{z}, zmm17, zmm3
bndmov bnd2, bnd1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpcmpnlew k1, xmm2, oword [bp+di-0x80]
bextr esp, ecx, 256
fpatan
{nf} {zu} mov edx, k4
vcmpord_qps xmm4, xmm3, [bp+0x80]
nop2
vpmaxuq xmm5{k4}{z}, xmm3, xmm2
vcmpfalse_ossd k2{k5}, xmm0, xmm2
{evex} vprorvq ymm7, ymm4, [cs:di-0x80]{1to4}
near2:
vroundps ymm7, yword [esp+ebp*1-4096], 128
vcmpunordsd xmm1, xmm6, qword [0]
{nf} movw k0, edx
[bits 64]
shr qword [cs:r10-4096], cl
{evex} vpermi2w xmm8, xmm7, xmm20
xchg ax, bx
cvtpd2ps xmm5, [rbx+rax+512]
vcvtph2qq zmm12, [fs:rax+rsi+8]{1to8}
vfnmadd132ps xmm1, xmm10, oword [rdi+8]
{nf} vpsllw ymm2, ymm11, 0x7f
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
[bits 64]
sub [r14+0x1000], 65535
vpsubsw zmm10, zmm5, zword [es:r9*9]
fptan
vrsqrtps ymm7, ymm8
[bits 32]
call -128
lea edi, [si+8]
vdivps xmm5, xmm6, oword [esi+esi]
smsw ebp
near2:
[bits 64]
vmovddup ymm6, ymm7
movq strict [far1+5], xmm0
vpmaxsb zmm6, zmm4, zmm7
[bits 32]
umonitor bx
a32 {zu} kshrb k1, k2, -1
mov tr7, ecx
xacquire vpbroadcastd ymm4, [esp+0x7fff]
vsubpd zmm4{k2}{z}, zmm1, [eax+edi+8]{1to8}
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
vmovdqu8 ymm8{k5}{z}, ymm5
fdisi
vpermps ymm4{k7}{z}, ymm31, [rel r8+64]
vcvtsi2sh xmm4, xmm3, ebx
vfmaddsub321ps ymm10, ymm8, ymm0
vpminuw xmm4, xmm4, xmm11
vmovdqu16 ymm2, ymm18
vmovntdq [gs:rsi*2+0x12345678], zmm1
shld edi, edi, far1
vpbroadcastmb2q xmm6, k3
xor al, -1
movbe qword [far1+5], rsi
near2:
shlx r29, rsp, sp
vpminsb zmm0{z}, zmm3, [gs:rbx+0x7fff]
sysret
vcmpgt_ossd xmm5, xmm4, qword [es:r15*3+0x1000]
vpminud zmm1{k3}, zmm7, [r10-0x81]
vscalefph xmm11{k4}{z}, xmm12, [r10+8]
vporq xmm7{k7}, xmm7, qword [fs:r9*1+0x7f]{1to2}
rorx rbx, [rbp*2+r25], 1
vmulpd ymm13, ymm1, ymm8
[bits 32]
cpu_write
vminph ymm3, ymm1, yword [cs:$]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
xchg ebp, edx
paddd mm2, [es:0]
packuswb mm4, qword [bx+0xffff]
and strict word [esi+esi*3+0x1000], 5
phsubsw mm6, mm4
[bits 64]
movsx bp, r10d
cmp bp, bp
shl byte [fs:edx+0x8000], rcx
vreduceph zmm13, zmm22,{sae}, -1
{vex} testw k4, k4
[bits 32]
near2:
[bits 64]
{nf} sar r14b, byte [rcx+rcx-8], rcx
vfmulcph ymm15{k1}, ymm14, dword [r11-0x80]{1to8}
vfmadd213bf16 xmm1, xmm0, xmm3
retnq 0x3e8
fstp dword [rdi*1+512]
o64 vpcompressw zmm3, zmm13
push qword -1
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 16]
near1:
vcmpordpd k2{k2}, zmm3, [fs:esi+esi+0x7f]{1to8}
sha1msg1 xmm6, [si+128]
a32 vfnmaddpd ymm4, ymm0, [$], ymm2
vcmpleps k6{k7}, ymm3, strict yword [edx+esi-0x81]
[bits 64]
kxnorq k3, k2, k7
vpaddd ymm16, ymm1, yword [r12*3+r12-4096]
rcr strict word [ebp+0x12345678], cx
vgf2p8mulb ymm3, ymm17, yword [fs:0]
hint_nop33 r12d
pmaddubsw mm0, mm4
near2:
vpacksswb zmm27, zmm14, [r14+rsp+0x80]
vaddsubps xmm3, xmm2, strict oword [fs:r14+r14-4096]
vfnmsub321pd xmm2, xmm5, strict oword [rbp+rdx+0x7fff]
hint_nop56 [rdi-0x80]
rcpps xmm11, oword [rsp+0x12345678]
sal ebx, cl
fdivr
[bits 32]
call -129:-2147483648
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
osp pfmin mm4, [es:0]
vpcmpgeb k2, ymm8, ymm7
vpmovusqw xmm20, zmm4
{zu} mul r9d, esi, strict dword [r18+rdx+256]
vpcmpnequq k7, ymm4, yword [far1]
xrelease lock vpdpbssd xmm7, xmm2, xmm1
vcmpeq_uqpd k7, ymm10, ymm18
vcmpord_spd ymm6, ymm14, ymm7
vrsqrt14ss xmm14{k7}, xmm5, dword [nosplit near1]
near2:
wait ftst
vpbroadcastw xmm5, xmm8
vpermi2d xmm1{k3}{z}, xmm11, [r11+r11+0x7fff]
vmovapd oword [es:r15*2], xmm14
and rsi, 127
vcvtph2ps ymm14, xmm2
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
btc word [es:near1], r10w
vcmplepd ymm5, ymm13, ymm3
vcvtqq2ps ymm6{k2}{z}, qword [dword gs:r10+256]{1to8}
xrelease rdpid r15
enqcmds r9, zword [r14+r14+0x80]
vmovsldup ymm7{k7}, ymm6
vcmpnlt_uqsd k6, xmm0, qword [r13+r15+0x80]
[bits 32]
vpmovzxwd ymm6, [si+bx+8]
xsaveopt [si+bx+0x8000]
vminss xmm1, xmm2, xmm6,{sae}
[bits 64]
ctesta {dfv=of,cf}, dword [fs:r22d*1+ebp+0x8000], esi
near2:
vpaddusw zmm2, zmm5, zmm2
vpsravw xmm21{k1}, xmm21, oword [r12d+r12d+far1]
vcmpgt_osps k3{k2}, zmm14, dword [r10+0x80]{1to16}
{nf} sal rsi, [near1], r13d
add k0, k6, k0
shr r13, [cs:rcx+0x12345678], rcx
vpsrlvq xmm6{k1}, xmm7, [gs:r9+r15+8]
vmovsd qword [fs:near1], xmm6
vcvtps2ibs xmm0{k2}{z}, [0x12345678]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vcompressps yword [rcx+far1]{k6}, ymm5
vpsubusw ymm3{k1}, ymm0, yword [rbx*4+rcx+8]
rol bl, rcx
times 2 {rex2} pminub xmm1, oword [esi*1+r15d+8]
rdsspd r13d
rcl di, word [rbx+rbx+256], cx
vpavgb xmm3, xmm2, strict oword [rcx+rdi-8]
serialize
vpcmpltuq k6, xmm1, xmm3
fsubrp st4, st0
vunpckhps xmm17, xmm9, oword [r14d+r8d]
invlpga eax, ecx
near2:
vcmpeq_uqsd xmm14, xmm6, qword [r14*1+64]
vpackuswb xmm22, xmm10, xmm20
vpunpcklbw xmm20, xmm14, [r10+r12-4096]
vextracti64x4 [r10*2+r13+8]{k2}, zmm13, -128
btc [fs:r15+r15+512], 0x80
tpause r13d, edx, eax
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpdpwusds zmm4, zmm4, [gs:edi*2+256]
vpslldq xmm5, strict oword [edx*4+ebx+8], -1
vcvtneoph2ps ymm4, [abs cs:bp+si+128]
pfrsqrtv mm6, mm2
vpmovzxwd xmm0, [abs bx+di+8]
subpd xmm3, [bx+0x1000]
[bits 64]
monitorx
cmpsw
near2:
[bits 32]
salc
vpcmpequb k7, zmm4, zword [gs:ecx+ecx-8]
sar al, rcx
vcvtps2ibs zmm7{k5}, zword [gs:esi+128]
vdppd xmm0, xmm6, xmm0, 0x0
vpcmpgtuw k2{k4}, xmm2, xmm1
[bits 64]
{evex} vpaddd xmm29, xmm5, oword [gs:r11+1]
a32 sarx r14d, dword [r11d+r13d+0x7fff], edi
vmovsd xmm6, xmm11, xmm3
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
cli
[bits 64]
call near1
aesenc256kl xmm10, zword [cs:r15*5+0x8000]
xrelease vcmpordps k3, ymm17, yword [r10+0x8000]
vfmaddsub213ps xmm7, xmm3, xmm9
kord k6, k0, k3
xrelease loopneq far1
vpcmpnltud k6, zmm29, dword [r12+far1]{1to16}
rol edi, ecx
vpsrlq ymm0{k3}, ymm2, 128
near2:
movzx r15w, byte [cs:rbx+rbx+8]
vpshufhw ymm13, yword [byte gs:r11+0x1000], -1
asp vcmpord_spd k0{k4}, zmm30, zmm13,{sae}
vphsubwd xmm2, oword [rax+rax+64]
vcmplt_oqps k3, xmm11, [r13+rsi]
vcmptrue_uqps k7, ymm15, [gs:rcx+r9+512]{1to8}
vfnmadd132pd ymm2, ymm7, qword [r13+r13+0x7fff]{1to4}
vmovsd xmm7, xmm10, xmm29
[bits 32]
pushaw
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
vcmpge_osps k2, zmm1, zmm5
[bits 64]
shl r10, rsp, cx
cmpunordps xmm4, [gs:rbx+64]
vpcmpnleb k1, ymm13, ymm11
clzero
movq rbp, mm4
[bits 32]
jpe $+2
vpcmpnleud k7{k1}, ymm5, [edi]
vpcmpltub k0{k7}, zmm6, zmm0
vcmpord_qps k1{k6}, ymm2, yword [nosplit bx+0x7f]
vcmpngtps k0{k2}, zmm2, zmm3
times 2 sar ebp, cx
near2:
repne vcmpgtpd xmm6, xmm5, xmm1
[bits 64]
{rex} erets
vfnmsubpd xmm8, xmm2, xmm15, oword [nosplit r12*2+0x7fff]
stosb
vfmsubaddpd xmm0, xmm1, [r13*4-0x81], xmm2
vpmovsxbw zmm0, ymm15
vpsadbw ymm13, ymm1, yword [r10+r15*2+1]
adox edx, dword [byte rdi+0xffff]
vpcmpleud k2, zmm2, dword [r11*4+r14-0x81]{1to16}
vpcmpnltuw k1, xmm1, oword [gs:0x12345678]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
movq rbp, k7
sal r29b, 127
vmovntpd [cs:r14+rdx+0x7f], xmm21
sal rbp, qword [rdi*4+0x8000], cx
adc byte [gs:esi+r15d*2+1], bl
{evex} vfmsub213sd xmm12, xmm20, qword [es:r14-0x81]
xacquire vcmpps k6, ymm3, dword [es:r9d+0x80]{1to8}, -1
vpsrld xmm3{k7}, [r11+r11-8], 65536
near2:
kmovw k5, k7
vmovdqu8 zword [r14d+r14d-0x80]{k7}{z}, zmm4
shr strict dword [rbx+1], 1
hint_nop8 [rsp+0x1000]
vpshlw xmm0, xmm9, xmm3
a64 vfixupimmps xmm3{k5}, xmm4, [rdi*3+256]{1to4}, 127
{evex} sbb rax, far1-near1
hint_nop4 word [abs r11+r11+128]
xor ax, -128
vpdpwuuds xmm6, xmm0, oword [r10*2+1]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
cvtpd2pi mm2, [rbx+256]
movsx r13, r13b
{zu} kshrq k7, k7, 1
times 2 syscall
tmmultf32ps tmm4, tmm3, tmm4
[bits 32]
[bits 64]
times 2 vpcmpngtq k7{k5}, ymm8, [gs:r10+r15*2+0x1000]
[bits 32]
loopzd dword $
fcmovbe
t2rpntlvwz0rst1 tmm7, [far1]
near2:
adc al, cl
vpbroadcastq zmm6{k7}{z}, [ebp+0x7f]
vpmovsxbq ymm0, xmm2
vfmaddsub321pd ymm3, ymm6, yword [es:esp+far1]
a32 vcmpeq_ossd xmm4, xmm5, qword [eax+1]
[bits 64]
xor r18d, 5
vpermi2q xmm3, xmm3, xmm4
vrcpbf16 zmm7, zmm15
vpermt2d zmm0{k6}, zmm2, zmm0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
o32 vpsllq zmm5{k5}{z}, zmm16, -128
shl r10w, rcx
{zu} or rax, 0x7fffffff
vcvtdq2pd ymm16{k6}, xmm8
lzcnt r15w, word [r13d*4+0x7f]
lss edx, [ebx+ebx-0x80]
vpmovzxwq ymm3, xmm11
mwait
vminph zmm0, zmm11, word [fs:$+100]{1to32}
near2:
movrs rbp, qword [r9+r12*2+0x8000]
monitord
vpcmpuq k4{k5}, xmm14, xmm1, 0x80
vgetmantps zmm15{k5}, [gs:0]{1to16}, -2147483648
vscalefps ymm5, ymm26, dword [cs:rdi+r9]{1to8}
vcmpunord_sps k5, ymm0, ymm10
vpaddsw ymm12, ymm28, yword [r9+r9+256]
{vex} vcmple_oqpd xmm5, xmm6, xmm13
tilestored [rdi], tmm1
vpdpbuuds ymm6, ymm6, ymm2
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
{nf} {zu} add bl, byte [r10*1+rcx+256], -1
vcmple_osps k1, zmm1, zword [r9+r9-0x80]
vpminub xmm5, xmm0, oword [es:rcx+rdi+0x7f]
lzcnt ax, bp
kunpckd k1, k0, k6
vgatherdpd xmm3, [gs:xmm27+edi]
vcmpnge_usps k3{k5}, xmm29, [es:r15-0x80]{1to4}
vcvtps2ph qword [nosplit r9+rax*2+0x7f], xmm0, 255
xor [r12-0x81], 0x8000
near2:
vpextrw di, xmm14, 0x80
vdivph zmm9{k6}, zmm2, zword [$]
{nf} {zu} ror edi, rcx
vgf2p8mulb ymm30, ymm1, [near1]
vmovss xmm1, xmm2, xmm9
vsqrtss xmm7, xmm28, xmm26
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
vminmaxps xmm0{k7}{z}, xmm0, xmm2, 0x80
jcxz near1
vpdpwssd zmm1, zmm2, zword [es:esp-8]
vpshufbitqmb k2, ymm7, ymm5
pop bp
vpmovuswb xmm2, ymm0
[bits 64]
rcr r8d, cl
ds ror ebx, 0x1
fcom qword [fs:edx+0x12345678]
vpandnd ymm6, ymm2, strict [rdx-8]
near2:
hint_nop33 rsp
add r12b, byte [far1+5], bl
vpcmpeqd k0, zmm5, [rdi+rdi]{1to16}
vextractf32x4 [gs:0], ymm5, 1
times 2 vpmaxub xmm2, xmm6, oword [rdx*5+0x7fff]
movsxd r12d, dword [rcx+128]
vrndscalebf16 ymm6{k1}{z}, word [cs:r11+r12*4-8]{1to16}, -128
times 2 vreducepd ymm12, yword [rbp+0x7f], 0x7f
vmovapd zmm4, zmm16
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu 586]
near1:
mov r14w, r10w
near2:
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 32]
near1:
[bits 64]
vcmpgt_oqss xmm7, xmm13, xmm15
vcmpnlt_uspd k5, ymm14, qword [fs:rsp-0x80]{1to4}
times 2 vpaddd xmm0, xmm27, xmm3
vpermd ymm7, ymm3, [es:rcx+rdx+0x1000]
vpdpbssd xmm1{k6}{z}, xmm5, oword [es:rsi*9+64]
vcvttph2w zmm28, zmm3,{sae}
sbb di, r15w
vpmultishiftqb xmm11, xmm4, oword [gs:r9+r15]
near2:
vcmpgt_oqpd xmm2, xmm1, [r10+512]
fnstcw [edx-0x80]
{evex} vpextrw rdi, xmm2, 1
osp movss xmm9, xmm6
vpermw ymm5, ymm14, ymm0
cmpss xmm4, [rax*3+0x7f], 5
vcmpnlt_uspd k1, xmm4, xmm3
packuswb xmm7, oword [rsi+r14+0x80]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
[cpu ia64]
near1:
retw
near2:
sar [es:r17*5+512], 1
cmpeqsd xmm12, [rax+rax-8]
movntpd [edx], xmm4
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
hint_nop17 word [ecx+128]
hint_nop48 ebx
shrb k1, k3, 0xff
vphaddw ymm7, ymm1, [si+0x12345678]
[bits 64]
rcr r25b, al, 1
vpminsq xmm14, xmm8, xmm4
vcvtuqq2pd ymm0, ymm11
monitorx
vpandq zmm13{k6}, zmm6, qword [r13+rcx+64]{1to8}
vpabsb ymm5, ymm8
near2:
vpbroadcastq xmm13, [rdi*1+far1]
asp psrldq xmm5, 0x7fffffff
vcvtbiasph2bf8s xmm2, xmm3, word [rsp+8]{1to8}
loopd $+2
[bits 32]
rdm
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
[default bnd]
near1:
vpcmpnltuq k3{k7}, xmm3, oword [es:di+8]
vpclmullqhqdq ymm1, ymm1, yword [bx+di-0x81]
vpalignr zmm3, zmm7, zword [di+0x8000], 0x0
xrelease lock vrcp14pd xmm0, [esi+far1]
[bits 64]
wrmsrlist
{nf} pcmpeqb mm7, qword [rdi+rdi-8]
vpsrlvd ymm10, ymm23, ymm3
{zu} kxorb k6, k6, k3
vfmsub231bf16 zmm1, zmm27, [gs:esi+esi+512]{1to32}
shr r15w, 1
near2:
o16 vpbroadcastd ymm14, xmm21
sar [ebp+eax*2-0x81], 1
vpermi2b xmm1, xmm5, xmm5
vphsubw ymm7, ymm10, ymm2
vcvt2ph2bf8s zmm5, zmm20, zmm19
[bits 32]
wrshr edi
lodsd
xrelease lock vcmplt_oqpd k6, zmm6, zword [ebx+ebx-0x80]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[cpu x64]
near1:
times 2 sal [cs:ecx+r13d+1], cx
rcr dword [nosplit es:r15+r15+512], 1
rcr ebx, 128
{nf} shr si, [es:far1], ecx
near2:
hint_nop4 ebx
vmwrite r15, rsi
and [cs:r13+256], r13
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
[bits 64]
and al, 0x7f
ud2a r10, r12
sub dword [r12+1], 0x3e8
o64 tzmsk rbp, qword [rdi*4+rcx-8]
enterd 0x0, 0x10000
vextractf32x4 xmm2, ymm12, -128
near2:
vfmadd213ps ymm6, ymm4, yword [fs:rdx*3-0x80]
vcomisbf16 xmm30, xmm11
sldt si
vinserti64x4 zmm0, zmm15, [r15+rdi+0x7f], 65535
sbb dword [fs:0x12345678], r10d
vpsrld ymm24{k1}{z}, [gs:r13+r8*2+0x12345678], -1
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
shrx rbp, rsp, r12w
{pn} vpslld zmm18, zmm15, oword [dword rdi+rdi]
vfmaddsub312pd xmm13, xmm6, oword [0x1234]
hint_nop18 sp
vpmovqb xmm22, xmm2
rcl dword [r11-8], rcx
vpshrdvd zmm12, zmm9, [byte cs:eax+far1]
{nf} {zu} kandnb k3, k6, k7
vcmpnle_uqss k6{k4}, xmm9, dword [gs:r8+rbp-4096]
vpermi2d zmm12{k2}{z}, zmm0, zword [gs:rax+far1]
movaps xmm7, xmm15
near2:
vpsubsb ymm8{k6}{z}, ymm4, yword [0x12345678]
vptestmd k4, xmm4, [nosplit $+100]
test r9b, byte [r14]
shr dx, cl
vmovdqa64 xmm3{k6}{z}, xmm12
fld st7
a32 kxnorb k7, k1, k0
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu x86-64]
near1:
o16 xsha1
minss xmm6, xmm6
{evex} rcl byte [rdi+0x1000], 1
near2:
or word [r13d+256], 1
pmagw mm7, [r12+r12+8]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
xrelease vpslld ymm4, ymm3, -128
vmovdqu16 xmm1, xmm21
sgdt dword [qword rdi*3+0x80]
vcvttpd2uqq ymm13{k2}, yword [gs:ecx*9+0x7fff]
vfmsub132sd xmm1, xmm29, qword [r10+0x12345678]
vgatherpf1qpd qword [cs:zmm1]
bextr r8d, r8d, ebp
vcvtsd2usi r12, qword [r11d+256]
rcr r12, ecx
near2:
[bits 32]
jmp word [ecx]
vcmpeq_uqpd k6{k4}, xmm2, oword [bp+0xffff]
vpermpd ymm2, [gs:eax+0xffff], 5
vpternlogq ymm7{k1}, ymm1, ymm1, 127
vpdpwsud xmm5, xmm7, [esi+eax+far1]
{pn} mov ch, cl
[bits 64]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu any]
near1:
vmovapd zmm15{k5}, zword [rdx+8]
fcom dword [gs:rsp+far1]
asp kunpckbw k1, k4, k0
sub r8w, cx
vpclmulhqhqdq zmm10, zmm9, zword [gs:r15+r15+1]
vcvtsi2sd xmm19, xmm7, [r11+0x7f]
vfnmadd132ps ymm0, ymm3, ymm4
vpmulld ymm1, ymm12, [cs:rbp+256]{1to8}
sal r25w, word [gs:ebp,r17d*1], cx
near2:
ud1 rax, rsi
vpmaxuw zmm7{k1}{z}, zmm9, [rdx+rdx+far1]
times 2 movdiri dword [r9], ebx
hint_nop46 [r10+0x7fff]
vpaddusw xmm8, xmm1, xmm0
vcmpnle_uqps k2, xmm0, oword [dword r12-0x81]
xor [fs:ebx+far1], r8
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vpmadcsswd xmm4, xmm12, oword [dword es:r14+0x7f], xmm15
ord k7, k3, k5
vcmpnge_usps k3, zmm4, dword [r9+r9+0x7fff]{1to16}
vpermi2ps ymm16, ymm9, [rdi-0x81]{1to8}
{rex2} hint_nop21 bx
times 2 osp vcvttsh2usi rax, xmm4,{sae}
pinsrw mm1, r15d, 65536
vmulsh xmm24, xmm7, [rcx+rbp*2+8]
vxorpd xmm1{k7}{z}, xmm7, xmm17
vcomisd xmm12, [cs:0x1234]
vmaskmovps strict [rbx+r13*2-8], xmm4, xmm15
salx r12d, dword [fs:rsi+rsp*1-0x80], r15
near2:
osp vpshrdq ymm0{k6}{z}, ymm9, qword [fs:$]{1to4}, 1
adc rdx, rax
clts
[bits 32]
vpexpandq xmm1, oword [ecx*1+256]
vcmpnltps ymm5, ymm5, [cs:di-0x81]
asp cmp eax, -129
[bits 64]
rcr rbx, cl
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
mulss xmm6, xmm3
vpunpckhdq ymm2, ymm7, ymm3
vcmpord_ssd xmm7, xmm2, qword [es:eax+0x8000]
vpermw zmm0, zmm4, zmm7
test si, di
a32 vpgatherdq xmm2, qword [fs:edi+xmm4*1-0x80]
[bits 64]
lfence
shl dx, di, rcx
retnw
near2:
pushp r11
imul r11w, [eax+r16d+128], -32768
shrx r24d, dword [rbp+r14*4+0x7f], si
vpsubw xmm4, xmm4, [r13+512]
vmovntdq yword [byte fs:rdi-8], ymm7
vmovss xmm1, xmm6, xmm1
vpmovzxwq ymm6, [es:rdx,r8*4+far1]
[bits 32]
popaw
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
call [edx+ecx*4+0x8000]
hint_nop41 qword [es:rdi-0x81]
pinsrw mm5, qword [r9+0xffff], 0x0
{zu} adox r31, r8, qword [gs:r9+8]
movdqu oword [rdi+rdi+0x8000], xmm0
aand qword [cs:rdi*4+r12+0x8000], rcx
vpbroadcastw xmm15, r14d
xacquire lock vtestps ymm6, ymm5
vpcmpnltw k0, xmm5, oword [gs:r11+rax]
vpbroadcastb zmm2, bl
near2:
setpezu r11d
vpcmpnleuw k1, xmm7, [rcx+512]
repne cvtdq2pd xmm1, oword [gs:r14+0xffff]
vpsraw ymm4, ymm0, 0x1
vpermilps xmm11, [rsp+0xffff], -128
vpsrld zmm1, zword [r10-0x80], ~5
shrd r9, r11, -1
vmovqqa yword [fs:esi+512], ymm10
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
vmovdqu32 xmm0{k3}, oword [es:eax]
vfnmadd213bf16 zmm3, zmm1, zword [gs:ebp+0x1000]
vpbroadcastb xmm0{k6}{z}, strict byte [bx+0x80]
pmulhw xmm0, xmm0
vfnmsubps ymm6, ymm6, yword [bx+si], ymm6
{pn} vpcmpleb k0, zmm2, zmm1
times 2 vpmovm2b zmm4, k1
rep vmovd edx, xmm7
vfpclassph k2{k5}, xmm5, far1
vpmaxud ymm4, ymm1, yword [es:edi+128]
near2:
vmovups yword [bp+1]{k5}, ymm1
ror byte [es:edi*4+0x7fff], 1
nop
vptestmb k7, ymm0, ymm5
vcmpneq_oqpd k5, zmm5, zword [edx+0xffff]
fcomp dword [bp+si+0x12345678]
kshiftld k5, k3, 1
vpslld xmm5{k2}{z}, xmm2, -128
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vcmptruesd k2, xmm2, qword [eax+0x7fff]
vpminub ymm5, ymm4, ymm7
vpdpbsud xmm10, xmm0, [0x12345678]
test k6, k4
vpinsrb xmm6, xmm3, byte [0x12345678], 0x80
o16 fadd st0
{nf} idiv r9d
lock pextrb edi, xmm3, 127
o64 xchg qword [rsp+0xffff], rbp
near2:
a32 vpbroadcastb zmm7, r10d
vpalignr xmm4, xmm24, xmm2, 0
lar r11, r29d
vptestmq k6, zmm5, zword [r12-0x80]
cs vcvtph2pd zmm1, word [esi+esi+0x7fff]{1to8}
maxpd xmm1, oword [near1]
mov ax, ss
vpmovuswb [ebx-4096], zmm3
vpmovusqd ymm0, zmm29
vrsqrtbf16 zmm1, [rdi+r13*1-0x81]
vcmpgtps k6, zmm13, zmm0
resb 200
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
[bits 64]
rcl byte [r8*4+0x7fff], cl
jp far1
vcmpnge_uqpd k3{k4}, zmm3, qword [rsi]{1to8}
cs vcvtsh2si esi, word [abs r28*2+rcx+256]
times 2 repne vmcall
rcr r22b, byte [es:r13+0x8000], cx
jpo byte far1+4
vptestmw k6, ymm22, ymm9
vcmpord_qps k6{k3}, xmm3, oword [edi*4+r8d+0x8000]
{zu} mul rsp, qword [cs:rdi+0xffff], 1
near2:
vpmadcswd xmm7, xmm13, xmm3, xmm1
fsqrt
fabs
sal r10b, r15b, 1
nop 0x7fff, eax, dword [cs:rbx*2+rdx+128]
vrsqrt28sd xmm7, xmm2, [fs:r13-4096]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vsqrtpd zmm1, [fs:rdx*2+r11+far1]{1to8}
cs {rex2} fsub st3
lock kshiftrq k3, k5, 0x1
wait vrsqrt14pd ymm31{k4}{z}, ymm1
movdiri [rbx+8], rax
a32 blsmsk r10, rsi
vpsubusb zmm0, zmm7, zword [r14+512]
vpopcntq xmm0, oword [near1]
fs vpbroadcastd zmm3, xmm27
near2:
sar r9, cx
pop ebp
vcmpfalsepd k2{k3}, ymm5, yword [es:rbx+r15+512]
{pn} vfnmadd132ph ymm18, ymm0, ymm15
vpmovsdw ymm13{k5}, zmm3
times 2 vpcmpleuw k3, ymm2, yword [r14*3+0x7fff]
times 2 vcmpeq_uspd k4, xmm23, [gs:ecx*9+64]{1to2}
fisubr [eax*1+0x8000]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpclmulqdq xmm9, xmm4, oword [rcx+512], byte -128
o64 fcmovne st0, st1
add r12w, [r10+r9-4096]
vpmovzxbd zmm22, oword [es:rdi+rdi*2+0x8000]
{evex} sal esi, cl
wait kshiftl k6, k7, -1
{zu} kmov k5, r12d
bts r13, rdi
enterw -129, 0x1
{pt} vcmpge_oqpd xmm4, xmm13, [r11]
near2:
vpunpckhdq xmm3, xmm1, xmm19
ds vpmovb2m k7, xmm8
shlx r12d, dword [rdi+512], r22w
fdiv strict [r15+rdi+1]
vcvttpd2uqq xmm4, oword [rdi+0xffff]
vmovhps xmm0, xmm2, [rcx+0x1000]
sldt eax
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
movrs esp, dword [fs:r9+rcx]
faddp st0, st0
bswap esi
times 2 vpmulhw xmm27, xmm6, oword [r15+1]
vcvtqq2ph xmm9{k1}, yword [r9+far1]
cvtsi2sd xmm4, r13
vpopcntd xmm8{k3}, [es:rbp+rbx+8]
near2:
setssbsy
cvttss2si rax, xmm12
vfmaddsub231ps zmm9{k1}{z}, zmm5, [rbp*9+0x7fff]
vcvtph2hf8s xmm29{k2}{z}, word [ecx+0xffff]{1to16}
vcmpfalse_osps k4{k1}, xmm13, xmm13
pmuludq xmm9, oword [fs:rbp+1]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
xacquire movd r10d, k3
lock hint_nop3 r15d
vexpandps ymm4, yword [fs:rbp+rdx+0x8000]
{rex} cmpsb
vpcmpleud k3, ymm6, ymm14
sbb bp, r23w, r10w
vmovdqa ymm4, ymm2
movsxb dx, r9b
vpermq ymm6, ymm3, 127
unpckhps xmm10, xmm4
movd [gs:rbx+512], mm7
near2:
addw k3, k5, k2
punpcklqdq xmm6, xmm6
[bits 32]
punpckhbw mm4, mm3
vcmpneq_uqps k3, zmm1, zmm7
vcvtph2hf8s ymm7, word [cs:ebp+128]{1to32}
movsxw esi, ax
vpminsd ymm4, ymm3, ymm3
vfnmadd132pd ymm1, ymm4, [cs:bp+si-4096]
vcmpge_oqsd k5{k5}, xmm5, qword [di-0x81]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
mul ecx, edi, -128
andpd xmm2, oword [edi+esi+8]
vpmovqb xmm4{k7}, ymm3
[bits 64]
push2 rsi, r15
hint_nop8 bx
{zu} ror rdx, qword [rbx+128], cl
movdir64b r12, zword [fs:esi+256]
cmpps xmm12, oword [esi+0x8000], 128
and r15b, r9b, -1
near2:
hint_nop27 rbx
pinsrw xmm2, [es:rcx+far1], 0
{vex3} vfrczss xmm4, dword [rax+rax+0x80]
fstsw oword [r10-0x80]
pminud xmm6, xmm6
vcmpnlt_uqps k4{k5}, ymm0, yword [esi+r11d*8]
[bits 32]
dmint
vscatterqps [cs:ebp+ymm1*8-8], xmm7
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
[cpu 386]
near1:
near2:
[bits 32]
rol [cs:ebx], ecx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
hint_nop47 word [rsp+r8*2+64]
vpsrad ymm1, ymm17, xmm17
paddb xmm1, [gs:r10+0x7fff]
vpsllq xmm15, xmm29, oword [r8+r8+0x7f]
vpmovqw oword [r15+512], zmm7
vpmovzxwq zmm6{k2}, oword [rsi+128]
vfmadd213sd xmm12, xmm9, xmm18
pblendvb xmm2, [fs:rax+64]
xadd dl, bl
fstp st0
near2:
repne mfence
cvtsi2sd xmm7, dword [es:rdi+rdi+256]
hint_nop21 r8
shl k0, k4, 0x7f
vcmpfalse_osps k3, zmm9, zmm7
vcmpfalse_oqsd xmm3, xmm0, qword [near1]
vcmpngtsd k4{k5}, xmm12, xmm5,{sae}
prefetch [byte rax+64]
rep vextracti64x2 xmm12, zmm15, 0x80
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
[cpu 286]
near1:
smsw r12w
fldcw [es:r14+r8*1+128]
fsubr [es:r15+0x80]
near2:
{nf} fdivrp st4, st0
mov fs, si
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
vcvtudq2ps xmm1, oword [ebx+far1]
fdiv qword [di+0x7fff]
vshufps zmm2, zmm7, zmm7, -128
vcvttph2uw xmm4, xmm1
movups strict oword [di+0x7f], xmm6
xacquire kshr k5, k5, ~5
vpmovsxbd ymm6, xmm5
vcmple_ospd xmm4, xmm6, [di+bp+0x80]
vmulps xmm6, xmm3, xmm1
hint_nop35 word [esi]
near2:
[bits 64]
lea r11, [r11d-4096]
vcmplt_oqss xmm12, xmm2, [cs:r14*2+r9+0x12345678]
{pn} vpcmpleq k5, zmm1, zmm5
xrelease lock vcvt2ph2hf8 xmm27, xmm18, xmm4
paddusb mm2, qword [r9+r14+0xffff]
shr [r14+rcx*2+0x80], ecx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default bnd]
near1:
fsub st0, st0
xnorw k6, k3, k6
cs vmovdqu64 oword [r15+256], xmm1
vpxord zmm10, zmm7, zword [es:r11+rcx*1+8]
vfmadd213ph ymm7, ymm5, yword [rdi+rdi-0x81]
wait vfmadd312ps ymm3, ymm9, ymm13
times 2 paddsw mm6, mm3
vfmsubpd xmm1, xmm14, xmm3, xmm7
vfnmadd231ph zmm11{k5}, zmm4, zmm1
cmpxchg dl, r9b
kaddb k0, k5, k2
near2:
wait vcmpeq_ospd k3{k4}, xmm11, xmm23
vrsqrt28ss xmm13, xmm4, dword [es:rdx+0x80]
vpminsd xmm4, xmm17, oword [es:rbp+0x12345678]
o64 bt r13d, 0x0
mov rdx, qword far1
o32 vmclear [fs:r14-8]
kand k4, k5, k5
cmp dword [r14+128], edi
{vex3} tcvtrowps2bf16h zmm9, tmm3, 0x80
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vmovdqa xmm8, oword [rbx+rbx+0x80]
shr si, ecx
out dx, ax
movhpd xmm8, [cs:r13+8]
vcmplt_oqsd k7, xmm29, qword [abs cs:r11]
vpsrlq zmm6, zword [rax+far1], 0x7f
loopz short far1+4
kmov k4, cl
times 2 vpbroadcastd ymm12, xmm27
near2:
{zu} sub dl, sil, dl
crc32 r8d, di
hint_nop0 word [gs:r13+1]
rcl [fs:rax+far1], 1
kmov k3, qword [r12d+r12d+1]
vmulps zmm0{k7}{z}, zmm7, zmm2
vcmpnge_uspd k5, xmm5, [r11+r27+128]
vpcmpltw k3, zmm7, zmm7
vfmadd213pd ymm4, ymm9, yword [byte gs:r13*8+rax+128]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu 286]
near1:
near2:
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
[cpu 586]
near1:
[bits 32]
pushad
ficomp dword [gs:bp+di]
neg word [edi+0x12345678]
fldpi
svldt tword [eax+0xffff]
near2:
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
[bits 32]
looped near2
[bits 64]
rcl esi, r14d, rcx
vfnmsub132ps zmm30{k4}, zmm6, zword [esp*1+ebp+512]
vfnmadd213ps ymm3, ymm8, ymm1
hint_nop35 eax
vpinsrw xmm2, xmm21, esp, 0xffff
{nf} sal esp, r10d, rbx
aadd strict qword [rdi+rdi+0x7fff], rcx
vpgatherdd ymm2, dword [abs rbp+ymm15*1]
cmpordsd xmm5, oword [rsp+0xffff]
near2:
[bits 32]
call 0x8000:dword 127
vfnmsub213bf16 ymm1{k1}, ymm6, word [gs:near1]{1to16}
shr dword [esi+edx-4096], cx
vpackssdw ymm7, ymm7, ymm4
[bits 64]
{vex} vpmovzxbq ymm2, dword [rdi+0xffff]
fcmove st0, st2
sar cx, r13w, ecx
vdbpsadbw ymm15{k4}{z}, ymm8, yword [byte fs:$], 0x80
vcvttpd2uqqs ymm0, qword [r8*4+r12+0x12345678]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vsubsh xmm2, xmm7, [es:rbx+0xffff]
ds rdmsrlist
vpdpbsud ymm6, ymm5, yword [es:r14+0x12345678]
prefetchrst2 byte [gs:0x12345678]
xor r11w, near1-$
vphaddubw xmm4, oword [fs:rcx+rsi+512]
o16 vmovhpd qword [r14+8], xmm14
o32 {nf} {zu} shiftl k3, k0, 0x8000
psllw xmm1, 32768
vorps zmm3, zmm1, dword [fs:rax-0x81]{1to16}
near2:
{zu} shr eax, r16d, ecx
vpmaxsd xmm5, xmm3, [rel rdx+rdx+0x12345678]
vpmovdw ymm10{k7}{z}, zmm14
hint_nop32 [cs:r9+r9+far1]
vcvttph2w ymm5, ymm0
vpexpandb zmm30{k7}, [r13d+0x12345678]
kshiftl k2, k4, 2147483647
rol word [0x1234], cl
hint_nop18 ecx
xacquire lock vfnmadd132ps ymm10, ymm3, [r12+128]
vprolvq zmm3, zmm1, zmm5
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
[bits 64]
vpermps ymm1, ymm13, ymm29
vpinsrb xmm2, xmm7, al, -1
shr r14w, near1-$
kandd k1, k7, k0
vfmadd312pd ymm7, ymm3, ymm10
vinserti32x4 ymm15, ymm1, oword [rsi+0x80], 1
times 2 vbmacor16x16x16 zmm30, zmm16, zword [$]
vfmsub231ps zmm6, zmm7, zmm4,{rn-sae}
near2:
{vex} vcmpneq_uspd ymm13, ymm6, yword [gs:ebp+0x7fff]
vpaddusb ymm0, ymm1, ymm23
vextractf32x4 oword [r8+64], zmm5, -1
lock bt word [rel rbp+64], 0x80
aor qword [rax+1], r11
vpmovzxbq zmm8, [cs:rdx]
vscatterpf0qps [cs:r15+zmm13*2+0x12345678]
ud2 r10d, [rdx+rdi*2+512]
vmovq xmm11, rsi
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
[default bnd]
near1:
mov k2, ebx
vcmpnle_ussd k1{k6}, xmm6, qword [0]
vpinsrq xmm6, xmm7, [fs:bp+si], 0x1
[bits 64]
{nf} shr ebx, r15d, rcx
times 2 vpblendmq ymm5, ymm13, yword [rbx+rsi*1]
movsb
fstp
vpminsw xmm5, xmm6, oword [rcx+r15-0x80]
vpmulhrsw ymm1, ymm9, yword [near1]
near2:
[bits 32]
rep loope near1
vfmsubadd231pd xmm7, xmm4, oword [0x1234]
vpcomuq xmm0, xmm0, xmm7, far1+2
[bits 64]
{nf} {zu} sub r10b, [es:r13+0xffff], 255
vpcmpnleud k3, zmm21, zword [fs:rdx+1]
wrussq qword [eax-8], r10
ttransposed tmm7, tmm2
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[cpu 386]
near1:
[bits 32]
call strict dword far1:0x1
near2:
lock movsw
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
times 2 vpcmplew k4{k4}, xmm6, oword [di+0x1000]
a16 vmovaps xmm1, xmm4
vcmpnlt_uqps xmm2, xmm4, xmm3
[bits 32]
vrsqrt14ps xmm4, oword [ebp]
mov esp, fs
vcmpfalse_osps ymm7, ymm3, ymm2
vfnmaddps xmm5, xmm3, xmm0, xmm2
[bits 64]
bswap rbp
vpcmpgtw k7, zmm25, zmm31
vpdpbuud xmm8, xmm24, oword [gs:$+100]
near2:
movrs sp, word [r14+0x1000]
vmovsh xmm3{k1}{z}, xmm15, xmm4
{rex2} xor dl, byte [r9+0x7f]
vpdpwsud zmm3, zmm30, [r12+r12-4096]
clgi
paddsiw mm4, [fs:rbx+r12+0x8000]
vptestnmb k1, xmm22, oword [rbx*1]
{zu} kadd k2, k3, k2
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vrcp14pd ymm0, qword [rbp+rcx-0x81]{1to4}
vfmadd123sd xmm12, xmm14, qword [es:0x1234]
vbroadcastf32x2 zmm6, xmm9
call rdi
vcvtps2ph ymm11, zmm7, 127
vcompressps xmm14, xmm1
{pt} vpsrlw zmm13, zword [r8*2+512], 5
vsm4rnds4 xmm7, xmm3, xmm24
{nf} loadall286
{evex} vcmpgt_oqss k6, xmm5, [r10+64]
vcvttph2qq xmm27, dword [rbx+r14+64]
asp vfmadd132ss xmm15, xmm3, xmm2,{rn-sae}
near2:
[bits 32]
rsdc cs, tword [edx]
vpsadbw zmm6, zmm7, zmm7
vrndscalepd ymm7{k6}, yword [bx+8], 255
movzxd dx, dword [di+1]
vcmpnlt_usps ymm5, ymm6, yword [fs:ecx*9+0xffff]
hint_nop5 edi
[bits 64]
wrfsbase r8d
{pt} rol r10w, rcx
vpbroadcastq ymm27, xmm6
vfnmsub231ps ymm16, ymm6, yword [nosplit r10+512]
vreduceps xmm7, [dword es:r11*2+r14+0x1000], 127
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
hint_nop58 cx
vcvtps2qq ymm10, [cs:far1]
times 2 vpsrad xmm24, oword [r8+rsi-0x80], -128
vcvttph2udq ymm5{k7}, oword [cs:r9+0x1000]
vpabsb xmm0{k6}{z}, [byte r12+rbx-0x81]
fclex
test rax, -128
times 2 vfmadd231pd xmm4{k4}, xmm1, qword [r14*1+rsi+64]{1to2}
vmovlhps xmm30, xmm21, xmm23
near2:
vpcmpltub k0, xmm21, [es:rdx+0x80]
[bits 32]
loopnz near1
vpsraw xmm3, xmm6, far1-near1
addsd xmm5, xmm1
vandpd xmm0, xmm5, xmm5
vcmpgt_oqps k0{k7}, xmm2, [eax-4096]{1to4}
dec si
not di
vgf2p8affineinvqb xmm4, xmm7, xmm1, far1+2
vpmovqw strict dword [edi-8], xmm5
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpmovdw oword [0x12345678], ymm4
vmulsd xmm17, xmm2, [rbx-4096]
vpexpandd zmm3{k4}, [r9+rbp+256]
vmaxsd xmm10, xmm2, xmm6
o32 imul ebx, [es:rbp*8], dword -1
shufps xmm1, [near1], -1
repne vcvttpd2dqs ymm2, qword [rbp+rax+64]{1to8}
near2:
[bits 32]
inc di
vcvttph2iubs xmm6{k4}, oword [near1]
[bits 64]
movdiri [rax+8], esp
vptestnmw k7{k7}, xmm5, [abs fs:r8+r8+far1]
ror dword [rcx+0x80], 0xff
vcmpfalsepd k2, zmm2, zword [gs:rsp*1-0x80]
times 2 ccmpnz 0, strict [rbp-0x80], 0xffffffff
bsr esp, dword [cs:r11*4+128]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
o32 vbroadcastf32x4 ymm1{k5}{z}, [esi+esi+0x12345678]
vcmpngtps k0{k3}, ymm2, yword [bp+0x12345678]
[bits 64]
tdpbuud tmm3, tmm0, tmm2
lock wrssd [rsi-0x80], ecx
fmul st3
sarx r14, strict [nosplit rbx+rbx+0x8000], sp
vcvttbf162iubs zmm9, [es:ebx+r12d*2+0x12345678]{1to32}
vcmpeq_osps k0{k7}, zmm10, dword [esp+r13d+512]{1to16}
vcmpngepd k2{k5}, xmm14, xmm0
vpcmpgeb k5, xmm5, xmm2
vpgatherqq ymm5{k2}, [abs edx+ymm12*1+1]
vpcmpnleuw k2, zmm8, zmm1
near2:
lgs edi, dword [es:r13d*1+64]
vmaxsh xmm7, xmm19, xmm2
hint_nop13 [edi-0x80]
ffreep st5
vfmsub132ps ymm1, ymm15, yword [es:r8*1+rdx+512]
vgetexpss xmm8, xmm10, xmm7
ud0 ax, word [nosplit $+100]
o64 vfmaddpd ymm12, ymm12, yword [rax+r14-8], ymm0
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu x86-64]
near1:
rcl si, r27w, 0
hint_nop9 rsp
hint_nop58 qword [cs:edx*1+ebp-0x80]
cs jmpe [ecx+0xffff]
near2:
[bits 32]
loopew $
[bits 64]
pushp rcx:rdx
[bits 32]
jpe near1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpcompressq zmm0{k1}{z}, zmm5
vmovdqu64 ymm4, ymm3
vprotw xmm0, xmm1, oword [word cs:bp+di+0x12345678]
[bits 64]
shl rsp, 1
movzxb rdx, byte [rdx+0x80]
vpopcntd ymm1, ymm3
mpsadbw xmm1, oword [rbp*4+512], -1
cs vcvthf82ph zmm0, ymm3
vcmpleps ymm2, ymm2, yword [r14*1-0x81]
movzxb r12w, dil
vcmpunordss k1{k7}, xmm6, [r14d+edx*1]
near2:
movdqa xmm15, oword [es:r15-0x81]
fxch st3, st0
{zu} ror ax, sp, rcx
vpabsd xmm5, [nosplit rcx*4-0x80]
times 2 vmovlps xmm1, xmm24, [rdx+r10+0x1000]
pfacc mm6, qword [nosplit 0x1234]
fs vpclmullqhqdq ymm1, ymm0, yword [nosplit rax]
vpcmpnltub k4{k2}, ymm16, [cs:rsi+8]
rdmsr
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
[cpu x86-64]
near1:
ret
psllq xmm1, [word bp+si+0x7f]
fld1
near2:
[bits 64]
enqcmd r11, [rdi*1+r9]
imul rbx, [rsp+8], 0x1
pshufhw xmm7, xmm4, 65535
fisub [fs:rdi+0xffff]
psubusb xmm14, oword [ecx-4096]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
[cpu 686]
near1:
[bits 32]
cpu_read
rol si, cl
near2:
rep sub esp, far1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vcmpnge_uqsd k3, xmm15, strict [cs:rbx-4096]
imul [fs:rdx+far1]
{nf} rcl spl, [es:r10*1+rsi+far1], ecx
vucomxss xmm4, xmm22
[bits 32]
fs aam
vbroadcastss xmm0{k4}{z}, [fs:near1]
vfmsubpd ymm7, ymm1, ymm4, ymm5
vprorq ymm1{k7}{z}, yword [ebx+esi*8+64], 0xff
vmaxbf16 zmm1{k2}{z}, zmm7, [edi+edi]
near2:
lwpval edx, [fs:ebp+ebp*3+0x8000], -2147483648
hint_nop36 edi
vfmaddsub231ps xmm4, xmm7, [cs:esp+0xffff]
vcvtps2ph xmm0, ymm1, 65536
llwpcb esp
[bits 64]
movrs r15d, dword [cs:r10-4096]
vpmulhuw xmm1, xmm17, xmm5
movbe qword [rdi+rbp*4+512], rbx
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[cpu p6]
near1:
[bits 32]
near2:
rcl edi, cx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
vmovshdup xmm5{k1}, oword [gs:r15*4-8]
salx r12, rdi, rbp
vgetmantpd ymm0, qword [rcx+0x12345678]{1to4}, 0x1
and strict dword [es:r13+r14*2+0x7fff], near1-$
monitor
vpmuludq xmm7, xmm0, xmm1
umwait r8d
vpmaxsw ymm1{k7}, ymm0, ymm10
punpcklbw xmm3, xmm1
vgf2p8affineqb xmm5, xmm4, xmm8, 0x1
rcl dx, bp, ecx
near2:
vcmpge_oqps ymm6, ymm6, yword [r10d*1+0x8000]
vpdpbsud xmm5, xmm1, [cs:0]
shlx esp, edx, r14b
vpermt2b zmm22, zmm9, zmm23
vpmaskmovq xmm2, xmm8, [far1+5]
a64 vfmadd132sd xmm30, xmm2, [rax+512]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
fist [r13+0x8000]
vfmsubpd xmm1, xmm12, xmm9, xmm6
vcmpeq_oqpd k2, ymm5, strict yword [es:0]
vfnmadd321pd ymm10, ymm1, [cs:r11d+r11d+0x7fff]
vcmpfalsesd xmm1, xmm7, qword [r9d*1+edx+0x8000]
[bits 32]
loopw short near1
fucom st7
vandnps xmm3, xmm2, dword [$+100]{1to4}
vpmovqb xmm1, zmm1
times 2 vexpandps ymm1{k6}{z}, ymm7
near2:
repne vshufpd zmm3{k4}{z}, zmm2, zword [esi-0x80], 0x7fff
[bits 64]
asp movq k0, rbx
vpcmpngtq k1, xmm7, qword [r9+0x7fff]{1to2}
divsd xmm14, xmm2
vscalefsh xmm23, xmm14, xmm0,{rd-sae}
vfnmadd231ss xmm3, xmm15, dword [nosplit rax+r12*1]
vpextrw r14, xmm3, ~5
vpexpandd xmm24{k2}, [rdx*1+0x7f]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpmovm2d ymm2, k2
[bits 32]
clzero ax
f2xm1
mov eax, tr7
jpo far1
vcvtuqq2pd xmm6{k2}, xmm4
vshufi32x4 ymm2, ymm3, ymm7, -1
[bits 64]
adc esp, edi
sbb al, 1
[bits 32]
near2:
[bits 64]
bzhi r31d, dword [$], ebp
vfmadd132pd ymm9{k7}{z}, ymm5, yword [0]
inc r9w, [rbp+0xffff]
vpdpbuud ymm26, ymm7, [r14-0x81]
vcmpltps k3, ymm2, [r9+r9+0x1000]
knotw k6, k2
insertps xmm11, dword [cs:0x12345678], ~5
adc r10w, word [r8+r14-4096]
vcmpeq_ospd xmm6, xmm6, oword [fs:r10d+edi+0x7f]
{evex} vpshuflw zmm15, zword [fs:esp+0x1000], 0x0
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vfmsub213pd xmm6, xmm7, [r15+r8+0x7fff]
vcvtps2dq xmm9{k4}, oword [rax+rdx+0x12345678]
osp rcr r26w, bx, 0x80
vcvtps2pd ymm2, xmm4
imul r12, rax, 0x1
vfnmadd132pd xmm20, xmm6, oword [r12+0x80]
orw k2, k3, k5
vandps ymm0, ymm4, yword [gs:edx]
near2:
times 2 movsx ax, al
cvtss2sd xmm6, xmm14
rdseed rbx
vcomxsh xmm16, word [fs:$+100]
encodekey256 r10d, r12d
rol bl, byte [rdi+8], cl
vcvtpd2udq xmm21{k5}{z}, oword [es:r8+8]
btc r15, 0xff
kmovd k0, r8d
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vpmaxsw xmm0, xmm9, xmm4
xrelease vpdpwsuds xmm1, xmm0, oword [rbp*2+rdi+0xffff]
fs vpcmpneqd k7{k1}, xmm14, [rsi*2+0x7f]
wait {zu} sar rdx, rsi, rcx
vgetexpbf16 zmm2{k6}, zmm7
vpmaxuq ymm0{k4}, ymm27, qword [gs:edx+r14d*1+0x80]{1to4}
vpsravw zmm1, zmm3, zword [nosplit cs:rdx+rbp-0x80]
notd k6, k1
vfmsubadd213ps zmm3, zmm18, [byte rbp+0x12345678]
vextractf32x8 [rdi+64], zmm31, 0x1
vpunpckhbw zmm12, zmm12, zword [r9+8]
near2:
vpshaw xmm5, xmm15, xmm14
fcmovnu st6
vcmpeq_uqpd ymm0, ymm12, yword [edx]
{nf} and ebp, ecx, dword [r13+0xffff]
vcmpordps xmm3, xmm2, oword [cs:r12d+0x7f]
vcmptrue_usps xmm6, xmm13, oword [rsp+0x12345678]
vpaddq ymm21{k3}{z}, ymm2, [cs:r14+64]{1to4}
{pn} hint_nop55 edx
vextractf32x4 xmm13, zmm14, 255
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
kandnd k7, k7, k5
a32 or al, dl
hint_nop29 word [fs:rsi+rsi]
vandps xmm10, xmm9, strict oword [gs:r8+r8+128]
times 2 vpmovswb [r11*2+rdi+0x12345678], zmm5
test k5, k4
xor r29d, dword [r9+rdx+0x7fff], 65536
vrsqrt14sd xmm9, xmm8, [fs:r9+0x8000]
vpandnd zmm4{k7}, zmm0, [rdi-4096]{1to16}
near2:
vfmsub132pd zmm28{k3}{z}, zmm27, zword [$+100]
vpcmpeqd k2{k7}, zmm31, zmm7
brkpt
{rex} umonitor rsp
vfmadd213sd xmm5, xmm7, [r15*1+rsi+far1]
[bits 32]
jmp 128
vphsubd xmm7, xmm4, oword [ecx-8]
vrcp14ps ymm6{k2}{z}, dword [ebx+256]{1to8}
vpbroadcastd ymm6, dword [esi+256]
osp paddq xmm2, xmm7
repne kmovd eax, k5
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpsrlw ymm7, ymm7, -128
hint_nop20 dword [near1]
vcvtbiasph2hf8 ymm0{k1}, zmm2, zmm6
o32 vpdpwuud ymm7, ymm3, ymm5
hint_nop27 esi
vpmovzxbd xmm2, xmm3
vpclmullqlqdq ymm5, ymm6, ymm3
vpbroadcastq ymm3, qword [bx+si+0xffff]
[bits 32]
jmp ~5:0x8000
rcr word [gs:eax-0x81], cl
vcmpneq_oqsd xmm1, xmm1, xmm2
vpextrb eax, xmm5, 0x0
near2:
fsub qword [nosplit 0x1234]
vminps ymm3, ymm2, ymm6
pmulld xmm0, oword [edi*2+eax+far1]
[bits 64]
{nf} sal eax, edi, rcx
vgetexppd zmm2{k6}, zmm2
movzx rbx, r9b
vpcmpeqb k6, xmm7, [cs:eax+eax+0x12345678]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
[bits 64]
fcomp st0
pop rbx
vcvttps2uqqs zmm7, [rbx+rsp-4096]{1to8}
vfmadd321sd xmm15, xmm6, [rel 0x12345678]
vpcmpged k7, zmm1, [near1]
times 2 vbroadcasti64x2 ymm7, [cs:r11-8]
vpmaskmovd xmm14, xmm11, oword [gs:r14*2]
near2:
xrelease lock ror esi, cl
vfmsubadd132ph ymm1, ymm15, word [byte rbp+1]{1to16}
hint_nop43 edx
vpclmullqlqdq ymm6, ymm2, yword [r9+128]
vpshldw xmm1, xmm28, [eax*1+0x1000], strict byte 0x0
vfmadd231ps zmm4{k6}{z}, zmm0, dword [rsi+256]{1to16}
vcvttph2ibs ymm7{k2}{z}, ymm22
vpmovd2m k6, xmm19
ret -129
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vpdpbusds xmm29, xmm12, xmm2
xacquire vfmadd231ps xmm0, xmm10, [ecx]{1to4}
{zu} kmov r12d, k4
xadd r10, r12
vmovupd [rcx+0xffff], zmm0
vpmovzxbw xmm21{k7}{z}, qword [dword cs:rbp+0x7f]
vpexpandd xmm1, xmm6
vfmadd213ss xmm9{k5}{z}, xmm14, dword [gs:r9d+eax*1]
pmovmskb r14d, mm5
lss rcx, qword [rdx+8]
vcmpsd xmm3, xmm7, xmm7, -1
vpsubd ymm17, ymm28, yword [rsp+r11*1+512]
near2:
vpsubsb xmm5, xmm15, xmm4
vpgatherdq ymm9, qword [xmm19-0x80]
{rex} hint_nop39 [fs:rcx+0x8000]
pmovsxwq xmm7, dword [byte fs:rdx*5+128]
vfnmsub123sd xmm10, xmm15, [cs:rdi+rdi]
vmovss xmm2, xmm16, xmm21
vcvtph2hf8 xmm3{k3}, xmm3
or ax, -129
hint_nop47 edi
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
add qword [near1], far1
rol byte [fs:rsp+0x7fff], cx
vpcmpgtb xmm4, xmm10, [far1]
vcvtss2sd xmm5, xmm2, xmm17
vsm4rnds4 ymm16, ymm7, yword [cs:rsp-0x80]
vfnmsub231ph xmm8, xmm6, word [abs es:rsi*8+r10+256]{1to8}
vpunpcklwd xmm14, xmm7, oword [cs:rsp-8]
near2:
wrssq [gs:rdi*1+rcx+8], rbx
salx edx, dword [es:rdi+0x7fff], bh
ortestw k0, k3
vpermt2q zmm9, zmm23, qword [$]{1to8}
lock vcmpfalse_oqss k6{k6}, xmm14, [r24*2+rsi+128]
shl rdx, ecx
{pt} wrpkru
{evex} vpermt2b xmm20{k4}, xmm5, [cs:rsi+rbx-8]
[bits 32]
divps xmm7, xmm7
{vex2} vpslldq xmm1, xmm1, -128
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
[bits 64]
vpmaxsq xmm7, xmm3, [rbx*2+rcx-8]
vpsubsw ymm1{k1}, ymm0, [r9+0x80]
vfmaddsubpd ymm12, ymm11, yword [ebp*2+0xffff], ymm3
times 2 xacquire rcr bl, byte [rdi-0x81], 18446744073709551488
pop2p r8, rdi
xrelease vpmovsdb oword [rbx+0xffff]{k4}, zmm13
fnstsw [cs:rbx+r11+1]
gf2p8affineqb xmm7, oword [rsp+rdi+0x80], 127
[bits 32]
wait lds bp, word [esi+edx+0x80]
near2:
[bits 64]
rol ch, byte [fs:rcx*8+r15+1], ecx
[bits 32]
[bits 64]
bextr r14, [es:rsp-0x81], 0xffffff80
rcl dl, [r11*8+512], cx
kmov word [$], k2
vcvttpd2udq xmm22, qword [fs:rsi*8+r11]{1to2}
vgetmantbf16 ymm0, yword [rel rdx+0x1000], 5
vpandq ymm27{k4}{z}, ymm19, [$+100]{1to4}
ccmpae {dfv=of,cf}, word [$+100], dx
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
{zu} kor k4, k0, k5
vminmaxbf16 xmm13{k2}, xmm15, xmm29, -128
vpermi2b zmm2{k4}{z}, zmm11, zmm3
vfmaddsub213ph ymm3, ymm5, [gs:rbx-0x81]
[bits 32]
[bits 64]
cvtsi2ss xmm3, rdx
vpcmpgtb k5, ymm0, ymm4
vextractf64x2 [rbx+rbx+1]{k3}, ymm24, 0x1
shlx r11, rsi, r8b
valignq ymm7{k2}, ymm12, ymm7, 32767
[bits 32]
jecxz near1
[bits 64]
o16 cmpsxadd [0x12345678], r10, r11
{evex} vfmsub231ss xmm8, xmm1, [fs:rbp+rbp-4096]
near2:
bsf rsi, qword [r15*8+rdx+0x12345678]
repne vpmovsxwd xmm16{k7}, xmm2
vpmovsdb dword [gs:r14d+0x80], xmm0
[bits 32]
loope $
[bits 64]
hint_nop28 rbp
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
vcmpeq_osps k4{k5}, ymm0, dword [gs:rdi+rdx+0x7fff]{1to8}
vcmplt_ospd ymm7, ymm5, ymm8
fcmovb st3
wait rcl dword [r14+128], -2147483648
pop rax:rdx
vexpandpd xmm2, oword [r10+0x7fff]
times 2 pslld mm7, qword [es:rcx+512]
vpmovusqw [gs:0x1234], xmm1
near2:
vpmaskmovq yword [r12+0x7f], ymm3, ymm3
vpabsb zmm6{k2}{z}, zmm12
xacquire lock fdivr dword [far1+5]
{rex2} jmp near1
xsaves64 [far1]
{vex} vsha512msg2 ymm5, ymm1
times 2 and al, byte [es:r11+r11+128], spl
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
[bits 64]
shl bl, cl
vpunpckhqdq ymm18, ymm6, ymm2
fs andn k0, k1, k2
times 2 hint_nop34 r13
vfmaddsub132ph zmm11, zmm6, [rsp+rcx-8]
vcompresspd yword [rdi+far1], ymm26
cmp al, 4294967296
pinsrd xmm4, [rcx+0x80], 0x1
xrelease lock vcvtudq2ps ymm1, ymm19
near2:
vbroadcastsd ymm0, xmm3
andn k1, k4, k6
fcmovb st0, st0
xacquire vpshufhw zmm0, [cs:r12+0x8000], 0x80
vcvtdq2ph ymm13{k3}{z}, zmm0
cmpnltpd xmm0, xmm5
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
int01
[bits 32]
pop cs
t2rpntlvwz0t1 tmm4, strict [es:bx+di+0x7f]
[bits 64]
sar ebx, ecx, cx
o16 vmovupd xmm5{k4}{z}, oword [r12*1-0x81]
urdmsr r12, rbx
a32 vcmpfalse_osps xmm7, xmm15, oword [es:r15d+r9d+far1]
vbcstnebf16ps ymm4, word [r8+r13+256]
xacquire lock vmovdqu ymm6, ymm10
vpexpandb ymm0, [fs:ebx+1]
near2:
kmovw r12d, k2
vandpd ymm0{k2}{z}, ymm1, ymm1
tconjtfp16 tmm4, tmm5
vmovntdq oword [rdx*2+0x7f], xmm4
vpcompressq xmm15, xmm20
vpternlogq xmm14, xmm3, oword [gs:r10d*4+8], 0x5
rmpadjust
vtestpd xmm3, oword [gs:$]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
[bits 64]
imul ebp, [esi-4096], 4294967295
or r15d, far1+2
vpcmpgtub k7, xmm14, xmm1
psubsw xmm4, xmm5
vpcompressq ymm18{k1}{z}, ymm0
vpavgw ymm6, ymm7, ymm8
[bits 32]
mov edx, ebp
[bits 64]
movbe cx, [0x12345678]
vcvttss2sis rdx, [rbp*4+far1]
vpmovsxwq xmm2{k1}, dword [cs:far1]
imul byte [r11+512]
near2:
vcmpge_oqpd ymm3, ymm2, yword [rax+rax+128]
ttcmmrlfp16ps tmm7, tmm6, tmm0
vcvttpd2uqq zmm3{k4}{z}, zword [rsp]
vcmpgt_oqpd ymm5, ymm8, ymm0
vpmultishiftqb ymm10, ymm18, ymm25
loadall
vucomiss xmm3, xmm1
vpcmpgtb k4, xmm7, oword [rdi+1]
imul rcx, qword [0x1234], 0xff
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[cpu 8086]
near1:
ror r9b, ecx
near2:
and di, ax
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
sal [rsi+0x8000], cl
fnclex
vpcmpgtd k0, zmm8, dword [rax+1]{1to16}
vpmovsxwd zmm9, ymm8
clc
vrangesd xmm21, xmm1, xmm12, -1
{nf} {zu} kmov k6, r8
vfmsubadd123ps ymm0, ymm6, yword [fs:r15+r15+1]
vpblendmd ymm28{k1}, ymm4, yword [rbx*8+0x7f]
vpmulhrsw xmm31, xmm4, oword [cs:rcx+8]
bndcl bnd3, [gs:rcx-8]
near2:
mov r10, 256
asp vfmadd132pd xmm5{k4}{z}, xmm29, xmm2
vpbroadcastq ymm7{k5}{z}, [fs:r13*1+r13+8]
vcmplt_oqpd k0{k7}, xmm1, [es:rsi+far1]{1to2}
times 2 xrelease lock vpandn xmm3, xmm1, xmm14
[bits 32]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
cqo
ror ecx, ecx
{nf} {zu} kmov k7, [gs:r12+64]
hint_nop16 dword [es:rax-8]
vgatherpf1dpd qword [r8+ymm13-8]{k4}
vpaddw zmm9, zmm20, [rbx+0x7f]
vpermilpd zmm3, zmm1, -1
vcmpeq_osps k0{k4}, xmm7, xmm2
near2:
vexpandps xmm12{k1}{z}, xmm20
vandnpd xmm28, xmm28, xmm4
[bits 32]
bndldx bnd1, [cs:esi*3-4096], eax
t2rpntlvwz1 tmm0, [eax+edx+128]
vbroadcastf128 ymm5, [byte ebx+ebx*3+0x80]
fyl2xp1
times 2 tzcnt bp, cx
vpcmpneqw k7, xmm6, xmm0
vcvtps2udq xmm0, [edx+128]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
[bits 64]
movsxd rdi, r8d
vmovhpd xmm27, xmm7, qword [r14+r13*4+0x7f]
vpunpcklbw ymm0, ymm1, ymm2
vcvt2ph2hf8 zmm4, zmm3, zword [rdi+8]
nop word [cs:rdi*2+1]
vpshufhw xmm6{k5}{z}, oword [r11+128], -128
fsubp st6, st0
vcmpordss k3, xmm31, xmm5,{sae}
cvtdq2ps xmm3, oword [gs:r13*1+rdx]
vaddpd zmm0, zmm0, qword [rbp-8]{1to8}
near2:
vmovupd ymm1, yword [rsi*4+0x1000]
axor dword [gs:rdi+rdi-0x81], edx
vperm2i128 ymm5, ymm1, ymm6, -1
vpminuw ymm3, ymm6, [$]
vfnmsub213ps zmm24{k4}{z}, zmm12, zword [r14+rbx+128]
shl rbp, [r14+r15+0x7f], cl
hint_nop43 qword [rbx]
vpmaxsw xmm9, xmm6, [fs:rax+far1]
vcvttph2iubs ymm5, ymm4
vfmaddsub132ps xmm5, xmm0, dword [fs:rax+r9-8]{1to4}
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
scasd
vpsravq ymm1{k6}{z}, ymm3, qword [es:rsp+0x12345678]{1to4}
vfnmsubps ymm1, ymm5, ymm1, ymm2
asp bndmov [far1], bnd0
mul rax, rbp, rdx
vcvtpd2ps xmm0, [dword $]{1to2}
and rdi, rax
vpsrad zmm1{k5}, zmm10, byte -128
near2:
vpcmpnleq k0, ymm2, ymm0
rol ebp, dword [rsp*1-4096], 1
fcmovnu
a64 vpandd zmm21, zmm18, zmm5
vpunpckhqdq ymm0{k4}, ymm0, ymm0
vpermb xmm2, xmm15, oword [r8*1+r14]
cvttpd2dq xmm5, xmm7
vinsertf32x8 zmm19, zmm4, [rdi*5-0x80], -1
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
mul r14w, word [dword ecx+128]
fs vcmple_oqpd k0, zmm0, [r12+0x12345678]
vcompresspd xmm5, xmm30
pcmpgtw mm3, qword [0x1234]
rol r18w, ax, far1+2
shl rdx, cl
{evex} vdivpd zmm4, zmm0, [rel rax+r10+64]{1to8}
near2:
vfmaddsub231pd xmm10, xmm0, xmm8
vcvtbiasph2hf8s xmm16, ymm2, ymm3
[bits 32]
aas
xacquire lock aesencwide256kl zword [ebp-0x81]
[bits 64]
xchg rsi, rbx
times 2 vmovqqa ymm14, yword [r11+r11]
vpclmulqdq ymm6, ymm5, yword [r8*3-0x81], 255
adc al, ~5
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
[bits 32]
bndcl bnd0, esp
[bits 64]
a64 hint_nop26 [rcx*2-4096]
a64 test k3, k3
vpmadd52huq xmm7, xmm11, xmm17
times 2 vpbroadcastd zmm23, esp
vreduceps zmm4{k6}, [rsi+r11*2-0x80]{1to16}, 0
ttdpfp16ps tmm2, tmm7, tmm6
vcmpord_spd xmm1, xmm7, oword [gs:r13+0x12345678]
near2:
vfnmsub231sd xmm4{k4}{z}, xmm15, xmm6
pop gs
fsubrp
vmaxbf16 ymm2, ymm7, word [r9+1]{1to16}
vandnpd zmm6, zmm13, [fs:r8*1-4096]{1to8}
vpavgb ymm3, ymm5, ymm5
vpmovzxbw ymm14, oword [r14-8]
vpcmpleuw k5, xmm7, xmm4
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 16]
near1:
{zu} add k4, k3, k7
vinserti32x8 zmm4, zmm4, yword [bx+si-0x81], -1
vcvtqq2pd zmm6{k5}{z}, [dword fs:ebp+512]
[bits 64]
o32 andn r14, r11, rbx
hint_nop57 cx
vcvttpd2qqs xmm21{k3}{z}, [rsi+128]
vcmpunord_qpd k0, xmm29, [cs:rbx+far1]{1to2}
pfrcpit2 mm2, mm7
andnpd xmm7, oword [r12*3-0x80]
rcr r15d, edx, cx
kaddq k7, k1, k4
hint_nop7 dword [fs:rsp+0x80]
near2:
vmovups xmm11, oword [$+100]
vminsd xmm0, xmm8, xmm0
str r9w
sal bx, r10w, 1
a64 vcvttsh2si r12, xmm11
hint_nop49 qword [r8+r8-0x80]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vfmaddsub213pd xmm11, xmm1, [cs:r10+far1]
a32 vpmovw2m k6, zmm12
movrs dl, byte [rdi+0x7fff]
{evex} add word [r9], byte 0x5
vpcmpnleuq k3{k4}, xmm6, [es:rdx]{1to2}
lock vcmpunord_qsd k0{k4}, xmm2, [es:r8+0x80]
vmovapd ymm6, ymm19
fadd dword [rsp-4096]
fdivr qword [cs:rsp+rbp+1]
vcmpneq_usps k6, xmm1, dword [byte $+100]{1to4}
vpsravq zmm23, zmm12, zmm26
near2:
fstenv [r14+0x7f]
vcmplt_oqps ymm1, ymm1, yword [cs:rbp+r8*2+0x8000]
movupd xmm5, xmm9
and r9w, -129
vmaskmovpd [r8+rsi*4-8], ymm2, ymm6
vpcmpnleb k1, xmm13, xmm10
[bits 32]
pop es
vldqqu ymm7, yword [esp+0x12345678]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vexpandpd zmm6{k6}, [bp+si+8]
vpcmpeqb xmm2, xmm3, oword [gs:edx+64]
orpd xmm6, xmm5
fmul
crc32 ebx, eax
vcmpord_qsd xmm1, xmm7, xmm1
vfnmadd213ss xmm3, xmm0, [bp+64]
vmovdqa64 zword [cs:bp+di+0x12345678], zmm6
vpinsrb xmm5, xmm4, edi, 1
lahf
near2:
[bits 64]
vcmpeq_uqps k4{k6}, ymm7, [dword r15+64]
monitorx
hint_nop13 r10
vpmovd2m k5, zmm4
fs vpsravq xmm8, xmm10, [rcx+0x80]
hint_nop12 [gs:r14+0x8000]
loopned byte far1
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vminps xmm14, xmm30, xmm5
xor r17, r11
shld r11d, esp, esi, cl
[bits 32]
vcmpfalsess xmm0, xmm7, qword [esi+far1]
times 2 vfmsub312pd ymm4, ymm2, ymm5
vpbroadcastw zmm5{k3}, dx
vextractps esp, xmm4, 0xff
vpgatherdd ymm5, [eax+ymm1+0x12345678], ymm1
near2:
vcvtph2ps xmm2, qword [gs:ecx+far1]
vcomiss xmm1, xmm5,{sae}
[bits 64]
sgdt qword [rsp+256]
movq mm7, rbp
vcvtsi2ss xmm12, xmm1, qword [gs:$+100]
vcmpngtps k5, xmm4, oword [rbx*5+8]
vcvtpd2qq ymm10, qword [rbp+0x7f]{1to4}
asp shiftl k6, k7, 0x0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
xor cx, bx
mov ecx, -1
xacquire lock ror dword [bx+di+64], ecx
vpermw xmm3{k4}{z}, xmm0, xmm0
pfsub mm5, qword [cs:edx+256]
o16 vfnmsub231pd zmm1{k6}, zmm6, qword [bp+si+0x7fff]{1to8}
pmaddwd xmm1, oword [ebx*4+ecx+128]
vpmovsdw yword [nosplit cs:ecx], zmm2
[bits 64]
and r13w, 0x1
vscalefpd ymm22{k6}, ymm5, yword [cs:$+100]
vinserti32x4 zmm13{k4}{z}, zmm8, xmm9, 0x5
near2:
vpbroadcastw zmm11, xmm9
times 2 vcvttps2uqq xmm3, xmm27
ktestq k7, k6
vfmadd132bf16 ymm1{k7}{z}, ymm5, yword [rdi+r12+0xffff]
times 2 movshdup xmm2, [abs rax+rsi-0x80]
vpunpckhbw xmm7, xmm13, xmm2
frstor [r8-0x80]
lar eax, word [es:edx+0x80]
dec byte [fs:rax+r8*4+0x12345678]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
[bits 64]
{zu} ror rax, rax, ecx
fs vpmaxub ymm3{k2}{z}, ymm11, ymm7
wrmsrns 0x80000000, r11
vcvtps2phx ymm7, zmm1,{rn-sae}
ds vmovaps zmm14, zmm10
vgatherqps xmm8{k6}, dword [byte xmm28*8+8]
vfnmsub123ss xmm5, xmm1, dword [rbp+64]
vcvtbiasph2hf8 xmm14{k2}{z}, xmm2, xmm7
vfmsubadd213ps xmm24, xmm2, xmm8
stosw
{vex3} movd k4, r12d
near2:
vcmpltpd ymm6, ymm3, ymm8
vfnmadd213bf16 ymm8{k1}, ymm27, word [r14+r8*8]{1to16}
o64 vpmovusdw oword [rel es:r8+r8+0x80], ymm7
shl si, [cs:r12+0xffff], cx
{pn} vpbroadcastd xmm20, ecx
vfmaddsub213ph zmm2, zmm1, zmm7
vcvtss2si r14, [cs:rdx*1+r13+0x7fff]
{nf} {zu} rcl rbp, ecx
vcmpneq_osps k5, ymm6, ymm8
vfnmsub231bf16 xmm0{k6}, xmm1, word [rsi*2+r10+0x7f]{1to8}
movss dword [$], xmm7
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
pmovsxwd xmm7, [cs:$]
kmov k6, ebx
vcmpeq_uspd k1, zmm2, zword [cs:rbx+far1]
vmovntpd oword [rax+rbx-0x81], xmm31
vdivpd ymm2, ymm11, yword [rsp-0x80]
pcmpestrm xmm8, [rbx*1+0x12345678], 0x80
vcmppd k7, xmm3, qword [es:rax*8-0x81]{1to2}, 2147483647
vpermilpd xmm6, xmm1, [r9+256]
vpexpandq xmm1, xmm0
near2:
times 2 cvtpd2dq xmm6, strict [rdx+256]
vcmpbf16 k7{k6}, ymm6, yword [r10d+r10d+0x7f], 5
andq k3, k2, k7
[bits 32]
vpaddusb zmm0, zmm7, zword [gs:bp+si+0xffff]
vcvtph2ps xmm0, [bx+si-0x81]
scasb
vcvtph2w zmm4{k5}, [es:di+1]
[bits 64]
{zu} and r13b, spl, cl
vpmuldq zmm5{k2}, zmm24, zword [gs:rbx+rsi*2]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vscalefpd zmm29{k7}{z}, zmm3, qword [es:rbp*2]{1to8}
xrelease lock fldenv [rel r12+rbp]
vextracti64x2 [rbp+rbp+0x80]{k4}, ymm5, 0x0
times 2 vfmsubadd132ps xmm0, xmm1, [fs:rsp+0x12345678]
fist dword [gs:rdi+0xffff]
fiadd [$]
vpunpcklqdq ymm6, ymm2, ymm27
pslldq xmm2, -32768
{evex} vpcmpnequw k3, ymm4, yword [fs:r13*1+512]
near2:
vfmadd321pd xmm4, xmm6, [rel cs:r15d+esi*2+512]
xrelease idiv r12b
rol [fs:r9+rdx+512], cl
vcmpnge_uspd ymm5, ymm3, ymm2
umwait ebp, edx, eax
int1
vfmsub213pd ymm3, ymm3, ymm5
vpcmpngtuq k3, zmm2, zmm6
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
near1:
times 2 vpavgb ymm1, ymm6, [ecx+ecx+8]
vpcmpleb k0, xmm0, xmm1
[bits 64]
times 2 vmovhlps xmm2, xmm4, xmm28
pmullw mm5, qword [cs:rdi+0x8000]
hint_nop10 [gs:rbx+far1]
and ecx, 0
asp vpsllq xmm12, xmm29, xmm22
vfmsub132pd xmm27, xmm6, [cs:rbp-0x81]
near2:
vfmaddsubps ymm8, ymm6, [rdi+far1], ymm1
vpmadd52luq zmm13, zmm6, qword [r9+0x7f]{1to8}
vbcstnebf162ps xmm12, [fs:esi*8]
out 0x80, eax
ror dl, al, 1
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
imul r21w, sp, [es:r14+512]
vgatherqpd ymm14, qword [ymm12*8+0x1000]
kunpckdq k4, k0, k5
vfmaddsub213pd ymm1, ymm9, [r10+rcx*1+0x8000]
vcvtph2ps zmm12, [cs:r12-0x81]
add r13, rbp
[bits 32]
ibts dword [gs:si+bx], edi
hint_nop42 strict dword [ebp*1+8]
vblendmps zmm1, zmm3, [rel ecx+esi+0x1000]{1to16}
times 2 vphsubw xmm3, xmm6, oword [gs:0x12345678]
vmovntdqa ymm3, yword [esp+0x80]
[bits 64]
{zu} rcl rsi, cx
near2:
vcvtph2dq ymm4, xmm2
vcmpeq_ussd k6, xmm6, [rsi+rsp+256]
hint_nop14 di
vpcompressw xmm7{k5}{z}, xmm1
o16 hint_nop23 word [rcx+rcx+far1]
vcmpunord_qss xmm7, xmm3, strict qword [r12+0x12345678]
vcvtpd2ps xmm6, xmm11
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
[default bnd]
near1:
vpclmulqdq zmm2, zmm2, zword [es:ebx+0x12345678], byte -1
lfence
vpcompressq zword [fs:eax+eax-0x80], zmm1
vcmplt_osps k4, zmm2, zmm5
monitorw
paddsw xmm0, xmm7
verw word [ebx+edi*1+64]
vpcmpgeuw k2, xmm3, oword [byte bx+di+64]
vcmpfalse_oqss xmm7, xmm0, [eax+512]
popfd
vandps ymm3, ymm2, [cs:ebp+0x7fff]
near2:
rep vmovsd xmm5, [ecx+ecx+1]
fcmovnbe st1
vbroadcastss xmm6{k5}, xmm1
[bits 64]
vcmpge_oqss k7, xmm3, [es:r15*5-0x80]
vprolvd zmm0{k5}{z}, zmm3, zword [byte rsp+0x80]
vpsignb ymm5, ymm12, yword [r8+0x12345678]
vcmple_ossd k1, xmm9, qword [ebx+0xffff]
cmovp edx, dword [fs:r8+0x12345678]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
[cpu latevex]
near1:
{pn} pswapd mm4, mm4
vpcmpeqd k3{k6}, ymm9, ymm27
rcl esi, ebx, cx
wait fimul [r15+512]
rcl r8w, word [r11d+0xffff], rcx
fcomp st0, st5
xrelease vfmaddsub213ps zmm7, zmm4, [rax*2+8]{1to16}
vfmsubadd213pd xmm6, xmm4, oword [rbx+r13]
pmvgezb mm1, [nosplit cs:r14]
vminbf16 xmm12, xmm4, oword [rbp+rbp+0x1000]
o32 andn k3, k3, k5
vminps xmm12, xmm6, oword [r31+r10+512]
near2:
ttmmultf32ps tmm6, tmm1, tmm5
movbe word [cs:rsp-8], sp
cfcmovne rbp, qword [r11*1+r9+0x80]
lgdt dword [r15d+r15d+8]
vcmpnge_uqpd k7, xmm0, oword [es:rdx+rax+far1]
vpternlogd xmm0, xmm4, dword [rsi+0x80]{1to4}, -1
vcvtdq2ps xmm0, xmm2
vpcmpuq k0, zmm3, [rdi+64], 0x0
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
[cpu latevex]
near1:
o32 vfnmadd123ps xmm7, xmm7, xmm6
[bits 64]
{nf} {zu} sar r13, cl
hint_nop40 dword [gs:0x12345678]
lock vsqrtsd xmm18{k6}{z}, xmm13, xmm12
vmovdqu32 xmm6{k1}, xmm11
bextr rbp, qword [es:r13], rdi
vfmadd123ps xmm2, xmm3, oword [gs:r15+256]
mul word [rcx+rcx*8+far1]
fdivp st1
repne vpmaxub xmm6, xmm9, oword [r15+0x12345678]
xnor k3, k1, k4
near2:
movmskps edi, xmm10
roundsd xmm15, xmm2, 5
vfmadd231ps ymm5, ymm13, yword [rsi+512]
hint_nop13 word [r12*5+0x12345678]
xacquire vcvtdq2ps xmm6{k1}, [cs:0x1234]
[bits 32]
bndcn bnd1, ecx
{pn} vpcmpeqw ymm0, ymm3, ymm7
vgetexpsd xmm7, xmm1, xmm0
vcomish xmm7, xmm5
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vfnmsub231bf16 ymm0{k5}, ymm25, ymm6
vdpphps ymm7, ymm24, [cs:r12+rdx*1+far1]{1to8}
cfcmove rax, rsi, qword [fs:rdi+r12-0x80]
xacquire vpermq zmm2{k5}, qword [cs:edx+r8d+0x7f]{1to8}, 5
vpshlb xmm7, xmm1, oword [r14]
vpcmpnequq k4{k3}, zmm30, [r15+rbp-4096]
vpcmpneqd k6, zmm12, zword [gs:rbp-0x81]
vmovapd xmm11, xmm7
tcmmimfp16ps tmm2, tmm1, tmm2
near2:
mul r15d, dword [r14d+r14d+8], far1+2
adcx r11d, r11d, [cs:r8+rsi+1]
iretd
vcmplt_ospd k0{k5}, ymm0, ymm2
vpdpbuud zmm1, zmm0, strict zword [r14*1+128]
vrcp14ss xmm5, xmm3, xmm1
vcmpgtps xmm6, xmm2, oword [rel fs:rsi+r14*2+0x12345678]
vpcmpltuw k3{k3}, ymm19, yword [0x1234]
vphsubsw ymm4, ymm1, ymm3
psrlq mm5, 74565
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpdpbsud ymm1, ymm1, ymm1
vcmptruepd k2, xmm2, strict [gs:di-8]
[bits 64]
hint_nop63 qword [rsi-4096]
adc sp, sp, word [cs:r17+r31*1+8]
movsx edx, r14w
vgatherpf0qpd qword [r12+zmm23*4+0x8000]
hint_nop22 rdi
adc word [cs:rsi+0x7f], -128
vcmple_osps ymm4, ymm4, yword [0]
vinserti128 ymm10, ymm1, xmm8, -1
unpck k0, k7, k4
vcmppd k3, ymm6, yword [gs:rsp+512], 0x7fffffff
near2:
vplzcntd zmm2, zmm26
vfmsubadd231ps xmm25, xmm22, strict oword [cs:r13d+256]
vpcmpgtq ymm10, ymm10, [r14*4+64]
and k3, k6, k7
vcvtph2bf8s xmm16, word [r8+8]{1to16}
hint_nop30 r11
fsubrp st4
o32 vpmovsxbd xmm27, xmm1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
vcvtusi2ss xmm7, xmm4, dword [fs:eax+0x80]
vaesenc zmm0, zmm6, zmm0
xbegin dword far1+4
fucomip st0, st5
[bits 64]
vpmovsqd oword [nosplit r14d+ecx*4+0x8000], ymm12
vpsrld zmm30{k6}{z}, zmm5, xmm6
cmpnexadd dword [fs:r8d+8], esi, r24d
near2:
psubw xmm7, xmm0
vscalefbf16 xmm0{k4}{z}, xmm2, [r13*1+0x7fff]{1to8}
xbegin far1
vpsubw xmm6{k1}{z}, xmm7, [cs:rbp*4+8]
vmovdqa32 ymm9, yword [fs:r9+0x7f]
fwait
or strict qword [edx+0x12345678], 127
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
{rex} in eax, dx
enterq 0xff
kandnq k7, k1, k1
vldmxcsr dword [r14+rbx*1-8]
fprem
vcvtpd2dq xmm3, ymm6
vsqrtsh xmm24{k5}{z}, xmm7, [r13d*3-0x80]
fild [es:r12+r12-0x81]
rcr ecx, r9d, ecx
or k5, k1, k4
vbroadcasti64x4 zmm3{k5}{z}, yword [es:r8+r8+0x12345678]
near2:
vfmsub213bf16 ymm15, ymm26, ymm5
hint_nop37 eax
vandpd xmm13, xmm5, [rdx+0xffff]{1to2}
{evex} vgetmantps ymm27, ymm9, 0x1
ds movsldup xmm0, oword [r15+rcx*1+256]
vfnmsub312ps ymm13, ymm6, ymm4
vcmpgess k7, xmm12, dword [rbp-0x80]
adc r19, rax
vpshldvq ymm14{k4}, ymm1, ymm22
retfd
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vfnmadd132bf16 xmm29, xmm2, [r10+0x7fff]
a64 vpdpbuud ymm10{k3}{z}, ymm3, [gs:rdx+r8]{1to8}
fucomi st0, st7
vfmadd132pd zmm2{k1}{z}, zmm6, [gs:edx+8]
shl r12w, 0x0
movq qword [far1], mm3
vpcmpeqd xmm3, xmm4, oword [rcx+rax+far1]
vcmpsd k1{k3}, xmm0, qword [rbp*9+far1], 0x80
near2:
ucomisd xmm2, [es:r15*1+rbp-4096]
fcomp
vpsllq ymm6, ymm6, 1
vpdpbsuds zmm31, zmm3, zmm0
times 2 vaddps xmm6{k5}{z}, xmm5, [rdx-0x80]
vshufpd xmm6, xmm0, oword [r12+rsp+0x8000], 4294967168
xacquire lock vaesenclast xmm6, xmm2, oword [byte rcx+128]
vpmaddwd xmm19, xmm7, xmm5
vfmaddsubpd ymm10, ymm1, ymm6, yword [cs:r10+r10+0x7fff]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
[cpu default]
near1:
vpsravw ymm2{k4}{z}, ymm6, yword [bx+si-4096]
a32 shl ax, cl
vfmsubadd231ph xmm0, xmm0, [bx+si+far1]
[bits 32]
[bits 64]
{nf} {zu} mul rsp, qword [cs:far1+5], 0x7fffffff
vsha512msg1 ymm6, xmm4
vunpcklpd xmm4, xmm5, xmm7
mov es, word [gs:r15+0x1000]
pcommit
str [r8+r8-0x80]
vcvtps2ph [es:r11d]{k3}, ymm14, -128
fprem1
near2:
btr qword [es:rcx+r11-0x80], r15
ktest k4, k6
vfmadd321ps xmm4, xmm11, [gs:r15+r21+128]
vpbroadcastw ymm8, word [byte r14-0x81]
rdmsr rcx, byte 65536
vphsubdq xmm11, [rdi-0x81]
{vex3} setpe byte [fs:r13+0x8000]
pop r19, rax
asp {rex2} vpandn ymm6, ymm29, ymm28
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
[cpu ia64]
near1:
[bits 32]
retnd far1
sar [esi-0x81], rcx
near2:
times 2 psubq xmm6, xmm4
{rex2} vcmptrueps k2, xmm4, xmm0
times 2 vcmpnge_ussd k4{k6}, xmm9, qword [0x12345678]
vfnmadd231ph ymm14, ymm0, [r10*1+rsp+0x1000]{1to16}
vcmpneq_oqss xmm9, xmm0, [gs:r13-0x81]
vcvtneebf162ps xmm10, oword [cs:rdi+r13*1+1]
vfnmadd123ps ymm1, ymm2, ymm14
vpexpandd zmm1{k4}, zmm4
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
rep {vex2} vucomisd xmm6, strict [rcx+0x1000]
rol bl, bl, 0xffff
lea rdi, 0xffff
movzx ax, bx
vpmacssdqh xmm0, xmm7, oword [r9], xmm9
vpmaxuq zmm2, zmm3, zword [far1]
vfmaddsub213pd ymm3{k5}{z}, ymm1, [es:far1]
vcmpgt_ospd xmm2, xmm9, xmm6
and strict [nosplit rdi+0x12345678], 0x80000000
lock punpckhdq mm6, [r8*3+512]
[bits 32]
inc edx
ror ebp, 1
near2:
vextractps ebx, xmm6, 0x5
[bits 64]
rcl r12, qword [rcx*2+0x7f], rcx
vpaddw ymm4{k5}{z}, ymm3, ymm12
kortestw k1, k0
vmovdqu16 zmm18, zmm13
andnd k1, k4, k4
vpmullw ymm8, ymm14, ymm15
tdpfp16ps tmm6, tmm5, tmm3
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vsqrtbf16 ymm4{k4}, word [rsp+r15+0x12345678]{1to16}
vptestmw k3, zmm5, zword [far1]
vcvtpd2ps xmm14{k3}{z}, qword [0x1234]{1to4}
vpdpwssd xmm14, xmm7, [es:rsi-8]
{pt} vcmptrue_uspd k4{k1}, ymm29, qword [rdx+rdx+0x12345678]{1to4}
o32 bndstx [r11+rdx+128], bnd2
sbb qword [r15+rdi*1+64], 65536
vmptrst [r12+1]
movbe rbx, qword [esi*9+0x7f]
movnti dword [fs:rbp+r14*4+256], r8
vpsllvw xmm15, xmm3, oword [far1]
movd dword [fs:rdx+rcx+8], xmm3
near2:
vcmpbf16 k5, xmm2, xmm0, far1+2
vpopcntb zmm5{k5}, zmm5
salx edx, dword [fs:0], ecx
vpmovw2m k6, ymm1
vcvttss2usis r8d, strict dword [cs:0x1234]
{vex3} vpslld xmm7, xmm8, oword [fs:r13-8]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpermt2pd xmm3, xmm0, [es:bx+di+0x8000]{1to2}
[bits 32]
vmwrite edi, edi
kxor k2, k4, k5
faddp
times 2 sbb bh, byte [si]
[bits 64]
times 2 vcvttps2qqs ymm4, [gs:r8d+256]
vcvtsd2ss xmm7{k1}{z}, xmm5, qword [rbx+rbx+256]
vpcmpnequb k6, xmm5, oword [r14-8]
near2:
times 2 and eax, 0x8000
cmpltss xmm9, dword [fs:rbp+rdx-0x81]
vpcmpngtw k7, xmm1, oword [rdi+0x7f]
movlps qword [near1], xmm0
pmovzxbq xmm7, xmm1
o64 rolx r14, rdx, 5
vbroadcasti32x4 ymm2{k3}, oword [es:r13+64]
vcvtsd2usi r12d, xmm5,{rd-sae}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
{nf} unpck k4, k4, k6
vpaddsb ymm3, ymm2, yword [fs:si+0x1000]
vpblendmb zmm4{k5}{z}, zmm6, zmm0
vmovupd zmm2, zmm6
xgetbv
orps xmm0, oword [di-0x81]
[bits 64]
sldt r8
mov word [rel gs:rdx*1+0x7fff], es
pfpnacc mm0, qword [r12*2+256]
vpmovq2m k3, ymm21
near2:
scasw
movsxw r11, word [fs:rdx*4+64]
vscalefps zmm0, zmm3, dword [rbx+rbx+0x1000]{1to16}
vcvt2ph2bf8 ymm1, ymm6, yword [rdi+rdi+64]
sarx edi, ebx, r13w
pavgw mm2, qword [cs:0x12345678]
cvtps2dq xmm3, oword [r13*4+256]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
a16 vpmovzxbd ymm3, xmm2
vcvttbf162ibs xmm3{k5}, [di+128]{1to8}
vxorps xmm7, xmm6, xmm7
vfmsubpd ymm3, ymm4, ymm7, ymm1
vpconflictq ymm6, ymm3
[bits 64]
hint_nop 32768, rbp, rdx
xorps xmm6, oword [r8+rbx*2+0x7f]
near2:
psllw mm4, [r8d-8]
vfmsubadd312ps xmm5, xmm1, oword [ebx]
mul rsp, rdx, strict qword [gs:far1]
vgetmantph ymm10, yword [nosplit rdi*1+0x12345678], 0x7f
vcmpeq_oqsd k0, xmm6, [r10+rsp*1-0x81]
xrelease vcmpord_sps xmm1, xmm1, xmm4
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vpunpckhqdq xmm10, xmm4, oword [rdx-4096]
salx rdx, r12, eax
vphaddsw ymm0, ymm5, [r14]
vaesdeclast xmm14, xmm1, xmm2
vcmpngt_usps k0{k5}, xmm8, dword [byte r12+64]{1to4}
{vex3} rorx r14d, edi, 0x80
sal r13b, 1
vpcmpltw k5, ymm0, ymm9
aadd qword [rbx+far1], r11
sal dword [far1+5], ecx
near2:
[bits 32]
times 2 jecxz $
vcmpneq_uspd xmm2, xmm7, [gs:bp-0x81]
fsubr st0, st0
loopnzw near1
vcmpeq_osss k1, xmm7, dword [ebx*3+ebx+64]
vpalignr ymm0, ymm4, yword [fs:esp+0x8000], 5
xacquire lock vbcstnebf162ps ymm3, word [di+8]
vgf2p8affineqb ymm3, ymm7, qword [far1+5]{1to4}, -128
vmulph zmm5{k3}{z}, zmm1, [gs:si+bx-0x81]{1to32}
[bits 64]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vsqrtph xmm12, [es:r15+r15+0x7f]{1to8}
rstorssp strict qword [far1+5]
lock sbb di, [far1], 0x0
xadd word [rsp+128], bp
blcmsk ebp, r14d
xrelease vpcmpleuq k7{k4}, zmm11, [rbx+0x1000]
vpsllq ymm4, ymm4, strict [es:ebp-0x80]
vmaxpd zmm26, zmm11, zword [r13d*4+0x12345678]
vcvtss2usi rdi, xmm9
[bits 32]
jmp near1
blendvpd xmm3, xmm7, xmm0
near2:
[bits 64]
dec r11
[bits 32]
loopd far1+4
vpermilps ymm6, ymm2, -1
add ebx, ebx
vextracti32x8 ymm6, zmm1, far1
[bits 64]
shl qword [0x12345678], rcx
fxtract
vmovdqu16 ymm1{k3}, ymm25
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 32]
near1:
movabs bx, far1-near1
vpcmpgtd k3, xmm6, xmm5
vfmsub231ps ymm0, ymm1, ymm1
vcvtdq2pd ymm2, xmm3
vcmptrue_ussd k0, xmm7, qword [cs:edx+edx*4+0x12345678]
repne vrndscalesh xmm5, xmm3, xmm2, near1-$
shr [bp+si+128], ecx
[bits 64]
vinsertf64x2 zmm1, zmm4, xmm5, 1
vfpclasspd k2{k4}, zmm12, 5
near2:
retn
fst st4
vcvtbf162iubs ymm26, yword [r9+r14+0x1000]
o16 vfmsub231pd zmm17, zmm8, zmm21
valignq zmm3{k7}{z}, zmm0, zword [r8+rsi*2+128], 0x1
vaesdec zmm6, zmm10, zmm7
vcvttpd2dq xmm13, xmm17
vpermt2q xmm7{k4}, xmm6, [rax*4+0x8000]{1to2}
vpinsrw xmm28, xmm15, r8d, 0x5
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpcmpgtd k4, xmm7, xmm0
vpshld xmm0, oword [cs:$+100], xmm6
vcmpnge_uqsd xmm2, xmm6, qword [byte es:$+100]
[bits 64]
sal [r11*2], cl
vpsubusb xmm2, xmm30, oword [rbx+far1]
vpmovzxbq xmm3, xmm6
{rex2} hint_nop25 [rsi+rsi+8]
fst qword [cs:rsi-4096]
{zu} rcl r24d, 1
vcmpnle_usss xmm2, xmm13, [rsp+rbp*8+512]
vaddph ymm6, ymm6, word [gs:rsi*4+r8-0x80]{1to16}
near2:
mov rsp, gs
[bits 32]
times 2 loopnzw byte $+2
cmp bl, al
[bits 64]
crc32 esi, qword [r10d+r10d+0x80]
vfnmadd213pd xmm2, xmm15, [rbp-0x81]
{vex} vfnmadd123ss xmm8, xmm2, [r12d+0x80]
vcmptrue_uqsd k6, xmm8, xmm28,{sae}
vpmovzxbq ymm12, xmm1
a64 vpmovuswb oword [rbp+rbp+64], ymm5
{evex} vcmpngt_uqps k0, xmm20, [r8*1+r8+64]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vminmaxps ymm15, ymm9, [rdx+8]{1to8}, 0
vcmpfalse_ospd k1, xmm1, xmm4
vpdpwusd xmm1, xmm1, [r11+rsi*1+128]
rcl ebx, dword [r18+rax+0x80], ecx
{rex} xcryptcfb
{zu} shld r19, qword [gs:$], rcx, cl
rol ebx, r30d, cl
vfmsub132bf16 xmm13, xmm3, [cs:r14d*1-0x81]{1to8}
vsubps xmm6{k5}, xmm3, oword [r13-0x81]
vpdpwssds zmm4{k2}, zmm24, [esp+eax*1+far1]
xnor k4, k4, k2
near2:
vpshuflw xmm10{k6}{z}, oword [r9+0x12345678], 0x0
xacquire vpminuw zmm6{k1}{z}, zmm28, zmm30
cs vpcmpw k6, ymm15, ymm5, 0x1
vpcmpltuw k4{k3}, xmm31, xmm5
jnge $+2
vcvtneps2bf16 xmm3, ymm13
vfmsubadd312pd ymm1, ymm15, yword [gs:0]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
loopeq near2
{nf} {zu} knotd k3, k6
vpinsrd xmm20, xmm7, dword [r8+1], 0x1
{zu} kmovb k7, cl
btr sp, far1
wait vpcmpneqq k0, zmm11, zmm24
{evex} vcmptrue_usps k2, ymm3, ymm23
vcvtneps2bf16 xmm16, xmm10
vcvttph2w xmm10, [0x12345678]{1to8}
vpsrlvw ymm2{k5}{z}, ymm1, ymm11
near2:
getsec
vpmacsdqh xmm8, xmm6, oword [rsi+r8+512], xmm2
vpextrq [byte fs:far1+5], xmm5, 1
vfmulcsh xmm1, xmm6, dword [edi+edi+128]
wbnoinvd
vpdpwsuds ymm10, ymm1, yword [r12+0x7f]
pmachriw mm7, [r13+0xffff]
times 2 prefetcht2 [0]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
gf2p8mulb xmm7, xmm7
xacquire lock vpcmpeqq k7{k2}, ymm3, [fs:r8-4096]{1to4}
o32 vfixupimmsd xmm8, xmm3, xmm0, 0x1
cmp byte [ecx*9+1], r10b
vcmpfalse_ospd k7{k6}, zmm5, [rel rax+512]
wait vcmple_ospd k0{k6}, xmm15, [r11d+ecx*8+far1]{1to2}
xrelease vcvtqq2ph xmm4, qword [cs:r11]{1to2}
near2:
vpermq zmm15{k2}, zmm8, zword [r14*8-8]
[bits 32]
jmp 0x1000
rol word [ecx+0x8000], cx
vpcmpnlew k5{k3}, ymm0, yword [near1]
[bits 64]
adc rbx, rdx, qword far1
vcmpneqps ymm12, ymm12, ymm15
bts word [fs:$], -128
a64 vpcmpngtd k1{k4}, ymm0, dword [far1]{1to8}
phsubd mm4, qword [rdi+0xffff]
repne hint_nop63 ecx
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
xacquire lock sub rsi, rax, rsp
vxorpd xmm8, xmm3, [rsp*1+rdi+0x7f]
vcvttpd2uqqs zmm4, zword [ecx*4]
or dx, sp, [rbp+far1]
cmovne r10w, r24w, strict word [r13*3-0x81]
vpmovsdw qword [r10+128]{k6}, xmm15
vpinsrw xmm29, xmm4, word [r15+0x7fff], far1
vpmovqd [es:rsp+r12+0x7fff], ymm2
times 2 vunpckhpd ymm5, ymm15, yword [rbx+0x7f]
pushp rsp, rdi
push fs
vcvttpd2udq ymm0{k1}{z}, qword [cs:rdx+0x7f]{1to8}
vpunpcklwd ymm11, ymm5, yword [gs:r13+512]
near2:
vcmpnlepd k3{k5}, zmm12, [0]
shlx r11d, dword [rbx+64], r12w
vpshrdvw ymm2, ymm6, [fs:ebx+64]
vpslldq ymm31, yword [r12+r13+0x7f], 128
vpmovqw xmm4{k4}, xmm2
vgatherpf0dps dword [r13+zmm7*2+far1]
{nf} kandw k1, k7, k4
vpscatterqq [fs:r14+ymm26*4+0x12345678], ymm10
fadd qword [rsp+rax+64]
rol byte [r15+far1], ecx
vunpcklps ymm2, ymm15, ymm3
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vpabsq xmm1, oword [rsi+8]
movzxw r15, [rdi+1]
vpscatterqd dword [esi+ymm22*2-4096]{k4}, xmm2
blcfill r9, r9
fucom
[bits 32]
umov edx, esi
vphsubsw xmm2, xmm6, xmm5
hint_nop10 [edi+esi+256]
xrelease vpmovmskb esp, ymm2
vmaxss xmm3, xmm2, [far1]
vcmple_oqpd ymm4, ymm1, ymm1
near2:
[bits 64]
hint_nop17 r9
vunpckhpd ymm13, ymm14, ymm3
vpalignr ymm17, ymm0, ymm5, 0x7f
blsr r11, rdx
vmovdqu8 oword [r17+64]{k2}{z}, xmm20
prefetchit1 [r11+0x80]
vandps zmm13, zmm0, zmm7
vpdpwsuds zmm1{k2}, zmm2, [es:near1]{1to16}
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
times 2 xabort strict byte 127
vpbroadcastb ymm5{k6}{z}, r12
jmpe esp
vpcmpngtub k6, ymm4, [rbp*8+r12+128]
vbroadcasti64x2 zmm7, [edx+0x12345678]
vpcmpltw k4{k1}, xmm2, xmm29
cmove r10w, sp
blsic ecx, [byte r12-8]
fdiv
invvpid r13, [rdx+rdx+0x7f]
psubsiw mm0, qword [r15+0x8000]
movbe si, [$+100]
near2:
vpmaddubsw zmm9, zmm9, [rbx+0x7f]
vfmadd213sh xmm31{k2}{z}, xmm13, [0]
vpcmpq k4, zmm8, zmm6, 127
{evex} vcmpgepd k4, ymm2, qword [r9+64]{1to4}
lfs r8d, [$]
vmovdqa32 zmm5, zmm8
femms
vpdpwusd xmm0, xmm12, xmm1
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
[default bnd]
[cpu 686]
near1:
hint_nop30 [cs:far1+5]
fdiv st4, st0
near2:
invlpg [rsi*5-8]
sal byte [r9*1+128], ~5
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
[cpu any]
near1:
shrd si, ax, cl
[bits 64]
btr [gs:$+100], 5
vpdpwuuds xmm31, xmm28, xmm5
vfmaddcsh xmm0, xmm1, [r10d+512]
shlx rbp, r12, rdi
vpmaxud xmm6, xmm15, oword [r8-0x81]
pcmpestri xmm7, [rbp*5+0x7f], 127
andd k3, k2, k7
[bits 32]
jmp si
vphadduwd xmm6, xmm3
near2:
vcmpunord_spd k4, xmm4, oword [es:ebp+1]
vmovaps xmm6{k7}{z}, oword [cs:eax-4096]
{vex2} vpsubusb ymm2, ymm7, ymm4
vcmpge_ossd k4, xmm6, xmm0
vcmple_ospd k1{k3}, zmm6, zmm1,{sae}
vptestnmb k7{k1}, ymm1, yword [cs:ebx-4096]
osp vpabsw zmm3{k7}{z}, zword [gs:ebp+ebp-0x81]
vpmaddubsw ymm0, ymm5, yword [fs:$+100]
in al, 0x7f
[bits 64]
vpextrd r15, xmm5, -1
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vpcmpw k4{k6}, xmm13, [gs:r9+8], 0
adc r11b, ~5
vdbpsadbw xmm4{k6}{z}, xmm6, [fs:rbx+0x8000], 0x1
vpcmpequq k1{k1}, zmm3, zword [rbp+512]
vpcmpeqw k7{k3}, xmm19, [es:0]
unpckbw k5, k5, k7
xchg word [rbp+0x12345678], r11w
near2:
vpsubb ymm13, ymm0, [r8]
vpmovmskb rbp, xmm5
vpshldw zmm5{k6}{z}, zmm14, zword [rbx*2+r14+0x8000], 32768
pextrw [r13d+r13d+0x12345678], xmm6, 0x1
vpcmpgeuq k7, ymm8, [abs es:rdx+128]{1to4}
t2rpntlvwz0 tmm3, [rcx+0x12345678]
vmaxpd ymm25, ymm1, ymm0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
[cpu any]
near1:
psrlw mm5, qword [edx*4+edx+64]
umonitor edx
[bits 64]
tdpbssd tmm6, tmm1, tmm0
vpconflictd xmm2, oword [rax-8]
{nf} kmov eax, k0
shlw k7, k6, 0x5
vcmpeq_ossd xmm0, xmm6, xmm4
ror al, ecx
imul ebx, [rel rbp+r12], ~5
imul r12d, r11d
near2:
vpshldd zmm10, zmm4, dword [fs:r14+0x7fff]{1to16}, 0xff
t2rpntlvwz1rs tmm1, [es:rsp+rsi*2-8]
vgf2p8affineinvqb xmm0{k1}, xmm3, qword [r12-0x81]{1to2}, -1
vpcmpnltuq k6, ymm8, yword [dword cs:r14-4096]
emms
xacquire lock fsubr st1
vcmpfalseps k4{k5}, zmm1, dword [rdi*2+0x7fff]{1to16}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu x86-64]
near1:
xor dword [rel r14-8], strict dword 0x5
fild dword [gs:rbx+0x8000]
[bits 32]
umov word [dword edi+512], bx
hint_nop38 si
[bits 64]
bndldx bnd1, [rcx-0x80], rdi
near2:
sal rsp, cx
times 2 rsqrtss xmm8, [es:near1]
ud0 ecx, r14d
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
repne hint_nop7 qword [rdx*8+0x80]
jmp qword [$+100]
[bits 32]
[bits 64]
ldtilecfg [r15+rsi+0x12345678]
kxorw k4, k0, k5
hint_nop25 [rsp-4096]
sal [r15+0x7fff], 1
vgf2p8mulb xmm5{k1}{z}, xmm5, oword [rsi+far1]
cs hint_nop24 r14d
fs rol rdx, -128
near2:
vpcmplew k7{k1}, zmm6, zmm2
andnb k1, k5, k3
vpdpbsuds xmm1, xmm2, [rsi*9+0x80]
vpminsw ymm0, ymm5, [far1]
{pn} vbroadcastss ymm12, [0]
vpsubusw zmm5{k4}{z}, zmm30, zmm3
mul word [r14+0xffff]
vunpcklps xmm7, xmm5, oword [gs:rcx*3+0x7f]
vpcmplew k6, ymm21, [es:r8]
unpcklps xmm7, oword [rsi+r14*4]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[cpu any]
near1:
vpcmpnequb k0{k5}, zmm7, [gs:r12*1+rax+0x7fff]
times 2 vpcmpngtub k2, zmm15, [rbp+rsi-8]
sarx edi, ebx, r9b
vpandnq xmm11, xmm18, qword [rel fs:rbp+8]{1to2}
sidt [edx+8]
vfmsub213bf16 xmm0, xmm5, xmm2
vpcmpgtuq k6, zmm2, zmm31
vcvttpd2dq ymm2, zword [r14+rbx+64]
vpsrlvq ymm3, ymm7, ymm2
vcmpnltsd k3{k3}, xmm11, xmm19
cmp word [cs:rax*4+0xffff], 127
near2:
vpminud ymm22, ymm3, yword [r9+rbp*1-4096]
movsx eax, ax
asp kor k1, k5, k3
vcvtuw2ph zmm20, [r10]{1to32}
a64 vpaddsw zmm0, zmm4, zword [far1]
pmovzxdq xmm0, xmm10
cmpnltps xmm2, xmm2
vcmpunord_qpd k5, ymm14, qword [0x1234]{1to4}
vpcmpeqw k5{k3}, ymm7, [rdi+far1]
vpmovzxbd ymm6{k6}{z}, strict qword [far1+5]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
[bits 64]
jmp dword $
sar rdx, ecx
vpextrw eax, xmm11, 0x1
vbmacxor16x16x16 ymm16, ymm0, ymm2
vsm4key4 xmm8, xmm1, oword [gs:r12d+128]
vsqrtpd xmm28, oword [rsi]
vcvtusi2sh xmm6, xmm8, [gs:rdi+0x7fff]
vcmpunord_qss k5, xmm1, dword [byte r8+0x7f]
mov rdx, cr8
vfmsub231bf16 ymm11{k7}, ymm11, yword [es:rbx*2+rbp-8]
near2:
vpmovsxbw ymm7, oword [es:r10*1+rbp+0x12345678]
shr k5, k2, 255
popfq
shl dword [0x12345678], rcx
vpackssdw zmm4, zmm30, zword [gs:far1]
fs vpbroadcastd zmm30, dword [r12+r12-4096]
vcmpnlesd k2, xmm0, qword [dword rdi*1-4096]
vcvttps2qqs zmm2, [rbp+r11+0x7fff]{1to8}
fmul qword [rbp*4+0x7f]
hint_nop46 rsi
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
hint_nop48 r14w
rol strict word [es:rbx-8], 1
{evex} vcvtbiasph2bf8 xmm15, xmm2, xmm4
{vex} vpshufb xmm3, xmm4, xmm5
vfnmsub231ss xmm0, xmm9, xmm2
vextractf64x2 xmm0, ymm13, 0x80
hint_nop33 sp
vpminud ymm3{k5}, ymm0, yword [rsi*5+1]
shr r16, [rbx+0x7fff], cl
pfrcpit1 mm2, qword [ebp*2-0x80]
vshufi64x2 ymm28, ymm1, [r11+rcx+512]{1to4}, strict byte 128
near2:
vcmpneq_osps k1, zmm27, [gs:rsp*1-8]{1to16}
vpackusdw zmm7{k3}, zmm4, zmm6
vpcmpngtd k5, xmm10, [rcx]
o16 vpbroadcastb ymm9, r11d
inc word [r14d+0x7fff]
vdivph ymm8, ymm2, word [rdi+0x7f]{1to16}
times 2 sar bp, dx, 127
vminbf16 zmm0, zmm29, zmm7
{pt} vmovddup ymm0, yword [r12+0x1000]
vmaxss xmm6{k4}{z}, xmm15, [rsi+r8*8+0x1000]
resb 200
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
{rex2} neg dword [r12+1]
o32 vmovd edx, xmm6
vpand xmm2, xmm7, oword [r14d+8]
osp push -1
vfmaddsub213ps ymm11, ymm4, ymm15
valignd xmm7, xmm2, xmm7, -1
times 2 bextr r12d, r19d, r23d
salx ebx, dword [rbx], r8
near2:
osp vpermi2q ymm31{k3}{z}, ymm1, ymm6
asp xsha256
shrx rbx, qword [es:esi-0x80], r9b
{zu} and r22, rsi, r14
xrelease lock xend
times 2 and si, word [esp+512]
cvtpi2pd xmm0, mm5
[bits 32]
jnle far1+4
vcmpeq_oqps k3{k4}, ymm2, yword [esp+ebp+1]
vmaskmovps [edi+ecx+far1], ymm1, ymm7
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
[default bnd]
near1:
vcmpnle_uqpd k5, ymm9, strict yword [r9*1+rdx+0x7fff]
vpscatterdd dword [rdx+zmm2*4+0x12345678], zmm5
bts r15w, di
vpbroadcastq xmm13{k6}{z}, xmm2
vcmpgt_ospd k4{k4}, xmm5, oword [fs:r10+r10+0xffff]
times 2 ds vpblendmq zmm24{k3}, zmm5, zmm23
vpminsb ymm12, ymm15, strict yword [rbp+r15+0x12345678]
vgetexppd xmm26, oword [rax+r15+0x8000]
rcl dx, cl
near2:
lock vrsqrt14pd zmm31, [esp+8]
xrelease vfmsub321pd ymm15, ymm1, ymm7
vmovsd xmm13, xmm7, xmm3
vpcmpequw k1{k6}, zmm6, zword [rbp+rbp+0x7f]
blsfill rsp, rbp
vfmsubadd312ps ymm6, ymm14, yword [rsp+0xffff]
xcryptcbc
ror r12w, cl
{pt} add word [rsp*1+rcx+512], di
vsubpd xmm6{k2}, xmm0, xmm8
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu 386]
near1:
shl [rcx*1+r15+256], ecx
[bits 32]
push ds
near2:
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vcmpnlepd k6, xmm12, oword [$]
vsqrtps zmm20{k6}, dword [rsi+rsi-4096]{1to16}
vcmpge_osps k7, ymm4, yword [0x1234]
inc qword [0x12345678]
[bits 32]
vpcmpltud k7, xmm7, dword [gs:esp+64]{1to4}
vpgatherqd xmm5, [dword fs:eax+xmm4+0x80]
vfnmadd213pd zmm3, zmm6, zword [ebx*2+0x7fff]
movabs ebp, 0x7f
near2:
vpmovq2m k0, xmm1
push esp
[bits 64]
rdgsbase edx
vpsrlq ymm17, ymm13, 5
a64 sub r8d, strict byte -1
[bits 32]
bndstx [fs:esi+ecx], bnd3, edx
vfnmadd213ph xmm4{k5}{z}, xmm5, [gs:eax+256]
xrelease vcmpgesd xmm6, xmm5, xmm0
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
vmovupd ymm15, ymm14
vcvttpd2qqs zmm24, zmm25,{sae}
cs vcvttph2dq ymm5, oword [r8+0x1000]
vexpandpd ymm13, ymm24
o64 vfmadd132ph zmm9{k7}{z}, zmm13, word [r12+far1]{1to32}
hint_nop20 rcx
{pt} and k2, k7, k7
pfsubr mm3, qword [rbx+1]
vpermt2ps ymm8, ymm15, dword [fs:r15+0x12345678]{1to8}
near2:
vfnmsub132ps xmm17, xmm3, oword [fs:r10+0x8000]
cdq
vplzcntd ymm12{k5}{z}, ymm11
xacquire vcmppd xmm7, xmm12, [rdi+64], 32767
[bits 32]
slwpcb ebp
vpunpckhdq xmm4, xmm2, xmm1
times 2 a16 vpsubsb zmm2, zmm5, [di-4096]
vphaddbd xmm7, xmm2
shld [es:si], bx, cl
{pn} jmp near near1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
tdphbf8ps tmm6, tmm3, tmm3
[bits 64]
loopnz 0x1000
{pn} vcmpngtpd k5, xmm2, qword [r8*9+1]{1to2}
vfmsub132ss xmm5, xmm0, xmm1
vpcompressd xmm9, xmm6
vandnpd ymm4, ymm3, ymm4
tcvtrowps2phl zmm14, tmm1, r8d
vfmadd132sd xmm1{k4}{z}, xmm1, [es:r8-8]
vmovupd xmm12, [gs:r13+0x1000]
xchg rax, rdi
vpord zmm4, zmm30, zword [dword r9d+512]
[bits 32]
invlpga ax, ecx
near2:
vminph xmm3, xmm1, oword [es:eax+0x1000]
loop short $
[bits 64]
vcmptrue_ussd xmm5, xmm5, xmm2
{vex3} tileloaddrst1 tmm6, [r15+0x12345678]
addsubpd xmm14, oword [es:r11d]
vcvtps2phx xmm4, [r8+r10*2+0x8000]{1to4}
vphaddsw xmm12, xmm8, xmm9
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
hint_nop40 qword [rbx+rbx+1]
vfmadd132ps zmm4{k3}, zmm17, [0x1234]{1to16}
fsetpm
vp4dpwssds zmm2{k1}, zmm0+3, [r12+rbp*2+256]
vpmovsxbq xmm7, xmm0
vcmpgtps k4, xmm5, oword [rcx+far1]
vpcmpged k3, xmm3, xmm2
popcnt r15d, [es:r8+128]
vfmadd231sd xmm7, xmm1, qword [byte fs:rdx+512]
vpmaxub zmm14, zmm11, zmm6
near2:
vfmsubadd132ps ymm0, ymm4, dword [0x12345678]{1to8}
vcvttsd2si r8, xmm19
vcvtsi2sd xmm0, xmm5, r11d
vgetexppd ymm20{k1}, ymm28
sub [r9+r8+0x7fff], 255
vfnmadd231ps xmm1, xmm3, xmm25
vcmpneq_oqpd ymm3, ymm6, ymm7
vandnps ymm6, ymm0, yword [rbp+rbp+far1]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
[bits 32]
times 2 bound cx, dword [esi+0xffff]
vexpandpd xmm0, xmm7
call ecx
fldl2e
vpcmpgeq k4{k2}, xmm1, oword [ebx+esi-8]
vptest xmm5, xmm4
vpmadd52luq xmm7, xmm3, xmm4
vcmpltpd xmm1, xmm3, [gs:ebp*1+edi+8]
vrcp14ps xmm0, strict oword [esp+512]
vpcmpgeuw k6, ymm7, [di+0x7fff]
o32 vfnmadd231pd xmm1, xmm7, oword [di+0x8000]
near2:
loadiwkey xmm3, xmm4
vaesenclast zmm2, zmm0, zmm7
{nf} vcmpneqpd k1, ymm3, ymm3
vfnmadd231sh xmm4{k4}{z}, xmm5, word [$+100]
vpsubq xmm3, xmm3, xmm5
vcvttss2sis edx, dword [cs:esi+esi+8]
loopw short far1+4
vprotb xmm5, xmm1, oword [cs:ecx+0xffff]
invlpga
vcvtsi2ss xmm3, xmm1, esi
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
cmpsd
cvttps2dq xmm4, xmm14
vpsraq xmm4, oword [r11+64], 0x5
vpcmpneqb k0, zmm10, zword [r14*5]
hint_nop54 rsi
vpmovusqw [0x12345678], ymm7
or esp, [cs:ebp+esi+0x7f]
vshufpd ymm22, ymm14, ymm13, 127
near2:
vblendvpd xmm7, xmm4, xmm7, xmm3
vcompresspd zmm10, zmm6
jnc near1
vpmaddubsw ymm7, ymm6, ymm0
shl byte [r9+r9+0x7f], 1
vpmovm2q xmm0, k6
vpmaxsd ymm13, ymm5, [r15+256]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vgetmantpd zmm0, [byte gs:r9*4+rbx+128], 0
mov es, r14
vcvttpd2dq xmm1{k3}, yword [rbp-4096]
[bits 32]
cmpxchg486 bl, al
vpbroadcastmw2d xmm5, k2
{evex} vcvtuqq2ps xmm2, oword [es:ebx+1]
vsm4rnds4 xmm2, xmm1, oword [bp+0x1000]
vfnmadd213sd xmm6, xmm6, xmm5
vunpcklpd ymm3, ymm3, ymm0
[bits 64]
call rdx
near2:
sar bpl, byte [fs:r8+0x7f], 32767
{evex} vpbroadcastw xmm3, [r11+256]
vfmaddsub132pd ymm4{z}, ymm7, yword [rbp+0x80]
vcmpunord_ssd k5{k3}, xmm7, [nosplit r12*3+8]
shl r14d, cx
vcmpleps xmm4, xmm6, xmm6
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
times 2 vpcomud xmm6, xmm7, xmm3, 128
vaddpd ymm4, ymm6, yword [gs:si+0x12345678]
[bits 64]
lock {rex2} movd mm3, rdx
vmovsd xmm4{k4}, [rbx*2+r15+0x7f]
{zu} and r10d, ecx, 0x0
{rex2} rdrand edi
vp2intersectq k2, zmm5, qword [cs:rdi+far1]{1to8}
popfw
movapd xmm15, xmm3
near2:
mov dword [r10], k4
vpaddb ymm0, ymm29, ymm30
[bits 32]
les sp, [cs:edi+512]
[bits 64]
xor r29, [r31d-8], 0xffff
vpshlw xmm14, xmm2, xmm4
smsw r13w
vpavgw zmm29{k7}{z}, zmm2, zword [rcx+128]
vphaddwq xmm7, xmm0
cdqe
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpminsb xmm3, xmm5, [si-8]
times 2 vpslld xmm5, xmm5, oword [nosplit bx+si+0x8000]
[bits 64]
dec r14w, word [rbp+rbp-0x80]
shl r13, qword [gs:r10d*9+512], 1
fcmovnb
{pt} vrndscaleph xmm5, oword [r11+0x7f], 0
vcmple_ospd k1, ymm4, [fs:far1+5]{1to4}
[bits 32]
near2:
shr k7, k1, 0x80
vpavgb xmm7, xmm6, [ebp+ebp+0x80]
vscatterqpd qword [gs:eax+xmm1*1+0x7f], xmm1
vcmpgt_osps ymm0, ymm6, ymm0
vpmovusqb [cs:ecx+edi*1-8]{k4}, zmm3
looped near1
vpmovusdb xmm3, ymm1
times 2 vfmsub213pd zmm0{k6}, zmm2, zmm3,{ru-sae}
{zu} kshlw k4, k6, 5
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vcomxsd xmm6, [gs:r13*2+rcx+0x7f]
vp2intersectq k0, ymm1, yword [gs:rdx+128]
shiftrq k5, k0, byte -1
vpmulhuw ymm14, ymm14, yword [rbp*8+r11+1]
vpmaskmovd [far1], xmm7, xmm6
osp pfrcp mm0, [r15+r15+0x8000]
vpmulhw ymm13{k6}, ymm12, ymm14
rdrand rbx
vpermilps xmm2, [rdx*9], 0x5
near2:
{evex} vcmpnle_uqps k1, ymm7, ymm7
btc rax, rcx
{vex3} vpbroadcastd xmm5, xmm4
times 2 a64 vtestpd ymm5, ymm2
fcom st0, st2
lock kshiftr k4, k6, 127
[bits 32]
call near1
[bits 64]
tdpbusd tmm2, tmm4, tmm3
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
near1:
shr [es:r13-0x80], cx
pfmax mm4, mm4
add r13b, [gs:$+100]
mov rdi, k6
times 2 vcvtdq2ph xmm3, oword [r11+rbp-0x80]
vcmpnleps xmm15, xmm8, xmm13
ror qword [eax*8+512], cx
vinsertf64x2 ymm6{k2}, ymm21, oword [rbx], 5
[bits 32]
das
vfnmadd231pd zmm5, zmm4, zmm3,{rz-sae}
near2:
vcomiss xmm7, [ebx*4+edx+512]
vmovups ymm6, ymm6
[bits 64]
vcmpnge_usss k2{k1}, xmm14, dword [r14+r14+64]
psllq mm4, 1
osp vcmpord_qss xmm7, xmm6, qword [rdx+0x7fff]
vmovdqu32 zmm4, zword [$+100]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
vpaddsb ymm4, ymm0, strict yword [dword cs:edi+ebp+1]
vcmpge_ospd k6{k3}, xmm7, [edi*3-4096]
vroundsd xmm1, xmm2, xmm3, 5
and k7, k7, k2
sysexit
{pt} xorq k3, k6, k4
vpmadd52huq ymm3, ymm4, ymm1
vpgatherqq ymm2, [cs:edi+ymm6+0x8000], ymm0
near2:
{zu} kxord k7, k0, k0
[bits 64]
vpbroadcastd ymm0, ebx
vpshldvw zmm7, zmm14, [cs:ecx+0x12345678]
pop dword [abs gs:ebx+ebx*4]
vcvttss2si edi, [rbx+r8-0x80]
vpabsw ymm4, ymm2
vpunpcklbw xmm18, xmm12, oword [r10-8]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
vpavgw ymm6, ymm2, yword [r12+0x80]
vmovapd yword [es:rdx+512], ymm8
vpcmpeqb k2, ymm2, ymm7
vpcmpgtub k4, ymm2, yword [cs:rbx+rcx*2+256]
cmc
cfcmovl eax, ebx
vcvt2ps2phx ymm5, ymm11, ymm31
kadd k0, k6, k4
near2:
vcvttpd2udqs xmm0, ymm6
xcryptofb
slwpcb rcx
vscalefsd xmm7, xmm14, xmm5,{rz-sae}
rcl al, rcx
vpcmpgtuw k3, zmm3, zword [gs:r14+r14+512]
times 2 vcvttps2dqs xmm4, xmm3
osp or [r11+1], rdi
vfmsubadd213ps ymm4, ymm3, ymm9
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
phminposuw xmm9, [0x1234]
popcnt r9w, bp
vcvttph2uqq zmm0{k4}{z}, word [nosplit r12*5-0x80]{1to8}
vcmpngtpd xmm5, xmm7, oword [r15+rsi*2+0x12345678]
rdrand dx
adc r9w, 0x0
vcmpeqpd ymm4, ymm6, ymm7
vmaxph ymm4, ymm11, yword [r9*1+r12+8]
vscatterpf1dps [r8+zmm0+128]
near2:
vpcmpgtb k0, zmm12, zmm1
vcmpeq_uqps xmm1, xmm4, oword [nosplit fs:r10+r10+8]
vpdpwssd ymm2, ymm0, strict [nosplit r9+256]
{nf} sal rsi, qword [es:r28+rsi*4+0x80], ecx
vaesenclast ymm1, ymm1, [fs:r9*5+1]
crc32 rdx, qword [r13d+edx*1+0x80]
{nf} {zu} kshrw k5, k0, 0
vfmsub213ph zmm4, zmm7, [nosplit rbx+0x7fff]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
near1:
vcmplt_oqps k3, zmm6, zmm6
knot k7, k5
vminpd xmm13, xmm14, strict [es:rax+0x12345678]
rcr strict qword [byte cs:rdx+rdx+0x12345678], 0xffffffffffffffff
vpmovswb xmm7{k2}{z}, xmm1
vcmpgeps k4{k1}, xmm21, [fs:rdi+r12+1]{1to4}
o16 vmaxps ymm11, ymm13, [far1]
[bits 32]
vpcmpgeub k6{k5}, xmm4, xmm1
near2:
vgatherqpd zmm6, [ecx+zmm4+8]
vpcomd xmm0, xmm5, [es:ebp*1+ebp+8], -1
[bits 64]
times 2 o16 {zu} shl rdx, rax, rcx
vexpandpd zmm3, zmm30
psllq mm3, qword [abs r13+0x12345678]
a64 rcr dx, r27w, cl
vcvtss2sd xmm4, xmm1, dword [gs:r14+r14+0x8000]
rcl dx, -128
wrmsrns
{nf} movb k4, [r14+0x8000]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
[bits 32]
call word far1+4
sbb [ebx+128], 0x5
lock fcom st6
t1mskc ecx, edi
fxch
ds fcmovb
vcvtsd2si edi, qword [ebx+ebp*2+128]
vfmaddsd xmm5, xmm4, qword [ebp*3+1], xmm1
push ss
vcmpnle_uqss xmm1, xmm5, xmm7
near2:
vpcmpgtq k4, zmm2, qword [dword esp-0x80]{1to8}
[bits 64]
bndstx [rsp+rsp*2+0xffff], r10, bnd0
vmovntps zword [rbp+rbp-4096], zmm2
vpmovzxdq zmm12, [abs cs:rbx*1+rsi+0x8000]
rep vcmpnlt_usps k2{k5}, ymm3, dword [r13+0x12345678]{1to8}
vfmsub231ph xmm0, xmm3, word [r14*1+rdx]{1to8}
crc32 r15, dword [r14+0x80]
rol rsi, [rsi+0xffff], rcx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
xrelease fucomp st0, st7
o64 jmpe -129
movzx ecx, al
shiftlb k5, k3, 1
vmovq [rbp*1+512], xmm18
fst dword [$]
repne shrx edx, r12d, r23b
[bits 32]
push cs
vcmpfalse_ospd k5, ymm5, qword [eax-0x80]{1to4}
near2:
vrcp14sd xmm5{k6}, xmm3, [eax*2+ebx+0x80]
[bits 64]
rcl r14, 1
vmovupd ymm13, yword [rel rbx+1]
enter strict word 128
{evex} vpclmullqlqdq xmm14, xmm10, oword [near1]
vpermt2ps xmm4, xmm26, [cs:rsp+rsi+0x8000]
o32 cldemote [rcx-4096]
xrelease lock popp r14, rcx
sar word [cs:rcx*4+far1], cx
vfmadd231pd zmm20, zmm7, zword [0x1234]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
vcvthf82ph ymm5{k5}{z}, xmm2
fs xor strict dword [di+0xffff], esi
{pt} vmovss dword [bx+1], xmm3
vpshldvd xmm1{k4}, xmm0, dword [eax+256]{1to4}
vpcmpgtw k3, xmm7, oword [bp+0x7f]
osp vcmpunord_sps xmm0, xmm1, [bx+di+0x80]
{vex} vmovshdup xmm4, [ebx*2+256]
vcmpunord_sss xmm7, xmm5, qword [di+bp+0x8000]
vpaddd zmm3{k3}{z}, zmm1, [edx-8]
vmaxpd xmm7, xmm6, xmm1
near2:
[bits 64]
xor ebp, ebp, r17d
{nf} sar r14d, dword [r8+r8+0x7fff], bl
vpcmpnltd k1, ymm2, dword [r12*1+rax-0x81]{1to8}
xacquire lock {zu} dec eax, eax
vpackssdw ymm6, ymm9, [r11d+ecx*2+8]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpmovsxbd zmm4, xmm4
[bits 64]
loop short $
vpbroadcastb xmm15, rsi
vscatterdpd qword [rdx+ymm3*4+0x7fff]{k1}, zmm4
bndcl bnd3, rcx
pextrw eax, xmm6, byte 128
{pn} vfcmulcph xmm4, xmm27, xmm11
vaesdeclast xmm2, xmm6, oword [fs:r14d-0x81]
fs vsubss xmm2, xmm8, xmm3
pmaddwd mm7, qword [rdx+64]
ctestbe 0, [rbx*1+rbx+64], 0x1
near2:
[bits 32]
vmovd xmm6, xmm5
vpunpcklbw zmm1, zmm5, zmm2
vpmuldq ymm7, ymm0, ymm5
retw -1
vpextrb byte [edi+edi*2+0x8000], xmm7, -128
[bits 64]
vdpbf16ps xmm19{k3}, xmm2, dword [rdx+far1]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default bnd]
near1:
extrq xmm10, xmm0
tzcnt r15d, esp
vpslld ymm20, [rdx+r9-0x81], 0x80
vcvtbiasph2bf8 ymm6{k2}{z}, zmm2, zmm30
vpgatherqq xmm1, qword [xmm7+0x7f], xmm2
vpunpckldq xmm12, xmm0, xmm4
aesenc128kl xmm11, [r14*2+rax+0x1000]
xacquire vpmovusqd xmm7, ymm4
{vex} vfmaddsub132pd xmm6, xmm14, oword [r15]
hint_nop23 r12
near2:
{vex2} vcmple_osps xmm0, xmm12, oword [rbx]
vgf2p8affineqb ymm6, ymm22, yword [gs:r28+0x7fff], byte 127
vcmplepd k3, ymm13, ymm14
vcvtuw2ph xmm1, oword [r12*1+128]
vrcp28pd zmm23, zmm27,{sae}
vfmadd213bf16 ymm22{k7}{z}, ymm1, ymm29
wbinvd
vcmpnge_uqps ymm0, ymm2, [r9+0x12345678]
{vex} mov k1, edi
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
enterw 0x3e8
o32 hint_nop7 [es:r12d+128]
vcvtph2iubs xmm4, [cs:ebx+far1]{1to8}
vcvtdq2pd xmm5, qword [r8*8+r12-0x81]
vcmpnlepd xmm8, xmm5, [cs:0x12345678]
wait lgs rbx, qword [rsi+0x12345678]
ds ccmpne 0, eax, dword [r14+rax+64]
vgatherdps zmm5, dword [r9+zmm8*2+0x8000]
ud1 esp, dword [r9-8]
near2:
vfnmsub231ps ymm1, ymm12, ymm6
cmpneqpd xmm5, xmm12
vpcmpeqq k2, xmm4, qword [r13+512]{1to2}
shl ecx, [rbp-8], 0
div [cs:r9+128]
vfmsub231pd xmm15, xmm9, qword [r14d*9+1]{1to2}
str rdi
sal r15b, rcx
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 16]
near1:
[bits 32]
vpcmpleuq k2{k2}, xmm0, qword [gs:edx+esi+0x1000]{1to2}
vreducesd xmm7, xmm7, qword [bx+si-8], 0x0
vphaddubd xmm7, xmm5
vcvtudq2ph ymm4, [edx+0x8000]{1to16}
vpmovzxwd zmm5{k6}{z}, ymm5
{vex3} vcmpneq_osps xmm4, xmm5, [far1+5]
cmpneqsd xmm2, xmm7
[bits 64]
[bits 32]
jmp ecx
sar [ebp+edi+1], ecx
near2:
[bits 64]
fs jmpabs -1
pfrcpv mm0, qword [r10]
salx esp, [r15+r15+0x7f], r21d
extractps rdi, xmm5, 0
insd
fsub st0, st7
vpmovdw xmm1, xmm3
uwrmsr r25, r14
times 2 sar r14w, 1
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
uwrmsr 32768, r13
vcmpnlt_uqpd k2, ymm5, yword [rcx+r15*1-0x80]
adc [rsp+8], r14d
shld r9, r11, 1
vcmpnge_uspd xmm2, xmm7, oword [r14d+8]
vcmpnle_uqpd xmm4, xmm9, [ebx]
vcvttbf162ibs zmm1, zmm7
vpmovsxdq xmm1, qword [0]
psrlq mm7, mm6
near2:
{nf} fdiv st4
pfadd mm7, mm5
times 2 vaddps ymm9, ymm3, dword [r9*8]{1to8}
vpmulld zmm1{k2}, zmm2, [rdi*4+0x7f]{1to16}
vmovdqu64 zword [rcx*4+rsi+0x7f]{k5}{z}, zmm14
vpcmpnleub k4, xmm22, oword [fs:r14*9-8]
hint_nop54 dword [rdi+rdi-0x81]
lldt r14d
vsqrtph ymm14{k7}, ymm25
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
fdivp st2, st0
vcmplt_oqps k4{k7}, ymm0, ymm1
add ax, 0xff
vpcmpgew k1{k4}, ymm3, ymm3
[bits 64]
hint_nop38 rdx
asp vcmpfalse_oqps xmm7, xmm3, xmm6
vcmpneq_uqss k4, xmm2, xmm1
{nf} {zu} xor r9w, si, [dword es:r12*1+512]
add word [es:r10+r12+512], 0xff
shl word [r8*1+0x1000], 0x5
times 2 vfmsub132ps xmm4, xmm27, [r10*8+r14-8]{1to4}
tileloaddt1 tmm4, [r14*1+1]
vpcmpgeud k6{k3}, xmm5, xmm6
near2:
sar byte [gs:r13+r15+far1], cl
xacquire mov dl, [r9*1+1]
fldl2t
rcl cx, ecx
movupd xmm14, xmm11
vpmovsxbd ymm3, xmm3
kshrd k3, k4, 128
vfnmadd231pd ymm6, ymm3, ymm5
vsqrtph zmm8{k1}{z}, zword [rbx+far1]
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vfmsub231sd xmm9, xmm23, [dword rsi*8+r11+64]
packssdw mm2, qword [r9+r9+1]
{vex} vmovmskps ebp, xmm4
rsqrtps xmm14, xmm13
fnop
vpsrlq ymm7, ymm1, xmm4
idiv rdi
mov k4, edi
a64 hint_nop27 r8w
crc32 ebx, byte [rdx*2+rbx-8]
add bx, [ebp+ebp+256], 0xffff
near2:
vpcmpnltb k3, xmm15, xmm4
hint_nop12 dword [cs:rbx+rsi*1]
xacquire vpcmpnleuw k4, ymm2, ymm5
vcvtss2usi ebx, strict dword [rdi+rdi+far1]
xrelease lock mulx r11, rdx, r11
vaesenc ymm27, ymm1, ymm0
ktestd k7, k1
{vex} vcmple_oqps xmm6, xmm14, [rcx+256]
wrssd dword [gs:rbp+rcx+512], esp
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
lock vfnmaddpd xmm12, xmm15, xmm3, xmm0
vfmadd132ph ymm7, ymm10, strict yword [r14+rdx*1+0x8000]
kandn k4, k3, k3
vrsqrtph zmm6{k1}{z}, zmm0
mov dword [far1], eax
vmovaps yword [abs es:r15+r14+0x7fff], ymm4
palignr xmm11, [fs:rcx+r14], 0x0
vpcompressb [fs:r16+r16-0x81], ymm15
near2:
vpsubq xmm8, xmm3, [0x1234]
{evex} vmulpd xmm26, xmm4, xmm2
xrelease lock vpermps zmm2, zmm5, zmm14
xrelease lock push r15w
rol qword [rcx+far1], cx
paddusw mm3, [rbp+rsi]
lkgs word [rbp]
vmovdqu16 xmm15{k1}, xmm12
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
[cpu x86-64]
near1:
addsubps xmm6, xmm4
[bits 64]
mov r11, dr7
and edi, edx, edx
pcmpeqw mm5, mm1
near2:
andn rdx, rdi, qword [rax*1+0x12345678]
sarx r14d, ebp, rcx
o16 shld r10d, ecx, cl
fcomi st1
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default bnd]
near1:
{nf} or r11w, word [gs:edi+r10d-8], 0xff
pinsrb xmm5, r9b, 128
cfcmovbe bx, [far1+5]
vpcmpneqw k2, ymm19, ymm18
mul rax
shl edi, ecx
vpmuldq xmm24{k1}{z}, xmm9, qword [r8+0x12345678]{1to2}
near2:
[bits 32]
xchg eax, eax
vpcmpleud k7, xmm5, [gs:eax+512]
sha256msg2 xmm5, oword [fs:0x12345678]
vpcmpleuw k3, zmm7, zmm1
hint_nop21 dword [nosplit es:edx+1]
vsubps ymm5{k7}, ymm1, ymm2
times 2 vcmpnlt_uqss xmm1, xmm4, xmm1
vscatterpf1qpd qword [cs:zmm6*1+0x7fff]
{evex} vpmovzxdq ymm6, oword [es:ebx*5+edi+0x80]
ror di, rcx
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
[bits 64]
or r14d, ebx
crc32 eax, r9b
vcvtuw2ph ymm14, ymm5
vcmpnlt_ussd k3{k7}, xmm3, qword [gs:rax+0x8000]
vrcpps xmm1, oword [es:rcx+rcx+0x8000]
vcmpnle_uqpd k3{k6}, xmm6, qword [es:rdi+rcx*1]{1to2}
psignb mm2, qword [ebp-4096]
vpsraw xmm12, xmm2, oword [es:r14d+r14d-4096]
xrstors64 [dword r15*8+1]
[bits 32]
call far1+2:0x0
vpcmpleq k7{k6}, ymm3, [fs:edi-4096]
near2:
vpcmpnleq k6{k7}, xmm1, qword [edx+ebp+128]{1to2}
vpaddw ymm2, ymm2, yword [fs:bp+0xffff]
vcompressps zmm1{k3}, zmm1
vsm4key4 zmm1, zmm6, zmm3
vmovsd [ebp+far1]{k6}, xmm7
vmovapd oword [0x1234], xmm2
xacquire lock vfnmadd132sd xmm3, xmm6, qword [eax*3+far1]
kadd k0, k3, k2
testd k6, k5
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpcmpequq k4, xmm1, qword [ebx-0x81]{1to2}
[bits 64]
{nf} rol r10b, dl, cx
{evex} vrcpph xmm5, oword [nosplit ebx+0x8000]
vcmpnge_uqps xmm1, xmm7, xmm3
vcvtsd2si rsi, xmm4,{rz-sae}
vfmaddpd ymm7, ymm0, ymm6, [r15+0x7fff]
{nf} kmov dword [r11+r11-8], k0
near2:
bndmov bnd0, [rsi+0x7fff]
ds vfmsub231sd xmm8, xmm28, qword [near1]
[bits 32]
cpuid
vextracti32x4 xmm5{k3}{z}, zmm1, 0x5
vpshufbitqmb k0, zmm7, [ecx]
vcmpneqpd ymm7, ymm7, [ebp+edx]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
hint_nop14 eax
kmovb k0, ebp
[bits 64]
pop qword [r10+r10+0x7f]
a32 cvtsd2si rdx, qword [cs:0x1234]
vphaddudq xmm13, oword [fs:rbp+r11+128]
fcomp qword [rsi*1-8]
lldt rsp
vfmaddsub231ph ymm2, ymm6, [near1]
vfnmsub132sh xmm8, xmm2, xmm4,{rz-sae}
vcomxss xmm1, xmm7
near2:
movq mm7, mm2
test al, 255
vcmpgepd k0, zmm3, qword [r14+r14+0x80]{1to8}
senduipi r13
[bits 32]
call 1
[bits 64]
{nf} {zu} sub rbp, r8, -129
or al, bl, bl
{nf} add r9d, 5
fmulp st4, st0
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
vcmptrue_uqss xmm5, xmm5, xmm0
vgatherdps xmm2, [edi+xmm4-0x81]
vcmpltps ymm4, ymm1, yword [es:bp+di+0xffff]
vpmovsdw oword [es:far1], ymm0
osp vcvttps2dq ymm6, ymm0
shl eax, 127
[bits 32]
pop ds
vpmulld ymm0, ymm3, yword [ecx*2+ebp+0x12345678]
vcvtph2bf8 xmm4, ymm0
bt edi, eax
vcvttsd2si ebx, qword [es:esp+8]
vpsraq ymm2{k2}, ymm7, [cs:bx+di+0x1000]
near2:
idiv [ebx+ebp+8]
pcmpgtd mm5, mm3
[bits 64]
fs wrgsbase esi
urdmsr rsp, rsp
times 2 vbroadcastf64x4 zmm13{k4}{z}, [r10*5+0x80]
vcvtudq2ps zmm1{k3}, [r13+8]
vpopcntw ymm13, ymm7
hint_nop25 strict [dword gs:r15+0x7f]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
sub r14b, byte [r10+far1]
cmp r15d, r8d
vpcmpeqw k6{k2}, zmm0, zword [r14+0x12345678]
vcvtbiasph2bf8s ymm5{k4}{z}, zmm0, word [cs:rcx]{1to32}
vcmpneq_oqps xmm1, xmm8, xmm11
xacquire lock vbitrev ymm6, ymm26
near2:
wrussq [fs:rdi+rdi+0x1000], rdx
vcmpord_qsd k1, xmm6, xmm1,{sae}
vpopcntw zmm4, [es:r12+far1]
vmovntps oword [cs:r11d*4+512], xmm7
vpmovdb xmm25{k4}{z}, zmm13
vpexpandd ymm10{k5}, ymm27
fdiv st4
pfrsqrt mm4, mm1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
[default bnd]
[cpu 486]
near1:
near2:
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
shl k4, k5, 0x0
vcvttsh2si ebp, xmm11,{sae}
vpclmulhqhqdq ymm15, ymm15, yword [rax+rdi*4+0x7fff]
imul [abs es:r14-0x80]
vsqrtps xmm1, oword [gs:ecx+ecx-0x81]
vpmovsdb qword [rax*2+r11+0xffff], ymm5
vpunpcklwd xmm3, xmm6, oword [fs:r10*1+r15+0x7fff]
[bits 32]
cmpxchg486 esi, ebp
vcvttpd2dq xmm7, ymm3
vcmpnlt_uspd xmm7, xmm6, oword [word bx+di+0x7f]
[bits 64]
near2:
mov eax, r14d
vpcmpgeud k2{k6}, zmm6, strict zword [cs:rcx-8]
{nf} knot k6, k6
vprotd xmm9, oword [r15+rsp+0x1000], byte 0
hint_nop16 [ecx+256]
rcr r17b, r8b, rcx
hint_nop3 r12
vpblendmd zmm7{k2}{z}, zmm2, dword [0x12345678]{1to16}
{vex} vcvtsi2sd xmm13, xmm3, ebp
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
{rex} hint_nop32 dword [es:eax+1]
vcmpneq_oqpd k1, ymm14, yword [rdi*1+1]
vpmovsqw oword [0], zmm3
a64 vcmpnltps xmm15, xmm12, oword [rbx+0x8000]
vcmpnge_uqpd xmm12, xmm0, xmm5
vfnmsub213ph xmm14{k2}{z}, xmm24, oword [byte rcx+rcx-8]
{nf} or rcx, rdx, qword [r9d+r14d-4096]
vpermi2pd ymm15, ymm9, [fs:r12+r10+0x8000]{1to4}
vpsraq zmm1, zmm31, oword [nosplit r8+512]
cmp qword [rax+rax+1], r9
o32 vpcmpltq k0, zmm28, zword [rcx+rcx]
xacquire vcvtqq2ps xmm10, [dword gs:0x1234]{1to2}
lock vprolvq xmm13{k6}{z}, xmm2, xmm13
near2:
{nf} kxor k0, k3, k4
vfmsubadd132pd xmm3, xmm7, oword [0x12345678]
vcvttpd2dq xmm17, [r13+r13-4096]
vfmsubadd231ps zmm5, zmm11, [gs:r9+0x80]{1to16}
a64 shrx edx, esp, esp
vcmptruepd k1, ymm26, yword [es:rsp+r10*8+1]
vcvtusi2sd xmm18, xmm9, r13
vfixupimmpd ymm7{k3}{z}, ymm6, yword [0x12345678], 5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
[bits 32]
vminsh xmm0, xmm2, word [gs:ebp+ebp+0x80]
packusdw xmm1, oword [si+0x7fff]
vfnmadd312ss xmm1, xmm3, dword [di+512]
adc ecx, 5
vcmpgeps k0, ymm4, ymm3
rcl al, -32768
vgatherqps xmm2, dword [byte cs:ymm1+256], xmm4
vcmpneq_uqss xmm1, xmm0, qword [ebp+ebp+0x7f]
vpsubb xmm2, xmm7, [bx+0x7f]
near2:
pshufb mm4, [di-0x80]
xacquire {nf} {zu} kshr k0, k3, 1
vpunpcklqdq xmm4{k5}{z}, xmm3, strict oword [si-4096]
[bits 64]
{nf} shr rsi, r15, cx
wait vpxor xmm6, xmm7, xmm3
vpmovdb xmm8, ymm11
vpshufhw ymm6, [abs r11*2+rax+256], near1-$
vpdpwssds ymm6{k6}, ymm30, [cs:r8+r8+0x80]{1to8}
rol dword [rbx+64], rcx
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
a64 vpsrlq zmm10, zmm0, [r11+64]
cmplepd xmm1, xmm12
[bits 32]
jmp near1
outsw
vpsrlw zmm2, zmm7, [si+512]
ror [edi+edi+0x1000], cl
vpmovusqd xmm5{k2}, xmm7
rcr eax, rcx
shlx edx, ecx, dl
vcvttps2udq xmm1, [bx+1]{1to4}
vcvtsi2sd xmm3, xmm4, dword [fs:si+0x80]
pcmpgtb mm5, mm2
near2:
[bits 64]
rdgsbase rbx
vaddsd xmm2{k1}, xmm3, xmm23
vphminposuw xmm4, [rcx]
kshiftr k2, k7, -1
monitorx rax, ecx, edx
vpcmpgtd k3, zmm15, [cs:rsi-0x81]{1to16}
vextracti64x2 [abs es:r10+r10+0x7f], zmm21, 128
vfmsub213ph ymm12, ymm13, ymm14
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vfnmsub231ps xmm9, xmm5, oword [es:r11*3+0xffff]
rol [r15], ecx
vfmsub231ph ymm12, ymm0, [0x12345678]{1to16}
vptestmq k0, xmm2, qword [fs:rdi+rdi+128]{1to2}
[bits 32]
popa
vcmpneqps xmm0, xmm3, oword [ebx]
vpsrlq xmm2, xmm2, -2147483648
fidiv dword [cs:ebx*1+esi-0x80]
{nf} mov qword [cs:esi*8-4096], k4
vpsrlvd ymm5, ymm1, yword [gs:ebx*1+0x8000]
vpmaxsw ymm0, ymm5, yword [cs:bp+di+64]
adc [ecx+ecx+512], cx
near2:
vcmple_oqpd k1, xmm4, xmm5
[bits 64]
times 2 {pn} hint_nop55 qword [r10+rbp+64]
blsr rbp, r14
shlx r16d, [rsi*3-0x80], edx
kadd k0, k5, k5
fs {rex2} movnti [rcx-4096], r11d
vmaxph zmm15{k7}, zmm1, zmm2
vfmaddsub123ps xmm5, xmm4, strict oword [es:r13+0xffff]
hint_nop45 rdx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
[cpu ia64]
near1:
cmp [rbp+r9*1+8], -1
packsswb mm6, mm2
sldt [cs:rdi*2-0x80]
near2:
hint_nop39 esp
[bits 32]
aad
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
{zu} ortestb k0, k1
{evex} vrsqrtsh xmm2, xmm13, xmm7
push rax:rsi
vcvttps2uqq ymm26{k1}{z}, dword [cs:r8*8+rsi+0x7fff]{1to4}
vmovsldup zmm20, zmm0
times 2 vfmsubaddps xmm7, xmm5, xmm0, xmm7
{zu} mul r13d, dword [0x1234]
[bits 32]
vpmovusdw xmm1, xmm1
rcr dh, 5
near2:
[bits 64]
sal [rbx+0x80], -1
cmovpo r9, rbx, r8
times 2 vscatterqpd [r9+zmm1*1-4096], zmm12
vpmovsqb word [dword $], xmm2
vfpclassbf16 k3{k1}, [cs:r14+r14+256], -1
ror rbp, r15, 128
vexpandps zmm3{k3}, zmm2
vmovapd ymm2, [cs:r15-0x81]
vcvttps2ibs zmm29, dword [r9+r9-0x81]{1to16}
sbb rbp, far1-near1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vpunpcklwd ymm26, ymm1, ymm2
fcomi
vfmadd231ph ymm14{k1}, ymm20, [fs:rdi*2+r12]{1to16}
{zu} sal r10, qword [gs:rdx+1], cl
movsd qword [fs:r15+rbp+0x7f], xmm8
vcmpunord_qpd k4, zmm31, zmm8,{sae}
vprolvq ymm7{k7}, ymm0, [r11d-0x80]
xadd ecx, r11d
invvpid r9, oword [far1]
fsubp st3
near2:
a64 str rbx
vpermilpd ymm5, ymm0, ymm19
push dword [r14+rsi+0x8000]
vcmpnge_usps k2, ymm7, dword [gs:rbx+0x80]{1to8}
hint_nop1 r11
hint_nop8 qword [rbp*5+0x80]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
ds vfixupimmss xmm3, xmm0, [r9+0x1000], -2147483648
vexp2pd zmm12, qword [rbp+r11*1+128]{1to8}
vpermilps ymm21, ymm0, yword [r10+128]
vpclmulqdq ymm11, ymm2, strict yword [rax+rdi*2-0x80], ~5
vpslldq zmm17, zword [ebx+r13d+0x7fff], -1
sal r11w, rcx
vpcmpequd k0, xmm0, xmm0
near2:
aadd [r9d-8], ebx
vpsraw ymm5, ymm18, xmm4
movsx r12w, r12w
vpcmpnequd k5{k1}, ymm24, [cs:r14+r10+0x1000]{1to8}
vcvtph2bf8s xmm3{k1}, [es:rbp+128]{1to8}
repne lsl r8d, r25d
vinsertf32x4 ymm6{k3}{z}, ymm0, xmm28, 0x0
{pn} vfmsubadd213ph zmm12, zmm23, zword [0]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vcvttsd2usis rdi, xmm26,{sae}
pop fs
fsubr st4, st0
vpmovsxbd xmm13, xmm2
vptestmq k1{k4}, ymm3, ymm7
[bits 32]
jmp -32768:0x5
or ebx, dword 32767
vpmaskmovd ymm5, ymm0, yword [bx+si]
vcmpeq_uspd k7, ymm7, [esi+esi+1]{1to2}
pmullw xmm1, [esp-8]
vpsravd ymm6, ymm4, yword [eax+eax+128]
vcmplt_oqsd xmm6, xmm1, qword [bp+si+8]
near2:
[bits 64]
ccmple {dfv=of,cf}, qword [rbx+rbp*5+512], near1-$
hint_nop61 rsi
{vex3} cmpltps xmm10, oword [gs:r8-0x80]
movzxd r13, dword [fs:rbp*1+0x7f]
vcmpneq_uqps ymm4, ymm10, ymm1
vcvtss2si r11, xmm1
vaddph xmm2, xmm30, [r11+0x8000]{1to8}
vmovapd xmm0, [r12+rax+0x7fff]
asp vpcmpub k1, ymm20, [rdi+rcx*1], -32768
por xmm13, xmm1
vcmpnge_uqps k0{k1}, ymm5, [word cs:rax*2-4096]{1to8}
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
jng 0x1000
vcvtsi2ss xmm7, xmm2, dword [rcx]
hint_nop61 strict [r13*3+128]
{rex} ltr r14
xacquire vpmovsxdq xmm7, [fs:r12+r9*2+64]
retfq
vcmpgtpd k2, ymm18, [r11d+0x80]{1to4}
vfmsubadd321pd ymm2, ymm4, yword [esp+64]
{zu} korq k3, k0, k6
near2:
vmulpd zmm8, zmm3, [r11d+8]
vpextrd dword [$], xmm8, 4294967296
vcmpneq_uspd k2{k7}, zmm3, [es:rbx+rbx+64]{1to8}
blcs rsp, r14
{pn} retq
vfmsubadd312pd xmm3, xmm3, [qword far1]
{rex2} pinsrw xmm5, [gs:rsi+8], 0x80000000
vpbroadcastq xmm17, xmm3
vcvtph2iubs ymm21{k1}, yword [abs es:rsp+r9*2+1]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
or bl, al
xnorq k3, k0, k7
vrsqrt14ps ymm2, dword [rel rbp*1+0x7f]{1to8}
vbcstnesh2ps ymm0, strict word [r15+r15+8]
vpaddd ymm0, ymm14, dword [fs:far1]{1to8}
sar word [cs:r10+r15*1-8], cx
sal bh, byte [rel r9d+r16d+0x7f], rcx
vpmaxsd xmm1, xmm7, xmm2
near2:
adox r14, r8
repne vpbroadcastb xmm14, xmm7
vshufps xmm16, xmm14, [fs:far1], -1
skinit
ror edx, dword [0x12345678], cx
vcmpneqsd k2{k5}, xmm12, xmm10
vpbroadcastw ymm4, ebx
vpmovdw qword [rbx-0x81], xmm7
cs vcvtbiasph2bf8s xmm16{k4}{z}, ymm2, word [rbp+rax*1+0x7f]{1to16}
mwaitx eax, ecx
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
kunpckwd k0, k6, k5
test word [fs:r8*4-0x80], -2147483648
pmulhriw mm6, qword [rdi+0x7f]
vfnmadd123sd xmm4, xmm13, [r13+128]
fisubr dword [fs:rdi+64]
{zu} ktestw k4, k4
vfnmsub213sh xmm7, xmm22, word [gs:r14+0x12345678]
vcvttps2dq ymm7{k7}, yword [rdi*5]
vmovupd xmm7, xmm28
stosd
[bits 32]
vcmpneqpd k2, zmm1, [dword es:esi+far1]{1to8}
near2:
[bits 64]
ror word [gs:r14+128], 1
psubd mm1, [$]
vrndscalepd zmm3{k1}{z}, zmm28, 0x7f
times 2 vpminuw xmm1, xmm16, [gs:rdx+0x7f]
[bits 32]
ud2
vcmpeq_uqpd k5{k4}, zmm6, zword [gs:ebx+edx+8]
vpor xmm6, xmm3, [fs:esi+edx*2+0xffff]
vcmpneq_uqsd k6{k4}, xmm5, xmm5,{sae}
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
[cpu 586]
near1:
fucompp
[bits 32]
loopne $
near2:
mov dr0, edx
or [0], ecx
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
rep {nf} mov [0x1234], k4
vcvttps2qqs xmm14{k4}{z}, xmm14
{nf} shld rcx, rcx, 0xff
vsqrtsd xmm15, xmm2, xmm7
vpcmov xmm11, xmm2, xmm14, xmm13
vpcmpngtuw k0{k6}, ymm0, [fs:r14*1+r11+0x8000]
[bits 32]
vpcmpgtb k2{k6}, zmm4, zmm5
vpbroadcastmw2d zmm7, k1
{nf} kmov edx, k2
near2:
vpgatherqd xmm6, [ecx+ymm2*1+0x8000], xmm6
{vex} vpsrld ymm3, ymm6, oword [fs:ebp+256]
vpcmpnequq k4, xmm2, qword [si+0x7f]{1to2}
vpcmpgtq k1, zmm6, [ebp+esp-4096]
vcmpunord_qps ymm4, ymm7, [gs:ecx+256]
ud0
[bits 64]
sarx r9, qword [rbp+r10*4+512], r21w
fucomip
vpexpandw zmm10{k5}, zmm5
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu latevex]
near1:
xrelease lock vmovntps yword [rsi], ymm0
fcomip
o64 hint_nop32 bp
{zu} sbb eax, -128
vcvtsi2sd xmm18, xmm15, [fs:rsi+r14+0xffff]
kmov qword [far1+5], k1
vpmovusdb strict oword [gs:r10]{k1}, zmm3
near2:
ktestb k2, k2
mul cx, bx, bx
vcmpeq_osps ymm1, ymm14, yword [gs:rcx+1]
xchg dx, ax
xnor k2, k3, k4
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
repne haddpd xmm1, [gs:r15+r15+0x8000]
vcvtps2dq xmm29, oword [gs:r10d+0x12345678]
{vex3} vmovups ymm1, ymm4
vfmsubadd132ps ymm3, ymm1, ymm1
sal [fs:esi-0x81], 1
vmovdqa64 zmm1, zword [gs:rdi+0x8000]
vpcmpeqd k4, ymm13, [fs:0x12345678]{1to8}
vcvttpd2udqs ymm5, zmm1
times 2 vcmpunord_qsd xmm1, xmm0, [es:r13+r13+8]
vpshufb zmm3, zmm2, zmm3
near2:
vcvtpd2dq xmm5, xmm5
vcmpneq_usss k7{k7}, xmm6, xmm25
inc al
psubusw mm7, [cs:rbx-8]
fs vminsd xmm11, xmm10, xmm3
leaveq
bndmov bnd1, bnd0
wait vcmpneq_osss xmm14, xmm9, strict qword [fs:rsp+far1]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu x86-64]
near1:
mul r22d
rol edi, cx
{rex} nop [r9d]
near2:
shl dword [gs:rbp-0x81], cl
pand xmm1, [r11d+128]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vfmadd213ps zmm0{k2}{z}, zmm2, zmm1
lwpins r9, ebp, -129
{zu} sub rax, -129
vpsignd ymm12, ymm2, ymm0
shl r30d, dword [0x12345678], cl
vpunpckldq ymm0, ymm0, yword [rsp+0x8000]
vpaddusb ymm28, ymm4, [r14*5-0x81]
vcmpneq_uqpd k4, zmm0, zmm14
vpscatterdd [abs gs:r8+xmm30*8+0x1000], xmm28
vfmsub213ps zmm3, zmm4, zmm3,{ru-sae}
near2:
vpabsq ymm13, [rbp-4096]{1to4}
vpcmpleub k7, xmm5, xmm8
vmfunc
vucomisd xmm2, [rbx]
osp vpunpckhwd ymm5, ymm23, ymm9
vfmaddsub213ps xmm6, xmm6, xmm12
vpclmullqhqdq zmm15, zmm21, [gs:r10+r13*1+0xffff]
repne vfnmsubss xmm2, xmm5, xmm3, dword [es:rax+0x12345678]
[bits 32]
loopnew far1+4
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
[bits 32]
vmaskmovps xmm5, xmm4, oword [gs:ecx+0x7fff]
xacquire vcmpunord_qps xmm5, xmm7, oword [byte bx+di+0x12345678]
vpdpwuuds ymm2, ymm2, [bp+0xffff]
fisttp [gs:si+0x7fff]
o32 vpcmpngtuq k7{k5}, ymm7, yword [gs:ecx-0x81]
movzxw ebx, strict word [di-8]
[bits 64]
xrelease lock {nf} {zu} rol r9, cx
osp vcvtph2qq ymm30, xmm17
vpperm xmm7, xmm4, [cs:rax*1-4096], xmm1
near2:
pmovsxbq xmm15, xmm5
vinsertf64x4 zmm26, zmm7, yword [rax+64], near1-$
vpunpcklbw ymm12, ymm30, ymm9
vcvtps2udq zmm10{k4}, strict zword [r13+r9*1+0x7f]
{vex} kshld k0, k7, 0x1
o32 vcmpgt_osss k2, xmm21, xmm1,{sae}
rep vpmaxsw zmm6{k3}{z}, zmm3, zmm22
{evex} vextractps r14d, xmm2, 0xffffffffffffffff
vpcompressb xmm10, xmm10
vpcmpeqd k7, xmm4, xmm4
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
[bits 64]
vpclmullqhqdq xmm2, xmm14, xmm5
[bits 32]
ibts [esi+esi+128], sp
bndcu bnd1, [gs:$+100]
maxps xmm3, [bp+di+0xffff]
vcmpeq_oqss k5, xmm1, xmm6
lock psadbw mm6, [0]
vpmovusqb xmm6{k5}, zmm6
[bits 64]
times 2 udb
vcmpnge_uspd k7, ymm0, ymm4
near2:
vfmsubaddpd ymm1, ymm3, [rcx+far1], ymm15
ds vscalefss xmm15{k1}{z}, xmm7, dword [rdx-4096]
movsd
imul r22d, r14d, r30d
hint_nop26 word [abs r24+rbx*8+far1]
vfmaddsub132pd ymm10{k4}{z}, ymm2, yword [rdi*1+rdx+0x7fff]
shl qword [es:r10], cx
blcs edi, dword [es:r14+0x1000]
{nf} vcmpfalseps k5, xmm6, [r14*1+r13+far1]{1to4}
vpmovusdw ymm13{k1}{z}, zmm4
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vcvtsh2usi esi, word [rsp+0xffff]
lock pmulhrsw mm1, mm7
vpsrld xmm9, xmm2, 2147483648
vcmpunord_qps k5{k2}, zmm2, [0x12345678]
vfnmadd213ps xmm6, xmm12, [es:r12+0x7fff]
vfnmadd231bf16 ymm0{k4}, ymm3, yword [$+100]
vbroadcastss zmm1, [r15d+512]
vmaxps zmm2{k2}, zmm7, [r11+0x1000]{1to16}
shr al, r9b, cl
near2:
{rex} hint_nop0 r12
pshufw mm1, yword [rbp*2+256], 0xffff
vpminsd xmm13, xmm5, xmm14
vpaddb zmm11{k5}{z}, zmm6, strict zword [rdx+r15]
vcmpneqss xmm4, xmm1, qword [fs:0x12345678]
kunpck k4, k0, k3
add esp, [byte fs:0]
resb 200
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
[cpu any]
near1:
vcmpgepd ymm7, ymm1, [gs:bp+si-8]
vpcmpnleuq k4, zmm1, zmm2
a16 hint_nop58 ecx
push word 0x0
vpsubsw xmm1, xmm1, oword [di+128]
vmovlps [cs:bx+0x8000], xmm1
v4fnmaddps zmm1{k6}, zmm4, [rel si]
xacquire movsxb ebp, [cs:ebx*4+0x80]
[bits 64]
{nf} ror r11, rcx
sub dx, word [fs:rbx+64], r26w
vcvttss2si rdx, xmm7
vunpckhps zmm2{k4}{z}, zmm14, zmm0
vcmpeq_oqps k1{k3}, xmm22, [nosplit r13+1]{1to4}
near2:
ud2b r9w, dx
vpscatterdd [gs:ymm12*4+0x7fff], ymm6
vpmovdb xmm7{k7}, xmm2
shr r8d, ebp, cx
ror qword [rax+rax+64], cx
vpermilpd zmm15, zmm3, zword [rax-0x81]
vmulph xmm4, xmm5, word [r14+rcx*2-4096]{1to8}
vcmpss k6, xmm2, [rsi+rsi*3+0x7f], 0x1
vpcmpnltq k2, xmm12, [r12+r12+128]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[cpu 8086]
near1:
o64 xlatb
near2:
fneni
sbb r8w, cx
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vfnmsub123ps ymm1, ymm12, [es:r14+0x7fff]
vcmpngt_uqpd k4, zmm5, [rel cs:rdx-4096]{1to8}
rdsspq r11
times 2 vpsubd zmm11, zmm3, dword [r29d+r29d-0x80]{1to16}
vcvtph2hf8 xmm15, [r14*1-0x80]{1to16}
fsubr
vpminsd ymm0, ymm10, dword [rcx*1]{1to8}
vpcmpub k2, zmm10, zmm7, 0x0
vpmovsdb xmm11, zmm11
near2:
vcmpnltss k5{k6}, xmm19, xmm24,{sae}
nop 0x10000, r11w, word [cs:ebp+0x7f]
ds sal [rbx+rbx+1], 1
o32 vcvttph2qq zmm6, xmm6
times 2 setnl r14d
a32 movsx esp, r12d
tzcnt rsi, rdi
not r14, r8
vcmpeq_ospd ymm3, ymm7, [dword $]
hint_nop44 r15w
{zu} kaddd k0, k6, k0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
vshufpd ymm6, ymm1, ymm4, near1-$
vaesimc xmm3, oword [near1]
xrelease lock ffree
asp bswap ax
vrndscaleps xmm5{k3}{z}, xmm4, 0x80
a64 kortest k0, k1
vpsravd xmm5{k7}{z}, xmm15, [rcx+r9+128]
[bits 32]
a16 jmp 0:4294967296
vcmpunordps k0, zmm0, zmm7
vpand ymm0, ymm5, ymm7
near2:
vpermt2b ymm1{k6}, ymm1, ymm4
[bits 64]
vfmsubadd213pd xmm4, xmm11, oword [rsi+8]
scasq
{pn} push dword 0x5
vpmovsdb xmm31{k4}{z}, xmm16
{zu} andnq k5, k4, k1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
[cpu ia64]
near1:
fidiv word [bp+di+64]
[bits 32]
hint_nop12 word [ebx*8+ebx+0xffff]
near2:
shr cl, 1
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
a32 pmaxub mm3, qword [r13d]
times 2 vrndscalepd xmm1{k3}{z}, xmm21, ~5
fxch st5
shrx rdx, [fs:r19+0x1000], rdi
xrelease lock vcmpnleps k0, zmm0, [rdi+64]
sal byte [fs:rbp+rcx*1+1], cx
vcmpnltsd xmm12, xmm0, xmm3
{evex} vpcmpeqb k5, zmm6, zmm1
near2:
vpscatterdq qword [r10+ymm0*4+0x7fff], zmm5
vcvtudq2ph xmm3, [r10]{1to4}
xrelease lock vmovaps ymm3{k6}, ymm4
fidivr word [r12+r14+8]
vcvtbf162ibs xmm0{k5}, word [$+100]{1to8}
vmovss xmm14, dword [r14d]
kmovb edi, k3
times 2 cvtsd2si edx, qword [r10d+r9d*1]
xrelease lock vcmpneqps k0{k2}, zmm7, dword [rsi+r15+0x8000]{1to16}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
addss xmm9, dword [es:rbx+rdi+0x80]
xor k6, k1, k7
retq 127
sidt word [r10+0xffff]
vplzcntq xmm9, xmm13
vfpclassps k2, [cs:rcx+64]{1to8}, 0x7f
[bits 32]
jmp 1:~5
inc [abs $]
vcvtneebf162ps ymm4, yword [dword ebp-4096]
[bits 64]
near2:
vpsrad xmm4, xmm5, [0x12345678]
kandn k2, k1, k5
{zu} kshl k7, k6, 255
vpcmpnltud k4, xmm8, oword [fs:$+100]
vpshad xmm7, oword [rbp*3+rbp+128], xmm5
enclv
o32 vptestmb k5, xmm6, xmm1
{nf} shl esp, [dword es:rsi+rsi+far1], byte far1
vpandd xmm2, xmm7, dword [r14d+r14d-4096]{1to4}
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
[bits 64]
hint_nop44 r10
ficomp strict word [cs:r8+1]
vprorvd zmm2, zmm5, dword [r8*9-0x81]{1to16}
xrelease pmovmskb ebp, xmm15
vpcmpub k3, xmm4, [cs:0x12345678], -32768
{rex} stmxcsr dword [es:r11*4+r9+512]
vpcmpneqb k3{k5}, xmm14, oword [rbx+rax]
near2:
vcmpge_ospd k6, ymm10, yword [r8]
vpmovm2q zmm0, k3
hint_nop59 qword [$+100]
rcl rax, 1
vcmpnlt_ussd xmm0, xmm7, qword [fs:r15+r12*2-0x80]
vfnmsub213pd xmm4, xmm7, xmm7
vcmpunordps k6, xmm17, oword [es:edx]
fldlg2
vcmpfalsess k3, xmm1, xmm10,{sae}
rcr strict dword [rcx+r12*2-8], cx
a64 vfnmsub213sd xmm12, xmm3, xmm26
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
wait vfnmadd231sd xmm6, xmm1, xmm6
[bits 64]
sal strict byte [far1+5], ecx
mov rax, r8
[bits 32]
rsts tword [bp+256]
repne vpbroadcastd xmm1, dword [cs:eax+256]
vstmxcsr [bx]
[bits 64]
shlx rsp, qword [gs:rdi*2+r11+8], bl
[bits 32]
ds loopned short $
[bits 64]
ctestnz 0, strict [r13d+0x8000], rbx
rol r10, r15, 0x7f
and rax, strict byte 0x80
fyl2x
near2:
fcmovnb st2
blsr r13d, ebp
vfmaddsub231ph xmm9, xmm2, word [r10+r10+0x12345678]{1to8}
shr ebp, r11d, cl
vfmsub132ss xmm1, xmm5, xmm17
[bits 32]
movdir64b bp, strict zword [es:di+64]
repne mov k0, al
vfcmaddcsh xmm4, xmm1, [es:0x12345678]
vcmpunordps ymm0, ymm3, ymm6
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
vfmaddsubpd xmm6, xmm0, xmm1, xmm4
vptestnmd k2, xmm7, [si+0x7f]
vpmovusqb xmm3, ymm7
{vex3} vfnmsub132ps xmm6, xmm4, xmm1
cmppd xmm3, oword [fs:ebp], 0x80
hint_nop15 sp
vfmsub213ps xmm2, xmm2, xmm3
vcvtusi2ss xmm6, xmm2, qword [word cs:bp+si+0xffff]
[bits 64]
{vex} vmovapd ymm1, yword [rcx+rdx+512]
near2:
std
jmp r13
vfmsubadd132pd ymm6, ymm4, yword [cs:rax+r10-0x80]
xchg r12d, eax
vcmpgtss xmm13, xmm7, qword [rcx+rdi+0x80]
a32 vpdpwuud xmm24, xmm2, oword [es:0x1234]
neg al
vpmovsxwd ymm11, xmm13
vpmovsxbw xmm15, [r13-8]
resb 200
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
near1:
xacquire lock vpdpbssd ymm5, ymm5, ymm5
vmovups zmm4, zmm2
[bits 64]
vmovmskps rdx, xmm7
movntdq [rbp+far1], xmm4
a64 vbroadcasti128 ymm7, oword [byte es:rsi+rsi+128]
prefetchit0 [gs:rax*1+r8+64]
vpextrb byte [rcx+rsi-0x81], xmm27, far1+2
movabs al, 127
sal rbp, rbp, rcx
vreduceph xmm6, word [r9-0x81]{1to8}, 0x5
adc esi, r13d, [r12+far1]
vpcmpltq k3, ymm3, [gs:rax-4096]{1to4}
near2:
xrelease vzeroall
vfnmsub132ps ymm0, ymm27, [rdx+rax*4+1]
vmovaps yword [r11+r11-0x81], ymm19
xor r27w, dx, 65535
vcmpeq_usps k4, ymm5, [r10*9+0x80]{1to8}
rep vpcmpgeud k5, ymm13, dword [rcx+rcx+0x80]{1to8}
vpsubb zmm10, zmm16, zmm21
{zu} add r9, -128
rep vmulps xmm13, xmm4, dword [gs:far1]{1to4}
ccmpnl {dfv=zf}, [es:rsp-4096], 0x1
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
{pn} jmpe rdx
vcmpfalse_oqpd k5{k6}, zmm6, zmm13,{sae}
{rex2} movsxd ax, [es:r12+rdx-4096]
vcvttps2udq zmm23, zmm4
vcvtbf162iubs xmm14{k3}, word [far1+5]{1to8}
{vex} pdep ebp, esi, dword [r14+0x1000]
psignw xmm3, oword [rdi+rdi-8]
vpcmpgtd ymm6, ymm8, strict [r11+r11+0x80]
pminuw xmm0, xmm6
vmovlpd xmm4, xmm8, qword [fs:rbx+rbx*1+0x7fff]
vfmsub132ps zmm10, zmm0, zmm3
near2:
tconjtcmmimfp16ps tmm7, tmm1, tmm0
kxnor k4, k0, k5
vcmpordpd k2, ymm28, qword [rcx+rcx+0x7f]{1to4}
vfmaddsub321ps xmm2, xmm2, oword [rel rdi*2+r12+64]
vbroadcastf64x2 ymm7, oword [rdx+rbp*2+0x7fff]
psrlq xmm12, near1-$
vcmpneq_oqps k5{k2}, zmm6, dword [rbp+rbp+0xffff]{1to16}
vcmpgt_oqsd k1{k6}, xmm7, qword [es:rbx+1]
vpandnq ymm20, ymm6, ymm2
vcmpord_qpd k5{k6}, ymm4, [r9d+edx*1]{1to4}
aesdec128kl xmm13, [0x1234]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
hint_nop9 r10d
shld [r8+r8+256], r11, cl
vcmpnless k4{k7}, xmm6, xmm20
mov r9d, dword 0x80
vpaddsb xmm1{k4}{z}, xmm12, xmm0
vpermilpd xmm27{k4}, [rax+rdi+128]{1to2}, byte 0x80
vpermt2w ymm2, ymm18, [rsi+256]
phaddw mm4, qword [rsp+rsi*2-0x80]
[bits 32]
monitorx ax, ecx, edx
movrs bp, [ebx+eax+512]
near2:
vpsrldq xmm7, oword [es:bp+0x7f], 5
vcvttpd2udqs xmm5, xmm7
vpclmulhqlqdq ymm3, ymm6, yword [cs:ebp*9]
[bits 64]
times 2 {nf} {zu} ror rsi, rdx, 1
kmov byte [gs:r13+rcx*2-0x80], k4
o32 vpcmpestrm xmm11, xmm4, 127
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vcmplt_osss k1, xmm1, xmm1
add ecx, [gs:esp+0x7fff]
sidt dword [cs:esp+512]
{pt} vfmadd213pd xmm6, xmm5, xmm6
[bits 64]
setozu r11
fs vpmovusqw xmm14{k5}{z}, xmm6
vpdpbsuds ymm0, ymm1, yword [r9+0x80]
monitor eax, ecx, edx
vcmpeq_uqps k2, zmm9, zmm6,{sae}
vpcmpngtq k0{k3}, zmm5, [r8d]{1to8}
vpcmpeqq ymm13, ymm6, ymm14
near2:
vfmsub312sd xmm7, xmm1, xmm1
vreducebf16 zmm2{k1}{z}, word [r12*9+0x1000]{1to32}, 0x7f
{zu} kaddw k5, k0, k6
vfmadd213pd ymm6, ymm4, ymm2
vmpsadbw xmm3, xmm1, oword [cs:rdi+0x12345678], 0x7f
fmulp
punpckhbw xmm10, oword [cs:rsi+0x1000]
pconfig
kmovb byte [fs:rbp+0xffff], k3
vrsqrtbf16 ymm3, word [r13+128]{1to16}
vdivps xmm8{k1}{z}, xmm0, xmm29
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
sbb dword [rbp+0x8000], 0x80000000
a32 vfmaddpd xmm2, xmm3, xmm3, xmm4
vunpcklpd zmm14, zmm2, zmm1
popf
vpaddusw ymm3{k5}, ymm13, yword [fs:r13]
fld tword [esi]
{nf} sar rdi, r10, rcx
ror r27w, dx, -128
vpaddb ymm15, ymm2, yword [rsp+rsi+8]
{vex2} vmovq xmm1, qword [eax+0x7fff]
near2:
fbld tword [r15d*1+r15d+0x12345678]
vpmovqb [r14d-4096], zmm2
ucomiss xmm0, xmm9
vpcmpnltq k6, ymm0, [r13+8]
sarx r8, qword [r30+r30+0x1000], r23b
rcr byte [rdx], cl
vpmovwb qword [rax], xmm10
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
vcvttps2iubs ymm15, [r14+256]
mul r14w, sp, -128
tzmsk esp, dword [esi+256]
fnstsw ax
vfmaddsub132ph xmm0{k5}{z}, xmm1, [rcx-4096]{1to8}
{vex} tdpbf16ps tmm3, tmm0, tmm5
sub rbx, strict qword [rdi+8]
retf 0x1
kshlq k3, k3, 0x1
vcmplepd k7, xmm6, qword [r14+0xffff]{1to2}
near2:
vpopcntb xmm0, xmm9
vpblendd xmm3, xmm12, oword [fs:r9+64], 0x0
pminsb xmm14, xmm7
pclmulhqlqdq xmm1, oword [r12+0x8000]
vmovdqu xmm7, [$+100]
{pn} vrcpph ymm7{k7}{z}, ymm2
hint_nop31 dword [rdi+r12+0xffff]
times 2 vgetmantbf16 zmm19{k2}, [$], near1-$
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
vpsllw zmm6, zmm4, far1
[bits 64]
ccmpae {dfv=of,cf}, rbp, qword [rdx*2+512]
vcompressps ymm6, ymm8
{evex} kmov k6, r11w
vpsllvd xmm15, xmm2, oword [r13*2+rsi+far1]
rcl word [r11+far1], rcx
[bits 32]
xacquire daa
[bits 64]
hint_nop6 qword [fs:far1+5]
ror ebp, ecx, rcx
vinsertf128 ymm3, ymm4, oword [r12*5+0x12345678], -1
vpmaxub ymm16, ymm13, strict yword [esp+r14d+far1]
near2:
vcvtneobf162ps ymm2, yword [rel r14d*1+1]
psadbw xmm5, [es:0x1234]
vpcmpeqb ymm1, ymm10, ymm2
{zu} rol ecx, [rsi+rsi+0x12345678], 5
vcmptrue_usss k5, xmm21, dword [es:r15d+256]
vaesenclast ymm5, ymm3, [$]
[bits 32]
jmp -2147483648:strict word 128
[bits 64]
{nf} shrd rsi, rax, r15, 0x5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
add byte [fs:r15d+eax+far1], 0xff
not k2, k0
vpsllq ymm3, ymm8, oword [r14+rbx*1+0xffff]
movd [$], xmm12
vaesdeclast zmm0, zmm7, strict zword [r15+0x7f]
vmgexit
vfmsubadd321pd xmm1, xmm2, [eax+128]
vcmple_osps k6, ymm3, strict yword [cs:rsp+0x7f]
vpbroadcastmb2q zmm3, k4
near2:
hint_nop22 cx
times 2 shrx ebp, [gs:r13+8], r12b
vcompresspd ymm25, ymm23
[bits 32]
xbts strict dword [eax+8], edx
vcmpps ymm0, ymm0, ymm7, 0x5
vfmaddsub312ps xmm5, xmm7, [bp+di+1]
[bits 64]
salx r23d, dword [0], edx
vcmpunordpd xmm5, xmm7, xmm5
vaddpd xmm2{k4}, xmm19, xmm12
o64 aand dword [r11*8-8], r10d
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
{nf} vpsrlq xmm0, xmm5, [gs:esi+ebx+8]
lldt si
a32 loopzw strict near $
movlpd xmm5, qword [cs:ecx+esp]
[bits 64]
sub r9, 127
vcmpunord_qps k6{k3}, ymm0, [r12d+0x8000]
osp xorb k7, k4, k7
hint_nop9 word [rax+r8+0x1000]
vcvtqq2pd xmm8, [fs:rbp+rsi+256]{1to2}
vpmovsqw xmm23{k1}{z}, zmm21
vcmplt_oqpd k5{k1}, ymm25, ymm4
vpshlq xmm12, xmm1, xmm6
near2:
{evex} vpbroadcastq zmm28{k1}{z}, r11
blsr edx, ebx
hint_nop6 [es:r12+rbx-0x81]
vcvttpd2qq xmm21, xmm6
{nf} kshiftrd k1, k2, -128
vrangeps xmm4, xmm1, [rcx+rsi-4096]{1to4}, -1
vfmadd132ph xmm3, xmm30, word [rcx+0x1000]{1to8}
vcmptrue_uqps k2{k7}, zmm17, [fs:r12+r13]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
or k2, k5, k2
vcvttps2uqqs xmm6{k5}, [r10*8+rsi-0x80]
{nf} {zu} sar al, r10b, cl
dppd xmm1, oword [r9-8], 128
{nf} {zu} neg r9w, word [rax+rax+far1]
{pt} vmaxbf16 xmm19, xmm13, [rdi+rdi]
blsi r12, r13
vprolq zmm11, zword [es:rax+256], -128
cvttps2pi mm0, xmm8
near2:
vpmullq zmm6{k5}{z}, zmm13, [rcx*4+0x8000]
sal dword [cs:r11*3], near1-$
vpextrd r13d, xmm5, 0x80
xor r14d, 0xffffff80
{nf} shl al, r21b, cx
xacquire vcvtbiasph2bf8 xmm0{k5}, ymm0, [dword rbp*2+0x12345678]{1to16}
vucomish xmm20, xmm1,{sae}
pinsrw mm6, word [fs:r8*2-8], 1
vblendmpd zmm1{k7}, zmm4, qword [fs:r14+rdx+0xffff]{1to8}
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
and r12b, [cs:r15*1+0x7f]
vprotd xmm5, xmm5, xmm6
vpminsd zmm31, zmm7, zmm4
vpsubusw xmm7, xmm14, oword [gs:rcx*1+rdi+0xffff]
{nf} andn ebp, r13d, r22d
vpcmpgtub k2, zmm28, zword [gs:r9d+r9d]
vphaddwd xmm6, [near1]
xor r10d, dword [cs:r14d]
lzcnt ebx, [rdx+rdx-4096]
test eax, 0x7f
pcmpistri xmm7, xmm7, 5
near2:
shrx r16, r11, r12b
{nf} {zu} not k6, k6
vpsravd ymm5, ymm5, yword [rdx+128]
xrelease lock shr k0, k1, 128
{nf} shr esi, [r11*8+rdi-0x81], cl
vmulss xmm24, xmm12, xmm25
shl dword [rsi+128], 1
ror r8w, cx
vfnmsub132sd xmm7, xmm27, xmm13
fadd st4
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
shr [abs cs:r15+r15+256], 1
js near $
rolx r14d, dword [gs:rbx+far1], 127
vcvttsh2usi edi, word [fs:rcx+0x7fff]
times 2 xacquire lock ccmple 5, r14b, r11b
vpmovsxbq ymm6, [rdx*4-0x80]
vfnmsub132ps ymm4{k3}{z}, ymm23, ymm14
vpsllvq zmm11, zmm10, [r13-0x80]{1to8}
xsavec [eax]
vpmovm2w zmm3, k1
near2:
vfmadd213ss xmm6{z}, xmm5, dword [rbp+rbp]
vcmpneqps k4, xmm4, oword [gs:r10d*1+r14d+0x80]
lgdt [rdi*1-0x81]
vcmpnltpd k0{k3}, ymm1, ymm24
vcmpngtpd k0, ymm6, qword [cs:r15+rsi*2+128]{1to4}
vcmpeq_uqss xmm2, xmm12, qword [cs:$]
vminmaxps zmm1{k3}, zmm17, [abs ebx+0x1000]{1to16}, 128
valignd ymm3{k5}, ymm15, [0]{1to8}, 5
vpabsd xmm5{k4}, [rsp+1]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 16]
near1:
vcmple_oqsd k1{k3}, xmm3, xmm7,{sae}
times 2 vpextrb dl, xmm6, 0x7f
vfnmsub213ss xmm6, xmm7, dword [fs:ebp+eax*2+0x80]
vcmpneq_ussd xmm2, xmm6, [bx+si-0x80]
[bits 64]
movsq
vdivps ymm7, ymm5, ymm3
vcvtudq2pd zmm7{k3}, [0]
times 2 shr qword [far1], ecx
[bits 32]
bound ebx, [es:ebx+ebx-4096]
pusha
vfmadd231bf16 ymm3, ymm4, yword [ebx+edx*2+0x80]
vpaddq xmm4, xmm7, oword [es:esi+esi+0x12345678]
near2:
cmpunordss xmm5, xmm4
vfpclasssh k3, word [gs:edx+8], 255
vmovntdqa zmm0, zword [es:ebx+esi+512]
{vex3} vcmptruepd ymm7, ymm7, [cs:esi-0x80]
vpmovzxwq xmm3, xmm7
vpshaq xmm7, xmm2, xmm3
out 0x0, al
vpcompressd ymm5, ymm6
pmuludq mm7, mm2
vpsrad ymm0, ymm7, xmm7
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu any]
near1:
knotq k6, k3
and rdi, -1
shr r10, [edx*8+esp-0x81], 1
vfmaddps xmm4, xmm4, oword [fs:ebp-0x80], xmm2
not r31b
movdq2q mm2, xmm6
rol byte [rbp+8], rcx
blsmsk r13d, dword [gs:0x1234]
vbroadcastf32x2 ymm20, xmm8
times 2 shr byte [$], 0
near2:
osp vcmpneqss k1, xmm22, dword [r15+256]
xor [r9-0x80], r20d
hint_nop35 r11
vpbroadcastq zmm8{k6}{z}, xmm8
vpunpckhbw ymm31, ymm2, ymm7
rcl bp, dx, cl
blsi ebx, esi
ctestnc {dfv=zf}, rbx, 2147483647
vpaddusb xmm13, xmm25, xmm8
vcmpord_sps k6, xmm6, oword [r13+r10-8]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vcmpordps k3, zmm8, zword [rax+rax+512]
vpcmpgtuq k5, ymm0, [rcx+rax*2+64]{1to4}
xrelease lock xchg ebx, dword [rax+256]
vpmaxuw xmm6, xmm29, oword [rbp*9+512]
or rbp, qword [gs:r11+rbx*4-8], 0x1
jecxz $+2
vfmaddcph ymm15, ymm3, ymm15
push gs
near2:
xrelease lock cmpunordsd xmm3, oword [rdx+0x80]
vcvtps2qq xmm7, qword [rsi-4096]
vpextrb r13, xmm4, -2147483648
vaddss xmm14, xmm19, dword [cs:ebx+ebx+128]
vpdpbusd ymm12, ymm4, [es:r10+rdi*8+128]
movabs rdx, near1-$
or sp, 0x1
ror byte [es:0], 0x100000000
ficom [r9*2+rdx+0x80]
mul dl
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vcvtw2ph ymm15, ymm14
kand k0, k7, k1
osp vcmplt_oqpd xmm1, xmm5, [r14+0x12345678]
vpblendw ymm13, ymm0, [es:r10+1], 0x1
fs fdivr st2
vpmovzxwd xmm7, qword [rdi+rdi-0x80]
vcvtps2ph [r13d*4+0x7f], xmm3, 0x80
vcmpngtpd k2, zmm5, qword [dword edi+edx-8]{1to8}
vpsubusb ymm9, ymm15, yword [rsp-0x80]
psubusw xmm5, oword [cs:rbx+0x7f]
xrelease lock pmulhrwa mm1, mm6
near2:
paddw mm2, [r10*1-8]
hint_nop18 qword [0]
times 2 xrelease lock vfmsub132sh xmm0, xmm25, word [es:ecx*4+edx+0x80]
vpabsb xmm5, [rdx+rbp*2+0x12345678]
pf2id mm0, mm2
vsubpd ymm7, ymm11, ymm15
fscale
sahf
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vpermilps zmm1, zmm2, [cs:bp+si+512]
[bits 32]
packsswb xmm0, xmm0
vpcmpgtb k3{k7}, xmm5, xmm3
vcmpneq_usps ymm5, ymm0, ymm6
vpmaddwd ymm7, ymm1, yword [fs:ebx+esp+0xffff]
addb k0, k4, k6
[bits 64]
xor bl, dil, [es:rax*4+rcx-4096]
near2:
vpcmpnltw k2, zmm28, zword [abs gs:0]
hint_nop49 r8w
o64 vpsubq zmm2{k6}, zmm4, [rbp+rbp*8+512]{1to8}
sbb dx, r8w, -128
vfmadd132ps ymm20{k7}{z}, ymm14, dword [esi+1]{1to8}
shl qword [r8+rax+far1], 255
ror ebp, cx
[bits 32]
smintold
[bits 64]
shlx rax, qword [cs:near1], r13d
vblendps xmm5, xmm4, oword [rcx-8], -128
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
vrsqrtss xmm6, xmm7, dword [eax+256]
fucomip st7
[bits 64]
inc r13, qword [rdx+r9-4096]
shlx rbp, r8, r10
pextrb r13, xmm13, -1
vpcmpnltq k4, zmm28, [byte fs:rax+rax]
vpmovsqd xmm2{k5}{z}, xmm4
fcmovnb st0, st2
div [r11+r9-0x80]
vunpckhpd xmm0, xmm20, [ebx*1+r11d+8]
vpsubb xmm2, xmm16, xmm10
near2:
vcvttps2dq xmm6, xmm1
movsxw eax, ax
movsx r8d, cl
jmpe 0x1
vbroadcasti32x8 zmm4, yword [es:rsi*4+rcx]
vfmsubadd213ps ymm4, ymm3, yword [r15*9+0xffff]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
[bits 32]
jmp ecx
vphsubbw xmm6, xmm1
{vex2} vcvtps2pd xmm7, xmm0
call [edx+1]
vpmullq xmm6, xmm7, qword [gs:esi+ecx*2+0x12345678]{1to2}
vmovdqa64 oword [bx+di+0x80]{k6}, xmm5
[bits 64]
tileloaddrs tmm7, [rsp+0x7f]
vxorps ymm13, ymm8, dword [rsi]{1to8}
ud1 bp, word [rdx+r10-4096]
vpxorq zmm12, zmm15, [r8+rdi+0x7fff]
near2:
lwpins edi, [r15d], -129
pclmullqhqdq xmm0, [cs:edi+edi+0x7fff]
vmovapd ymm2, ymm14
hint_nop52 bp
enterq 65535, ~5
vfnmadd231sd xmm15{k3}{z}, xmm31, qword [rsp+512]
cmpneqps xmm3, xmm0
fsin
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
xrelease vpmovqw qword [bp+0x7f], ymm1
vcmptruepd xmm4, xmm5, oword [bx+si+0x12345678]
vfnmsub132pd zmm0{k5}{z}, zmm0, zword [es:bp+di+1]
cmpordss xmm7, [bx+di+64]
vpdpwusds ymm6, ymm4, [fs:bp+si+0xffff]
stac
vsubsd xmm4, xmm5, [di+0xffff]
vcmpunord_sps k3{k6}, zmm0, zmm7,{sae}
vpslld xmm7, xmm4, -1
[bits 64]
hint_nop15 qword [es:far1]
vpshufd ymm13, [r10d*5+0xffff], 0x1
vfnmadd231ps ymm10{k6}, ymm28, yword [fs:r8-0x80]
vcmpeq_usss xmm1, xmm7, qword [qword far1]
near2:
pextrw edx, mm0, -32768
vpmovm2w ymm0, k2
vprolq ymm3, yword [cs:r9+rdx+0x80], 0x5
o32 vpbroadcastw xmm1, sp
vmxoff
[bits 32]
retnd
vprorvd xmm1, xmm7, oword [bx+512]
vcmpeq_ospd k2, ymm5, ymm0
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vmovaps ymm5, [rel fs:$]
vpcmpequd k7, zmm0, zmm3
vandnps ymm1{k7}{z}, ymm2, [0x12345678]
vpextrw edx, xmm6, 0x0
[bits 64]
shrx rax, qword [r15d+8], rsi
vcmppd ymm10, ymm6, ymm7, near1-$
pslld mm5, 0x80
fcmovu st0, st3
vbroadcastss zmm16, xmm5
xsusldtrk
near2:
movntdqa xmm0, [fs:$+100]
paddusb xmm4, [rdi*5+256]
vmovups oword [rsi*2+0x8000]{k1}, xmm2
vxorps xmm4, xmm4, xmm15
vpermi2ps zmm7, zmm31, zword [$+100]
[bits 32]
vpmovb2m k7, zmm5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
[bits 64]
adc r10d, dword [far1], 0
vphadddq xmm4, oword [r8]
sarx rsi, rcx, bpl
vpdpbsuds ymm16{k1}{z}, ymm15, ymm8
vpdpbusd zmm11, zmm3, zmm4
{pn} shrx ecx, r12d, rdx
vgf2p8mulb xmm21, xmm15, oword [es:r13*1+rsi+8]
pmulhuw mm3, mm5
near2:
{vex} shiftrd k6, k1, 0x5
icebp
vcvt2ph2bf8s xmm4{k7}{z}, xmm12, oword [rel rdi*2+0xffff]
cmpnltss xmm4, dword [gs:r13d+far1]
vpsubd ymm27, ymm6, [r10+0x12345678]
[bits 32]
jcxz byte near1
times 2 blendvps xmm6, oword [nosplit bx+si]
vcvtdq2ph xmm3, dword [far1+5]{1to8}
times 2 vpcmpud k3, ymm2, ymm4, 0x0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
osp vfmaddsub231pd xmm7, xmm2, oword [edx*2+esp+8]
vpminsq zmm5, zmm4, zmm7
o16 rcpss xmm7, [ebp+64]
ds vcmple_oqsd xmm3, xmm3, xmm5
[bits 64]
{zu} add r25d, r9d
vfmsubadd132ps xmm10, xmm10, [gs:r14]{1to4}
vunpcklpd xmm4, xmm28, xmm6
rol qword [r8*4+far1], 1
vrsqrt28pd zmm3{k1}{z}, zmm3,{sae}
vfmsubadd231ph zmm14, zmm3, zword [es:r10*2+128]
pmaxsw mm3, mm3
vpcompressw yword [r14+0x12345678]{k2}, ymm5
tdpbf8ps tmm1, tmm6, tmm5
near2:
movdir64b rdi, [es:r15+0xffff]
vmovss [byte 0], xmm27
[bits 32]
vmovhlps xmm2, xmm0, xmm1
vfmadd213ps xmm3, xmm3, [esp*1+0x7f]
vcvttpd2dqs xmm2, [dword ecx+0x7fff]
vmovhps [ebx*4+0x7fff], xmm0
vfmsub213sh xmm7{k7}, xmm0, [esi+edi-4096]
vpbroadcastb ymm6{k2}{z}, al
vpackusdw ymm3{k6}, ymm0, ymm0
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
[bits 64]
pop2p rdi:rbp
vpsraq zmm16{k3}{z}, [0], 0xff
vpsrldq zmm9, zword [abs fs:eax*3], -128
wait vpextrw r13d, xmm21, 127
vbitrev xmm0, [byte $]
vminps zmm4, zmm11, zword [rcx*9+1]
rep vpclmulhqhqdq ymm10, ymm19, yword [r8*1+r15+64]
vcvtps2pd zmm31, [rsp+128]{1to8}
near2:
vpmovzxbw xmm16, qword [rdi*8-8]
mov rbp, rax
vbroadcasti32x2 zmm24{k7}{z}, qword [r15+0x8000]
{evex} vcvtsd2ss xmm23, xmm30, [rax+512]
vpcmpltb k4, ymm5, [gs:r14-4096]
vmaxpd xmm2{k7}{z}, xmm2, xmm0
lock {rex2} hint_nop19 word [r10*1+0x7fff]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
pextrb byte [es:ecx*3], xmm0, 0x5
vpmovdw yword [bx+64]{k4}, zmm5
vpsrad zmm1{k7}{z}, zmm6, xmm0
vfmaddsub132ps xmm0, xmm6, [bp+si+256]
unpckq k4, k7, k3
vfmaddsub213pd zmm3{k3}, zmm4, zword [di+0x7f]
vpsrlq ymm1, ymm2, xmm0
[bits 64]
swapgs
shiftr k5, k7, 0x7f
times 2 vpmovzxbd xmm3{k1}{z}, [dword r11+r10+0x80]
vpscatterqd dword [r9d+xmm13+far1]{k2}, xmm9
xacquire vpmovsxwd ymm28{k2}, xmm4
near2:
vfmadd213pd zmm6{k5}, zmm13, zword [rcx*4+rax+0x80]
vmovups xmm14, xmm23
t2rpntlvwz0rs tmm2, [nosplit r12-4096]
mov dh, 0x7f
vcmptrue_uqps k5, xmm1, xmm1
faddp st2
tdphf8ps tmm0, tmm7, tmm4
vorpd ymm4, ymm1, [rcx+0x80]
vpblendmw ymm1, ymm2, yword [nosplit rdx*2+1]
o64 mul bx, [es:0], -2147483648
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
vcmpgt_oqpd k6, zmm3, [di+bp+0x8000]{1to8}
vpcmpb k2, xmm6, xmm5, 0x5
vpexpandb xmm5{k1}, strict oword [ebp+128]
vcmpfalseps xmm5, xmm6, [edx+edi+256]
vsubpd ymm6, ymm0, yword [rel eax+1]
{pn} vcmpnlt_uspd k7, zmm0, zword [far1+5]
pblendvb xmm3, oword [bp+di+0x80], xmm0
vcmpeq_ussd xmm7, xmm2, xmm5
hint_nop60 eax
vpmovsqb xmm2, zmm5
vphaddbw xmm0, xmm6
btr bp, ax
near2:
[bits 64]
tilezero tmm2
vpunpckhdq zmm28, zmm3, [gs:rdi]
{pt} vcmpss xmm3, xmm5, xmm7, 127
vpcmpngtw k5, ymm3, ymm0
or k6, k1, k4
crc32 r10, byte [rsp+8]
vcmptrue_usps k5{k1}, xmm11, [rsp+r14+0x80]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
[cpu any]
near1:
notw k1, k5
vfnmsub231sh xmm3{k2}{z}, xmm19, xmm0
movbe rdx, strict [cs:r15d+esi+0x7fff]
vpbroadcastb zmm9{k7}, r9w
vpmovusqb xmm0{k7}, xmm8
vpxord ymm3, ymm2, [far1]{1to8}
hint_nop39 rsi
vcmpngeps k5{k6}, xmm6, xmm6
vpsraw zmm8{k4}, zmm0, xmm0
vcmpneq_ospd k4{k2}, xmm2, xmm30
t2rpntlvwz1rst1 tmm3, [cs:r11+1]
near2:
imul [cs:rax+256]
punpckhdq xmm4, xmm0
fchs
vpextrb eax, xmm7, 0
vcmpge_oqpd k1, zmm2, zword [rbp*1+rcx+0x1000]
fcomip st1
vscatterdpd qword [xmm16*8+0x80]{k3}, ymm6
shrd eax, dword [gs:rbp-0x81], eax, 0x100000000
vfnmadd231pd xmm14, xmm10, oword [es:edx+512]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
vcomisd xmm7, xmm6
retfd 0x7f
vprotq xmm5, strict oword [cs:edi+edi], xmm6
vpcmpb k3{k3}, ymm2, ymm5, 2147483648
xlat
vptestnmq k2, ymm6, [cs:ecx+0x7fff]
vcvttps2qq ymm1{k6}, xmm1
[bits 64]
ltr dx
vcmpordps k5, xmm0, [fs:edi+esi*1]{1to4}
near2:
[bits 32]
pxor xmm1, oword [gs:$]
pushf
fcmovnbe st0, st2
[bits 64]
push -2147483648
vcvttpd2qqs ymm3, qword [r10-8]{1to4}
{zu} sub r11d, r27d, dword [r10+0x8000]
vmaxph zmm6{k4}, zmm9, zmm1,{sae}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
vfnmsubpd ymm3, ymm3, ymm4, yword [cs:di+0x7fff]
vcmpeqpd k4, ymm7, ymm0
hint_nop36 word [ebx+ebx+0x7fff]
mov si, 0x1
vcmplt_oqss k5, xmm0, xmm5,{sae}
[bits 64]
ud0 rsi, rbp
xacquire vmlaunch
{nf} vpcmpged k5{k7}, ymm13, ymm3
not si, bp
near2:
llwpcb rbp
fdivr st0, st0
movq qword [cs:r15*2+r13+0x7f], k6
vmovapd xmm17{k5}, xmm1
vfnmadd231ph xmm1, xmm14, oword [fs:r13d+512]
vfnmaddss xmm7, xmm8, xmm7, xmm0
vcmpnle_uspd xmm9, xmm7, xmm11
[bits 32]
osp {nf} call 65536:strict word 0x100
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vcvttbf162iubs ymm19, [es:r8d+r8d+1]
tcvtrowps2phl zmm2, tmm7, far1
vpermilpd ymm7, yword [rbx*1+r8], -1
push r13
vpmacsww xmm3, xmm0, xmm5, xmm0
vpgatherdq zmm16, [gs:r14+ymm13*1-0x81]
vgetexpps xmm6{k4}{z}, oword [gs:rax+0x7f]
a32 hint_nop28 edi
movsxb rsp, r9b
near2:
rcr rcx, qword [rdx+rax-4096], ecx
vprorvd ymm11, ymm3, [nosplit fs:r9d*9+512]{1to8}
rol ebp, [rax+r10+0xffff], -128
vmovdqu8 xmm6{k6}{z}, xmm4
vcvtps2iubs ymm12{k1}, yword [es:rbp+0x7f]
{nf} sal edx, ecx, -2147483648
vblendmpd xmm13, xmm3, xmm7
test rsi, -2147483648
vpmovzxwd ymm22, xmm1
vminph xmm24, xmm2, [rsi+0x7f]{1to8}
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
[bits 32]
fs call 5:0x3e8
vpextrw word [di+bp-0x81], xmm1, 5
xacquire lock vcmpngtsd xmm0, xmm3, xmm3
vmulsd xmm0, xmm1, xmm1
{pn} vpmovsdw xmm5, ymm6
[bits 64]
hint_nop19 r13
times 2 vpcmpnltub k0, xmm14, [rdi+rdi+128]
vcvttph2udq zmm2, [cs:rdx+rdx+0x80]{1to16}
rcr r12w, 256
fs vpcompressb zmm11{k7}{z}, zmm2
vptestnmw k4, ymm8, yword [rbx+rdi*8]
near2:
{evex} vcmpneq_ospd k4, zmm24, qword [es:rax+8]{1to8}
cs vpdpbsud zmm2{k7}{z}, zmm13, dword [rdx*1+rdx+0xffff]{1to16}
vcvtbf162ibs ymm2, yword [r9+0x7fff]
udw
[bits 32]
loopne $+2
insb
vmulss xmm7, xmm6, dword [abs es:bp+di+0x12345678]
vcmpgt_oqpd k6, xmm6, oword [cs:si-8]
{zu} testb k4, k5
vfmsubadd213ps xmm0, xmm4, oword [bp+256]
times 2 btc esi, edi
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vextracti32x4 oword [gs:rax+0x1000], zmm11, 0x7f
vpbroadcastb xmm3, [far1]
vprorq xmm1, oword [r15*5+0x8000], byte far1+2
xrelease vcvtph2w ymm0{k7}, word [gs:r26+r26+256]{1to16}
{evex} vpinsrb xmm5, xmm30, esi, 2147483647
[bits 32]
call -1:5
vmovlpd xmm1, xmm6, [abs eax+128]
vcmpgeps k3, zmm4, zmm3,{sae}
phaddd mm3, qword [es:bx+si+1]
vpermilps ymm2, ymm2, dword [abs bx+di+0x80]{1to8}
pabsw xmm4, xmm2
[bits 64]
times 2 crc32 rsi, [fs:r15+r15-0x80]
near2:
fadd
enclu
o32 vrndscaleps zmm0, zmm0, 127
vcvtph2hf8 ymm5, zmm13
[bits 32]
vmovq xmm1, qword [esp-0x81]
kshr k4, k0, 0x80
vrcp14ps zmm1, [es:esp+ecx+64]{1to16}
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vfmaddcph xmm15, xmm6, [es:rax*1+r31+0x7fff]
paddd xmm4, [es:r12+r10+0x8000]
vpbroadcastw ymm23, r13w
vpmovwb yword [rbp*4+r9+0x12345678], zmm31
vcmple_oqss k4{k7}, xmm1, dword [0x12345678]
vcmpnle_usps xmm10, xmm15, [rax*1+0x80]
xacquire vfmsub132pd ymm10, ymm29, ymm6
vpmovm2d zmm2, k6
fsub
vpcompressd zmm4, zmm3
near2:
times 2 add k4, k1, k2
pcmpgtq xmm9, oword [r15-4096]
psrld mm3, qword [rbp*2+0x7fff]
fsubr st7
vpmulhuw ymm13, ymm4, [r11+0x7fff]
vpabsw xmm23, [r8+128]
hint_nop49 dword [fs:r10*1+r10+8]
vfnmaddss xmm11, xmm10, xmm9, dword [cs:rax*1+r8+1]
vpbroadcastb ymm0, r12w
not k1, k1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default bnd]
near1:
vcmpeqps k6{k3}, ymm15, ymm2
clflush [fs:r13*2+rsi+128]
add byte [r14+128], dl
movq k1, qword [dword fs:r11]
pfcmpeq mm6, mm7
sal di, ax, ecx
hint_nop0 r9d
sti
vunpckhps ymm8, ymm3, ymm0
vcmpnle_uqps k5, zmm3, dword [r15+128]{1to16}
pcmpgtb xmm12, xmm7
vscalefph zmm31, zmm4, zmm2
near2:
movsx bx, r8b
bts qword [es:r8+128], 18446744073709551488
movsx rax, eax
vmulbf16 zmm3, zmm4, zmm2
vpermilpd xmm8{k2}{z}, xmm8, strict oword [rcx*3]
xacquire sar [fs:r11+r8*1+8], cx
adc ecx, dword [rdx*8+rdi+256], eax
vfmsubadd123pd ymm3, ymm8, ymm7
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpblendmb xmm7, xmm11, oword [r11+r11+0x1000]
incsspd r11d
and r14d, eax
movw k5, k3
cmpeqps xmm1, oword [0x1234]
add r10d, edx, -128
{pn} vcmpnltpd k3, xmm1, xmm4
vcmpnle_usps k6, xmm15, xmm26
near2:
ud2a r28d, r15d
vcmpfalseps k0, ymm11, dword [rcx*1+0x7fff]{1to8}
xcryptecb
vprotw xmm11, oword [cs:r9d+r9d+128], xmm6
vpcmpnltud k5, ymm1, ymm4
osp rolx ebp, dword [gs:r12+1], 128
ccmpz {dfv=zf}, [gs:rdi+512], 0x7f
pop2 r12, rcx
vpcmpleuq k4, ymm10, ymm2
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpmovqd xmm13, xmm0
rcl qword [rbx+0x12345678], ecx
[bits 32]
loopnzd strict near near1
vcmpneq_uqps k3, ymm4, yword [abs $+100]
pabsd mm2, qword [edi+0x8000]
vpermi2d ymm6{k7}, ymm4, [di+0x1000]
hint_nop46 strict [esi+ecx+0xffff]
vpcmpneqd k3, ymm1, yword [bp+si-8]
ttdpbf16ps tmm0, tmm7, tmm6
near2:
hint_nop1 word [edx+edi*1+64]
vfmsubadd231ph ymm0, ymm7, [eax+eax*3]{1to16}
ds encodekey128 edx, ebx
[bits 64]
sub rbx, -1
vpmovsxwq ymm7{k5}, [byte rax+8]
vcmpngeps k5, zmm6, zword [rdi+1]
fcmovnbe
[bits 32]
xbts bx, di
o32 xorpd xmm0, oword [eax+far1]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
vfmaddsub231ps ymm7{k5}{z}, ymm6, yword [edx+edx+0x80]
vpminuq xmm2, xmm2, qword [eax*2+esi-0x81]{1to2}
dec di
o16 pextrd ecx, xmm6, 0x80
vfmadd213ph xmm4, xmm7, oword [ecx+ebx+8]
movzx ecx, word [bx+di+128]
bnd jmp word [eax+eax+0xffff]
vunpcklpd ymm6{k1}, ymm0, ymm1
[bits 64]
repne invlpga rax, ecx
pushfq
vpcmpgtuw k3{k3}, ymm6, yword [$]
near2:
kshiftrw k2, k5, -128
ror si, cx
vcmpfalsepd ymm9, ymm0, strict yword [rbx*2-0x80]
[bits 32]
enqcmd ebx, zword [si+128]
ptwrite [cs:esi]
[bits 64]
loopq byte far1+4
vpsllvd ymm1, ymm5, yword [rbp+rax+8]
movw ecx, k1
vcvtsd2si eax, [rbx+0x12345678]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vp4dpwssd zmm17, zmm12+3, [cs:rbp*1+r8+256]
vpsrlw xmm28{k2}{z}, xmm7, [rax*2+256]
movapd oword [nosplit rdx*2+rdi+far1], xmm1
vmovups zmm10, zword [byte r9+0x7f]
lock hint_nop43 word [r9+0x8000]
a32 ror rdi, r13, 65536
vsqrtbf16 zmm0{k5}, word [r8+0xffff]{1to32}
xrelease lock vxorpd ymm7, ymm20, [rsp*1+0x7fff]
near2:
[bits 32]
popad
[bits 64]
sbb qword [r9+8], r15
lock fndisi
leaved
shr dl, [rdx+rdi*8-0x80], ecx
vcmpeq_uqps k5, xmm20, [r11+r11+8]{1to4}
resb 200
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
[bits 64]
ror esi, ebp, 0x7f
vcmpeqps xmm8, xmm1, [gs:rsi+far1]
push rcx, rcx
vcvtps2dq zmm11, [rax+rax+64]{1to16}
{rex} endbr32
aesencwide128kl [byte r11+r11+far1]
rsm
vpmulld xmm3, xmm12, oword [rcx*9+0x7fff]
fucomi
near2:
vpaddw xmm2, xmm13, xmm3
aor qword [r30-8], rax
times 2 sal r14, qword [r26d*2+0x7fff], 2147483647
vpsubusb xmm24, xmm8, oword [r14+0x7f]
vfmaddsub231ph zmm28, zmm1, [es:r8+8]{1to32}
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vcvtss2si ebx, strict [0x1234]
[bits 64]
lgdt word [fs:r11+r11-8]
pmaxuw xmm3, [r15+8]
fcmovu
vcmpnle_usps k7, zmm7, dword [r15-4096]{1to16}
mov dr3, rsp
cmpnless xmm4, dword [fs:far1+5]
vpcmpgeuq k1{k7}, xmm19, xmm28
vpsllvq ymm14, ymm30, yword [r14+rbp*4+64]
vpconflictq xmm1, oword [far1+5]
hreset near1-$, eax
near2:
ptwrite r10
vgetmantps xmm7, oword [gs:rdx+rdx], far1
fimul [cs:rdx+1]
ud2a sp, dx
times 2 osp mulx r12d, edx, dword [rel fs:rcx+r11-4096]
vfmaddsub231pd ymm0{k5}{z}, ymm13, [r10+r10-8]
vaesdeclast ymm2, ymm14, yword [near1]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vsqrtpd ymm1, ymm0
popcnt rax, [cs:rbp+rbp+0x7f]
vpackuswb ymm5, ymm2, ymm23
vpmovuswb xmm7, xmm8
vfnmadd231bf16 zmm2, zmm25, [r10*5+0x80]{1to32}
{pn} {nf} add edi, [nosplit ebp], esi
and r22, qword [r8*2+r11], r8
hint_nop52 [es:rdi+0x8000]
near2:
asp vpbroadcastq ymm12{k4}{z}, xmm11
asp fcmovu st1
{vex} sarx rbp, rbx, edi
aesdeclast xmm6, strict [byte rbx+rcx*8+256]
vsm3rnds2 xmm1, xmm0, xmm4, 128
vcvttps2dqs ymm4, [rdx+far1]
ctesta {dfv=}, bl, 0
vfnmsub213bf16 zmm2{k3}, zmm1, zword [r10*4+8]
times 2 vfcmulcph zmm4, zmm3, zmm11,{rn-sae}
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vcvtph2dq zmm5, [cs:rsp+r15*8+256]
vpacksswb xmm5{z}, xmm7, [rdx]
[bits 32]
[bits 64]
a64 push [far1+5]
vpcmpnltd k0, xmm0, [cs:rsp+far1]
vcvttps2ibs xmm30, oword [r8*1]
vminmaxph zmm30, zmm2, [rsp-8], 0x0
div [fs:rbp-4096]
[bits 32]
vcvtph2ibs ymm0, [esi*4+esi]{1to16}
near2:
vpshldvd ymm5, ymm5, ymm7
psubusb mm2, mm0
hlt
test ax, 1
vpopcntb ymm4{k6}, yword [ebp+0x8000]
vfnmsub231ph ymm4, ymm2, ymm0
[bits 64]
shr r11w, cx
vcvttps2uqqs ymm2{k7}{z}, oword [r15+0xffff]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
[default rel]
near1:
vpcmpltud k3, zmm4, zmm3
vfpclassps k2, [rsp+0x7fff]{1to16}, -128
or esi, esi
times 2 vmmcall
vgetexpph zmm5, zword [gs:0]
xrelease ror [0], rcx
vpmulhrsw ymm0, ymm3, [rbx*8-8]
mul r30d, r11d, -129
vcmpunordpd k6, ymm27, [r15+rdi*1+64]{1to4}
near2:
vmload
xsetbv
{zu} rcl rcx, r10, 0x80
fstp [fs:rsp+0x1000]
vcmpge_oqps k6, ymm6, dword [fs:r10+0x80]{1to8}
vmpsadbw ymm4, ymm8, ymm4, 0xff
vpcompressb zword [gs:r14-0x81], zmm25
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vcvttss2usi eax, xmm11
vgatherpf0qps dword [zmm10*4+1]
{pt} idiv dx
vcmptrue_uqps xmm13, xmm4, oword [rel fs:rsi+r15-4096]
bts strict dword [$], 0x0
vmaxph xmm3, xmm26, xmm24
jmp 0x1000
vpshrdvq zmm0, zmm1, strict [cs:r12d+eax*2-4096]
vpavgw xmm4, xmm4, xmm6
test r8d, r14d
vandnpd ymm4, ymm5, yword [esi+far1]
near2:
vscatterpf1dpd qword [es:ymm8*4+128]
{evex} vcmpneq_oqps k1, ymm26, dword [rax+1]{1to8}
vcvtps2ph [abs r31-0x81], ymm21, 0x1
bswap dx
kmov k2, ecx
vpmovqd qword [gs:rdi+rax*1], xmm1
ds gf2p8affineinvqb xmm4, oword [r9d+ebx+128], 0x5
vfmsub213ss xmm1, xmm6, dword [gs:r9+r9+0xffff]
{pn} pi2fd mm0, [r12+0x7f]
movlpd [es:r12+r12+0x7fff], xmm1
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 16]
near1:
[bits 64]
mul eax, ecx, 0
vmovaps xmm6, xmm26
vcvttss2usis r10, [fs:r14+rcx]
{zu} kshiftl k3, k5, 255
vpunpckhwd xmm4{k3}{z}, xmm7, strict [gs:rdx-0x81]
xrstor64 [r15*2+rsp+0x80]
feni
vcmpnltpd k1{k4}, zmm7, [rdi+r15+0x8000]{1to8}
near2:
[bits 32]
osp retd
int3
[bits 64]
blcmsk r8, qword [fs:r8+r8-0x80]
rcr rax, qword [rdx-4096], 0x1
shrx r9d, ecx, bx
vcmpleps k6{k2}, xmm6, oword [dword r12*1+512]
a32 vscalefpd xmm2{k3}, xmm4, oword [esp+ebp+0x1000]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vcmpunordpd k0, zmm1, zmm6
vpcompressq oword [fs:0x12345678], xmm3
vcvt2ph2hf8s ymm3{k5}, ymm7, word [rdi+rdi-8]{1to16}
hint_nop14 qword [r11+r11+512]
vcmpngtss k7, xmm6, xmm2
vpaddsb xmm11, xmm6, oword [rbp+rbp+64]
uiret
sar r30, r14, -1
hint_nop28 r10w
fxsave64 [r13+rsp*1-4096]
a64 ffree st0
vcmpngtps ymm5, ymm13, [r15*1+0x7fff]
near2:
vpcompressw zword [gs:r14d+far1]{k3}, zmm26
vcmpnlt_uqss k2, xmm29, dword [far1+5]
vcvtsh2sd xmm6, xmm13, xmm4,{sae}
vcmpfalse_oqpd xmm5, xmm14, oword [r10d+edx-0x81]
sgdt word [abs rbx+rbx-0x80]
[bits 32]
loopz $+2
[bits 64]
adc r14b, r11b, r28b
psraw xmm0, [r12*5+far1]
vzeroupper
vfnmsub231pd xmm25, xmm5, oword [rax+0x7f]
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
vcmpnltpd ymm7, ymm1, [r14+r12+0x7f]
adc ax, -1
knot k1, k2
kortest k1, k1
[bits 32]
vmread edx, esi
fs vpcmpleb k7{k1}, ymm1, ymm3
[bits 64]
o32 mov k0, cx
vexpandpd ymm4, [es:$+100]
vfmaddps ymm11, ymm7, ymm4, ymm11
near2:
xacquire lock vcmppd k1, zmm4, qword [r13*2+rdx]{1to8}, 0xff
fcmove st6
salx r13, rax, r9b
vcmpnle_ussd xmm2, xmm0, qword [byte gs:rax+rax+0xffff]
ltr word [r11*2+rbp+0x8000]
vpabsw xmm24, xmm0
wait cmp r9, rbx
{zu} shl k3, k1, 4294967295
vmovapd zword [cs:r12+0x7fff], zmm2
vpmaddwd zmm3, zmm4, zmm0
a64 vgf2p8affineinvqb ymm12{k4}, ymm3, [rdx+rdx+64], 1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vgetexpsh xmm1, xmm5, word [cs:r9d+r15d+0x80]
o16 cld
vpsrad ymm6, ymm1, 0x0
vcmpge_oqpd k4, xmm8, oword [fs:rbx+rbx+512]
fld
vfmaddsub213ph xmm8, xmm4, oword [far1]
vdivps zmm0, zmm9, [fs:r13*2+r14]{1to16}
cmp ax, 32768
vcvt2ph2hf8s zmm4, zmm0, [$]{1to32}
ds add al, 0x0
bzhi r12d, [rsp+r10+0x7fff], r12d
ccmpg 15, byte [gs:rbx+128], 0xffffffffffffff80
near2:
hint_nop42 rsp
[bits 32]
osp loopnzd dword 0x1000
vpsllw ymm7, ymm0, oword [esp+8]
a16 pvalidate
crc32 edx, word [esp-4096]
[bits 64]
fdivr st5
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 16]
near1:
bsr si, cx
pabsw mm2, qword [gs:esp-0x81]
vpsadbw xmm0, xmm1, oword [si+64]
[bits 64]
shr [gs:r9], 1
vpcmpeqw k3{k3}, zmm1, zword [rdi+rdi-0x81]
tilemovrow zmm5, tmm5, r13d
{vex} vcvtdq2pd xmm1, xmm7
vpcmpngtb k1, zmm12, zmm0
vpsubsw xmm24, xmm18, oword [ebx+0x80]
sub r22w, r10w, r18w
near2:
vpbroadcastb xmm7{k3}{z}, r13
vandps xmm6, xmm7, strict [r14+r14+0x7fff]
fstcw [cs:rax*1+0x7fff]
vpaddusw ymm28, ymm3, ymm12
vpermt2pd zmm4{k3}{z}, zmm10, qword [rbp*4+r13+512]{1to8}
vp2intersectd k5, zmm14, dword [rcx+0x8000]{1to16}
vmovntdqa xmm3, oword [rbp+1]
vrsqrtph xmm23, xmm0
vcmpeq_uqss k2{k7}, xmm12, [rdi+0x1000]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vfnmadd132sd xmm4, xmm7, qword [far1]
{nf} {zu} shiftlw k4, k4, 1
vpmaxsd ymm3, ymm1, yword [es:rcx*1+0x7f]
vprotb xmm2, xmm2, xmm4
[bits 32]
vpmovsqd [esp+far1], xmm5
[bits 64]
vroundpd ymm15, yword [rax+r15*1], 255
adc rbp, -129
fsubp
near2:
lwpval r11, dword [rcx+r10*8+8], near1-$
vfmsubadd132ps zmm6, zmm2, zword [es:$+100]
cs fcomip st0, st2
shiftrb k2, k3, 2147483648
asp vpmovzxwq xmm7{k2}{z}, xmm1
imul cx, word [es:r15*1+r8-0x81]
cmpless xmm0, [rbp+rbp+1]
pause
xresldtrk
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
vfnmsub132pd xmm3, xmm1, [far1+5]
vcmpeq_usps xmm5, xmm1, xmm3
vpmaddwd xmm2, xmm1, xmm7
[bits 64]
crc32 r13, ebx
bndcn bnd0, rdx
andw k4, k2, k0
vplzcntq zmm7, zword [nosplit ebp+r15d*1+0x7f]
vpminsw ymm5, ymm6, ymm2
vpmovdw xmm9{k5}{z}, ymm3
near2:
vpbroadcastb xmm18{k6}{z}, cl
retfq 0xff
[bits 32]
retfw
{nf} sal ebx, esi, si
vcmpneq_osps ymm2, ymm7, [es:ecx+esi+128]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
urdmsr rdx, -128
prefetcht1 byte [fs:rsi*8-4096]
times 2 ud2 r8w, word [fs:rsi+256]
psllq xmm12, -2147483648
vptestmd k6{k6}, ymm26, [$]{1to8}
vpsubw ymm5, ymm1, ymm6
adc rax, rbx
vcvttps2udqs zmm7, zword [rax+128]
near2:
rcr r9, cx
repne vpcmpnequd k2{k3}, xmm4, [es:rcx+1]
vfnmadd132bf16 zmm23, zmm9, zword [rsi+256]
xor byte [r11+rdi+0x7f], bl
vcvtw2ph zmm9, word [r8*1]{1to32}
vcvtph2bf8s ymm9, zmm3
vcvtneps2bf16 ymm19{k1}, zword [r8+64]
vcmpneq_oqps k6{k5}, xmm26, [rel gs:rdx*1+r12+1]{1to4}
cs {vex} sttilecfg zword [r13-8]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
{nf} shr r26b, [abs rdx+far1], cx
rdseed ebx
vcvttpd2qq zmm0, [gs:edx+ebx*8+128]{1to8}
vcmpneq_oqpd k7{k4}, xmm12, [edi*4+r13d+0x12345678]{1to2}
mfence
vmovups ymm12, [rsi+r8*2+0x8000]
movd mm0, edi
vaddph zmm4, zmm10, [es:rbx+rbx+128]{1to32}
vfmaddsub132pd xmm0, xmm14, oword [rbx*4+r15-0x81]
times 2 vpmullw ymm8, ymm4, yword [gs:0]
vcmpnlt_uqpd xmm1, xmm8, xmm8
near2:
rep vmovaps xmm12{k6}{z}, xmm6
{evex} vcmpnlepd k7{k7}, ymm4{k1}, ymm10
vcmpnltps k5{k3}, ymm16, ymm3
mov dword [0x1234], rax
vcmplesd xmm28, xmm11, xmm14
hint_nop30 dword [r8-0x81]
vcmptrue_usss xmm3, xmm21, qword [gs:rdx+512]
vcvttph2uqq xmm6{k2}, word [rbp+rbp-4096]{1to8}
{nf} kmovd k4, [gs:rsi+rax*1+1]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
vfmsub123ps xmm14, xmm1, xmm5
{evex} ortest k3, k7
lldt [r13+0x7f]
vcmpgtsd k0, xmm3, xmm22
vcmpneq_ossd k4, xmm3, qword [r11]
vlddqu ymm11, yword [cs:r11+rsi+0x8000]
ds vbmacor16x16x16 ymm2, ymm14, yword [rdx*2+0x7fff]
vpdpwssds ymm11, ymm7, ymm13
sal word [0], cl
vfmsub231ss xmm7, xmm7, xmm3
times 2 fcmovbe st0, st4
vxorps zmm11, zmm4, dword [cs:near1]{1to16}
near2:
{nf} {zu} xnor k0, k6, k3
vcvtph2w xmm7{k1}{z}, word [nosplit fs:rax*2+r14-0x81]{1to8}
vpshuflw ymm10{k3}, ymm28, byte -1
vfmsubadd213ph xmm3, xmm6, xmm11
vpdpbuuds ymm4, ymm1, ymm7
vpexpandw ymm0, ymm8
vpextrw rdi, xmm7, 0x0
mov qword [r15+rsi*4+512], 0x10000
vpmovzxdq xmm11, qword [rdi]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 64]
near1:
vfnmadd213sd xmm10{k3}{z}, xmm6, [cs:rsp+r15+0x12345678]
vcmpngt_uspd k1, zmm4, qword [byte rcx*2+0x8000]{1to8}
{evex} vpcmpequw k4{k7}, xmm15, [gs:rsi]
{rex} maskmovq mm4, mm5
vpshuflw ymm3, ymm2, 0x1
ds vcmpnge_usss xmm3, xmm13, qword [r15+r9]
vcvtpd2udq xmm0, qword [es:r10+0x12345678]{1to4}
hint_nop63 word [r10+r15-8]
vcmpngt_uqps xmm0, xmm9, xmm6
o64 ktest k4, k1
vpclmullqhqdq xmm8, xmm6, xmm1
paveb mm7, qword [gs:r8*2+rax+1]
vcmpngt_usps k4{k6}, ymm4, yword [dword esi*4+r11d]
near2:
vminmaxph ymm6{k1}{z}, ymm3, ymm10, -1
vcmpnlt_usps k0, zmm9, dword [rbx+0x80]{1to16}
orb k5, k1, k3
retnq
sysenter
rep vpblendmq xmm2{k1}{z}, xmm10, [cs:rsi*1+r8+0x8000]{1to2}
vpsrld xmm5, xmm15, xmm4
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu 386]
near1:
sub ax, -129
near2:
imul r11d
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vunpckhps ymm18{k4}, ymm5, ymm5
vcmpfalsepd k0, xmm0, qword [$]{1to2}
vminps ymm2, ymm0, ymm18
pushfw
vfmsub321ps xmm7, xmm6, xmm14
vpclmullqlqdq xmm13, xmm12, xmm14
vdpbf16ps zmm26{k5}{z}, zmm23, [cs:esp+256]
pop dx
vpdpbusd xmm7, xmm6, oword [cs:r13d+edi]
near2:
{nf} {zu} xor rax, 2147483648
vcvtuqq2ps ymm7, [rsi+rdi+256]{1to8}
vpsrlw xmm6, xmm9, xmm7
{nf} kshiftlw k0, k5, 0
xacquire vreducebf16 xmm5, [rax+rdx*1+0x80]{1to8}, 127
knotb k4, k1
hint_nop29 qword [rax-4096]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
monitorx eax, ecx, edx
vmovw xmm0, bx
kshl k7, k4, 65536
[bits 64]
{zu} not k1, k0
vpmovdb [rcx+0xffff]{k6}, ymm2
hint_nop54 word [es:rsi*2+0x7fff]
o32 vcmpfalse_ospd ymm5, ymm2, [r14]
shrd word [rax-0x81], si, -1
vmrun
vminmaxpd ymm7, ymm11, yword [r8+r15*8], 0x7f
near2:
vpmovusdw xmm4, ymm6
vmovhpd xmm2, xmm3, qword [r10+8]
[bits 32]
bb0_reset
[bits 64]
ds salx r8, r10, edx
vpaddsb zmm3, zmm5, zword [r8-8]
osp vcmptruess k1{k3}, xmm30, xmm0
vfmsubadd213pd ymm2, ymm4, yword [rcx+8]
cvttsd2si eax, xmm0
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 32]
near1:
[bits 64]
hint_nop60 qword [fs:rbp+1]
fmul dword [r12-8]
{pn} vpcmpngtuw k0{k3}, xmm6, [far1]
pdistib mm4, [gs:rcx+64]
vcmpge_ospd k3, zmm3, [eax-4096]
{nf} kandq k3, k7, k3
frndint
{pn} vbroadcastss ymm4, [rdx+r9+0x7f]
o16 sub eax, dword [r9+r11*4+8]
near2:
vpmovusqw xmm2, ymm5
vfnmsub213pd ymm30, ymm7, yword [rax*2]
fisub [fs:r9+r12*2+0x8000]
vpcmpeqw xmm0, xmm6, xmm11
hint_nop26 esi
add eax, -129
vcmpnle_usps k1, ymm8, [es:r9d+128]
and ax, 0x7f
sbb dh, byte [rcx*1+0x7fff]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
[bits 64]
{rex2} sub r12b, [gs:r10*4+rsi+0x80]
vaesenc xmm15, xmm25, [rdx+rcx*1+0x7fff]
fxch st0, st3
tcvtrowps2bf16h zmm4, tmm1, edx
vpmovsxbw ymm28{k7}, xmm1
a32 fxrstor64 [gs:$+100]
vpermt2w xmm5, xmm26, xmm8
vrsqrt14ps zmm19{k1}{z}, dword [cs:r12-0x80]{1to16}
near2:
vfnmadd132pd zmm4, zmm25, [rcx+64]
vfmaddps xmm11, xmm14, xmm5, oword [byte rbp-4096]
vpmovzxdq xmm4, xmm2
aand [byte gs:$+100], r8d
sub bx, r8w
fcompp
vpdpbusds ymm5{k5}{z}, ymm0, [r9+0x7f]{1to8}
vpaddusw xmm9, xmm2, xmm2
vpbroadcastq xmm1, [gs:r15*8+rsi+0x12345678]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
xbegin strict near far1
vpxord xmm1, xmm28, xmm0
{nf} kandb k3, k0, k1
not qword [es:far1+5]
cfcmovnle [fs:r14*2+64], r14w
times 2 sar dword [abs cs:r8+r11*2-4096], ecx
vrcp28ps zmm8{k4}{z}, [r15+0xffff]{1to16}
tcvtrowps2phh zmm28, tmm2, r12d
vscalefbf16 ymm0, ymm4, ymm12
vcmpfalse_osss k4{k6}, xmm1, xmm15
[bits 32]
times 2 vcvttsd2usi ebp, xmm7,{sae}
near2:
pslld xmm4, 1
add k5, k7, k1
fistp dword [abs fs:edx+64]
vcmpord_sps k7, zmm6, zmm0,{sae}
[bits 64]
ud2 r9, [far1]
kxnor k5, k0, k2
vpmovzxbq ymm4, strict [r14*9-0x81]
lodsb
vmovaps ymm9{k2}, yword [gs:edi-8]
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpcmpgtq xmm3, xmm2, oword [$+100]
vcvtph2bf8 xmm3{k4}{z}, word [far1]{1to8}
lock vpshab xmm3, xmm7, xmm4
times 2 kortestb k7, k3
[bits 64]
xrelease lock {rex2} movsx rdx, word [gs:rbp+0x80]
sbb word [dword gs:rsi+rdi+512], 0x3e8
sub [r13+0x80], 1
jmp far1+4
vpsllw xmm3, xmm10, xmm27
[bits 32]
ds umov ecx, eax
near2:
vpclmulhqhqdq xmm4, xmm4, xmm7
vshufps ymm5{k5}{z}, ymm2, yword [bp+di-4096], 0x0
vfnmsub132ph xmm4, xmm0, [abs gs:edi+far1]
[bits 64]
ror r14d, dword [rbx+r24*1-8], cl
times 2 vpshldvw xmm5, xmm6, xmm7
rcr byte [rbx+512], cx
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
near1:
fsincos
{pt} {nf} {zu} mov k1, byte [rsi+rax+far1]
vfmadd132ss xmm3, xmm5, xmm6
vminpd ymm0, ymm21, ymm22
vpcmpltd k6, xmm15, xmm8
vcvtps2pd xmm12, [r13-4096]
fsubr dword [cs:$]
near2:
{rex} rol byte [fs:r8+rbp+0x7f], 1
xor rdx, 1
ortest k1, k1
tcvtrowps2bf16l zmm4, tmm5, eax
vfmsub231pd ymm30, ymm10, ymm6
vmovups zword [rdx+rsp+0x7f], zmm4
times 2 o32 fiadd strict dword [fs:r14+r14-0x81]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
xrelease lock vcmpge_osps ymm6, ymm6, yword [gs:bx+0x8000]
vmovupd zmm1, zmm6
[bits 64]
ds {nf} {zu} sar ax, rcx
iretq
ror r10d, [rbp+64], far1-near1
adc r14w, strict byte 0x7f
blcic r14d, dword [r12+128]
vpdpbuud xmm1, xmm8, [es:rsp]{1to4}
vpackusdw xmm22, xmm6, xmm0
pavgb xmm15, xmm3
xacquire kxnor k1, k4, k0
near2:
btr ecx, -128
vgetexpps zmm29{k2}, dword [r13+0x8000]{1to16}
repne vrcp28sd xmm1{k4}{z}, xmm3, xmm9,{sae}
vcmpnle_uspd k5{k2}, xmm2, oword [r9+r13*1-4096]
vorps ymm12, ymm1, yword [r12*1+0x7fff]
vpblendmd xmm0, xmm16, dword [dword fs:r8*2+rdi+1]{1to4}
wrussd strict dword [fs:r8], r15d
hint_nop19 edi
shrx edi, r11d, esp
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu default]
near1:
vcmplesd k5{k1}, xmm6, xmm1
vscatterdpd qword [cs:rdx+xmm26*1], xmm5
vpmovsxbq xmm16, word [r12+1]
vmulph ymm25, ymm30, ymm15
asp vminss xmm3, xmm1, xmm2
xacquire lock vmovw xmm22, xmm1
rep vptestnmd k4, zmm7, [eax+0x80]{1to16}
shr si, cx
[bits 32]
vpabsd zmm7{k7}{z}, dword [es:ebx+esi]{1to16}
near2:
vmovlps xmm2, xmm0, qword [0x1234]
[bits 64]
call qword [$]
vcvtph2uw zmm10, [rbp+rbp+8]
sarx ebp, [fs:rdx+rdi+512], r22
fadd st0, st0
times 2 vpcmpnltd k6, zmm2, dword [0x12345678]{1to16}
vfpclasssd k2{k5}, qword [rbx+0x7fff], 0x10000
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
vpaddq zmm4{k3}{z}, zmm6, zword [esp+ecx]
vcmptrue_uspd xmm4, xmm1, xmm6
[bits 64]
{nf} {zu} shr r13, 0x0
{nf} notb k6, k6
vpsllvq xmm13, xmm12, [gs:rsp+r9]
vpsrlvq xmm4, xmm20, [rdi+rdi-8]
adc [0x1234], 128
vsqrtps ymm1, [ecx+0x12345678]
psrld mm5, 0x0
fst
vfmsub231ps xmm26, xmm8, xmm16
near2:
vpmovsxwd xmm5, qword [cs:r9+r9]
vpshufbitqmb k0{k6}, xmm5, oword [r13*1-4096]
a32 lea edx, 0x0
vaesenc xmm10, xmm11, [r8+0x7fff]
[bits 32]
vpcmpnltuw k1, zmm3, zword [esi+ebp*2+8]
vfmadd312sd xmm6, xmm2, qword [cs:eax]
vpmovsxwq xmm4, [ecx]
resb 200
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
asp cmpordpd xmm2, [edx+esi*2+256]
[bits 32]
mov cr0, edi
[bits 64]
rcr r9w, r13w, cx
lock vpcmpgtq k7, xmm12, oword [r13*5-4096]
vpmullw xmm4, xmm3, xmm15
fcos
o32 vpcmpltuw k5, zmm4, zword [r8-4096]
vcvtneps2bf16 xmm2{k1}, xmm2
cwde
{evex} vpmaxud ymm2, ymm14, yword [fs:rcx*1+rax+0x8000]
near2:
vmovdqu8 zmm25{k2}, zmm22
cmpxchg16b oword [far1+5]
vpabsb ymm24, [r11d-8]
mov bx, cx
lsl r10w, word [rsi+r9+0x8000]
{rex} pf2iw mm0, qword [r11+rax-8]
or eax, -128
ccmpnae {dfv=of,cf}, r8w, far1+2
punpcklbw mm3, [byte es:rdx*8+r12+0x1000]
vcmplt_ospd k0, xmm24, qword [near1]{1to2}
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu ia64]
near1:
pcmpeqd mm2, mm0
[bits 32]
loopew 0x1000
umov cx, cx
near2:
fninit
pmulhrwc mm4, qword [bx+di+0x8000]
loopd byte near1
loopzd word 0x1000
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[default rel]
near1:
vpcompressw oword [rcx], xmm5
a32 cvttpd2pi mm3, xmm4
{nf} {zu} shiftl k6, k0, near1-$
vfnmsub132ss xmm15, xmm29, [rsi+0xffff]
vsqrtps ymm15, ymm5
{zu} unpck k2, k4, k7
movbe word [cs:eax+r14d*1+0x7fff], r27w
vcmpneq_usps k7{k6}, zmm9, dword [fs:r13*1-8]{1to16}
vmread [fs:r10-0x80], rbx
[bits 32]
near2:
vcmpnlt_uspd ymm0, ymm0, ymm5
vpgatherqd xmm6{k6}, dword [esi+ymm2*1+256]
vcvtph2uw ymm3, ymm0
vmovaps oword [es:si], xmm4
vpsubusw ymm7, ymm5, yword [near1]
vpcmpltub k5{k5}, ymm1, ymm0
vpmovm2b ymm1, k5
[bits 64]
loopzd far1
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
mul dword [abs r25+rbx]
vdivps ymm0, ymm12, ymm22
fmul st0
axor dword [rbx+rbx], ebx
vfmadd132bf16 zmm0{k7}, zmm12, word [cs:r14+256]{1to32}
times 2 vcvtpd2ps xmm22, ymm14
vcmpordpd xmm3, xmm3, xmm1
aor [fs:r11-0x80], r15d
adc bl, far1+2
vpmadd52huq ymm0{k1}{z}, ymm10, ymm7
vpmovwb xmm7{k7}, ymm3
pand mm6, mm0
near2:
vfnmsub132pd xmm14, xmm11, [rbp+1]{1to2}
add si, [rsp], 18446744073709551488
hint_nop11 rcx
vptestnmd k2{k6}, ymm5, yword [rax*4+rsp+0x1000]
vrcpsh xmm1{k2}{z}, xmm19, word [rcx+rax+128]
vmovddup xmm26, xmm25
vmulbf16 xmm4, xmm3, [rax+0x1000]
tcvtrowps2bf16l zmm4, tmm4, 127
xchg cl, spl
xstore
{nf} shrd esi, edx, cl
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
vgatherqps ymm4, dword [r11d+zmm5*8]
vprold zmm5, [es:far1], 0x5
vpmovusdb xmm7{k5}{z}, xmm2
times 2 vpcmpngtud k5, zmm6, zmm8
a64 prefetchw [r23+128]
vpcmpnltuw k7{k4}, ymm20, ymm9
wait stc
vpgatherqq xmm11{k5}, qword [abs r11+xmm8+512]
movzxb r13d, [r15+r15-8]
hint_nop20 word [gs:rbp*1+r8-4096]
near2:
vcmpfalse_oqps k5{k1}, xmm29, dword [es:edx+0xffff]{1to4}
osp extrq xmm3, strict word far1+2, 0x80000000
vcmptruepd k5, zmm1, zmm10
xor k5, k2, k4
vaddpd ymm18, ymm24, [es:r12d+r12d]
vbroadcastsd ymm12, xmm6
sar r23, [cs:r12+0xffff], 1
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
xrelease lock kunpck k3, k6, k7
pandn mm5, qword [bp+si+far1]
movd eax, mm0
cs vcmpnlt_uqsd xmm7, xmm4, xmm6
vfmadd123ss xmm2, xmm1, xmm7
[bits 64]
shr r11, -128
vp2intersectq k6, xmm13, [rel rsp-0x81]{1to2}
xacquire lock vmovdqu64 ymm5{k1}, ymm10
vpcmpgew k6{k5}, xmm12, strict [dword rdi-8]
valignq xmm15, xmm0, qword [rbx+rbx+0x1000]{1to2}, -1
vfmsub132ph zmm10{k1}{z}, zmm7, word [fs:r10-4096]{1to32}
near2:
vfmsubadd231ps xmm4{k4}{z}, xmm2, xmm21
hint_nop24 word [cs:r14+64]
vfpclassph k7{k3}, word [fs:rbp+far1]{1to32}, 127
vbroadcastss xmm15, dword [r8-0x81]
vdivpd xmm3, xmm2, oword [cs:r13+512]
xor si, [cs:rbx*4+rdx+0x8000]
vcvtdq2pd zmm3{k1}, [rdi+0x7fff]{1to8}
vgatherdpd zmm2{k5}, [ymm1+edi]
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
neg qword [cs:rax+1]
vpcmpnequb k6, ymm4, ymm3
vpsrlvq zmm6{k3}{z}, zmm5, [cs:rcx*2+rsp+1]{1to8}
vcmpfalse_oqpd k0, ymm4, yword [es:r13+128]
xrelease ctestna 5, r10w, 0x1
xrelease sbb rsp, qword [r10+256], far1
fs vblendpd xmm2, xmm11, oword [r10*2+r14+256], 0x5
fs vfnmadd132bf16 ymm5, ymm28, ymm6
near2:
hint_nop50 ax
stgi
montmul
vcmpneq_osps k7{k7}, xmm4, xmm4
vpblendmw zmm11{k3}, zmm15, [r13*2-0x80]
fs vmovntps yword [rdi*1], ymm1
a64 vpsrlw ymm6, ymm6, xmm0
retnw 255
vpmovsqw xmm14, ymm7
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
near1:
times 2 dec dl, [edx+ebx+far1]
hint_nop22 dword [r14+1]
xnorb k5, k0, k4
vcmpunordps xmm0, xmm2, xmm3
sfence
clflushopt [r11+rbx+256]
vfmsub123sd xmm1, xmm15, xmm4
vcmpltps k3{k6}, xmm10, [es:rax*1+8]
vcmpneqps k6{k7}, ymm3, ymm4
andn k3, k0, k0
near2:
vminmaxph xmm5, xmm6, oword [abs cs:esp+edi*1-0x80], 127
vdivsd xmm0, xmm1, xmm26
vreducebf16 ymm1, word [rsi-0x80]{1to16}, 0x5
wrmsr
in eax, 127
vgatherqpd xmm11, qword [xmm3*1-0x81], xmm12
asp vmovdqa32 [ecx+0x12345678]{k2}{z}, xmm6
vpxorq ymm6{k3}, ymm2, qword [fs:rdi+rbx+0x7f]{1to4}
vcmptrue_uqpd k0{k1}, ymm0, ymm4
invd
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
[bits 64]
{zu} shl r31w, di, ecx
loopzq $+2
sarx rdx, [rcx+0xffff], r16
vendscalesh xmm7{k4}, xmm6, word [rdi+rdi-0x80], 0xff
xrelease vreduceph ymm22, yword [cs:rdx], 0
vpmovswb qword [cs:rcx+0x12345678]{k4}, xmm7
invpcid rbp, oword [r9+r9+8]
[bits 32]
lock hint_nop44 dword [0x1234]
a32 vcmpneq_ospd k1, ymm4, qword [ebp]{1to4}
near2:
vprotb xmm6, xmm4, ~5
pclmulhqhqdq xmm0, [esp]
outsb
sub byte [$], al
vdivbf16 zmm2, zmm3, zword [byte near1]
vcvt2ph2bf8 xmm0, xmm5, xmm6
wrussd [fs:ebx+esi+0x8000], esi
[bits 64]
{vex3} vcmplt_oqps xmm3, xmm7, oword [es:rdi-0x81]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default bnd]
near1:
vmovupd xmm14, xmm0
vendscaleph ymm0, ymm31, 0
vcvtps2ph xmm14, ymm18, 1
vpermpd ymm0, ymm0, [byte es:ecx+r12d*1-0x80]
vfmaddsub231pd ymm10, ymm6, yword [es:0x1234]
repne sar esp, dword [$], 0x7f
{rex} fcmovnu st0, st1
vcmpngt_uqps ymm7, ymm12, yword [cs:r14+0x7fff]
fidivr dword [r15d+r15d+0x7fff]
near2:
vpdpwusds xmm0{k1}, xmm19, [esi-0x81]
kmovb k1, k3
xrelease crc32 rdx, byte [eax*3+0x8000]
xrelease {nf} {zu} rol esp, [rbx+1], cx
vpshldq ymm8{k7}, ymm28, yword [gs:r14d+r12d-4096], -128
verr ax
fnstenv [rdx+256]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 32]
near1:
repne vfnmadd213ps ymm4, ymm3, ymm7
psubsw mm4, mm0
hint_nop31 word [ebx-0x81]
[bits 64]
adc r12w, 32767
pmvzb mm6, [near1]
vpblendw xmm4, xmm2, oword [rcx+rcx+0xffff], 255
vfnmsub231pd ymm11, ymm1, qword [cs:rdi+rdi+0x7f]{1to4}
times 2 vcmpgt_osps k2, ymm0, [cs:rbx*1]{1to8}
osp pextrw r14, xmm5, 0x7fff
vpsraw xmm0, xmm14, [fs:rdi-4096]
near2:
vpsraw xmm2{k3}{z}, oword [cs:eax+0x8000], 1
vpmovqd yword [r11d-4096]{k5}, zmm24
vpmovsqd xmm11, ymm12
{evex} vpcmpgtud k7{k7}, zmm8, dword [fs:rdx+rcx*2+256]{1to16}
outsd
times 2 tpause esp
{nf} shl bl, dl, rcx
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[cpu 586]
near1:
sbb dword [ebp*1+esp-4096], -129
near2:
[bits 32]
mov ebx, abs far1
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 64]
[default rel]
near1:
hint_nop34 r12w
repne sqrtsd xmm11, xmm5
shld edi, r14d, r28d, -128
ttcmmimfp16ps tmm0, tmm6, tmm6
fcomi st0, st5
shr r12d, 1
vcvtph2ps xmm3{k1}{z}, xmm1
vmovsldup xmm2{k7}, [$]
shiftld k7, k2, -1
vcmplt_ossd k5, xmm8, qword [r14*9-8]
vcvtps2ph xmm15, xmm0, -1
movq xmm3, qword [r15-4096]
near2:
rcr esp, rcx
[bits 32]
vfnmadd321sd xmm3, xmm6, [rel ebp+ecx+0x7f]
vcmpbf16 k7{k1}, zmm0, zword [fs:edi-8], 0x80000000
vpdpbuuds zmm5, zmm2, zmm0
vpmovswb ymm4, zmm7
vmovlpd qword [cs:ecx+ebp+0xffff], xmm1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 64]
[default rel]
near1:
vpbroadcastb ymm15, xmm5
[bits 32]
vpdpbssds xmm3, xmm6, [edi+64]{1to4}
vpgatherdd zmm0, [gs:esp+zmm4+8]
vcmpeqpd xmm1, xmm6, xmm4
xrelease pblendw xmm3, oword [di+bp+0x1000], 0x5
pushfd
pinsrb xmm7, esp, ~5
near2:
cs into
[bits 64]
{nf} dec rdx, [nosplit rsp+0xffff]
vcvttsd2usi rdx, qword [rax+0xffff]
vpmovsxwq ymm7, [gs:$]
times 2 vcvttph2ibs zmm11, [gs:far1+5]{1to32}
{nf} rcl r15, qword [r12d*2+eax-0x80], 1
sal dword [rdi+rdi+1], cx
vpmovusdw yword [r14+0x8000]{k3}, zmm11
vbroadcastsd ymm3, qword [cs:rbx+0x12345678]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[cpu x86-64]
near1:
psrad mm6, mm7
{nf} shr r13w, ax, rcx
bsf esp, r9d
unpcklpd xmm13, xmm2
rcl cx, cx
near2:
setbe byte [fs:rsp+0x1000]
cmp r12d, -128
addpd xmm4, xmm7
shrx r27, rbx, di
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 16]
near1:
pmovzxwd xmm2, qword [di+0x80]
[bits 32]
[bits 64]
setnbzu byte [rbx*2+r15-4096]
vcvtne2ps2bf16 ymm12{k1}{z}, ymm3, strict [abs ecx-4096]
{zu} kxnor k4, k5, k4
times 2 xor word [cs:r13+rbx+0x12345678], ~5
[bits 32]
jno near1
or al, -1
jmp word near1
vfmaddsub132ps ymm3, ymm3, ymm4
vpmovsxdq ymm1, [ecx+0x7fff]
near2:
vfnmadd231bf16 xmm6, xmm2, word [edx+1]{1to8}
vcmpgt_osss xmm3, xmm7, xmm1
[bits 64]
or [r8+0x7f], r8w
ds rol qword [r14d+far1], 1
vcompressps oword [ecx*2+r11d+0x1000], xmm1
pi2fw mm7, qword [es:rcx*3+0x7f]
[bits 32]
invept eax, [es:eax*1+esp+0x12345678]
vcvttpd2dqs xmm1, qword [edx+64]{1to2}
vpbroadcastw ymm4, xmm2
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
near1:
vmulpd ymm12, ymm4, [r9+r9-0x81]
vpdpwssds xmm13, xmm3, oword [es:r14+rdi+64]
hint_nop51 r11
pmvnzb mm2, [rdi+rsi+0x8000]
vscatterpf0dps [ecx+zmm7*2-8]
vpmullq ymm28, ymm27, yword [0]
pabsb mm7, qword [gs:r10+far1]
a32 vmovupd ymm13, ymm6
vpmacsswd xmm7, xmm7, [$+100], xmm13
vprold xmm16, [r13d+0xffff], 0x80
vbroadcastss xmm6, xmm4
near2:
{evex} vpcmpngtb k4{k6}, ymm5, [ebp+ebx+128]
vpmovdb [fs:r15d+r15d+8], zmm0
sar r10b, ~5
vcmpneq_oqsd k0, xmm0, xmm6,{sae}
vpmovzxbq xmm11, xmm15
pfcmpgt mm0, byte [r8+0xffff]
sub eax, 0x0
{vex} vpacksswb xmm3, xmm1, xmm7
sub al, 127
inc r13d, dword [r10+0x12345678]
wait pavgusb mm0, mm7
times 130 db 0
far1: db 1
;;;; -f bin -w+all -LX
[bits 32]
near1:
vpcmpistrm xmm3, [es:bp+di+512], 0x1
vphaddw xmm3, xmm3, [abs esi]
vpandnq zmm5, zmm1, [ebp+ebp-0x80]{1to8}
[bits 64]
rol r17, qword [es:rdx+rsi-0x81], cl
vaesdec xmm1, xmm1, oword [r9+0x7f]
osp hint_nop41 ebp
vcmpneq_uqsd xmm4, xmm7, [es:rsp]
ud1
vexpandps xmm11, [r15+0x80]
near2:
crc32 eax, dword [fs:r17d+r17d+far1]
not r11d, r14d
{evex} mov r15d, k2
[bits 32]
rep jmp 5:5
sar ebx, cl
{vex3} vpxor ymm1, ymm5, ymm2
cmpeqss xmm6, xmm2
vshuff32x4 zmm2{k3}, zmm0, zword [ebp*1-0x80], near1-$
umov al, byte [fs:esp+ebx+0x1000]
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
near1:
leavew
[bits 64]
repne rcr si, [gs:r8+rbx-0x81], rcx
vcmpngesd k4, xmm15, [far1]
vpslld ymm8, ymm3, xmm2
mov k7, k6
vsqrtss xmm14, xmm2, xmm5,{rd-sae}
vcmpunordsd k4, xmm7, xmm1
{rex} test byte [cs:r10d+far1], al
vcvtuqq2ps xmm5, [gs:far1+5]{1to4}
vfmadd231ph xmm24{k6}{z}, xmm29, word [rbp*8+r9+0x80]{1to8}
vcmpfalsesd k4, xmm11, xmm6
near2:
vpmovwb ymm13, zmm6
vmxon [rel es:r12-8]
unpckw k3, k7, k7
vcmpltsd xmm0, xmm5, xmm0
times 2 vpunpckhbw ymm11, ymm21, ymm1
vpcmpleub k7, ymm8, [byte 0x1234]
cs vpmulhw zmm3, zmm5, zmm5
vpermd zmm3, zmm30, zmm3
vcmpnle_usss k7, xmm5, xmm7
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[cpu 586]
near1:
iret
shr dx, rcx
near2:
psrlw mm4, far1-near1
[bits 32]
loopzw $+2
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpsllw ymm2{k3}{z}, [bp+8], -128
vscatterpf0dpd qword [eax+ymm0*8+0xffff]
vpmovm2q ymm2, k4
vpsubq ymm2, ymm3, ymm2
vaesenc ymm4, ymm5, yword [bp+di-0x80]
wait vpaddq ymm4, ymm4, ymm5
pcmpgtw xmm5, xmm7
times 2 osp {nf} prefetchnta byte [0x1234]
vcmptrue_uqpd xmm2, xmm0, oword [gs:bp+si]
cvtsi2ss xmm2, ebp
vpermb zmm0, zmm3, [word fs:bp+si+128]
[bits 64]
or r12, qword [cs:edi*1+edi+0x1000], ~5
near2:
ktest k7, k2
vpclmulhqhqdq xmm7, xmm4, oword [fs:rdi+rsi*2+far1]
o64 blendps xmm8, oword [r11+r11+1], 128
vmovlps [rdi+rdi], xmm0
shr [r12+r12], cl
lock kshiftr k4, k0, 1
vaddps xmm2, xmm30, xmm7
vfmadd231ss xmm7{k1}, xmm3, [0]
times 130 db 0
far1: db 1
;;;; -f bin -O0 -LX
[bits 64]
[default rel]
near1:
xacquire vdpphps xmm14{k2}, xmm22, dword [rcx+0x1000]{1to4}
vucomxsd xmm15, qword [cs:r9+0x8000]
vpdpbuuds xmm0, xmm6, xmm11
vcvtph2qq xmm15, dword [es:ecx+edx*1+128]
add word [fs:r15+far1], ax
vextracti64x4 ymm22{k3}, zmm5, -1
vcvtps2ph xmm0{k2}, ymm3, -1
vaesenclast xmm1, xmm4, [0x1234]
hint_nop52 qword [gs:r11+0x8000]
imul dword [rbp+0x80]
rcl r11b, r19b, rcx
near2:
vcmpneqpd k1, xmm6, xmm1
vscatterpf0qpd qword [es:zmm13]
shr r13, rcx
vcmplepd xmm2, xmm5, [rsp+0x8000]
vprolq xmm29, oword [es:r14*8+rdi+0xffff], 1
vcvtph2udq xmm10, qword [r13+r15*4+256]
rcl qword [cs:rbx+1], rcx
vmaskmovpd ymm2, ymm5, yword [0]
times 2 vgf2p8affineqb zmm13{k1}, zmm7, zmm3, -2147483648
resb 200
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
vpdpbusds ymm11, ymm15, yword [rdx+128]
vpmovusqb [rbp+64], xmm13
vp2intersectd k4, ymm26, ymm1
tdpbsud tmm1, tmm6, tmm3
xacquire vpscatterqd [fs:rbx+zmm1*1+128], ymm4
vpclmulhqlqdq zmm4, zmm14, [cs:r11+r11+0x7f]
vfmaddsub123pd ymm9, ymm7, ymm7
a32 vpaddsw xmm4, xmm0, xmm5
vorps ymm19, ymm0, [rbp*8+r12+0x7f]{1to8}
vmovq r12, xmm27
vmovd xmm1, dword [r15*5+128]
cmpxchg word [r11*2+rbx+128], sp
near2:
ud2b
vpconflictd zmm25, [r12+0x8000]
{rex} fxrstor [r11+r11+64]
times 2 {pn} {nf} {zu} kmovw k6, edi
vpcmpnltuq k3{k3}, zmm9, [es:rdx+rdx+0x1000]
vpmovsqb xmm15, ymm2
div [gs:rax+r12*2+0x7f]
ror r15, 1
times 130 db 0
far1: db 1
;;;; -f bin -LX
[bits 16]
near1:
vpmulhuw zmm4, zmm0, zword [word bp+8]
hint_nop57 edx
vpmovsqd ymm4, zmm2
vfmsubadd231ps ymm1, ymm7, yword [fs:edi+8]
[bits 64]
{nf} {zu} shld r16w, dx, si, 5
hint_nop 0x7fffffff, r11w, bx
ror rcx, ecx
fincstp
vpshldvq xmm11{k7}, xmm21, oword [es:far1]
near2:
vpextrq [esp+0xffff], xmm10, -128
vpcmpngtud k1, xmm22, xmm13
vpcmpeqq k3, zmm4, [cs:rsi*2-0x81]{1to8}
vpermt2pd ymm9, ymm18, ymm1
vfnmsub213sd xmm9, xmm4, [near1]
vpmovusdb dword [cs:r11d+128]{k3}, xmm9
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 16]
near1:
shlx edx, esp, esi
[bits 64]
stui
[bits 32]
aad 1
xrelease lock vcvt2ph2bf8s ymm2, ymm2, ymm4
vdivph xmm6{k3}, xmm4, xmm0
vsubph xmm2{k2}, xmm5, xmm7
vfmaddsub132ps zmm4{k1}, zmm0, zmm5
cvtss2si edx, [es:esp-0x80]
vcmpeq_uqps ymm4, ymm0, yword [es:ecx+64]
vmovntqq yword [ecx+ecx-0x81], ymm1
[bits 64]
kmovw k6, r9w
near2:
add r15, -129
ror [r11+1], rcx
psubd xmm4, xmm13
ror rsi, cl
vfmsub213pd ymm24, ymm6, qword [fs:rax*1+0xffff]{1to4}
shr r13w, 1
[bits 32]
jmp byte 0x1000
o16 pmuldq xmm2, [es:esp+0x7fff]
[bits 64]
rcl qword [r11*1+rax+512], cl
fcmovne st2
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
near1:
cmpneqss xmm14, [fs:0]
vdivsd xmm9{k7}{z}, xmm13, [rbp+rbp-0x81]
eretu
vpsubusw xmm3{k1}, xmm10, xmm15
vpshrdvd xmm9, xmm7, xmm7
psubb mm5, [gs:rdx+r14+0x12345678]
vpmovsxdq ymm25, xmm3
loope $+2
vfixupimmps ymm22, ymm4, [fs:far1+5]{1to8}, 128
near2:
vcvt2ph2hf8s xmm0{k6}, xmm24, [ebx+0x7f]{1to8}
vfmsubadd123ps xmm0, xmm3, oword [r13+1]
vcmpnlt_usss k0{k5}, xmm20, xmm9,{sae}
times 2 xorw k2, k6, k3
rol r11, qword [rdi+1], 0x1
vsha512rnds2 ymm7, ymm4, xmm1
push word [r8+8]
vcvtps2dq ymm17, [r8*4+far1]
cfcmovg edi, esi
times 130 db 0
far1: db 1
;;;; -f bin -O1 -LX
[bits 32]
[cpu 686]
near1:
enter -129, far1-near1
near2:
retfw 0x7f
[bits 32]
fdivrp st5
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 32]
near1:
[bits 64]
{nf} mul al
vcvtuqq2ph xmm11, [rsp]{1to4}
rdtscp
sbb ax, byte 256
cs vcmpngtss xmm1, xmm7, qword [rdx+512]
vpcmpled k3, zmm7, [r9d*1+64]
btc [byte r14+64], 128
vpexpandq zmm12, zmm8
xacquire vfmaddsub231ps xmm10, xmm10, oword [r14+rsi+1]
near2:
vpbroadcastw zmm1, rcx
shl si, bp, 0x80
{pt} shlx r11d, dword [r12+rax*1], ecx
movzxw bp, cx
salx r10d, r9d, r9
[bits 32]
rdshr dword [rel cs:edi+ebp*4-4096]
vcvtps2udq ymm1, [es:edx*4+eax+0xffff]{1to8}
[bits 64]
sub r12w, word [es:rdi+rax+256], -128
hint_nop50 r11
vpcmpgeub k6{k3}, ymm3, yword [gs:r12+64]
times 130 db 0
far1: db 1
;;;; -f bin -Ox -LX
[bits 64]
[cpu default]
near1:
o32 vpbroadcastw ymm6, xmm2
movlps xmm0, qword [rdx+0x8000]
shr r15d, cl
{evex} vcmpfalse_oqsd k5{k4}, xmm9, xmm4,{sae}
fs vfmsubadd231pd xmm3{k3}, xmm2, [rdx+0x8000]{1to2}
vfcmaddcph ymm3, ymm28, ymm19
xacquire lock vcvttph2ibs xmm20{k2}{z}, word [r8+128]{1to8}
vpmovusqd qword [es:r15*9+8]{k5}, xmm1
rcr [gs:r12], 1
{zu} kshiftl k7, k6, -1
near2:
saveprevssp
[bits 32]
loopz near2
vmovshdup ymm0, ymm4
vpermi2q zmm7{k7}{z}, zmm5, [gs:ecx+eax+0x7fff]
psrld xmm4, oword [fs:far1+5]
vmovntdq strict [esi*1-8], ymm3
imul ecx, ebp, -1
times 130 db 0
far1: db 1
