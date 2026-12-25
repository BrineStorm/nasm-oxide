;;;; --reproducible -f aout

;;;; --reproducible -f aoutb

;;;; --reproducible -f aout
nop
;;;; --reproducible -f aoutb
nop
;;;; --reproducible -f aout
x: nop
global y
y: ret
;;;; --reproducible -f aoutb
x: nop
global y
y: ret
;;;; --reproducible -f aout
dw 1,2
resb 5
db 3
;;;; --reproducible -f aoutb
dw 1,2
resb 5
db 3
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext
dd loc
dd glob
dd here
dd bb
dd gb
dd fun
dd com
dd 5
dd loc+3
dd glob+2
dd ext-7
dd com+4
dd -1
dd seg ext
dd $
dd $$
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext
dd loc
dd glob
dd here
dd bb
dd gb
dd fun
dd com
dd 5
dd loc+3
dd glob+2
dd ext-7
dd com+4
dd -1
dd seg ext
dd $
dd $$
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext
call glob
call loc
call here
call 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext
call glob
call loc
call here
call 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext
jmp short glob
jmp short loc
jmp short here
jmp short 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext
jmp short glob
jmp short loc
jmp short here
jmp short 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext
jmp near glob
jmp near loc
jmp near here
jmp near 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext
jmp near glob
jmp near loc
jmp near here
jmp near 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext
mov eax, glob
mov eax, loc
mov eax, here
mov eax, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext
mov eax, glob
mov eax, loc
mov eax, here
mov eax, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext
mov ax, glob
mov ax, loc
mov ax, here
mov ax, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext
mov ax, glob
mov ax, loc
mov ax, here
mov ax, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext
mov al, glob
mov al, loc
mov al, here
mov al, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext
mov al, glob
mov al, loc
mov al, here
mov al, 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext]
lea eax,[ebx+ glob]
lea eax,[ebx+ loc]
lea eax,[ebx+ here]
lea eax,[ebx+ 5]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext]
lea eax,[ebx+ glob]
lea eax,[ebx+ loc]
lea eax,[ebx+ here]
lea eax,[ebx+ 5]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext
push dword glob
push dword loc
push dword here
push dword 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext
push dword glob
push dword loc
push dword here
push dword 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext
o16 call glob
o16 call loc
o16 call here
o16 call 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext
o16 call glob
o16 call loc
o16 call here
o16 call 5
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotpc
dd loc wrt ..gotpc
dd glob wrt ..gotpc
dd here wrt ..gotpc
dd bb wrt ..gotpc
dd gb wrt ..gotpc
dd fun wrt ..gotpc
dd com wrt ..gotpc
dd 5 wrt ..gotpc
dd loc+3 wrt ..gotpc
dd glob+2 wrt ..gotpc
dd ext-7 wrt ..gotpc
dd com+4 wrt ..gotpc
dd -1 wrt ..gotpc
dd seg ext wrt ..gotpc
dd $ wrt ..gotpc
dd $$ wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotpc
dd loc wrt ..gotpc
dd glob wrt ..gotpc
dd here wrt ..gotpc
dd bb wrt ..gotpc
dd gb wrt ..gotpc
dd fun wrt ..gotpc
dd com wrt ..gotpc
dd 5 wrt ..gotpc
dd loc+3 wrt ..gotpc
dd glob+2 wrt ..gotpc
dd ext-7 wrt ..gotpc
dd com+4 wrt ..gotpc
dd -1 wrt ..gotpc
dd seg ext wrt ..gotpc
dd $ wrt ..gotpc
dd $$ wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotpc
call glob wrt ..gotpc
call loc wrt ..gotpc
call here wrt ..gotpc
call 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotpc
call glob wrt ..gotpc
call loc wrt ..gotpc
call here wrt ..gotpc
call 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotpc
jmp short glob wrt ..gotpc
jmp short loc wrt ..gotpc
jmp short here wrt ..gotpc
jmp short 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotpc
jmp short glob wrt ..gotpc
jmp short loc wrt ..gotpc
jmp short here wrt ..gotpc
jmp short 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotpc
jmp near glob wrt ..gotpc
jmp near loc wrt ..gotpc
jmp near here wrt ..gotpc
jmp near 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotpc
jmp near glob wrt ..gotpc
jmp near loc wrt ..gotpc
jmp near here wrt ..gotpc
jmp near 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotpc
mov eax, glob wrt ..gotpc
mov eax, loc wrt ..gotpc
mov eax, here wrt ..gotpc
mov eax, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotpc
mov eax, glob wrt ..gotpc
mov eax, loc wrt ..gotpc
mov eax, here wrt ..gotpc
mov eax, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotpc
mov ax, glob wrt ..gotpc
mov ax, loc wrt ..gotpc
mov ax, here wrt ..gotpc
mov ax, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotpc
mov ax, glob wrt ..gotpc
mov ax, loc wrt ..gotpc
mov ax, here wrt ..gotpc
mov ax, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotpc
mov al, glob wrt ..gotpc
mov al, loc wrt ..gotpc
mov al, here wrt ..gotpc
mov al, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotpc
mov al, glob wrt ..gotpc
mov al, loc wrt ..gotpc
mov al, here wrt ..gotpc
mov al, 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotpc]
lea eax,[ebx+ glob wrt ..gotpc]
lea eax,[ebx+ loc wrt ..gotpc]
lea eax,[ebx+ here wrt ..gotpc]
lea eax,[ebx+ 5 wrt ..gotpc]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotpc]
lea eax,[ebx+ glob wrt ..gotpc]
lea eax,[ebx+ loc wrt ..gotpc]
lea eax,[ebx+ here wrt ..gotpc]
lea eax,[ebx+ 5 wrt ..gotpc]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotpc]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotpc
push dword glob wrt ..gotpc
push dword loc wrt ..gotpc
push dword here wrt ..gotpc
push dword 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotpc
push dword glob wrt ..gotpc
push dword loc wrt ..gotpc
push dword here wrt ..gotpc
push dword 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotpc
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotpc
o16 call glob wrt ..gotpc
o16 call loc wrt ..gotpc
o16 call here wrt ..gotpc
o16 call 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotpc
o16 call glob wrt ..gotpc
o16 call loc wrt ..gotpc
o16 call here wrt ..gotpc
o16 call 5 wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotpc
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotoff
dd loc wrt ..gotoff
dd glob wrt ..gotoff
dd here wrt ..gotoff
dd bb wrt ..gotoff
dd gb wrt ..gotoff
dd fun wrt ..gotoff
dd com wrt ..gotoff
dd 5 wrt ..gotoff
dd loc+3 wrt ..gotoff
dd glob+2 wrt ..gotoff
dd ext-7 wrt ..gotoff
dd com+4 wrt ..gotoff
dd -1 wrt ..gotoff
dd seg ext wrt ..gotoff
dd $ wrt ..gotoff
dd $$ wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotoff
dd loc wrt ..gotoff
dd glob wrt ..gotoff
dd here wrt ..gotoff
dd bb wrt ..gotoff
dd gb wrt ..gotoff
dd fun wrt ..gotoff
dd com wrt ..gotoff
dd 5 wrt ..gotoff
dd loc+3 wrt ..gotoff
dd glob+2 wrt ..gotoff
dd ext-7 wrt ..gotoff
dd com+4 wrt ..gotoff
dd -1 wrt ..gotoff
dd seg ext wrt ..gotoff
dd $ wrt ..gotoff
dd $$ wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotoff
call glob wrt ..gotoff
call loc wrt ..gotoff
call here wrt ..gotoff
call 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotoff
call glob wrt ..gotoff
call loc wrt ..gotoff
call here wrt ..gotoff
call 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotoff
jmp short glob wrt ..gotoff
jmp short loc wrt ..gotoff
jmp short here wrt ..gotoff
jmp short 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotoff
jmp short glob wrt ..gotoff
jmp short loc wrt ..gotoff
jmp short here wrt ..gotoff
jmp short 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotoff
jmp near glob wrt ..gotoff
jmp near loc wrt ..gotoff
jmp near here wrt ..gotoff
jmp near 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotoff
jmp near glob wrt ..gotoff
jmp near loc wrt ..gotoff
jmp near here wrt ..gotoff
jmp near 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotoff
mov eax, glob wrt ..gotoff
mov eax, loc wrt ..gotoff
mov eax, here wrt ..gotoff
mov eax, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotoff
mov eax, glob wrt ..gotoff
mov eax, loc wrt ..gotoff
mov eax, here wrt ..gotoff
mov eax, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotoff
mov ax, glob wrt ..gotoff
mov ax, loc wrt ..gotoff
mov ax, here wrt ..gotoff
mov ax, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotoff
mov ax, glob wrt ..gotoff
mov ax, loc wrt ..gotoff
mov ax, here wrt ..gotoff
mov ax, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotoff
mov al, glob wrt ..gotoff
mov al, loc wrt ..gotoff
mov al, here wrt ..gotoff
mov al, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotoff
mov al, glob wrt ..gotoff
mov al, loc wrt ..gotoff
mov al, here wrt ..gotoff
mov al, 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotoff]
lea eax,[ebx+ glob wrt ..gotoff]
lea eax,[ebx+ loc wrt ..gotoff]
lea eax,[ebx+ here wrt ..gotoff]
lea eax,[ebx+ 5 wrt ..gotoff]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotoff]
lea eax,[ebx+ glob wrt ..gotoff]
lea eax,[ebx+ loc wrt ..gotoff]
lea eax,[ebx+ here wrt ..gotoff]
lea eax,[ebx+ 5 wrt ..gotoff]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..gotoff]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotoff
push dword glob wrt ..gotoff
push dword loc wrt ..gotoff
push dword here wrt ..gotoff
push dword 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotoff
push dword glob wrt ..gotoff
push dword loc wrt ..gotoff
push dword here wrt ..gotoff
push dword 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..gotoff
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotoff
o16 call glob wrt ..gotoff
o16 call loc wrt ..gotoff
o16 call here wrt ..gotoff
o16 call 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotoff
o16 call glob wrt ..gotoff
o16 call loc wrt ..gotoff
o16 call here wrt ..gotoff
o16 call 5 wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..gotoff
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..got
dd loc wrt ..got
dd glob wrt ..got
dd here wrt ..got
dd bb wrt ..got
dd gb wrt ..got
dd fun wrt ..got
dd com wrt ..got
dd 5 wrt ..got
dd loc+3 wrt ..got
dd glob+2 wrt ..got
dd ext-7 wrt ..got
dd com+4 wrt ..got
dd -1 wrt ..got
dd seg ext wrt ..got
dd $ wrt ..got
dd $$ wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..got
dd loc wrt ..got
dd glob wrt ..got
dd here wrt ..got
dd bb wrt ..got
dd gb wrt ..got
dd fun wrt ..got
dd com wrt ..got
dd 5 wrt ..got
dd loc+3 wrt ..got
dd glob+2 wrt ..got
dd ext-7 wrt ..got
dd com+4 wrt ..got
dd -1 wrt ..got
dd seg ext wrt ..got
dd $ wrt ..got
dd $$ wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..got
call glob wrt ..got
call loc wrt ..got
call here wrt ..got
call 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..got
call glob wrt ..got
call loc wrt ..got
call here wrt ..got
call 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..got
jmp short glob wrt ..got
jmp short loc wrt ..got
jmp short here wrt ..got
jmp short 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..got
jmp short glob wrt ..got
jmp short loc wrt ..got
jmp short here wrt ..got
jmp short 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..got
jmp near glob wrt ..got
jmp near loc wrt ..got
jmp near here wrt ..got
jmp near 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..got
jmp near glob wrt ..got
jmp near loc wrt ..got
jmp near here wrt ..got
jmp near 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..got
mov eax, glob wrt ..got
mov eax, loc wrt ..got
mov eax, here wrt ..got
mov eax, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..got
mov eax, glob wrt ..got
mov eax, loc wrt ..got
mov eax, here wrt ..got
mov eax, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..got
mov ax, glob wrt ..got
mov ax, loc wrt ..got
mov ax, here wrt ..got
mov ax, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..got
mov ax, glob wrt ..got
mov ax, loc wrt ..got
mov ax, here wrt ..got
mov ax, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..got
mov al, glob wrt ..got
mov al, loc wrt ..got
mov al, here wrt ..got
mov al, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..got
mov al, glob wrt ..got
mov al, loc wrt ..got
mov al, here wrt ..got
mov al, 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..got]
lea eax,[ebx+ glob wrt ..got]
lea eax,[ebx+ loc wrt ..got]
lea eax,[ebx+ here wrt ..got]
lea eax,[ebx+ 5 wrt ..got]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..got]
lea eax,[ebx+ glob wrt ..got]
lea eax,[ebx+ loc wrt ..got]
lea eax,[ebx+ here wrt ..got]
lea eax,[ebx+ 5 wrt ..got]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..got]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..got
push dword glob wrt ..got
push dword loc wrt ..got
push dword here wrt ..got
push dword 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..got
push dword glob wrt ..got
push dword loc wrt ..got
push dword here wrt ..got
push dword 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..got
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..got
o16 call glob wrt ..got
o16 call loc wrt ..got
o16 call here wrt ..got
o16 call 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..got
o16 call glob wrt ..got
o16 call loc wrt ..got
o16 call here wrt ..got
o16 call 5 wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..got
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..plt
dd loc wrt ..plt
dd glob wrt ..plt
dd here wrt ..plt
dd bb wrt ..plt
dd gb wrt ..plt
dd fun wrt ..plt
dd com wrt ..plt
dd 5 wrt ..plt
dd loc+3 wrt ..plt
dd glob+2 wrt ..plt
dd ext-7 wrt ..plt
dd com+4 wrt ..plt
dd -1 wrt ..plt
dd seg ext wrt ..plt
dd $ wrt ..plt
dd $$ wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..plt
dd loc wrt ..plt
dd glob wrt ..plt
dd here wrt ..plt
dd bb wrt ..plt
dd gb wrt ..plt
dd fun wrt ..plt
dd com wrt ..plt
dd 5 wrt ..plt
dd loc+3 wrt ..plt
dd glob+2 wrt ..plt
dd ext-7 wrt ..plt
dd com+4 wrt ..plt
dd -1 wrt ..plt
dd seg ext wrt ..plt
dd $ wrt ..plt
dd $$ wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..plt
call glob wrt ..plt
call loc wrt ..plt
call here wrt ..plt
call 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..plt
call glob wrt ..plt
call loc wrt ..plt
call here wrt ..plt
call 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..plt
jmp short glob wrt ..plt
jmp short loc wrt ..plt
jmp short here wrt ..plt
jmp short 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..plt
jmp short glob wrt ..plt
jmp short loc wrt ..plt
jmp short here wrt ..plt
jmp short 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..plt
jmp near glob wrt ..plt
jmp near loc wrt ..plt
jmp near here wrt ..plt
jmp near 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..plt
jmp near glob wrt ..plt
jmp near loc wrt ..plt
jmp near here wrt ..plt
jmp near 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..plt
mov eax, glob wrt ..plt
mov eax, loc wrt ..plt
mov eax, here wrt ..plt
mov eax, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..plt
mov eax, glob wrt ..plt
mov eax, loc wrt ..plt
mov eax, here wrt ..plt
mov eax, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..plt
mov ax, glob wrt ..plt
mov ax, loc wrt ..plt
mov ax, here wrt ..plt
mov ax, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..plt
mov ax, glob wrt ..plt
mov ax, loc wrt ..plt
mov ax, here wrt ..plt
mov ax, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..plt
mov al, glob wrt ..plt
mov al, loc wrt ..plt
mov al, here wrt ..plt
mov al, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..plt
mov al, glob wrt ..plt
mov al, loc wrt ..plt
mov al, here wrt ..plt
mov al, 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..plt]
lea eax,[ebx+ glob wrt ..plt]
lea eax,[ebx+ loc wrt ..plt]
lea eax,[ebx+ here wrt ..plt]
lea eax,[ebx+ 5 wrt ..plt]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..plt]
lea eax,[ebx+ glob wrt ..plt]
lea eax,[ebx+ loc wrt ..plt]
lea eax,[ebx+ here wrt ..plt]
lea eax,[ebx+ 5 wrt ..plt]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..plt]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..plt
push dword glob wrt ..plt
push dword loc wrt ..plt
push dword here wrt ..plt
push dword 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..plt
push dword glob wrt ..plt
push dword loc wrt ..plt
push dword here wrt ..plt
push dword 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..plt
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..plt
o16 call glob wrt ..plt
o16 call loc wrt ..plt
o16 call here wrt ..plt
o16 call 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..plt
o16 call glob wrt ..plt
o16 call loc wrt ..plt
o16 call here wrt ..plt
o16 call 5 wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..plt
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..sym
dd loc wrt ..sym
dd glob wrt ..sym
dd here wrt ..sym
dd bb wrt ..sym
dd gb wrt ..sym
dd fun wrt ..sym
dd com wrt ..sym
dd 5 wrt ..sym
dd loc+3 wrt ..sym
dd glob+2 wrt ..sym
dd ext-7 wrt ..sym
dd com+4 wrt ..sym
dd -1 wrt ..sym
dd seg ext wrt ..sym
dd $ wrt ..sym
dd $$ wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..sym
dd loc wrt ..sym
dd glob wrt ..sym
dd here wrt ..sym
dd bb wrt ..sym
dd gb wrt ..sym
dd fun wrt ..sym
dd com wrt ..sym
dd 5 wrt ..sym
dd loc+3 wrt ..sym
dd glob+2 wrt ..sym
dd ext-7 wrt ..sym
dd com+4 wrt ..sym
dd -1 wrt ..sym
dd seg ext wrt ..sym
dd $ wrt ..sym
dd $$ wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..sym
call glob wrt ..sym
call loc wrt ..sym
call here wrt ..sym
call 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..sym
call glob wrt ..sym
call loc wrt ..sym
call here wrt ..sym
call 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..sym
jmp short glob wrt ..sym
jmp short loc wrt ..sym
jmp short here wrt ..sym
jmp short 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..sym
jmp short glob wrt ..sym
jmp short loc wrt ..sym
jmp short here wrt ..sym
jmp short 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..sym
jmp near glob wrt ..sym
jmp near loc wrt ..sym
jmp near here wrt ..sym
jmp near 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..sym
jmp near glob wrt ..sym
jmp near loc wrt ..sym
jmp near here wrt ..sym
jmp near 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..sym
mov eax, glob wrt ..sym
mov eax, loc wrt ..sym
mov eax, here wrt ..sym
mov eax, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..sym
mov eax, glob wrt ..sym
mov eax, loc wrt ..sym
mov eax, here wrt ..sym
mov eax, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..sym
mov ax, glob wrt ..sym
mov ax, loc wrt ..sym
mov ax, here wrt ..sym
mov ax, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..sym
mov ax, glob wrt ..sym
mov ax, loc wrt ..sym
mov ax, here wrt ..sym
mov ax, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..sym
mov al, glob wrt ..sym
mov al, loc wrt ..sym
mov al, here wrt ..sym
mov al, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..sym
mov al, glob wrt ..sym
mov al, loc wrt ..sym
mov al, here wrt ..sym
mov al, 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..sym]
lea eax,[ebx+ glob wrt ..sym]
lea eax,[ebx+ loc wrt ..sym]
lea eax,[ebx+ here wrt ..sym]
lea eax,[ebx+ 5 wrt ..sym]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..sym]
lea eax,[ebx+ glob wrt ..sym]
lea eax,[ebx+ loc wrt ..sym]
lea eax,[ebx+ here wrt ..sym]
lea eax,[ebx+ 5 wrt ..sym]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt ..sym]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..sym
push dword glob wrt ..sym
push dword loc wrt ..sym
push dword here wrt ..sym
push dword 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..sym
push dword glob wrt ..sym
push dword loc wrt ..sym
push dword here wrt ..sym
push dword 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt ..sym
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..sym
o16 call glob wrt ..sym
o16 call loc wrt ..sym
o16 call here wrt ..sym
o16 call 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..sym
o16 call glob wrt ..sym
o16 call loc wrt ..sym
o16 call here wrt ..sym
o16 call 5 wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt ..sym
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db loc wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
db glob wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw loc wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dw glob wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq loc wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dq glob wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt foo
dd loc wrt foo
dd glob wrt foo
dd here wrt foo
dd bb wrt foo
dd gb wrt foo
dd fun wrt foo
dd com wrt foo
dd 5 wrt foo
dd loc+3 wrt foo
dd glob+2 wrt foo
dd ext-7 wrt foo
dd com+4 wrt foo
dd -1 wrt foo
dd seg ext wrt foo
dd $ wrt foo
dd $$ wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt foo
dd loc wrt foo
dd glob wrt foo
dd here wrt foo
dd bb wrt foo
dd gb wrt foo
dd fun wrt foo
dd com wrt foo
dd 5 wrt foo
dd loc+3 wrt foo
dd glob+2 wrt foo
dd ext-7 wrt foo
dd com+4 wrt foo
dd -1 wrt foo
dd seg ext wrt foo
dd $ wrt foo
dd $$ wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd here wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd bb wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd gb wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd fun wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd loc+3 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd glob+2 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd ext-7 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd com+4 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd -1 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd seg ext wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $ wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
dd $$ wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt foo
call glob wrt foo
call loc wrt foo
call here wrt foo
call 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt foo
call glob wrt foo
call loc wrt foo
call here wrt foo
call 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
call ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt foo
jmp short glob wrt foo
jmp short loc wrt foo
jmp short here wrt foo
jmp short 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt foo
jmp short glob wrt foo
jmp short loc wrt foo
jmp short here wrt foo
jmp short 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp short ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt foo
jmp near glob wrt foo
jmp near loc wrt foo
jmp near here wrt foo
jmp near 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt foo
jmp near glob wrt foo
jmp near loc wrt foo
jmp near here wrt foo
jmp near 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
jmp near ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt foo
mov eax, glob wrt foo
mov eax, loc wrt foo
mov eax, here wrt foo
mov eax, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt foo
mov eax, glob wrt foo
mov eax, loc wrt foo
mov eax, here wrt foo
mov eax, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov eax, ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt foo
mov ax, glob wrt foo
mov ax, loc wrt foo
mov ax, here wrt foo
mov ax, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt foo
mov ax, glob wrt foo
mov ax, loc wrt foo
mov ax, here wrt foo
mov ax, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov ax, ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt foo
mov al, glob wrt foo
mov al, loc wrt foo
mov al, here wrt foo
mov al, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt foo
mov al, glob wrt foo
mov al, loc wrt foo
mov al, here wrt foo
mov al, 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
mov al, ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt foo]
lea eax,[ebx+ glob wrt foo]
lea eax,[ebx+ loc wrt foo]
lea eax,[ebx+ here wrt foo]
lea eax,[ebx+ 5 wrt foo]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt foo]
lea eax,[ebx+ glob wrt foo]
lea eax,[ebx+ loc wrt foo]
lea eax,[ebx+ here wrt foo]
lea eax,[ebx+ 5 wrt foo]
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
lea eax,[ebx+ ext wrt foo]
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt foo
push dword glob wrt foo
push dword loc wrt foo
push dword here wrt foo
push dword 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt foo
push dword glob wrt foo
push dword loc wrt foo
push dword here wrt foo
push dword 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
push dword ext wrt foo
;;;; --reproducible -f aout
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt foo
o16 call glob wrt foo
o16 call loc wrt foo
o16 call here wrt foo
o16 call 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt foo
o16 call glob wrt foo
o16 call loc wrt foo
o16 call here wrt foo
o16 call 5 wrt foo
;;;; --reproducible -f aoutb
extern ext
extern foo
global glob:data
global fun:function
common com 8
[section .data]
db 1
loc: dd 2
glob: dd 3
[section .bss]
bb: resb 4
global gb
gb: resd 1
[section .text]
nop
here: nop
fun: ret
o16 call ext wrt foo
;;;; --reproducible -f aout
extern ext
global f:function
global g:function
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function
global g:function
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function
global g:function
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function
global g:function
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function
global g:function
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function
global g:function
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data
global g:data
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data
global g:data
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data
global g:data
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data
global g:data
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data
global g:data
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data
global g:data
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:object
global g:object
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:object
global g:object
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:object
global g:object
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:object
global g:object
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:object
global g:object
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:object
global g:object
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:func
global g:func
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:func
global g:func
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:func
global g:func
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:func
global g:func
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:func
global g:func
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:func
global g:func
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:d
global g:d
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:d
global g:d
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:d
global g:d
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:d
global g:d
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:d
global g:d
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:d
global g:d
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:o
global g:o
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:o
global g:o
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:o
global g:o
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:o
global g:o
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:o
global g:o
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:o
global g:o
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:f
global g:f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:f
global g:f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:f
global g:f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:f
global g:f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:f
global g:f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:f
global g:f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:DATA
global g:DATA
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:DATA
global g:DATA
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:DATA
global g:DATA
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:DATA
global g:DATA
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:DATA
global g:DATA
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:DATA
global g:DATA
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:functionx
global g:functionx
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:functionx
global g:functionx
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:functionx
global g:functionx
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:functionx
global g:functionx
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:functionx
global g:functionx
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:functionx
global g:functionx
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:foo
global g:foo
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:foo
global g:foo
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:foo
global g:foo
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:foo
global g:foo
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:foo
global g:foo
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:foo
global g:foo
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:
global g:
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:
global g:
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:
global g:
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:
global g:
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:
global g:
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:
global g:
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4
global g:data 4
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4
global g:data 4
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4
global g:data 4
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4
global g:data 4
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4
global g:data 4
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4
global g:data 4
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  4+4
global g:data  4+4
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  4+4
global g:data  4+4
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  4+4
global g:data  4+4
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  4+4
global g:data  4+4
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  4+4
global g:data  4+4
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  4+4
global g:data  4+4
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function	5
global g:function	5
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function	5
global g:function	5
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function	5
global g:function	5
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function	5
global g:function	5
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function	5
global g:function	5
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function	5
global g:function	5
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function e-f
global g:function e-f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function e-f
global g:function e-f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function e-f
global g:function e-f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function e-f
global g:function e-f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:function e-f
global g:function e-f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:function e-f
global g:function e-f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data e-f+undef
global g:data e-f+undef
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data e-f+undef
global g:data e-f+undef
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data e-f+undef
global g:data e-f+undef
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data e-f+undef
global g:data e-f+undef
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data e-f+undef
global g:data e-f+undef
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data e-f+undef
global g:data e-f+undef
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data later
global g:data later
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data later
global g:data later
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data later
global g:data later
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data later
global g:data later
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data later
global g:data later
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data later
global g:data later
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data f
global g:data f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data f
global g:data f
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data f
global g:data f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data f
global g:data f
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data f
global g:data f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data f
global g:data f
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data ext
global g:data ext
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data ext
global g:data ext
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data ext
global g:data ext
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data ext
global g:data ext
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data ext
global g:data ext
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data ext
global g:data ext
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 1 2
global g:data 1 2
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 1 2
global g:data 1 2
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 1 2
global g:data 1 2
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 1 2
global g:data 1 2
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 1 2
global g:data 1 2
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 1 2
global g:data 1 2
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  
global g:data  
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  
global g:data  
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  
global g:data  
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  
global g:data  
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data  
global g:data  
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data  
global g:data  
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4:5
global g:data 4:5
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4:5
global g:data 4:5
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4:5
global g:data 4:5
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4:5
global g:data 4:5
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:data 4:5
global g:data 4:5
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:data 4:5
global g:data 4:5
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:hidden
global g:hidden
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:hidden
global g:hidden
f: nop
nop
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:hidden
global g:hidden
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:hidden
global g:hidden
f equ 5
e:
g: nop
later equ e-g+3
;;;; --reproducible -f aout
extern ext
global f:hidden
global g:hidden
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
extern ext
global f:hidden
global g:hidden
extern f
g: nop
later equ e-g+3
;;;; --reproducible -f aoutb
global f:function e-f
global g:data h-g
f: nop
e:
[section .data]
g: dd 1,2
h: db 1
;;;; --reproducible -f aoutb
global f:function e-f
global f:function 5
f: nop
e:
;;;; --reproducible -f aout
extern x:data
dd x
;;;; --reproducible -f aoutb
extern x:data
dd x
;;;; --reproducible -f aout
common x 4:4
dd x
;;;; --reproducible -f aoutb
common x 4:4
dd x
;;;; --reproducible -f aout
static x:data
x:
dd x
;;;; --reproducible -f aoutb
static x:data
x:
dd x
;;;; --reproducible -f aout
extern x:foo 4
dd x
;;;; --reproducible -f aoutb
extern x:foo 4
dd x
;;;; --reproducible -f aout
common x 4:foo
dd x
;;;; --reproducible -f aoutb
common x 4:foo
dd x
;;;; --reproducible -f aout
section .text
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .text
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .data
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .data
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .bss
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .bss
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .rodata
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .rodata
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .TEXT
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .TEXT
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .text align=16
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .text align=16
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .data write
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .data write
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section .bss nobits
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section .bss nobits
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
section text
x: resb 3
db 1
dd x
;;;; --reproducible -f aoutb
section text
x: resb 3
db 1
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
db 1
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
db 1
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
dw x
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
dw x
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
dd x
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
dd x
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
dd ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
dd ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
mov eax,ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
mov eax,ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
call ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
call ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
jmp short ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
jmp short ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
times 5 db 0
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
times 5 db 0
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
push dword ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
push dword ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
add eax,ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
add eax,ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
add dword [ext],byte ext
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
add dword [ext],byte ext
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
resd 3
db 5
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
resd 3
db 5
section .data
dd x
;;;; --reproducible -f aout
extern ext
section .bss
x: resb 2
align 16
section .data
dd x
;;;; --reproducible -f aoutb
extern ext
section .bss
x: resb 2
align 16
section .data
dd x
;;;; --reproducible -f aout
db 1
resb 3
section .data
db 2
resb 3
;;;; --reproducible -f aoutb
db 1
resb 3
section .data
db 2
resb 3
;;;; --reproducible -f aout
db 1
resd 0
section .data
db 2
resd 0
;;;; --reproducible -f aoutb
db 1
resd 0
section .data
db 2
resd 0
;;;; --reproducible -f aout
db 1
align 8
section .data
db 2
align 8
;;;; --reproducible -f aoutb
db 1
align 8
section .data
db 2
align 8
;;;; --reproducible -f aout
db 1
alignb 8
section .data
db 2
alignb 8
;;;; --reproducible -f aoutb
db 1
alignb 8
section .data
db 2
alignb 8
;;;; --reproducible -f aout
db 1
sectalign 16
section .data
db 2
sectalign 16
;;;; --reproducible -f aoutb
db 1
sectalign 16
section .data
db 2
sectalign 16
;;;; --reproducible -f aout
db 1
times 7 resw 1
section .data
db 2
times 7 resw 1
;;;; --reproducible -f aoutb
db 1
times 7 resw 1
section .data
db 2
times 7 resw 1
;;;; --reproducible -f aout
db 1
align 8, resb 1
section .data
db 2
align 8, resb 1
;;;; --reproducible -f aoutb
db 1
align 8, resb 1
section .data
db 2
align 8, resb 1
;;;; --reproducible -f aout
..foo: nop
global ..foo
dd ..foo
;;;; --reproducible -f aoutb
..foo: nop
global ..foo
dd ..foo
;;;; --reproducible -f aout
..@foo: nop
global ..@foo
dd ..@foo
;;;; --reproducible -f aoutb
..@foo: nop
global ..@foo
dd ..@foo
;;;; --reproducible -f aout
..start: nop
global ..start
dd ..start
;;;; --reproducible -f aoutb
..start: nop
global ..start
dd ..start
;;;; --reproducible -f aout
..got: nop
global ..got
dd ..got
;;;; --reproducible -f aoutb
..got: nop
global ..got
dd ..got
;;;; --reproducible -f aout
..sym: nop
global ..sym
dd ..sym
;;;; --reproducible -f aoutb
..sym: nop
global ..sym
dd ..sym
;;;; --reproducible -f aout
..gotpc: nop
global ..gotpc
dd ..gotpc
;;;; --reproducible -f aoutb
..gotpc: nop
global ..gotpc
dd ..gotpc
;;;; --reproducible -f aout
extern ..got
dd ..got
;;;; --reproducible -f aoutb
extern ..got
dd ..got
;;;; --reproducible -f aout
dd ..got
dd ..sym
;;;; --reproducible -f aoutb
dd ..got
dd ..sym
;;;; --reproducible -f aout
absolute 0x40
x: resd 1
y:
global y
section .text
dd x,y
mov eax,[y]
;;;; --reproducible -f aoutb
absolute 0x40
x: resd 1
y:
global y
section .text
dd x,y
mov eax,[y]
;;;; --reproducible -f aout
absolute 5
db 1
dd x
x:
;;;; --reproducible -f aoutb
absolute 5
db 1
dd x
x:
;;;; --reproducible -f aout
extern a,b,c
times 5 dd a
times 3 dd b+1
section .data
times 9 dw c
dd c
;;;; --reproducible -f aoutb
extern a,b,c
times 5 dd a
times 3 dd b+1
section .data
times 9 dw c
dd c
;;;; --reproducible -f aout
section .bss
b: resb 5
section .data
d: dw b,d,t
db b,d,t
dd b,d,t,b-5,t-5
section .text
t: times 300 db 0
dw b,d
db b,d
dd b,d
;;;; --reproducible -f aoutb
section .bss
b: resb 5
section .data
d: dw b,d,t
db b,d,t
dd b,d,t,b-5,t-5
section .text
t: times 300 db 0
dw b,d
db b,d
dd b,d
;;;; --reproducible -f aout
[bits 16]
extern a
call a
jmp a
mov ax,a
call far a
jmp a:5
mov ax,seg a
x: jmp x
;;;; --reproducible -f aoutb
[bits 16]
extern a
call a
jmp a
mov ax,a
call far a
jmp a:5
mov ax,seg a
x: jmp x
;;;; --reproducible -f aout
[bits 64]
nop
mov eax,[rel x]
x:
;;;; --reproducible -f aoutb
[bits 64]
nop
mov eax,[rel x]
x:
;;;; --reproducible -f aout
call 100h
jmp 0
mov eax,[100h]
;;;; --reproducible -f aoutb
call 100h
jmp 0
mov eax,[100h]
;;;; --reproducible -f aout
[org 5]
nop
;;;; --reproducible -f aoutb
[org 5]
nop
;;;; --reproducible -f aout
[export x]
x:
;;;; --reproducible -f aoutb
[export x]
x:
;;;; --reproducible -f aout
[group x y]
;;;; --reproducible -f aoutb
[group x y]
;;;; --reproducible -f aout
[osabi 5]
;;;; --reproducible -f aoutb
[osabi 5]
;;;; --reproducible -f aout
[cpu 386]
nop
;;;; --reproducible -f aoutb
[cpu 386]
nop
;;;; --reproducible -f aout
[debug on]
;;;; --reproducible -f aoutb
[debug on]
;;;; --reproducible -f aout
[pragma aout foo]
nop
;;;; --reproducible -f aoutb
[pragma aout foo]
nop
;;;; --reproducible -f aout
[pragma aoutb foo]
nop
;;;; --reproducible -f aoutb
[pragma aoutb foo]
nop
;;;; --reproducible -f aout
[pragma output foo]
nop
;;;; --reproducible -f aoutb
[pragma output foo]
nop
;;;; --reproducible -f aout
[pragma as86 foo]
nop
;;;; --reproducible -f aoutb
[pragma as86 foo]
nop
;;;; --reproducible -f aout
db __?SECT?__
db __?OUTPUT_FORMAT?__
section .data
db __?SECT?__
%ifmacro export
db 1
%endif
;;;; --reproducible -f aoutb
db __?SECT?__
db __?OUTPUT_FORMAT?__
section .data
db __?SECT?__
%ifmacro export
db 1
%endif
;;;; --reproducible -f aout -g
x: nop
.y: dd x.y
;;;; --reproducible -f aoutb -g
x: nop
.y: dd x.y
;;;; --reproducible -f aout --prefix p_
x: nop
global y
y:
;;;; --reproducible -f aoutb --prefix p_
x: nop
global y
y:
;;;; --reproducible -f aout --gpostfix _q
x: nop
extern y
dd y
;;;; --reproducible -f aoutb --gpostfix _q
x: nop
extern y
dd y
;;;; --reproducible -f aoutb
global x
global y
x:
y: nop
dd x wrt ..sym, y wrt ..got
dd x+1 wrt ..sym
;;;; --reproducible -f aoutb
global x
nop
x: nop
q: dd q wrt ..sym
;;;; --reproducible -f aoutb
dd q wrt ..gotoff
q: dd q wrt ..gotoff
;;;; --reproducible -f aoutb
global q
q: dd q wrt ..gotoff
;;;; --reproducible -f aoutb
section .data
d: dd 0
section .text
dd d wrt ..got
dd d+4 wrt ..got
dd d+4 wrt ..sym
;;;; --reproducible -f aout
times 40000 db 0
section .data
x: dd x
;;;; --reproducible -f aoutb
times 40000 db 0
section .data
x: dd x
;;;; --reproducible -f aout
incbin "a.bin"
x: dd x
section .bss
incbin "a.bin"
;;;+ a.bin
hello
;;;; --reproducible -f aoutb
incbin "a.bin"
x: dd x
section .bss
incbin "a.bin"
;;;+ a.bin
hello
;;;; --reproducible -f aout
extern e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31,e32,e33,e34,e35,e36,e37,e38,e39,e40,e41,e42,e43,e44,e45,e46,e47,e48,e49,e50,e51,e52,e53,e54,e55,e56,e57,e58,e59,e60,e61,e62,e63,e64,e65,e66,e67,e68,e69,e70,e71,e72,e73,e74,e75,e76,e77,e78,e79,e80,e81,e82,e83,e84,e85,e86,e87,e88,e89,e90,e91,e92,e93,e94,e95,e96,e97,e98,e99,e100,e101,e102,e103,e104,e105,e106,e107,e108,e109,e110,e111,e112,e113,e114,e115,e116,e117,e118,e119,e120,e121,e122,e123,e124,e125,e126,e127,e128,e129,e130,e131,e132,e133,e134,e135,e136,e137,e138,e139,e140,e141,e142,e143,e144,e145,e146,e147,e148,e149,e150,e151,e152,e153,e154,e155,e156,e157,e158,e159,e160,e161,e162,e163,e164,e165,e166,e167,e168,e169,e170,e171,e172,e173,e174,e175,e176,e177,e178,e179,e180,e181,e182,e183,e184,e185,e186,e187,e188,e189,e190,e191,e192,e193,e194,e195,e196,e197,e198,e199,e200,e201,e202,e203,e204,e205,e206,e207,e208,e209,e210,e211,e212,e213,e214,e215,e216,e217,e218,e219,e220,e221,e222,e223,e224,e225,e226,e227,e228,e229,e230,e231,e232,e233,e234,e235,e236,e237,e238,e239,e240,e241,e242,e243,e244,e245,e246,e247,e248,e249,e250,e251,e252,e253,e254,e255,e256,e257,e258,e259,e260,e261,e262,e263,e264,e265,e266,e267,e268,e269,e270,e271,e272,e273,e274,e275,e276,e277,e278,e279,e280,e281,e282,e283,e284,e285,e286,e287,e288,e289,e290,e291,e292,e293,e294,e295,e296,e297,e298,e299
dd e299,e0
call e150
;;;; --reproducible -f aoutb
extern e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31,e32,e33,e34,e35,e36,e37,e38,e39,e40,e41,e42,e43,e44,e45,e46,e47,e48,e49,e50,e51,e52,e53,e54,e55,e56,e57,e58,e59,e60,e61,e62,e63,e64,e65,e66,e67,e68,e69,e70,e71,e72,e73,e74,e75,e76,e77,e78,e79,e80,e81,e82,e83,e84,e85,e86,e87,e88,e89,e90,e91,e92,e93,e94,e95,e96,e97,e98,e99,e100,e101,e102,e103,e104,e105,e106,e107,e108,e109,e110,e111,e112,e113,e114,e115,e116,e117,e118,e119,e120,e121,e122,e123,e124,e125,e126,e127,e128,e129,e130,e131,e132,e133,e134,e135,e136,e137,e138,e139,e140,e141,e142,e143,e144,e145,e146,e147,e148,e149,e150,e151,e152,e153,e154,e155,e156,e157,e158,e159,e160,e161,e162,e163,e164,e165,e166,e167,e168,e169,e170,e171,e172,e173,e174,e175,e176,e177,e178,e179,e180,e181,e182,e183,e184,e185,e186,e187,e188,e189,e190,e191,e192,e193,e194,e195,e196,e197,e198,e199,e200,e201,e202,e203,e204,e205,e206,e207,e208,e209,e210,e211,e212,e213,e214,e215,e216,e217,e218,e219,e220,e221,e222,e223,e224,e225,e226,e227,e228,e229,e230,e231,e232,e233,e234,e235,e236,e237,e238,e239,e240,e241,e242,e243,e244,e245,e246,e247,e248,e249,e250,e251,e252,e253,e254,e255,e256,e257,e258,e259,e260,e261,e262,e263,e264,e265,e266,e267,e268,e269,e270,e271,e272,e273,e274,e275,e276,e277,e278,e279,e280,e281,e282,e283,e284,e285,e286,e287,e288,e289,e290,e291,e292,e293,e294,e295,e296,e297,e298,e299
dd e299,e0
call e150
