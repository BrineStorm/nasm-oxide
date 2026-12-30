;;;; -f bin -w+all -O0
bits 16
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O0
bits 16
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O0
bits 16
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O0
bits 16
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O0
bits 32
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O0
bits 32
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O0
bits 32
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O0
bits 32
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O0
bits 64
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O0
bits 64
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O0
bits 64
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O0
bits 64
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O0
bits 16
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -O0
bits 32
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -O1
bits 16
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O1
bits 16
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O1
bits 16
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O1
bits 16
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O1
bits 32
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O1
bits 32
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O1
bits 32
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O1
bits 32
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O1
bits 64
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O1
bits 64
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O1
bits 64
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O1
bits 64
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O1
bits 16
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -O1
bits 32
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -Ox
bits 16
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ox
bits 16
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ox
bits 16
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ox
bits 16
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ox
bits 32
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ox
bits 32
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ox
bits 32
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ox
bits 32
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ox
bits 64
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ox
bits 64
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ox
bits 64
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ox
bits 64
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ox
bits 16
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -Ox
bits 32
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -Ov
bits 16
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ov
bits 16
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ov
bits 16
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ov
bits 16
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ov
bits 32
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ov
bits 32
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ov
bits 32
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ov
bits 32
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ov
bits 64
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -Ov
bits 64
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -Ov
bits 64
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -Ov
bits 64
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -Ov
bits 16
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -Ov
bits 32
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -O2
bits 16
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O2
bits 16
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O2
bits 16
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O2
bits 16
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O2
bits 32
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O2
bits 32
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O2
bits 32
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O2
bits 32
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O2
bits 64
x:
jmp x
jmp short x
jmp short y
jmp near x
jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x:
jne x
jne short x
jne short y
jne near x
jne y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x:
call x
call near x
call y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x:
bnd jmp x
bnd jmp short x
bnd jmp short y
bnd jmp near x
bnd jmp y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x:
bnd jne x
bnd jne short x
bnd jne short y
bnd jne near x
bnd jne y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x:
loop x
loop y
nop
y:
;;;; -f bin -w+all -O2
bits 64
x: resb 0
times 126 nop
jmp x
jne x
jmp y
jne y
times 127 nop
y:
;;;; -f bin -w+all -O2
bits 64
add eax, 1
add eax, strict 1
push 1
push strict 1
add ecx, byte 1
add ecx, 200
push word 1
push x
x:
;;;; -f bin -w+all -O2
bits 64
mov eax, [ecx+0]
mov eax, [ecx+x-x]
x: mov eax, [ecx+y]
y:
;;;; -f bin -w+all -O2
bits 16
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f bin -w+all -O2
bits 32
jmp 5:6
call 5:6
jmp strict 5:6
jmp far 5:6
jmp word 5:6
jmp dword 5:6
call word 5:6
call strict dword 5:6
;;;; -f macho32 --reproducible -w+all
section .text align=0
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0b
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0b2
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0x
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0x10
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0X8
nop
;;;; -f macho32 --reproducible -w+all
section .text align=010
nop
;;;; -f macho32 --reproducible -w+all
section .text align=08
nop
;;;; -f macho32 --reproducible -w+all
section .text align=0bz
nop
;;;; -f macho32 --reproducible -w+all
section .text align=1
nop
;;;; -f macho32 --reproducible -w+all
section .text align=3
nop
;;;; -f macho32 --reproducible -w+all
section .text align=16
nop
;;;; -f macho32 --reproducible -w+all
section .text align=-1
nop
;;;; -f macho32 --reproducible -w+all
section .text align=+8
nop
;;;; -f macho32 --reproducible -w+all
section .text align= 8
nop
;;;; -f macho32 --reproducible -w+all
section .text align=
nop
;;;; -f macho32 --reproducible -w+all
section .text align=99999999999999999999
nop
;;;; -f macho32 --reproducible -w+all

;;;; -f macho32 --reproducible -w+all
x equ 5
;;;; -f macho32 --reproducible -w+all
x equ 5
global x
;;;; -f macho32 --reproducible -w+all
extern x
;;;; -f macho32 --reproducible -w+all
global x
x equ 5
extern y
;;;; -f macho32 --reproducible -w+all
%assign a 5
;;;; -f macho32 --reproducible -w+all
absolute 5
x: resb 1
;;;; -f macho32 --reproducible -w+all
absolute 5
x: resb 1
global x
;;;; -f macho32 --reproducible -w+all
common x 4
;;;; -f macho32 --reproducible -w+all
section .bss
;;;; -f macho32 --reproducible -w+all
section .bss
resb 5
;;;; -f macho32 --reproducible -w+all
section .bss
resb 5
x: resb 1
global x
;;;; -f macho32 --reproducible -w+all
[build_version macos, 11, 0]
;;;; -f macho32 --reproducible -w+all
[build_version macos, 11, 0]
x equ 5
global x
;;;; -f macho32 --reproducible -w+all
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global x:private_extern
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global x:private_extern
y: nop
global x:private_extern
;;;; -f macho32 --reproducible -w+all
global x:private_extern
global x
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global x:private_extern
global x
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global x:private_extern
global x
y: nop
global x:private_extern
global x
;;;; -f macho32 --reproducible -w+all
global x
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global x
global x:private_extern
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global x
global x:private_extern
y: nop
global x
global x:private_extern
;;;; -f macho32 --reproducible -w+all
global x
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global x
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global x
y: nop
global x
;;;; -f macho32 --reproducible -w+all
extern x
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
extern x
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
extern x
y: nop
extern x
;;;; -f macho32 --reproducible -w+all
extern x:private_extern
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
extern x:private_extern
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
extern x:private_extern
y: nop
extern x:private_extern
;;;; -f macho32 --reproducible -w+all
global x:other
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global x:other
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global x:other
y: nop
global x:other
;;;; -f macho32 --reproducible -w+all
static x
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
static x
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
static x
y: nop
static x
;;;; -f macho32 --reproducible -w+all
global y:private_extern
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
y: nop
global y:private_extern
global x:private_extern
;;;; -f macho32 --reproducible -w+all
section .text
x: nop
global y:private_extern
global x:private_extern
y: nop
global y:private_extern
global x:private_extern
;;;; -f macho32 --reproducible -w+all
%pragma macho subsections_via_symbols
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho32 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho subsections_via_symbols
;;;; -f macho32 --reproducible -w+all
%pragma output subsections_via_symbols
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%pragma macho subsections_via_symbols x
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho32 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho subsections_via_symbols x
;;;; -f macho32 --reproducible -w+all
%pragma output subsections_via_symbols x
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%pragma macho other
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho32 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho other
;;;; -f macho32 --reproducible -w+all
%pragma output other
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%pragma macho no_other 5
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho32 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho no_other 5
;;;; -f macho32 --reproducible -w+all
%pragma output no_other 5
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%if __?PASS?__ == 1
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%if __?PASS?__ > 1
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%if __?PASS?__ == 0
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho32 --reproducible -w+all
%if __?PASS?__ == 3
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
section .text align=0
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0b
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0b2
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0x
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0x10
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0X8
nop
;;;; -f macho64 --reproducible -w+all
section .text align=010
nop
;;;; -f macho64 --reproducible -w+all
section .text align=08
nop
;;;; -f macho64 --reproducible -w+all
section .text align=0bz
nop
;;;; -f macho64 --reproducible -w+all
section .text align=1
nop
;;;; -f macho64 --reproducible -w+all
section .text align=3
nop
;;;; -f macho64 --reproducible -w+all
section .text align=16
nop
;;;; -f macho64 --reproducible -w+all
section .text align=-1
nop
;;;; -f macho64 --reproducible -w+all
section .text align=+8
nop
;;;; -f macho64 --reproducible -w+all
section .text align= 8
nop
;;;; -f macho64 --reproducible -w+all
section .text align=
nop
;;;; -f macho64 --reproducible -w+all
section .text align=99999999999999999999
nop
;;;; -f macho64 --reproducible -w+all

;;;; -f macho64 --reproducible -w+all
x equ 5
;;;; -f macho64 --reproducible -w+all
x equ 5
global x
;;;; -f macho64 --reproducible -w+all
extern x
;;;; -f macho64 --reproducible -w+all
global x
x equ 5
extern y
;;;; -f macho64 --reproducible -w+all
%assign a 5
;;;; -f macho64 --reproducible -w+all
absolute 5
x: resb 1
;;;; -f macho64 --reproducible -w+all
absolute 5
x: resb 1
global x
;;;; -f macho64 --reproducible -w+all
common x 4
;;;; -f macho64 --reproducible -w+all
section .bss
;;;; -f macho64 --reproducible -w+all
section .bss
resb 5
;;;; -f macho64 --reproducible -w+all
section .bss
resb 5
x: resb 1
global x
;;;; -f macho64 --reproducible -w+all
[build_version macos, 11, 0]
;;;; -f macho64 --reproducible -w+all
[build_version macos, 11, 0]
x equ 5
global x
;;;; -f macho64 --reproducible -w+all
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global x:private_extern
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global x:private_extern
y: nop
global x:private_extern
;;;; -f macho64 --reproducible -w+all
global x:private_extern
global x
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global x:private_extern
global x
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global x:private_extern
global x
y: nop
global x:private_extern
global x
;;;; -f macho64 --reproducible -w+all
global x
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global x
global x:private_extern
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global x
global x:private_extern
y: nop
global x
global x:private_extern
;;;; -f macho64 --reproducible -w+all
global x
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global x
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global x
y: nop
global x
;;;; -f macho64 --reproducible -w+all
extern x
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
extern x
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
extern x
y: nop
extern x
;;;; -f macho64 --reproducible -w+all
extern x:private_extern
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
extern x:private_extern
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
extern x:private_extern
y: nop
extern x:private_extern
;;;; -f macho64 --reproducible -w+all
global x:other
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global x:other
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global x:other
y: nop
global x:other
;;;; -f macho64 --reproducible -w+all
static x
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
static x
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
static x
y: nop
static x
;;;; -f macho64 --reproducible -w+all
global y:private_extern
global x:private_extern
section .text
x: nop
y: nop
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
y: nop
global y:private_extern
global x:private_extern
;;;; -f macho64 --reproducible -w+all
section .text
x: nop
global y:private_extern
global x:private_extern
y: nop
global y:private_extern
global x:private_extern
;;;; -f macho64 --reproducible -w+all
%pragma macho subsections_via_symbols
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho64 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho subsections_via_symbols
;;;; -f macho64 --reproducible -w+all
%pragma output subsections_via_symbols
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%pragma macho subsections_via_symbols x
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho64 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho subsections_via_symbols x
;;;; -f macho64 --reproducible -w+all
%pragma output subsections_via_symbols x
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%pragma macho other
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho64 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho other
;;;; -f macho64 --reproducible -w+all
%pragma output other
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%pragma macho no_other 5
x: jmp x
jne x
jmp y
nop
y: ret
;;;; -f macho64 --reproducible -w+all
x: jmp x
jne x
jmp y
nop
y: ret
%pragma macho no_other 5
;;;; -f macho64 --reproducible -w+all
%pragma output no_other 5
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%if __?PASS?__ == 1
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%if __?PASS?__ > 1
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%if __?PASS?__ == 0
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f macho64 --reproducible -w+all
%if __?PASS?__ == 3
%pragma macho subsections_via_symbols
%endif
x: jmp x
jne y
y: ret
;;;; -f coff --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b rdata 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b rdata comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b rdata comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b rdata comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b text 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b text comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b text comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b text comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b info 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b info comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b info comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b info comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b rdata 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f coff --reproducible -w+all
section a$b rdata comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b rdata comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b rdata comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b text 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f coff --reproducible -w+all
section a$b text comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b text comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b text comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=4 
x: dd 1
section .text
nop
section a$b data align=8 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=4 comdat=1:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=4 comdat=2:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=4 comdat=5:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=8 
x: dd 1
section .text
nop
section a$b align=4 
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=8 comdat=1:x
x: dd 1
section .text
nop
section a$b align=4 comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=8 comdat=2:x
x: dd 1
section .text
nop
section a$b align=4 comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b data align=8 comdat=5:x
x: dd 1
section .text
nop
section a$b align=4 comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f coff --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f coff --reproducible -w+all
section a data comdat=5:b
dd 1
section b data comdat=1:b
b: dd 2
section b rdata comdat=1:b
dd 3
;;;; -f coff --reproducible -w+all
section a data comdat=5:b
dd 1
section c comdat=2:b
b: dd 2
section c comdat=2:b
dd 3
;;;; -f coff --reproducible -w+all
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a, b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a, b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a, b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a, b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global a, b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b, a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b, a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b, a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b, a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f coff --reproducible -w+all
global b, a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f coff --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b rdata 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b rdata comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b rdata comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b rdata comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b text 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b text comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b text comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b text comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b info 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b info comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b info comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b info comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b rdata 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b rdata comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b rdata comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b rdata comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b text 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b text comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b text comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b text comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=4 
x: dd 1
section .text
nop
section a$b data align=8 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=4 comdat=1:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=4 comdat=2:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=4 comdat=5:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=8 
x: dd 1
section .text
nop
section a$b align=4 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=8 comdat=1:x
x: dd 1
section .text
nop
section a$b align=4 comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=8 comdat=2:x
x: dd 1
section .text
nop
section a$b align=4 comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b data align=8 comdat=5:x
x: dd 1
section .text
nop
section a$b align=4 comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f win32 --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f win32 --reproducible -w+all
section a data comdat=5:b
dd 1
section b data comdat=1:b
b: dd 2
section b rdata comdat=1:b
dd 3
;;;; -f win32 --reproducible -w+all
section a data comdat=5:b
dd 1
section c comdat=2:b
b: dd 2
section c comdat=2:b
dd 3
;;;; -f win32 --reproducible -w+all
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a, b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a, b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a, b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a, b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global a, b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b, a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b, a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b, a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b, a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
global b, a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win32 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b rdata 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b rdata comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b rdata comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b rdata comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b text 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b text comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b text comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b text comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data 
x: dd 1
section .text
nop
section a$b info 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=1:x
x: dd 1
section .text
nop
section a$b info comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=2:x
x: dd 1
section .text
nop
section a$b info comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data comdat=5:x
x: dd 1
section .text
nop
section a$b info comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b rdata 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b rdata comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b rdata comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b rdata comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b text 
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b text comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b text comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b text comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=4 
x: dd 1
section .text
nop
section a$b data align=8 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=4 comdat=1:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=4 comdat=2:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=4 comdat=5:x
x: dd 1
section .text
nop
section a$b data align=8 comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=8 
x: dd 1
section .text
nop
section a$b align=4 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=8 comdat=1:x
x: dd 1
section .text
nop
section a$b align=4 comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=8 comdat=2:x
x: dd 1
section .text
nop
section a$b align=4 comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b data align=8 comdat=5:x
x: dd 1
section .text
nop
section a$b align=4 comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b data 
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b data comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b data comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b data comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  
x: dd 1
section .text
nop
section a$b  
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=1:x
x: dd 1
section .text
nop
section a$b  comdat=1:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=2:x
x: dd 1
section .text
nop
section a$b  comdat=2:x
dd 2
;;;; -f win64 --reproducible -w+all
section a$b  comdat=5:x
x: dd 1
section .text
nop
section a$b  comdat=5:x
dd 2
;;;; -f win64 --reproducible -w+all
section a data comdat=5:b
dd 1
section b data comdat=1:b
b: dd 2
section b rdata comdat=1:b
dd 3
;;;; -f win64 --reproducible -w+all
section a data comdat=5:b
dd 1
section c comdat=2:b
b: dd 2
section c comdat=2:b
dd 3
;;;; -f win64 --reproducible -w+all
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a, b

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a, b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a, b
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a, b
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global a, b
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global a, b
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b, a

section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b, a
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b, a
safeseh b
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b, a
safeseh b
safeseh a
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh b
safeseh a
section .data
dd a, b, c
;;;; -f win64 --reproducible -w+all
global b, a
safeseh c
section .text
nop
a:
b:
ret
section .data
dd a, b, c
c: dd $, $$
;;;; -f win64 --reproducible -w+all
global b, a
section .text
nop
a:
b:
ret
c:
safeseh c
section .data
dd a, b, c
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win32 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a, b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global b, a
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
global a:function
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd c wrt ..symtab, e wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dw a wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd a+1 wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dq b wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd five wrt ..symtab
c: dd 1
;;;; -f win64 --reproducible -w+all
static b
extern e
five equ 5
section .text
nop
a:
b:
ret
section .data
dd $$ wrt ..symtab
c: dd 1
;;;; -f elf32 --reproducible -w+all
extern x
dw (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
dw (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
dw (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
dd (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
dd (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
dd (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
dq (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
dq (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
dq (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dq (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
db (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
db (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
db (seg x) - $
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
db (seg x) - $
;;;; -f elf32 --reproducible -w+all
extern x
jmp seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
jmp seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
jmp seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp seg x
;;;; -f elf32 --reproducible -w+all
extern x
call seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
call seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
call seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
call seg x
;;;; -f elf32 --reproducible -w+all
extern x
jmp short seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
jmp short seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
jmp short seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp short seg x
;;;; -f elf32 --reproducible -w+all
extern x
jne near seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
jne near seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
jne near seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jne near seg x
;;;; -f elf32 --reproducible -w+all
extern x
mov ax, seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
mov ax, seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
mov ax, seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov ax, seg x
;;;; -f elf32 --reproducible -w+all
extern x
mov eax, seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
mov eax, seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
mov eax, seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov eax, seg x
;;;; -f elf32 --reproducible -w+all
extern x
dd seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
dd seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
dd seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd seg x
;;;; -f elf32 --reproducible -w+all
extern x
dw seg x
;;;; -f elf32 --reproducible -w+all
extern x
bits 16
dw seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
dw seg x
;;;; -f elf32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw seg x
;;;; -f elf32 --reproducible -w+all
absolute 5
resb 4
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
db 1
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
db 1
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
resb 4
db 1
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
db 1
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
mov eax, 1
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
mov eax, 1
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
x: resd 1
section .text
dd x
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
x: resd 1
section .text
dd x
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
dd $
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
dd $
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
resb 4
align 8
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
align 8
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
dq 1.5
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
dq 1.5
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
times 3 resw 2
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
times 3 resw 2
section .data
db 1
;;;; -f elf32 --reproducible -w+all
absolute 5
incbin "case.asm", 0, 2
;;;; -f elf32 --reproducible -w+all
section .text
nop
absolute 5
incbin "case.asm", 0, 2
section .data
db 1
;;;; -f elf32 --reproducible -w+all
[osabi ]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 255]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 256]
nop
;;;; -f elf32 --reproducible -w+all
[osabi -1]
nop
;;;; -f elf32 --reproducible -w+all
[osabi abc]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3
[osabi 9]]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 9
[osabi 300]]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 0x10]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3, 5]
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 1
[osabi 9]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 300]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 7]
%endif
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 2
[osabi 9]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 300]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 7]
%endif
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 3
[osabi 9]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 300]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 7]
%endif
nop
;;;; -f elf32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 0
[osabi 9]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 300]
%endif
nop
;;;; -f elf32 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 7]
%endif
nop
;;;; -f elf64 --reproducible -w+all
extern x
dw (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
dw (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
dw (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
dd (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
dd (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
dd (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
dq (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
dq (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
dq (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dq (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
db (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
db (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
db (seg x) - $
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
db (seg x) - $
;;;; -f elf64 --reproducible -w+all
extern x
jmp seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
jmp seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
jmp seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp seg x
;;;; -f elf64 --reproducible -w+all
extern x
call seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
call seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
call seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
call seg x
;;;; -f elf64 --reproducible -w+all
extern x
jmp short seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
jmp short seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
jmp short seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp short seg x
;;;; -f elf64 --reproducible -w+all
extern x
jne near seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
jne near seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
jne near seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jne near seg x
;;;; -f elf64 --reproducible -w+all
extern x
mov ax, seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
mov ax, seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
mov ax, seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov ax, seg x
;;;; -f elf64 --reproducible -w+all
extern x
mov eax, seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
mov eax, seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
mov eax, seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov eax, seg x
;;;; -f elf64 --reproducible -w+all
extern x
dd seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
dd seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
dd seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd seg x
;;;; -f elf64 --reproducible -w+all
extern x
dw seg x
;;;; -f elf64 --reproducible -w+all
extern x
bits 16
dw seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
dw seg x
;;;; -f elf64 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw seg x
;;;; -f elf64 --reproducible -w+all
absolute 5
resb 4
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
resb 4
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
db 1
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
db 1
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
resb 4
db 1
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
resb 4
db 1
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
mov eax, 1
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
mov eax, 1
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
x: resd 1
section .text
dd x
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
x: resd 1
section .text
dd x
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
dd $
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
dd $
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
resb 4
align 8
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
resb 4
align 8
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
dq 1.5
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
dq 1.5
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
times 3 resw 2
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
times 3 resw 2
section .data
db 1
;;;; -f elf64 --reproducible -w+all
absolute 5
incbin "case.asm", 0, 2
;;;; -f elf64 --reproducible -w+all
section .text
nop
absolute 5
incbin "case.asm", 0, 2
section .data
db 1
;;;; -f elf64 --reproducible -w+all
[osabi ]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 255]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 256]
nop
;;;; -f elf64 --reproducible -w+all
[osabi -1]
nop
;;;; -f elf64 --reproducible -w+all
[osabi abc]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3
[osabi 9]]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 9
[osabi 300]]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 0x10]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3, 5]
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 1
[osabi 9]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 300]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 7]
%endif
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 2
[osabi 9]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 300]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 7]
%endif
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 3
[osabi 9]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 300]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 7]
%endif
nop
;;;; -f elf64 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 0
[osabi 9]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 300]
%endif
nop
;;;; -f elf64 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 7]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
extern x
dw (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
dw (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
dw (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
dd (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
dd (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
dd (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
dq (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
dq (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
dq (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dq (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
db (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
db (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
db (seg x) - $
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
db (seg x) - $
;;;; -f elfx32 --reproducible -w+all
extern x
jmp seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
jmp seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
jmp seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp seg x
;;;; -f elfx32 --reproducible -w+all
extern x
call seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
call seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
call seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
call seg x
;;;; -f elfx32 --reproducible -w+all
extern x
jmp short seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
jmp short seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
jmp short seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jmp short seg x
;;;; -f elfx32 --reproducible -w+all
extern x
jne near seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
jne near seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
jne near seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
jne near seg x
;;;; -f elfx32 --reproducible -w+all
extern x
mov ax, seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
mov ax, seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
mov ax, seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov ax, seg x
;;;; -f elfx32 --reproducible -w+all
extern x
mov eax, seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
mov eax, seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
mov eax, seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
mov eax, seg x
;;;; -f elfx32 --reproducible -w+all
extern x
dd seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
dd seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
dd seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dd seg x
;;;; -f elfx32 --reproducible -w+all
extern x
dw seg x
;;;; -f elfx32 --reproducible -w+all
extern x
bits 16
dw seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
dw seg x
;;;; -f elfx32 --reproducible -w+all
section .data
x: dd 1
section .text
bits 16
dw seg x
;;;; -f elfx32 --reproducible -w+all
absolute 5
resb 4
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
db 1
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
db 1
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
resb 4
db 1
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
db 1
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
mov eax, 1
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
mov eax, 1
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
x: resd 1
section .text
dd x
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
x: resd 1
section .text
dd x
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
dd $
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
dd $
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
resb 4
align 8
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
resb 4
align 8
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
dq 1.5
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
dq 1.5
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
times 3 resw 2
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
times 3 resw 2
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
absolute 5
incbin "case.asm", 0, 2
;;;; -f elfx32 --reproducible -w+all
section .text
nop
absolute 5
incbin "case.asm", 0, 2
section .data
db 1
;;;; -f elfx32 --reproducible -w+all
[osabi ]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 255]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 256]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi -1]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi abc]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3
[osabi 9]]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 9
[osabi 300]]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 0x10]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3, 5]
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 1
[osabi 9]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 300]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 1
[osabi 7]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 2
[osabi 9]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 300]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 2
[osabi 7]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 3
[osabi 9]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 300]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 3
[osabi 7]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
[osabi 3]
%if __?PASS?__ == 0
[osabi 9]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 300]
%endif
nop
;;;; -f elfx32 --reproducible -w+all
%if __?PASS?__ == 0
[osabi 7]
%endif
nop
;;;; -f ieee --reproducible -w+all
extern e1
segment a
..start: db 1
dd e1, e1
dw e1 wrt a
;;;; -f ieee --reproducible -w+all
extern e1
segment a
..start: db 1
segment b use32
db 2
dd e1, e1
jmp e1
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
segment a
..start: db 1
dd e1, e254
dw e254 wrt a
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
segment a
..start: db 1
segment b use32
db 2
dd e254, e253
jmp e254
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
segment a
..start: db 1
dd e1, e255
dw e255 wrt a
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
segment a
..start: db 1
segment b use32
db 2
dd e255, e254
jmp e255
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
extern e256
segment a
..start: db 1
dd e1, e256
dw e256 wrt a
;;;; -f ieee --reproducible -w+all
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
extern e256
segment a
..start: db 1
segment b use32
db 2
dd e256, e255
jmp e256
;;;; -f ieee --reproducible -w+all
segment a public
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a private
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a common
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a PUBLIC
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a private public
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a public private
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a common public
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a other
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a public use32
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
segment a use32 public align=16
..start: db 1
segment b
db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt x
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt a
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt b
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dd x wrt b
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw e wrt a
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw e wrt e
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw e wrt x
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt 5
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt 0xb800
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw a wrt a
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw a wrt b
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw x wrt seg y
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
jmp x wrt b
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
jmp word x wrt x
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
mov ax, y wrt b
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw 5 wrt a
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw seg x
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw seg y
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
extern e
segment a
..start: db 1
x: db 1
dw seg e
segment b
y: db 2
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
x equ 5
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
x equ 5
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
x equ 5
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
x equ 0xb800:5
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
x equ 0xb800:5
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
x equ 0xb800:5
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
x equ 0:5
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
x equ 0:5
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
x equ 0:5
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
x equ 0x7fff:0x1234
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
x equ 0x7fff:0x1234
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
x equ 0x7fff:0x1234
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
absolute 0x500
x: resb 1
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
absolute 0x500
x: resb 1
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
absolute 0x500
x: resb 1
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
absolute 0xb800:5
x: resb 1
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
absolute 0xb800:5
x: resb 1
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
absolute 0xb800:5
x: resb 1
;;;; -f ieee --reproducible -w+all
global x
segment a
..start: db 1
dw x
x equ 0x4000:5
;;;; -f ieee --reproducible -w+all
global x
global y
segment a
..start: db 1
y: dw x, y
x equ 0x4000:5
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
dw x
mov ax, x
x equ 0x4000:5
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 1
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 1
db 2
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 2
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 2
db 2
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 4
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 4
db 2
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 16
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 16
db 2
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 256
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 256
db 2
;;;; -f ieee --reproducible -w+all
segment a align=4
..start: db 1
sectalign 512
db 2
segment b
db 3
;;;; -f ieee --reproducible -w+all
segment a align=16
..start: db 1
align 512
db 2
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 1020 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 1022 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 1023 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 1024 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 1025 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 2047 db 5
dd 0x01020304, x
x: db 6
;;;; -f ieee --reproducible -w+all
segment a
..start: db 1
times 2048 db 5
dd 0x01020304, x
x: db 6
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases 
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases 
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases 
a b
%aliases 
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases on
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases on
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases on
a b
%aliases on
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases off
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases off
a b
%aliases off
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases yes
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases yes
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases yes
a b
%aliases yes
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases no
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases no
a b
%aliases no
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases 1
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases 1
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases 1
a b
%aliases 1
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases 0
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases 0
a b
%aliases 0
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases x
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases x
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases x
a b
%aliases x
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases on off
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases on off
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases on off
a b
%aliases on off
%define a 7
a b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases yes 1
%ifdef a
db a
%endif
%define a 6
db b
;;;; -f bin -w+all
%define b 5
%defalias a b
%aliases off
%aliases yes 1
%undef a
%ifdef b
db b
%endif
;;;; -f bin -w+all -E
%define b 5
%defalias a b
%aliases yes 1
a b
%aliases yes 1
%define a 7
a b
;;;; -f bin -w+all
%iffile "one.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "one.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "one.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile 'one.inc'
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile 'one.inc'
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile 'one.inc'
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile one.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile one.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile one.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile <one.inc>
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile <one.inc>
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile <one.inc>
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "none.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "none.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "none.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile none.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile none.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile none.inc
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "dir/two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "dir/two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "dir/two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "two.inc"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "case.asm"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "case.asm"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "case.asm"
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "."
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "."
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "."
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile 
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile 
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile 
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile "one.inc" x
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile "one.inc" x
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile "one.inc" x
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%iffile `one.inc`
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all
%ifnfile `one.inc`
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
;;;; -f bin -w+all -Idir/
%iffile `one.inc`
db 1
%else
db 2
%endif
;;;+ one.inc
db 3
;;;+ dir/two.inc
db 4
