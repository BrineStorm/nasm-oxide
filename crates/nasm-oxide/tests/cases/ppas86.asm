;;;; --reproducible -f as86

;;;; --reproducible -f as86
nop
;;;; --reproducible -f as86
x: nop
global y
y: ret
;;;; --reproducible -f as86
dw 1,2
resb 5
db 3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext]
mov cx,[ext]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc]
mov cx,[loc]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob]
mov cx,[glob]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word here
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+here]
mov cx,[here]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word bb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+bb]
mov cx,[bb]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word gb
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+gb]
mov cx,[gb]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word fun
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+fun]
mov cx,[fun]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com]
mov cx,[com]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word 5
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+5]
mov cx,[5]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc+3
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc+3]
mov cx,[loc+3]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob+2
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob+2]
mov cx,[glob+2]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext-7
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext-7]
mov cx,[ext-7]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+300
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+300]
mov cx,[ext+300]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+70000
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+70000]
mov cx,[ext+70000]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com+4
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com+4]
mov cx,[com+4]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word -1
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+-1]
mov cx,[-1]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word seg ext
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+seg ext]
mov cx,[seg ext]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$]
mov cx,[$]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $$
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$$]
mov cx,[$$]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt foo
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt foo]
mov cx,[ext wrt foo]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt ..got
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt ..got]
mov cx,[ext wrt ..got]
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc wrt loc
;;;; --reproducible -f as86
bits 16
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc wrt loc]
mov cx,[loc wrt loc]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext]
mov cx,[ext]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc]
mov cx,[loc]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob]
mov cx,[glob]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word here
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+here]
mov cx,[here]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word bb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+bb]
mov cx,[bb]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word gb
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+gb]
mov cx,[gb]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word fun
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+fun]
mov cx,[fun]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com]
mov cx,[com]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word 5
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+5]
mov cx,[5]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc+3
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc+3]
mov cx,[loc+3]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob+2
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob+2]
mov cx,[glob+2]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext-7
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext-7]
mov cx,[ext-7]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+300
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+300]
mov cx,[ext+300]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+70000
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+70000]
mov cx,[ext+70000]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com+4
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com+4]
mov cx,[com+4]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word -1
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+-1]
mov cx,[-1]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word seg ext
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+seg ext]
mov cx,[seg ext]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$]
mov cx,[$]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $$
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$$]
mov cx,[$$]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt foo
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt foo]
mov cx,[ext wrt foo]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt ..got
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt ..got]
mov cx,[ext wrt ..got]
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc wrt loc
;;;; --reproducible -f as86
bits 32
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc wrt loc]
mov cx,[loc wrt loc]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext]
mov cx,[ext]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc]
mov cx,[loc]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob]
mov cx,[glob]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word here
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+here]
mov cx,[here]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word bb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+bb]
mov cx,[bb]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word gb
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+gb]
mov cx,[gb]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word fun
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+fun]
mov cx,[fun]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com]
mov cx,[com]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word 5
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+5]
mov cx,[5]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc+3
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc+3]
mov cx,[loc+3]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word glob+2
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+glob+2]
mov cx,[glob+2]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext-7
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext-7]
mov cx,[ext-7]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+300
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+300]
mov cx,[ext+300]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext+70000
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext+70000]
mov cx,[ext+70000]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word com+4
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+com+4]
mov cx,[com+4]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word -1
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+-1]
mov cx,[-1]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word seg ext
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+seg ext]
mov cx,[seg ext]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$]
mov cx,[$]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word $$
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+$$]
mov cx,[$$]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt foo
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt foo]
mov cx,[ext wrt foo]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word ext wrt ..got
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+ext wrt ..got]
mov cx,[ext wrt ..got]
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
db loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dw loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dd loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
dq loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
call loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp short loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
jmp near loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov eax, loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov ax, loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
mov al, loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
push word loc wrt loc
;;;; --reproducible -f as86
bits 64
extern ext
extern foo
global glob
common com 8
section .data
db 1
loc: dd 2
glob: dd 3
section .bss
bb: resb 4
global gb
gb: resd 1
section .text
nop
here: nop
global fun
fun: ret
lea eax,[ebx+loc wrt loc]
mov cx,[loc wrt loc]
;;;; --reproducible -f as86
section .text
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .data
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .bss
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .rodata
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .TEXT
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .text align=16
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section .bss nobits
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section text
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
section  .data
x: resb 3
db 1
dd x
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
db 1
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
dw x
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
dd x
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
dd ext
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
call ext
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
times 5 db 0
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
resd 3
db 5
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
align 16
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
resb 300
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
resb 70000
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
extern ext
section .bss
x: resb 2
times 3 resb 100
y: resb 1
global y
section .data
dd x,y
;;;; --reproducible -f as86
db 1
resb 3
section .data
db 2
resb 3
;;;; --reproducible -f as86
db 1
resd 0
section .data
db 2
resd 0
;;;; --reproducible -f as86
db 1
align 8
section .data
db 2
align 8
;;;; --reproducible -f as86
db 1
alignb 8
section .data
db 2
alignb 8
;;;; --reproducible -f as86
db 1
sectalign 16
section .data
db 2
sectalign 16
;;;; --reproducible -f as86
db 1
times 7 resw 1
section .data
db 2
times 7 resw 1
;;;; --reproducible -f as86
db 1
resb 100
section .data
db 2
resb 100
;;;; --reproducible -f as86
times 1 db 5
x: dw x
times 1 db 6
;;;; --reproducible -f as86
db 'q'
;;;; --reproducible -f as86
times 63 db 5
x: dw x
times 63 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
times 64 db 5
x: dw x
times 64 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
times 65 db 5
x: dw x
times 65 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
times 128 db 5
x: dw x
times 128 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
times 129 db 5
x: dw x
times 129 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
times 1000 db 5
x: dw x
times 1000 db 6
;;;; --reproducible -f as86
db 'qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq'
;;;; --reproducible -f as86
..foo: nop
global ..foo
dd ..foo
;;;; --reproducible -f as86
..@foo: nop
global ..@foo
dd ..@foo
;;;; --reproducible -f as86
..start: nop
global ..start
dd ..start
;;;; --reproducible -f as86
..got: nop
global ..got
dd ..got
;;;; --reproducible -f as86
global f:function
f:
dd x
;;;; --reproducible -f as86
extern x:data
dd x
;;;; --reproducible -f as86
common x 4:4
dd x
;;;; --reproducible -f as86
common x 0
dd x
;;;; --reproducible -f as86
common x 65536
dd x
;;;; --reproducible -f as86
common x 70000
dd x
;;;; --reproducible -f as86
static x:data
x:
dd x
;;;; --reproducible -f as86
global nowhere
dd x
;;;; --reproducible -f as86
extern x
global x
x:
dd x
;;;; --reproducible -f as86
global x
x equ 0
dd x
absolute 0
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ 1
dd x
absolute 1
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ 255
dd x
absolute 255
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ 256
dd x
absolute 256
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ 65535
dd x
absolute 65535
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ 65536
dd x
absolute 65536
y: resb 1
global y
;;;; --reproducible -f as86
global x
x equ -1
dd x
absolute -1
y: resb 1
global y
;;;; --reproducible -f as86
absolute 0x40
x: resd 1
y:
global y
section .text
dd x,y
mov eax,[y]
;;;; --reproducible -f as86
absolute 5
db 1
dd x
x:
;;;; --reproducible -f as86
times 40000 db 0
x: dw x
times 40000 db 0
y: dw y
dd y
section .data
z: dd z,y
;;;; --reproducible -f as86
section .data
times 70000 db 0
x: dd x
section .bss
y: resb 1
section .text
dd y
global y
;;;; --reproducible -f as86
extern e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31,e32,e33,e34,e35,e36,e37,e38,e39,e40,e41,e42,e43,e44,e45,e46,e47,e48,e49,e50,e51,e52,e53,e54,e55,e56,e57,e58,e59,e60,e61,e62,e63,e64,e65,e66,e67,e68,e69,e70,e71,e72,e73,e74,e75,e76,e77,e78,e79,e80,e81,e82,e83,e84,e85,e86,e87,e88,e89,e90,e91,e92,e93,e94,e95,e96,e97,e98,e99,e100,e101,e102,e103,e104,e105,e106,e107,e108,e109,e110,e111,e112,e113,e114,e115,e116,e117,e118,e119,e120,e121,e122,e123,e124,e125,e126,e127,e128,e129,e130,e131,e132,e133,e134,e135,e136,e137,e138,e139,e140,e141,e142,e143,e144,e145,e146,e147,e148,e149,e150,e151,e152,e153,e154,e155,e156,e157,e158,e159,e160,e161,e162,e163,e164,e165,e166,e167,e168,e169,e170,e171,e172,e173,e174,e175,e176,e177,e178,e179,e180,e181,e182,e183,e184,e185,e186,e187,e188,e189,e190,e191,e192,e193,e194,e195,e196,e197,e198,e199,e200,e201,e202,e203,e204,e205,e206,e207,e208,e209,e210,e211,e212,e213,e214,e215,e216,e217,e218,e219,e220,e221,e222,e223,e224,e225,e226,e227,e228,e229,e230,e231,e232,e233,e234,e235,e236,e237,e238,e239,e240,e241,e242,e243,e244,e245,e246,e247,e248,e249,e250,e251,e252,e253,e254,e255,e256,e257,e258,e259,e260,e261,e262,e263,e264,e265,e266,e267,e268,e269,e270,e271,e272,e273,e274,e275,e276,e277,e278,e279,e280,e281,e282,e283,e284,e285,e286,e287,e288,e289,e290,e291,e292,e293,e294,e295,e296,e297,e298,e299
dd e299,e0
call e150
dw e255,e256,e257+5
;;;; --reproducible -f as86
[bits 16]
extern a
call a
jmp a
mov ax,a
call far a
jmp a:5
mov ax,seg a
x: jmp x
;;;; --reproducible -f as86
call 100h
jmp 0
mov ax,[100h]
db 1
call 5
;;;; --reproducible -f as86
incbin "a.bin"
x: dw x
;;;+ a.bin
hello
;;;; --reproducible -f as86
[org 5]
x: nop
;;;; --reproducible -f as86
[export x]
x: nop
;;;; --reproducible -f as86
[group x y]
x: nop
;;;; --reproducible -f as86
[osabi 5]
x: nop
;;;; --reproducible -f as86
[debug on]
x: nop
;;;; --reproducible -f as86
[foo]
x: nop
;;;; --reproducible -f as86
[cpu 386]
x: nop
;;;; --reproducible -f as86
%pragma as86 foo
nop
;;;; --reproducible -f as86
%pragma output foo
nop
;;;; --reproducible -f as86
%pragma aout foo
nop
;;;; --reproducible -f as86
db __?SECT?__
db __?OUTPUT_FORMAT?__
section .data
db __?SECT?__
db __?BITS?__
;;;; --reproducible -f as86 -g
x: nop
.y: dw x.y
;;;; --reproducible -f as86 --prefix p_
x: nop
global y
y:
extern z
dw z
;;;; --reproducible -f as86 -Fnull -g
x: nop
;;;; --reproducible -f as86 
nop
x: dw x
extern n
dw n
