;;;; --reproducible -f ieee


;;;; --reproducible -f ieee -g


;;;; --reproducible -f ieee
nop

;;;; --reproducible -f ieee -g
nop

;;;; --reproducible -f ieee
x: nop

;;;; --reproducible -f ieee -g
x: nop

;;;; --reproducible -f ieee
[segment code public align=16]
nop

;;;; --reproducible -f ieee -g
[segment code public align=16]
nop

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee -g
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee
[segment code public align=16]
..start:

;;;; --reproducible -f ieee -g
[segment code public align=16]
..start:

;;;; --reproducible -f ieee
[segment code public align=16]

;;;; --reproducible -f ieee -g
[segment code public align=16]

;;;; --reproducible -f ieee
segment a
segment b
..start: nop

;;;; --reproducible -f ieee -g
segment a
segment b
..start: nop

;;;; --reproducible -f ieee
extern x

;;;; --reproducible -f ieee
global x
x equ 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt code]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt code

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt data]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt data

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt foo]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt foo

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt seg ext]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt seg ext

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt 5]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt 5

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt 0x40]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt 0x40

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db loc+3 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db ext-7 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db -1 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db seg com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db code wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db data wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
db $$ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw loc+3 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw ext-7 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw -1 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw seg com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw code wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw data wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dw $$ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd loc+3 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd ext-7 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd -1 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd seg com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd code wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd data wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dd $$ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq loc+3 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq ext-7 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq -1 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq seg com wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq code wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq data wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
dq $$ wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp near seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call dword seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov eax, seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov ax, seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
mov al, seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ ext wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ glob wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ loc wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ here wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ 5 wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg ext wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
lea bx,[bx+ seg loc wrt seg loc]

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push word seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
push dword seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
call far seg loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop glob wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop loc wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop here wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop 5 wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg ext wrt seg loc

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
loop seg loc wrt seg loc

;;;; --reproducible -f ieee
segment s align=3
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s align=3
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment s align=512
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s align=512
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment s align=x
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s align=x
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment s align=-1
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s align=-1
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment s absolute=x
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s absolute=x
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment s align=
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee -g
segment s align=
..start:
x: nop
global x
mov ax,x
mov ax,seg x
mov ax,s
segment t
dw x,s
dd x

;;;; --reproducible -f ieee
segment a align=4
..start:
nop
segment b
nop
segment a align=8
nop
segment a
nop

;;;; --reproducible -f ieee -g
segment a align=4
..start:
nop
segment b
nop
segment a align=8
nop
segment a
nop

;;;; --reproducible -f ieee
segment .a
..start:
nop
segment ..b
nop
segment .
nop
segment a
nop

;;;; --reproducible -f ieee
segment ??LINE
..start:
nop

;;;; --reproducible -f ieee -g
segment ??LINE
..start:
nop

;;;; --reproducible -f ieee -g
segment b
nop
segment ??LINE
..start:
nop

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 0 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 0 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 0 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 0
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 0

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 31 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 31
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 31

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 32 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 32
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 32

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 33 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 33
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 33

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 64 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 64
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 64

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1000 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1000
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1000

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1022 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1022
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1022

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1023 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1023
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1023

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1024 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1024
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1024

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 1025 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 1025
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 1025

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2047 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 2047
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 2047

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 2048 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 2048
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 2048

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
dw x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
dd x

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
dd ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
jmp near ext

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
db 1

;;;; --reproducible -f ieee
extern ext
segment s
..start:
x: times 3000 db 0x5a
resb 5
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
db 1
resb 3000
db 2

;;;; --reproducible -f ieee
segment s
..start:
resb 3000

;;;; --reproducible -f ieee
segment s
..start:
x: db 1
dw x
times 600 dw x

;;;; --reproducible -f ieee
segment s
..start:
x: db 1
times 300 dd x

;;;; --reproducible -f ieee
segment s
..start:
x: db 1
times 1500 dw x
db 1

;;;; --reproducible -f ieee
segment s
..start:
x: db 1
times 1024 db 0
dw x
dw x

;;;; --reproducible -f ieee
segment s
..start:
x: db 1
times 1020 db 0
dd x
db 5

;;;; --reproducible -f ieee
segment s
..start:
db 1
align 16
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
align 512
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
align 3
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
alignb 8
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
sectalign 64
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
sectalign 512
db 2

;;;; --reproducible -f ieee
segment s
..start:
db 1
sectalign 5
db 2

;;;; --reproducible -f ieee
segment s
..foo: nop
global ..foo
dw ..foo

;;;; --reproducible -f ieee -g
segment s
..foo: nop
global ..foo
dw ..foo

;;;; --reproducible -f ieee
segment s
..@foo: nop
global ..@foo
dw ..@foo

;;;; --reproducible -f ieee -g
segment s
..@foo: nop
global ..@foo
dw ..@foo

;;;; --reproducible -f ieee
segment s
..start: nop
global ..start
dw ..start

;;;; --reproducible -f ieee -g
segment s
..start: nop
global ..start
dw ..start

;;;; --reproducible -f ieee
segment s
..: nop
global ..
dw ..

;;;; --reproducible -f ieee -g
segment s
..: nop
global ..
dw ..

;;;; --reproducible -f ieee
segment s
..got: nop
global ..got
dw ..got

;;;; --reproducible -f ieee -g
segment s
..got: nop
global ..got
dw ..got

;;;; --reproducible -f ieee
segment s
..start: nop
segment t
..@start: nop

;;;; --reproducible -f ieee -g
segment s
..start: nop
segment t
..@start: nop

;;;; --reproducible -f ieee
..start equ 5
segment s
nop

;;;; --reproducible -f ieee
segment s absolute=5
..start: nop

;;;; --reproducible -f ieee
extern ..start
segment s
nop

;;;; --reproducible -f ieee
segment s
nop
..start equ $$+7

;;;; --reproducible -f ieee
segment s
..start equ s

;;;; --reproducible -f ieee -g
[uppercase+]
extern eXt
global glOb
segment cOde
..start:
glOb: dw eXt
loc:

;;;; --reproducible -f ieee -g
[uppercase-]
extern eXt
global glOb
segment cOde
..start:
glOb: dw eXt
loc:

;;;; --reproducible -f ieee -g
[uppercase foo]
extern eXt
global glOb
segment cOde
..start:
glOb: dw eXt
loc:

;;;; --reproducible -f ieee
segment cOde
..start:
nop
[uppercase]

;;;; --reproducible -f ieee
[org 5]
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee
[group x y]
[segment code public align=16]
..start:

;;;; --reproducible -f ieee
[export x]
[segment code public align=16]
..start:

;;;; --reproducible -f ieee
[import x y]
[segment code public align=16]
..start:

;;;; --reproducible -f ieee
[pragma ieee foo]
[pragma output x]
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee
[section]
[segment code public align=16]
..start:

;;;; --reproducible -f ieee
[segment]
nop

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
extern x:foo
dw x

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
common x 4:near
dw x

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
global x:y
x:
dw x

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
static x:y
x:
dw x

;;;; --reproducible -f ieee
global b
global ws
global l
[segment code public align=16]
..start:
b: db 1
w: dw 1
d: dd 1
q: dq 1
t: dt 1
bs: db 1,2,3
ws: times 5 dw 1
ds: resd 4
qs: resq 2
ts: rest 3
l:
m: nop
f: dd 1.0
s: db 'text'
.a: db 1
o: resw 1
segment d2
b2: db 1
w2: dw 1
d2: dd 1
q2: dq 1
t2: dt 1
bs2: db 1,2,3
ws2: times 5 dw 1
ds2: resd 4
qs2: resq 2
ts2: rest 3
l2:
m2: nop
f2: dd 1.0
s2: db 'text'
.a2: db 1
o2: resw 1

;;;; --reproducible -f ieee -g
global b
global ws
global l
[segment code public align=16]
..start:
b: db 1
w: dw 1
d: dd 1
q: dq 1
t: dt 1
bs: db 1,2,3
ws: times 5 dw 1
ds: resd 4
qs: resq 2
ts: rest 3
l:
m: nop
f: dd 1.0
s: db 'text'
.a: db 1
o: resw 1
segment d2
b2: db 1
w2: dw 1
d2: dd 1
q2: dq 1
t2: dt 1
bs2: db 1,2,3
ws2: times 5 dw 1
ds2: resd 4
qs2: resq 2
ts2: rest 3
l2:
m2: nop
f2: dd 1.0
s2: db 'text'
.a2: db 1
o2: resw 1

;;;; --reproducible -f ieee -g -F ladsoft
[segment code public align=16]
..start:
b: db 1
w: dw 1
d: dd 1
q: dq 1
t: dt 1
bs: db 1,2,3
ws: times 5 dw 1
ds: resd 4
qs: resq 2
ts: rest 3
l:
m: nop
f: dd 1.0
s: db 'text'
.a: db 1
o: resw 1
e equ 5
g equ b
absolute 5
z: resb 1

;;;; --reproducible -f ieee -g -F null
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee -F ladsoft
[segment code public align=16]
..start:
nop

;;;; --reproducible -f ieee -g
[segment code public align=16]
%line 5+1 Foo.asm
..start:
nop
nop
%line 9+1 foo.ASM
nop
%line 7+0 bar.asm
nop
segment t
nop
%line 70000+1 x
nop

;;;; --reproducible -f ieee -g
[segment code public align=16]
..start:
times 300 nop
%rep 260
nop
%endrep

;;;; --reproducible -f ieee
segment ab absolute=0x40
x: resb 4
global x
segment code
..start: mov ax,ab
mov ax,x
mov ax,seg x
mov ax,[x wrt ab]
call ab:x
dd x

;;;; --reproducible -f ieee
absolute 0x40
x: resd 1
y:
global y
segment s
..start:
dw x,y
mov ax,[y]

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
x equ 5:6
global x
jmp x
dw seg x

;;;; --reproducible -f ieee
x equ 0x40:6
global x
[segment code public align=16]
..start:
dw x

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
bits 32
extern e
call e
mov eax,e
x: jmp x
mov eax,[e+4]

;;;; --reproducible -f ieee
[segment code public align=16]
bits 64
..start:
nop

;;;; --reproducible -f ieee
segment s use32
..start:
nop
extern e
call e
segment t
mov eax,1
segment s
mov eax,1

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
segment nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
..start:

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee -g
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
[segment code public align=16]
..start:
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
db __?SECT?__
db __?OUTPUT_FORMAT?__
segment d
db __?SECT?__

;;;; --reproducible -f ieee --prefix p_ --gpostfix _q -g
[segment code public align=16]
..start:
x: nop
extern y
global x
dw y

;;;; --reproducible -f ieee
[segment code public align=16]
..start:
db 'é',200
dw 'é'

;;;; --reproducible -f ieee
extern ext
extern foo
global glob
common com 8
segment data
db 1
loc: dw 2
segment code
..start:
nop
here: nop
glob: ret
jmp short glob wrt code
dq ext-$

;;;; --reproducible -f ieee
extern e
vpmaxsw:
db 0e8h
dd e-$-4
db 0fh,84h
dd e-$-4
db 1
dd e-$-4
[section .data]
db 0e8h
dd e-$-4

;;;; --reproducible -f ieee
extern ext
segment code
..start:
glob: ret
times 100 nop
jmp short glob wrt code
dd ext-$
times 99 db 7

;;;; --reproducible -f ieee
extern ext
segment code
..start:
glob: ret
times 100 nop
jmp short glob wrt code
jmp short glob wrt code
dd ext-$
times 101 db 7

;;;; --reproducible -f ieee
extern ext
segment code
glob: ret
times 100 nop
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
dd ext-$
times 113 db 7

;;;; --reproducible -f ieee
extern ext
segment code
glob: ret
times 100 nop
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
jmp short glob wrt code
dd ext-$
resb 113

;;;; --reproducible -f ieee
extern ext
segment code
times 2000 nop
dd ext-$
dd ext-$
nop
