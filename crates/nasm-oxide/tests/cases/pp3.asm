;;;;
dq float8(1.5), float16(1.5), bfloat16(1.5), float32(1.5), float64(1.5)
dq float80m(1.5), float80e(1.5), float128l(1.1), float128h(1.1)
dq float64(-1.5), float64(+1.5), -float32(1.5)+1
dd float32(__?Infinity?__), float32(-__?NaN?__), float32(__?SNaN?__)
mov eax, float32(3.14159)
mov rax, float64(1.0e+400)
mov eax, float32(1e-60)
mov eax, float32(1e-40)
mov ax, float16(0x1.8p1)
;;;;
dd float32 1.5
dd float32()
dd float32(1)
dd float32(--1.5)
dd float32(1.5
dd float32(1.5 + 2.5)
dd float32(x)
dd float80m(1234p)
dd float32(1234p)
dq float80e(-1.5)
;;;;
%assign x float32(2.0)
%if x == 0x40000000
db 1
%endif
%define y float64(0.1)
dq y
times float8(1.0) db 0
%rep float8(0.1)
db 2
%endrep
;;;; --reproducible -L+
nop
times 3 nop
mov eax, [rel 5]
resb 4
times 2 resb 4
x: equ 5
db `abc`, 1
incbin "case.asm", 0, 4
align 16
;;;; -Lp
bits 64
start: jmp near end
times 200 db 1
jmp start
end: dq start
section .data
dd 1,2,3,4,5,6,7
times 100 dd 5
;;;; -Lp
%macro cc 1
 j%-1 near $
 j%+1 near $
 mov ax,%-1
 db %-1 1
%endmacro
bits 64
 cc cxz
 cc ecxz
 cc nz
;;;;
%macro cc 1
 db "%-1", '%-1'
 x%-1y equ 5
 x%{-1}y equ 6
 db x
%endmacro
 cc cxz
 cc zz
;;;;
%define e
%define q(x) x
db %depend(e "ab")
db %pathsearch(e "ab")
db %realpath(e "ab")
db %depend(%null() "ab")
db %depend(q() "ab"), 7
db %pathsearch(e "ab"), %realpath( "cd"), 8
db %depend("ab"), %pathsearch("ab"), %realpath("ab"), 9
;;;;
db %depend(%pathsearch() "ab")
;;;;
%define e
db %depend(), 1
db %pathsearch(e), 2
db %realpath(e x), 3
db %depend(e "ab" c), 4
incbin ) "a.bin"
;;;; -Lpmf
%macro cc 1
 j%-1 near $
 j%+1 near $
 mov ax,%-1
  section %-1 1
%endmacro
bits 64
 cc cxz
 cc ecxz
 cc nz