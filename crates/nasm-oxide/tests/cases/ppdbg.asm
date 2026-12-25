;;;; --reproducible -f dbg

;;;; --reproducible -f dbg -g

;;;; --reproducible -f dbg
nop
;;;; --reproducible -f dbg -g
nop
;;;; --reproducible -f dbg
x: nop
global y
y: ret
;;;; --reproducible -f dbg -g
x: nop
global y
y: ret
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg -g
bits 16
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg -g
bits 32
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext
dw ext
dd ext
dq ext
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext
jmp ext
mov eax, ext
push word ext
lea ax,[ext]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc
dw loc
dd loc
dq loc
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc
jmp loc
mov eax, loc
push word loc
lea ax,[loc]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db glob
dw glob
dd glob
dq glob
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call glob
jmp glob
mov eax, glob
push word glob
lea ax,[glob]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here
dw here
dd here
dq here
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here
jmp here
mov eax, here
push word here
lea ax,[here]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db com
dw com
dd com
dq com
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call com
jmp com
mov eax, com
push word com
lea ax,[com]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db 5
dw 5
dd 5
dq 5
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call 5
jmp 5
mov eax, 5
push word 5
lea ax,[5]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db -1
dw -1
dd -1
dq -1
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call -1
jmp -1
mov eax, -1
push word -1
lea ax,[-1]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db loc+3
dw loc+3
dd loc+3
dq loc+3
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call loc+3
jmp loc+3
mov eax, loc+3
push word loc+3
lea ax,[loc+3]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db ext-7
dw ext-7
dd ext-7
dq ext-7
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call ext-7
jmp ext-7
mov eax, ext-7
push word ext-7
lea ax,[ext-7]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db here-$
dw here-$
dd here-$
dq here-$
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call here-$
jmp here-$
mov eax, here-$
push word here-$
lea ax,[here-$]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $
dw $
dd $
dq $
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $
jmp $
mov eax, $
push word $
lea ax,[$]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
db $$
dw $$
dd $$
dq $$
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
call $$
jmp $$
mov eax, $$
push word $$
lea ax,[$$]
;;;; --reproducible -f dbg
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg -g
bits 64
extern ext
global glob
common com 8
section .data
loc: dd 2
glob: dd 3
section .text
nop
here: nop
dw seg ext, ext wrt loc, ext wrt 5
dd ext wrt ext
mov ax,seg loc
;;;; --reproducible -f dbg
bits 64
extern e
mov rax,e
mov rax,[rel e]
mov [rel e],dword 5
lea rax,[e+rbx]
jmp e
vaddps zmm1,zmm2,[rel e]{1to16}
;;;; --reproducible -f dbg -g
bits 64
extern e
mov rax,e
mov rax,[rel e]
mov [rel e],dword 5
lea rax,[e+rbx]
jmp e
vaddps zmm1,zmm2,[rel e]{1to16}
;;;; --reproducible -f dbg
%pragma dbg maxdump 0
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 0
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 1
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 1
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 16
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 16
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 17
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 17
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 0x10
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 0x10
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 010
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 010
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 08
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 08
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump unlimited
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump unlimited
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump UnLimited
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump UnLimited
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump -1
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump -1
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 5 x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 5 x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump 0x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump 0x
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg maxdump +3
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg -g
%pragma dbg maxdump +3
incbin "a.bin"
db 'abcdefghijklmnopqrstu',5,200
dq 1.5
dt 1.5
;;;+ a.bin
hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 hello world, 0123456789 
;;;; --reproducible -f dbg
%pragma dbg noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbg noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma output noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma output noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbgdbg noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbgdbg noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma debug noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma debug noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma DBGDBG noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma DBGDBG noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma asm noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma asm noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma as86 noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma as86 noseclabels
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbg subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbg subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma output subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma output subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbgdbg subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbgdbg subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma debug subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma debug subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma DBGDBG subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma DBGDBG subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma asm subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma asm subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma as86 subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma as86 subsections_via_symbols
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbg foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbg foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma output foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma output foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbgdbg foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbgdbg foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma debug foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma debug foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma DBGDBG foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma DBGDBG foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma asm foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma asm foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma as86 foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma as86 foo
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbg foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbg foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma output foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma output foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbgdbg foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbgdbg foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma debug foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma debug foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma DBGDBG foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma DBGDBG foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma asm foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma asm foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma as86 foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma as86 foo bar
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbg prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbg prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma output prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma output prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma dbgdbg prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma dbgdbg prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma debug prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma debug prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma DBGDBG prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma DBGDBG prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma asm prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma asm prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
%pragma as86 prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg -g
%pragma as86 prefix x_
section .a align=4
nop
global g
g: nop
x: nop
section .b
extern g2
dd g,x,g2
;;;; --reproducible -f dbg
section .text
nop
section .text
nop
section .text
x: dd x
;;;; --reproducible -f dbg -g
section .text
nop
section .text
nop
section .text
x: dd x
;;;; --reproducible -f dbg
section .text  align=16
nop
section .text
nop
section .text  align=16
x: dd x
;;;; --reproducible -f dbg -g
section .text  align=16
nop
section .text
nop
section .text  align=16
x: dd x
;;;; --reproducible -f dbg
section .a	foo
nop
section .text
nop
section .a	foo
x: dd x
;;;; --reproducible -f dbg -g
section .a	foo
nop
section .text
nop
section .a	foo
x: dd x
;;;; --reproducible -f dbg
section a b c
nop
section .text
nop
section a b c
x: dd x
;;;; --reproducible -f dbg -g
section a b c
nop
section .text
nop
section a b c
x: dd x
;;;; --reproducible -f dbg
section .text align=foo
nop
section .text
nop
section .text align=foo
x: dd x
;;;; --reproducible -f dbg -g
section .text align=foo
nop
section .text
nop
section .text align=foo
x: dd x
;;;; --reproducible -f dbg
[group g a b]
x: nop
;;;; --reproducible -f dbg -g
[group g a b]
x: nop
;;;; --reproducible -f dbg
[org 5]
x: nop
;;;; --reproducible -f dbg -g
[org 5]
x: nop
;;;; --reproducible -f dbg
[export x]
x: nop
;;;; --reproducible -f dbg -g
[export x]
x: nop
;;;; --reproducible -f dbg
[uppercase]
x: nop
;;;; --reproducible -f dbg -g
[uppercase]
x: nop
;;;; --reproducible -f dbg
[osabi 5]
x: nop
;;;; --reproducible -f dbg -g
[osabi 5]
x: nop
;;;; --reproducible -f dbg
[import a b]
x: nop
;;;; --reproducible -f dbg -g
[import a b]
x: nop
;;;; --reproducible -f dbg
[safeseh x]
x: nop
;;;; --reproducible -f dbg -g
[safeseh x]
x: nop
;;;; --reproducible -f dbg
[library x]
x: nop
;;;; --reproducible -f dbg -g
[library x]
x: nop
;;;; --reproducible -f dbg
[foo x]
x: nop
;;;; --reproducible -f dbg -g
[foo x]
x: nop
;;;; --reproducible -f dbg
[debug on]
x: nop
;;;; --reproducible -f dbg -g
[debug on]
x: nop
;;;; --reproducible -f dbg
[debug a b  c]
x: nop
;;;; --reproducible -f dbg -g
[debug a b  c]
x: nop
;;;; --reproducible -f dbg
[debug]
x: nop
;;;; --reproducible -f dbg -g
[debug]
x: nop
;;;; --reproducible -f dbg
[list -]
x: nop
;;;; --reproducible -f dbg -g
[list -]
x: nop
;;;; --reproducible -f dbg
[map all]
x: nop
;;;; --reproducible -f dbg -g
[map all]
x: nop
;;;; --reproducible -f dbg
[maxdump 5]
x: nop
;;;; --reproducible -f dbg -g
[maxdump 5]
x: nop
;;;; --reproducible -f dbg
%ifdirective group
db 1
%else
db 2
%endif
%ifdirective [group]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective group
db 1
%else
db 2
%endif
%ifdirective [group]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective org
db 1
%else
db 2
%endif
%ifdirective [org]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective org
db 1
%else
db 2
%endif
%ifdirective [org]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective export
db 1
%else
db 2
%endif
%ifdirective [export]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective export
db 1
%else
db 2
%endif
%ifdirective [export]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective foo
db 1
%else
db 2
%endif
%ifdirective [foo]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective foo
db 1
%else
db 2
%endif
%ifdirective [foo]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective section
db 1
%else
db 2
%endif
%ifdirective [section]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective section
db 1
%else
db 2
%endif
%ifdirective [section]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective maxdump
db 1
%else
db 2
%endif
%ifdirective [maxdump]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective maxdump
db 1
%else
db 2
%endif
%ifdirective [maxdump]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective osabi
db 1
%else
db 2
%endif
%ifdirective [osabi]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective osabi
db 1
%else
db 2
%endif
%ifdirective [osabi]
db 3
%endif
;;;; --reproducible -f dbg
%ifdirective debug
db 1
%else
db 2
%endif
%ifdirective [debug]
db 3
%endif
;;;; --reproducible -f dbg -g
%ifdirective debug
db 1
%else
db 2
%endif
%ifdirective [debug]
db 3
%endif
;;;; --reproducible -f dbg
global f:function
dd f
;;;; --reproducible -f dbg -g
global f:function
dd f
;;;; --reproducible -f dbg
extern f:data 4
dd f
;;;; --reproducible -f dbg -g
extern f:data 4
dd f
;;;; --reproducible -f dbg
common f 4:8
dd f
;;;; --reproducible -f dbg -g
common f 4:8
dd f
;;;; --reproducible -f dbg
static f:x
f:
dd f
;;;; --reproducible -f dbg -g
static f:x
f:
dd f
;;;; --reproducible -f dbg
global f:
f:
dd f
;;;; --reproducible -f dbg -g
global f:
f:
dd f
;;;; --reproducible -f dbg
required f
dd f
;;;; --reproducible -f dbg -g
required f
dd f
;;;; --reproducible -f dbg
db 1
l: resb 0
nop
;;;; --reproducible -f dbg -g
db 1
l: resb 0
nop
;;;; --reproducible -f dbg
db 1
l: resb 5
nop
;;;; --reproducible -f dbg -g
db 1
l: resb 5
nop
;;;; --reproducible -f dbg
db 1
l: resw 3
nop
;;;; --reproducible -f dbg -g
db 1
l: resw 3
nop
;;;; --reproducible -f dbg
db 1
l: resq 2
nop
;;;; --reproducible -f dbg -g
db 1
l: resq 2
nop
;;;; --reproducible -f dbg
db 1
l: times 3 resd 2
nop
;;;; --reproducible -f dbg -g
db 1
l: times 3 resd 2
nop
;;;; --reproducible -f dbg
db 1
l: align 16
nop
;;;; --reproducible -f dbg -g
db 1
l: align 16
nop
;;;; --reproducible -f dbg
db 1
l: alignb 16
nop
;;;; --reproducible -f dbg -g
db 1
l: alignb 16
nop
;;;; --reproducible -f dbg
db 1
l: sectalign 64
nop
;;;; --reproducible -f dbg -g
db 1
l: sectalign 64
nop
;;;; --reproducible -f dbg
db 1
l: times 3 nop
nop
;;;; --reproducible -f dbg -g
db 1
l: times 3 nop
nop
;;;; --reproducible -f dbg
db 1
l: times 100 db 0
nop
;;;; --reproducible -f dbg -g
db 1
l: times 100 db 0
nop
;;;; --reproducible -f dbg
absolute 5
x: resb 3
y:
section .q
nop
;;;; --reproducible -f dbg -g
absolute 5
x: resb 3
y:
section .q
nop
;;;; --reproducible -f dbg
e equ 5
section .q
nop
;;;; --reproducible -f dbg -g
e equ 5
section .q
nop
;;;; --reproducible -f dbg
e equ $+4
section .q
nop
;;;; --reproducible -f dbg -g
e equ $+4
section .q
nop
;;;; --reproducible -f dbg
struc s
.a: resb 4
.b:
endstruc
section .q
nop
;;;; --reproducible -f dbg -g
struc s
.a: resb 4
.b:
endstruc
section .q
nop
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
foo
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
foo
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
foo 1
foo 2
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
foo 1
foo 2
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
bar
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
bar
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
bar
foo
bar
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
bar
foo
bar
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
nil
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
nil
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
section .q
foo
nil
bar
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
section .q
foo
nil
bar
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
%rep 3
foo %[__?LINE?__]
%endrep
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
%rep 3
foo %[__?LINE?__]
%endrep
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
times 3 foo
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
times 3 foo
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
l: foo
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
l: foo
;;;; --reproducible -f dbg
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
%unmacro foo 0-2 7
nil
;;;; --reproducible -f dbg -g
%macro foo 0-2 7
db %1
%endmacro
%macro bar 0
section .x
nop
section .y
nop
%endmacro
%macro nil 0
%endmacro
%unmacro foo 0-2 7
nil
;;;; --reproducible -f dbg
%macro a 0
nop
%endmacro
%macro b 0
a
%endmacro
b
;;;; --reproducible -f dbg -g
%macro a 0
nop
%endmacro
%macro b 0
a
%endmacro
b
;;;; --reproducible -f dbg
%rmacro r 1
%if %1
r %1-1
%endif
nop
%endmacro
r 2
;;;; --reproducible -f dbg -g
%rmacro r 1
%if %1
r %1-1
%endif
nop
%endmacro
r 2
;;;; --reproducible -f dbg
%macro m 0
%rep 2
nop
%endrep
%exitmacro
%endmacro
m
m
;;;; --reproducible -f dbg -g
%macro m 0
%rep 2
nop
%endrep
%exitmacro
%endmacro
m
m
;;;; --reproducible -f dbg
%imacro .nolist 0 .nolist
nop
%endmacro
.nolist
;;;; --reproducible -f dbg -g
%imacro .nolist 0 .nolist
nop
%endmacro
.nolist
;;;; --reproducible -f dbg
%macro m 0.nolist
nop
%endmacro
m
m
;;;; --reproducible -f dbg -g
%macro m 0.nolist
nop
%endmacro
m
m
;;;; --reproducible -f dbg
%macro m 0
foo:
%fatal x
%endmacro
m
;;;; --reproducible -f dbg -g
%macro m 0
foo:
%fatal x
%endmacro
m
;;;; --reproducible -f dbg
%define A 5
;;;; --reproducible -f dbg -g
%define A 5
;;;; --reproducible -f dbg -Ls
%define A 5
;;;; --reproducible -f dbg -g -Lds
%define A 5
;;;; --reproducible -f dbg
%define A(x,=y) x+y
db A(1,2)
;;;; --reproducible -f dbg -g
%define A(x,=y) x+y
db A(1,2)
;;;; --reproducible -f dbg -Ls
%define A(x,=y) x+y
db A(1,2)
;;;; --reproducible -f dbg -g -Lds
%define A(x,=y) x+y
db A(1,2)
;;;; --reproducible -f dbg
%idefine a b
;;;; --reproducible -f dbg -g
%idefine a b
;;;; --reproducible -f dbg -Ls
%idefine a b
;;;; --reproducible -f dbg -g -Lds
%idefine a b
;;;; --reproducible -f dbg
%undef A
;;;; --reproducible -f dbg -g
%undef A
;;;; --reproducible -f dbg -Ls
%undef A
;;;; --reproducible -f dbg -g -Lds
%undef A
;;;; --reproducible -f dbg
%define A 1
%undef A
;;;; --reproducible -f dbg -g
%define A 1
%undef A
;;;; --reproducible -f dbg -Ls
%define A 1
%undef A
;;;; --reproducible -f dbg -g -Lds
%define A 1
%undef A
;;;; --reproducible -f dbg
%xdefine B 1+2
;;;; --reproducible -f dbg -g
%xdefine B 1+2
;;;; --reproducible -f dbg -Ls
%xdefine B 1+2
;;;; --reproducible -f dbg -g -Lds
%xdefine B 1+2
;;;; --reproducible -f dbg
%assign C 5+5
;;;; --reproducible -f dbg -g
%assign C 5+5
;;;; --reproducible -f dbg -Ls
%assign C 5+5
;;;; --reproducible -f dbg -g -Lds
%assign C 5+5
;;;; --reproducible -f dbg
%defstr D a b
;;;; --reproducible -f dbg -g
%defstr D a b
;;;; --reproducible -f dbg -Ls
%defstr D a b
;;;; --reproducible -f dbg -g -Lds
%defstr D a b
;;;; --reproducible -f dbg
%defalias E F
%undefalias E
;;;; --reproducible -f dbg -g
%defalias E F
%undefalias E
;;;; --reproducible -f dbg -Ls
%defalias E F
%undefalias E
;;;; --reproducible -f dbg -g -Lds
%defalias E F
%undefalias E
;;;; --reproducible -f dbg
%push c
%define %$x 5
db %$x
%pop
;;;; --reproducible -f dbg -g
%push c
%define %$x 5
db %$x
%pop
;;;; --reproducible -f dbg -Ls
%push c
%define %$x 5
db %$x
%pop
;;;; --reproducible -f dbg -g -Lds
%push c
%define %$x 5
db %$x
%pop
;;;; --reproducible -f dbg
%define A 1
%define A 2
;;;; --reproducible -f dbg -g
%define A 1
%define A 2
;;;; --reproducible -f dbg -Ls
%define A 1
%define A 2
;;;; --reproducible -f dbg -g -Lds
%define A 1
%define A 2
;;;; --reproducible -f dbg
%undef __?FILE?__
;;;; --reproducible -f dbg -g
%undef __?FILE?__
;;;; --reproducible -f dbg -Ls
%undef __?FILE?__
;;;; --reproducible -f dbg -g -Lds
%undef __?FILE?__
;;;; --reproducible -f dbg
%strcat S 'a','b'
;;;; --reproducible -f dbg -g
%strcat S 'a','b'
;;;; --reproducible -f dbg -Ls
%strcat S 'a','b'
;;;; --reproducible -f dbg -g -Lds
%strcat S 'a','b'
;;;; --reproducible -f dbg
%include "b.inc"
nop
%include "b.inc"
;;;+ b.inc
db 1
%define Q 1
;;;; --reproducible -f dbg -g
%include "b.inc"
nop
%include "b.inc"
;;;+ b.inc
db 1
%define Q 1
;;;; --reproducible -f dbg
%include "b.inc"
;;;+ b.inc
%include "c.inc"
nop
;;;+ c.inc
nop
%line 5+1 x.asm
nop
;;;; --reproducible -f dbg -g
%include "b.inc"
;;;+ b.inc
%include "c.inc"
nop
;;;+ c.inc
nop
%line 5+1 x.asm
nop
;;;; --reproducible -f dbg
%use altreg
mov r0l,1
%use smartalign
;;;; --reproducible -f dbg -g
%use altreg
mov r0l,1
%use smartalign
;;;; --reproducible -f dbg
%line 100+2 foo.c
nop
nop
;;;; --reproducible -f dbg -g
%line 100+2 foo.c
nop
nop
;;;; --reproducible -f dbg -g -E
nop
;;;; --reproducible -f dbg -E
nop
;;;; --reproducible -f dbg -a
nop
;;;; --reproducible -f dbg -O0 -g
nop
;;;; --reproducible -f dbg -g -Fdebug
nop
;;;; --reproducible -f dbg -g -Fnull
nop
;;;; --reproducible -f dbg --prefix p_
nop
;;;; --reproducible -f dbg
dd foo
;;;; --reproducible -f dbg -g
dd foo
;;;; --reproducible -f dbg
%error x
;;;; --reproducible -f dbg -g
%error x
;;;; --reproducible -f dbg
a: jmp near a
times 200 nop
jz a
b: jmp b
jz c
times 130 nop
c:
;;;; --reproducible -f dbg -g
a: jmp near a
times 200 nop
jz a
b: jmp b
jz c
times 130 nop
c:
;;;; --reproducible -f dbg
times 70000 db 1
%pragma dbg maxdump 5
;;;; --reproducible -f dbg
section .bss nobits
resb 100000
alignb 65536
;;;; --reproducible -f dbg -g
section .bss nobits
resb 100000
alignb 65536
