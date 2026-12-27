;;;; -f bin -w+all
cpu 386
bits 32
ibts eax, ebx
xbts eax, ebx
cpu 486
ibts eax, ebx
cpu 8086
bits 16
pop cs
cpu 186
pop cs
;;;; -f bin -w+all
bits 64
pcommit
ttdpbf16ps tmm1, tmm2, tmm3
tconjtfp16 tmm1, tmm2
;;;; -f bin -w+all
cpu 8086
bits 64
pcommit
;;;; -f bin
a equ 0x40000000:5
b equ 0x40000010:6
c equ 0x10:7
dw a, b, c
jmp a
;;;; --reproducible -f dbg
bits 32
x:
a equ x:5
b equ 5:x
c equ eax:5
d equ 5:eax
e equ 5:6
extern ext
f equ ext:5
g equ 5:ext
h equ 5 wrt x:6
i equ 5:6 wrt x
j equ [5]:6
k equ 5:[6]
l equ 5, 6
dd e
;;;; -f bin
absolute 5
a: resb 2
section .text
bits 16
x:
jmp 5:6
jmp a:x
call 0x10:x
call far x
;;;; --reproducible -f dbg
extern ext
absolute 5
a: resb 2
section .text
bits 16
x:
jmp 5:6
jmp 0x10:x
call seg x:x
call far x
call far ext
jmp seg ext:ext
dw seg x, seg ext
;;;; --reproducible -f obj
extern ext
segment one
bits 16
x:
jmp 5:6
jmp 0x10:x
call seg x:x
call far x
call far ext
jmp seg ext:ext
dw seg x, seg ext
segment two
call far x
;;;; -f bin
times 3 resb 2
times 2 rep resb 3
times 2 lock resw 3
times 2 a32 resb 5
o16 resb 4
times 0 resb 4
db 1
;;;; -f bin
times 3 nop
times 3 rep nop
times 2 resb 0
times 2 a32
db 1
;;;; --reproducible -f dbg -g
db 1
dw 1, 2
dd 1.5
dq 1.5
dt 1.5
do 1.5
dy ?
dz ?
db yword ?, 5
dw 2 dup (dword 1.5, 7)
db 2 dup (2 dup (qword 6), byte 5)
db 3 dup (yword ?)
db 0 dup (dword 5)
dd %(1, 2)
dw 'abc', 1
resb 5
resw 3
resd 2
resq 1
rest 1
reso 1
resy 2
resz 1
nop
;;;; --reproducible -g -f obj
segment one
a: db 1
b: dy ?
c: dd 2 dup (1.5, 7)
d: db 1, 2 dup (qword 6)
e: resy 2
f: resz 1
g: dd %()
;;;; --reproducible -f elf32 -w+all
extern ext
dq ext, 5, ext
dq $
x: mov eax, ext
dq x
;;;; --reproducible -f elf64 -w+all
extern ext
x: dd ext
dq ext
;;;; --reproducible -f win32 -w+all
extern ext
dq ext, x
x: dd ext
;;;; -f bin
incbin "a.bin"
incbin "b.bin"
incbin "a.bin"
incbin "b.bin", 1
times 2 incbin "a.bin"
incbin "a.bin"
db 1
;;;+ a.bin
first
;;;+ b.bin
the second
;;;; -f bin -Lt
times 2 incbin "a.bin"
incbin "a.bin"
times 3 db 1
times 2 incbin "a.bin", 100
db 1
;;;+ a.bin
first
;;;; -f bin -Lc
times 2 incbin "a.bin"
incbin "a.bin"
times 3 db 1
;;;+ a.bin
first
;;;; -f bin -Lp
x: jmp y
db 1, 2
times 3 nop
times 2 db 5
y: dw x
resb 3
align 8
;;;; -f bin -Lpm
%macro m 1
db %1
nop
%endmacro
m 5
jmp short $
;;;; -f bin
db 0 dup (1), 5
db 3 dup (0 dup (2), 1)
db 5
;;;; -f bin -Lp
x: jmp y
db 1, 2
times 3 nop
y: dw x
foo bar
db 3
;;;; -f bin
x: jmp y
db 1, 2
times 3 nop
y: dw x
foo bar
db 3
;;;; -f bin -Lp
nop
x equ y
times z db 1
db 5
;;;; --reproducible -f elf32
extern ext
nop
dt ext
;;;; --reproducible -f dbg
a equ 5:6
b equ 5
c equ 0x40000001:6
dw a, b, c
;;;; --reproducible -f ieee
segment low absolute=0x40
x: resb 2
segment zero absolute=0
y: resb 2
segment one
bits 16
..start:
call far x
call far y
