;;;; -E
%define a 1
 db a
%macro m 1
 db %1
 db 2
%endmacro
 m 5

 nop


 nop
%rep 2
 nop
%endrep
%include "one.inc"
 db "x" , 'y'   ,  `\n`  ; comment
label: mov ax , [ bx + 1 ]
;;;+ one.inc
; first
 db ONE
%if 0
 db 1
%endif
 db 3
;;;; -E --no-line
 nop
%line 5 foo.asm
 nop
;;;; -E -dA=5 -dB -uC -Pone.inc
 db A, B, C, D
;;;+ one.inc
%define D 7
%define C 9
;;;; -Pmissing.inc
 db 1
;;;; -Le -Lm
%macro m 1-2 3
 db %1
 %note hey
 db %2
%endmacro
 m 1
 m 1,2
%rep 2
 db 4
%endrep
;;;; --reproducible -Ls -Lb -Lf
%define a(x) x+1
%macro m 0
 db a(1)
%endmacro
 m
%macro n 0.nolist
 db a(2)
 db a(q)
%endmacro
 n
;;;; --reproducible -L+
%macro o 1
 db %1
 i %1
%endmacro
%macro i 1
 db %1 +
%endmacro
 o 1
;;;;
%macro o 1
 i %1
%endmacro
%macro i 1
 db %1 +
%error in %1
%warning in %1
%endmacro
 o 1
%rep 2
 o 2
%endrep
;;;;
%macro i 1
%if %1
%endmacro
 i 1
%endif
 db 2
;;;;
%macro i 1
%rep 2
 db %1
%endmacro
 i 1
;;;;
%macro i 1
 db %1
;;;;
%rep 5
 db 1
;;;;
%include "one.inc"
%include 'missing.inc'
%include
%include one.inc
%require "one.inc"
%require "two.inc"
 db 1
;;;+ one.inc
 db 5
%if 1
;;;+ two.inc
 db 6
;;;;
%include "one.inc"
 db __?FILE?__, __?LINE?__
%iffile "one.inc"
 db 8
%endif
%iffile "none.inc"
 db 9
%endif
%pathsearch p "one.inc"
 db p
%pathsearch p "none.inc"
 db p
%depend "zzz.d"
;;;+ one.inc
 db __?FILE?__, __?LINE?__
 dw __LINE__
;;;; -M
%include "one.inc"
%include "missing.inc"
%depend "x.d"
 incbin "bin.b"
;;;+ one.inc
%include "two.inc"
;;;+ two.inc
 nop
;;;; -MG
%include "one.inc"
%include "missing.inc"
 nop
;;;+ one.inc
%error bad
;;;;
struc s
.a resb 1
.b resw 2
.c: resd 1
endstruc
 db s.a,s.b,s.c,s_size
istruc s
at s.a, db 1
at .b, dw 2
iend
struc t,8
.a resq 1
endstruc
 db t.a, t_size
;;;;
 db 1
align 4
 db 1
align 8, db 0
 db 1
alignb 16
 db 1
align 3
;;;;
%use smartalign
alignmode p6,32
 db 1
align 16
alignmode bogus
bits 64
 db 1
align 32
alignmode nop
align 16
;;;;
%use altreg
bits 64
 mov r0l, r1h
 mov r8d, r0d
%use bogus
%use
%use altreg
%ifusing altreg
 db 1
%endif
%ifusable fp
 db 2
%endif
%ifusable bogus
 db 3
%endif
%ifusing fp
 db 4
%endif
;;;;
%use fp
 dd float32(1.5)
 dq float64(1.5)
 dw float16(1.5), bfloat16(1.5)
%use ifunc
 db ilog2(8), ilog2e(16), clog2(9), flog2(9)
 db ilog2(9)
;;;;
%use masm
 mov eax, dword ptr [ebx]
 mov eax, 5[ebx]
foo proc near
 ret
foo endp
 mov ax, offset foo
;;;;
%use vtern
 vpternlogd xmm1,xmm2,xmm3,a&b|c
 vpternlogd xmm1,xmm2,xmm3,~a
;;;;
 db __?NASM_VER?__
 dd __?NASM_VERSION_ID?__
 db __NASM_MAJOR__, __?NASM_MINOR?__
 db __?OUTPUT_FORMAT?__
 dw __?PASS?__
%ifidn __OUTPUT_FORMAT__, bin
 db 1
%endif
 db __?NASM_LIMITS?__
 db __?LIST_OPTIONS_DEFAULT?__, __?LIST_OPTIONS?__
bits 32
 db __?BITS?__, __BITS__
section .data
 db __?SECT?__
%pragma output x
%pragma foo bar
%pragma limit passes 5
;;;; -t
%arg a:word, b:dword
%local c:byte, d:word
 enter %$localsize, 0
 mov ax, [a]
 mov eax, [b]
 mov al, [c]
 mov ax, [d]
if 1
 db 1
else
 db 2
endif
include "x.inc"
ifdef q
endif
;;;+ x.inc
 db 4
;;;;
%stacksize flat
%arg a:dword, b:qword
 mov eax,[a]
 mov eax,[b]
%stacksize large
%arg c:word
 mov ax,[c]
%stacksize flat64
%arg d:qword
 mov ax,[d]
%stacksize bogus
%stacksize
%arg z
%arg z:bogus
%local
%push p
%assign %$localsize 0
%stacksize small
%local l1:word, l2:dword
 enter %$localsize,0
 mov ax,[l1]
%pop
;;;;
%define a %abs(-5)
 dd a, %abs(5-10)
 db %str(a b)
 db %strcat("a","b",'c')
 dd %strlen("abc")
 db %substr("abcdef",2,3)
 db %chr(65,66), 0
 db %cond(1,2,3), %cond(0,2,3)
 dd %eval(1+2*3)
 db %hex(255), %hex(255,4), %hex(-1)
 db %tok('5+6')
 db %num(100), %num(100,8), %num(100,8,2), %num(-5,-3,16)
 db %sel(2,7,8,9), %sel(-1,7,8,9)
 db %sel(5,7,8,9)
 db %count(a,b,c), %count()
 db %ord("abc"), %ord("abc",2)
 db %b2hs("ab"), %b2hs("ab",":"), %hs2b("41 42","43")
 db %is(1+1), %isid(a), %isid(q), %isnstr(5)
 db %null(1,2), 1
 db %find("b","a","b"), %findi("B","a","b")
 db %map(b,1,2,3)
 db %realpath("x") , 1
%define sq(x) ((x)*(x))
 db %map(sq,1,2,3)
 db %depend("a.b"), %pathsearch("a.b")
 db %bogus(1)
 db %selbits(0x1234,4,4)
;;;;
%macro m 1-*
 db %{2:3}
 db %{3:2}
 db %{0:1}
 db %{5:9}
 db %[%1]
 db %{1}5
%endmacro
 m 1,2,3
%%x: db 1
 db %1
 db %0
;;;;
%macro prologue 1+.nolist
 push bp
 %1
%endmacro
 prologue mov ax,1
%macro w 1
%{1}x: db 1
%1%+y: db 2
%endmacro
 w q
 dw qx, qy
%macro d 2 5,6
 db %1,%2
%endmacro
 d
 d 1
%macro mm 1+ 5
 db %1
%endmacro
 mm
 mm 1,2,,3
;;;;
%macro a 2
%macro %1 0
 db %2
%endmacro
%endmacro
 a foo, 3
 foo
 a foo, 4
 foo
%macro b 0
%rep 2
%rep 2
 db 1
%exitrep
%endrep
 db 2
%endrep
%endmacro
 b
;;;;
 db "unterminated
%define x 'abc
 db 1 \
  + 2
%define y(a \
,b) a+b
 db y(1,2), y(1
 db 2)
%comment
 db 5
%comment
%endcomment
%endcomment
 db 6
%i 0
