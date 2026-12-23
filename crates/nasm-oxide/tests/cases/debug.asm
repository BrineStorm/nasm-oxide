;;;; --reproducible -f elf32 -g

;;;; --reproducible -f elf32 -g -F stabs

;;;; --reproducible -f elf64 -g

;;;; --reproducible -f elf64 -g -F stabs

;;;; --reproducible -f elfx32 -g

;;;; --reproducible -f win32 -g

;;;; --reproducible -f win64 -g

;;;; --reproducible -f macho32 -g

;;;; --reproducible -f macho64 -g

;;;; --reproducible -f elf32 -g
nop
;;;; --reproducible -f elf32 -g -F stabs
nop
;;;; --reproducible -f elf64 -g
nop
;;;; --reproducible -f elf64 -g -F stabs
nop
;;;; --reproducible -f elfx32 -g
nop
;;;; --reproducible -f win32 -g
nop
;;;; --reproducible -f win64 -g
nop
;;;; --reproducible -f macho32 -g
nop
;;;; --reproducible -f macho64 -g
nop
;;;; --reproducible -f elf32 -g
x: nop
;;;; --reproducible -f elf32 -g -F stabs
x: nop
;;;; --reproducible -f elf64 -g
x: nop
;;;; --reproducible -f elf64 -g -F stabs
x: nop
;;;; --reproducible -f elfx32 -g
x: nop
;;;; --reproducible -f win32 -g
x: nop
;;;; --reproducible -f win64 -g
x: nop
;;;; --reproducible -f macho32 -g
x: nop
;;;; --reproducible -f macho64 -g
x: nop
;;;; --reproducible -f elf32 -g
nop


nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop


nop
ret
;;;; --reproducible -f elf64 -g
nop


nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop


nop
ret
;;;; --reproducible -f elfx32 -g
nop


nop
ret
;;;; --reproducible -f win32 -g
nop


nop
ret
;;;; --reproducible -f win64 -g
nop


nop
ret
;;;; --reproducible -f macho32 -g
nop


nop
ret
;;;; --reproducible -f macho64 -g
nop


nop
ret
;;;; --reproducible -f elf32 -g
db 1
;;;; --reproducible -f elf32 -g -F stabs
db 1
;;;; --reproducible -f elf64 -g
db 1
;;;; --reproducible -f elf64 -g -F stabs
db 1
;;;; --reproducible -f elfx32 -g
db 1
;;;; --reproducible -f win32 -g
db 1
;;;; --reproducible -f win64 -g
db 1
;;;; --reproducible -f macho32 -g
db 1
;;;; --reproducible -f macho64 -g
db 1
;;;; --reproducible -f elf32 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f elf32 -g -F stabs
[section .data]
db 1
x: db 2
;;;; --reproducible -f elf64 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f elf64 -g -F stabs
[section .data]
db 1
x: db 2
;;;; --reproducible -f elfx32 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f win32 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f win64 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f macho32 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f macho64 -g
[section .data]
db 1
x: db 2
;;;; --reproducible -f elf32 -g
[section .bss]
x: resb 4
;;;; --reproducible -f elf32 -g -F stabs
[section .bss]
x: resb 4
;;;; --reproducible -f elf64 -g
[section .bss]
x: resb 4
;;;; --reproducible -f elf64 -g -F stabs
[section .bss]
x: resb 4
;;;; --reproducible -f elfx32 -g
[section .bss]
x: resb 4
;;;; --reproducible -f win32 -g
[section .bss]
x: resb 4
;;;; --reproducible -f win64 -g
[section .bss]
x: resb 4
;;;; --reproducible -f macho32 -g
[section .bss]
x: resb 4
;;;; --reproducible -f macho64 -g
[section .bss]
x: resb 4
;;;; --reproducible -f elf32 -g
[section .text]
resb 4
nop
;;;; --reproducible -f elf32 -g -F stabs
[section .text]
resb 4
nop
;;;; --reproducible -f elf64 -g
[section .text]
resb 4
nop
;;;; --reproducible -f elf64 -g -F stabs
[section .text]
resb 4
nop
;;;; --reproducible -f elfx32 -g
[section .text]
resb 4
nop
;;;; --reproducible -f win32 -g
[section .text]
resb 4
nop
;;;; --reproducible -f win64 -g
[section .text]
resb 4
nop
;;;; --reproducible -f macho32 -g
[section .text]
resb 4
nop
;;;; --reproducible -f macho64 -g
[section .text]
resb 4
nop
;;;; --reproducible -f elf32 -g -O0
nop
;;;; --reproducible -f elf32 -gdwarf
nop
;;;; --reproducible -f elf32 -g -F null
nop
;;;; --reproducible -f elf32 -gbogus
nop
;;;; --reproducible -f elf32 -F dwarf
nop
;;;; --reproducible -f elf32 -g -F stabs
nop
;;;; --reproducible -f elf32 -g -F cv8
nop
;;;; --reproducible -f elf32 -g -F dwarf2
nop
;;;; --reproducible -f elf32 -g -F dwarf3
nop
;;;; --reproducible -f elf32 -g -F dwarf4
nop
;;;; --reproducible -f elf32 -g -F dwarf5
nop
;;;; --reproducible -f elf32 -F bogus -g
nop
;;;; --reproducible -f elf32 -g -F DWARF
nop
;;;; --reproducible -f elf64 -g -O0
nop
;;;; --reproducible -f elf64 -gdwarf
nop
;;;; --reproducible -f elf64 -g -F null
nop
;;;; --reproducible -f elf64 -gbogus
nop
;;;; --reproducible -f elf64 -F dwarf
nop
;;;; --reproducible -f elf64 -g -F stabs
nop
;;;; --reproducible -f elf64 -g -F cv8
nop
;;;; --reproducible -f elf64 -g -F dwarf2
nop
;;;; --reproducible -f elf64 -g -F dwarf3
nop
;;;; --reproducible -f elf64 -g -F dwarf4
nop
;;;; --reproducible -f elf64 -g -F dwarf5
nop
;;;; --reproducible -f elf64 -F bogus -g
nop
;;;; --reproducible -f elf64 -g -F DWARF
nop
;;;; --reproducible -f elfx32 -g -O0
nop
;;;; --reproducible -f elfx32 -gdwarf
nop
;;;; --reproducible -f elfx32 -g -F null
nop
;;;; --reproducible -f elfx32 -gbogus
nop
;;;; --reproducible -f elfx32 -F dwarf
nop
;;;; --reproducible -f elfx32 -g -F stabs
nop
;;;; --reproducible -f elfx32 -g -F cv8
nop
;;;; --reproducible -f elfx32 -g -F dwarf2
nop
;;;; --reproducible -f elfx32 -g -F dwarf3
nop
;;;; --reproducible -f elfx32 -g -F dwarf4
nop
;;;; --reproducible -f elfx32 -g -F dwarf5
nop
;;;; --reproducible -f elfx32 -F bogus -g
nop
;;;; --reproducible -f elfx32 -g -F DWARF
nop
;;;; --reproducible -f win32 -g -O0
nop
;;;; --reproducible -f win32 -gdwarf
nop
;;;; --reproducible -f win32 -g -F null
nop
;;;; --reproducible -f win32 -gbogus
nop
;;;; --reproducible -f win32 -F dwarf
nop
;;;; --reproducible -f win32 -g -F stabs
nop
;;;; --reproducible -f win32 -g -F cv8
nop
;;;; --reproducible -f win32 -g -F dwarf2
nop
;;;; --reproducible -f win32 -g -F dwarf3
nop
;;;; --reproducible -f win32 -g -F dwarf4
nop
;;;; --reproducible -f win32 -g -F dwarf5
nop
;;;; --reproducible -f win32 -F bogus -g
nop
;;;; --reproducible -f win32 -g -F DWARF
nop
;;;; --reproducible -f win64 -g -O0
nop
;;;; --reproducible -f win64 -gdwarf
nop
;;;; --reproducible -f win64 -g -F null
nop
;;;; --reproducible -f win64 -gbogus
nop
;;;; --reproducible -f win64 -F dwarf
nop
;;;; --reproducible -f win64 -g -F stabs
nop
;;;; --reproducible -f win64 -g -F cv8
nop
;;;; --reproducible -f win64 -g -F dwarf2
nop
;;;; --reproducible -f win64 -g -F dwarf3
nop
;;;; --reproducible -f win64 -g -F dwarf4
nop
;;;; --reproducible -f win64 -g -F dwarf5
nop
;;;; --reproducible -f win64 -F bogus -g
nop
;;;; --reproducible -f win64 -g -F DWARF
nop
;;;; --reproducible -f macho32 -g -O0
nop
;;;; --reproducible -f macho32 -gdwarf
nop
;;;; --reproducible -f macho32 -g -F null
nop
;;;; --reproducible -f macho32 -gbogus
nop
;;;; --reproducible -f macho32 -F dwarf
nop
;;;; --reproducible -f macho32 -g -F stabs
nop
;;;; --reproducible -f macho32 -g -F cv8
nop
;;;; --reproducible -f macho32 -g -F dwarf2
nop
;;;; --reproducible -f macho32 -g -F dwarf3
nop
;;;; --reproducible -f macho32 -g -F dwarf4
nop
;;;; --reproducible -f macho32 -g -F dwarf5
nop
;;;; --reproducible -f macho32 -F bogus -g
nop
;;;; --reproducible -f macho32 -g -F DWARF
nop
;;;; --reproducible -f macho64 -g -O0
nop
;;;; --reproducible -f macho64 -gdwarf
nop
;;;; --reproducible -f macho64 -g -F null
nop
;;;; --reproducible -f macho64 -gbogus
nop
;;;; --reproducible -f macho64 -F dwarf
nop
;;;; --reproducible -f macho64 -g -F stabs
nop
;;;; --reproducible -f macho64 -g -F cv8
nop
;;;; --reproducible -f macho64 -g -F dwarf2
nop
;;;; --reproducible -f macho64 -g -F dwarf3
nop
;;;; --reproducible -f macho64 -g -F dwarf4
nop
;;;; --reproducible -f macho64 -g -F dwarf5
nop
;;;; --reproducible -f macho64 -F bogus -g
nop
;;;; --reproducible -f macho64 -g -F DWARF
nop
;;;; --reproducible -f bin -g
nop
;;;; --reproducible -f coff -g
nop
;;;; --reproducible -f ith -g
nop
;;;; --reproducible -f srec -g
nop
;;;; --reproducible -f elf32 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf32 -g -F stabs
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g -F stabs
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elfx32 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f win32 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f win64 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f macho32 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f macho64 -g
extern e
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf32 -g
extern e
global g,h:data 4
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf32 -g -F stabs
extern e
global g,h:data 4
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g
extern e
global g,h:data 4
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g -F stabs
extern e
global g,h:data 4
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elfx32 -g
extern e
global g,h:data 4
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf32 -g
extern e
global l2:function
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf32 -g -F stabs
extern e
global l2:function
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g
extern e
global l2:function
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g -F stabs
extern e
global l2:function
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elfx32 -g
extern e
global l2:function
global g,h
common cc 8
static s
absv equ 5
[section .data]
h: dd 1
d: dq 2
ld: dw 3
[section .bss]
b: resb 4
r: resd 2
[section .text]
g: nop
.l: call e
s: jmp g
l2: mov eax,5
dd 7
mov eax,1
ret
[section .data]
db 5
[section .text]
nop
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: db 1
y:
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dw 1
y:
dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 1
y:
dd 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dq 1
y:
dq 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dt 1.0
y:
dt 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: do 1.0
y:
do 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dy 1.0
y:
dy 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dz 1.0
y:
dz 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 1.0
y:
dd 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dq 1.0
y:
dq 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dw 1.0
y:
dw 1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: db "abc"
y:
db "abc"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 1,2,3
y:
dd 1,2,3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: db 1
dw 2
dd 3
y:
db 1
dw 2
dd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resb 1
y:
resb 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resw 2
y:
resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resd 3
y:
resd 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resq 4
y:
resq 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: rest 5
y:
rest 5
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: reso 6
y:
reso 6
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resy 7
y:
resy 7
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: resz 8
y:
resz 8
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: times 5 dw 1
y:
times 5 dw 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: times 3 resw 2
y:
times 3 resw 2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: incbin "a.bin"
y:
incbin "a.bin"
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd x
y:
dd x
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: db 1,2
db 3
y:
db 1,2
db 3
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: nop
y:
nop
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: nop
db 1
y:
nop
db 1
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: align 4
y:
align 4
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: 
y:

;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 1.0,2
y:
dd 1.0,2
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 2,1.0
y:
dd 2,1.0
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: db ?
y:
db ?
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dw 5 dup (?)
y:
dw 5 dup (?)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dd 4 dup (1,2)
y:
dd 4 dup (1,2)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .data]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .data]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .data]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .bss]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .bss]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .bss]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g -F stabs
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf64 -g -F stabs
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elfx32 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f win32 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f win64 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f macho32 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f macho64 -g
global x
[section .text]
x: dq 3 dup (1.0)
y:
dq 3 dup (1.0)
;;;+ a.bin
hello world
;;;; --reproducible -f elf32 -g
nop

nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop

nop
ret
;;;; --reproducible -f elf64 -g
nop

nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop

nop
ret
;;;; --reproducible -f elfx32 -g
nop

nop
ret
;;;; --reproducible -f win32 -g
nop

nop
ret
;;;; --reproducible -f win64 -g
nop

nop
ret
;;;; --reproducible -f macho32 -g
nop

nop
ret
;;;; --reproducible -f macho64 -g
nop

nop
ret
;;;; --reproducible -f elf32 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 1 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 1 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 1 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 999+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop


nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop


nop
ret
;;;; --reproducible -f elf64 -g
nop


nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop


nop
ret
;;;; --reproducible -f elfx32 -g
nop


nop
ret
;;;; --reproducible -f win32 -g
nop


nop
ret
;;;; --reproducible -f win64 -g
nop


nop
ret
;;;; --reproducible -f macho32 -g
nop


nop
ret
;;;; --reproducible -f macho64 -g
nop


nop
ret
;;;; --reproducible -f elf32 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 2 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 2 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 2 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 998+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop



nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop



nop
ret
;;;; --reproducible -f elf64 -g
nop



nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop



nop
ret
;;;; --reproducible -f elfx32 -g
nop



nop
ret
;;;; --reproducible -f win32 -g
nop



nop
ret
;;;; --reproducible -f win64 -g
nop



nop
ret
;;;; --reproducible -f macho32 -g
nop



nop
ret
;;;; --reproducible -f macho64 -g
nop



nop
ret
;;;; --reproducible -f elf32 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 3 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 3 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 3 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 997+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop




nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop




nop
ret
;;;; --reproducible -f elf64 -g
nop




nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop




nop
ret
;;;; --reproducible -f elfx32 -g
nop




nop
ret
;;;; --reproducible -f win32 -g
nop




nop
ret
;;;; --reproducible -f win64 -g
nop




nop
ret
;;;; --reproducible -f macho32 -g
nop




nop
ret
;;;; --reproducible -f macho64 -g
nop




nop
ret
;;;; --reproducible -f elf32 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 4 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 4 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 4 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 996+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop





nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop





nop
ret
;;;; --reproducible -f elf64 -g
nop





nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop





nop
ret
;;;; --reproducible -f elfx32 -g
nop





nop
ret
;;;; --reproducible -f win32 -g
nop





nop
ret
;;;; --reproducible -f win64 -g
nop





nop
ret
;;;; --reproducible -f macho32 -g
nop





nop
ret
;;;; --reproducible -f macho64 -g
nop





nop
ret
;;;; --reproducible -f elf32 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 5 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 5 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 5 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 995+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop








nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop








nop
ret
;;;; --reproducible -f elf64 -g
nop








nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop








nop
ret
;;;; --reproducible -f elfx32 -g
nop








nop
ret
;;;; --reproducible -f win32 -g
nop








nop
ret
;;;; --reproducible -f win64 -g
nop








nop
ret
;;;; --reproducible -f macho32 -g
nop








nop
ret
;;;; --reproducible -f macho64 -g
nop








nop
ret
;;;; --reproducible -f elf32 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 8 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 8 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 8 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 992+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop









nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop









nop
ret
;;;; --reproducible -f elf64 -g
nop









nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop









nop
ret
;;;; --reproducible -f elfx32 -g
nop









nop
ret
;;;; --reproducible -f win32 -g
nop









nop
ret
;;;; --reproducible -f win64 -g
nop









nop
ret
;;;; --reproducible -f macho32 -g
nop









nop
ret
;;;; --reproducible -f macho64 -g
nop









nop
ret
;;;; --reproducible -f elf32 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 9 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 9 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 9 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 991+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop










nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop










nop
ret
;;;; --reproducible -f elf64 -g
nop










nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop










nop
ret
;;;; --reproducible -f elfx32 -g
nop










nop
ret
;;;; --reproducible -f win32 -g
nop










nop
ret
;;;; --reproducible -f win64 -g
nop










nop
ret
;;;; --reproducible -f macho32 -g
nop










nop
ret
;;;; --reproducible -f macho64 -g
nop










nop
ret
;;;; --reproducible -f elf32 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 10 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 10 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 10 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 990+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop











nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop











nop
ret
;;;; --reproducible -f elf64 -g
nop











nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop











nop
ret
;;;; --reproducible -f elfx32 -g
nop











nop
ret
;;;; --reproducible -f win32 -g
nop











nop
ret
;;;; --reproducible -f win64 -g
nop











nop
ret
;;;; --reproducible -f macho32 -g
nop











nop
ret
;;;; --reproducible -f macho64 -g
nop











nop
ret
;;;; --reproducible -f elf32 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 11 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 11 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 11 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 989+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop












nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop












nop
ret
;;;; --reproducible -f elf64 -g
nop












nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop












nop
ret
;;;; --reproducible -f elfx32 -g
nop












nop
ret
;;;; --reproducible -f win32 -g
nop












nop
ret
;;;; --reproducible -f win64 -g
nop












nop
ret
;;;; --reproducible -f macho32 -g
nop












nop
ret
;;;; --reproducible -f macho64 -g
nop












nop
ret
;;;; --reproducible -f elf32 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 12 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 12 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 12 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 988+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop













nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop













nop
ret
;;;; --reproducible -f elf64 -g
nop













nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop













nop
ret
;;;; --reproducible -f elfx32 -g
nop













nop
ret
;;;; --reproducible -f win32 -g
nop













nop
ret
;;;; --reproducible -f win64 -g
nop













nop
ret
;;;; --reproducible -f macho32 -g
nop













nop
ret
;;;; --reproducible -f macho64 -g
nop













nop
ret
;;;; --reproducible -f elf32 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 13 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 13 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 13 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 987+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop














nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop














nop
ret
;;;; --reproducible -f elf64 -g
nop














nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop














nop
ret
;;;; --reproducible -f elfx32 -g
nop














nop
ret
;;;; --reproducible -f win32 -g
nop














nop
ret
;;;; --reproducible -f win64 -g
nop














nop
ret
;;;; --reproducible -f macho32 -g
nop














nop
ret
;;;; --reproducible -f macho64 -g
nop














nop
ret
;;;; --reproducible -f elf32 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 14 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 14 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 14 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 986+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop















nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop















nop
ret
;;;; --reproducible -f elf64 -g
nop















nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop















nop
ret
;;;; --reproducible -f elfx32 -g
nop















nop
ret
;;;; --reproducible -f win32 -g
nop















nop
ret
;;;; --reproducible -f win64 -g
nop















nop
ret
;;;; --reproducible -f macho32 -g
nop















nop
ret
;;;; --reproducible -f macho64 -g
nop















nop
ret
;;;; --reproducible -f elf32 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 15 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 15 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 15 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 985+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop
















nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
















nop
ret
;;;; --reproducible -f elf64 -g
nop
















nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
















nop
ret
;;;; --reproducible -f elfx32 -g
nop
















nop
ret
;;;; --reproducible -f win32 -g
nop
















nop
ret
;;;; --reproducible -f win64 -g
nop
















nop
ret
;;;; --reproducible -f macho32 -g
nop
















nop
ret
;;;; --reproducible -f macho64 -g
nop
















nop
ret
;;;; --reproducible -f elf32 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 16 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 16 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 16 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 984+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop

















nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop

















nop
ret
;;;; --reproducible -f elf64 -g
nop

















nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop

















nop
ret
;;;; --reproducible -f elfx32 -g
nop

















nop
ret
;;;; --reproducible -f win32 -g
nop

















nop
ret
;;;; --reproducible -f win64 -g
nop

















nop
ret
;;;; --reproducible -f macho32 -g
nop

















nop
ret
;;;; --reproducible -f macho64 -g
nop

















nop
ret
;;;; --reproducible -f elf32 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 17 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 17 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 17 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 983+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop































































nop
ret
;;;; --reproducible -f elf64 -g
nop































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop































































nop
ret
;;;; --reproducible -f elfx32 -g
nop































































nop
ret
;;;; --reproducible -f win32 -g
nop































































nop
ret
;;;; --reproducible -f win64 -g
nop































































nop
ret
;;;; --reproducible -f macho32 -g
nop































































nop
ret
;;;; --reproducible -f macho64 -g
nop































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 63 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 63 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 63 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 937+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop
































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
































































nop
ret
;;;; --reproducible -f elf64 -g
nop
































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
































































nop
ret
;;;; --reproducible -f elfx32 -g
nop
































































nop
ret
;;;; --reproducible -f win32 -g
nop
































































nop
ret
;;;; --reproducible -f win64 -g
nop
































































nop
ret
;;;; --reproducible -f macho32 -g
nop
































































nop
ret
;;;; --reproducible -f macho64 -g
nop
































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 64 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 64 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 64 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 936+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop

































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop

































































nop
ret
;;;; --reproducible -f elf64 -g
nop

































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop

































































nop
ret
;;;; --reproducible -f elfx32 -g
nop

































































nop
ret
;;;; --reproducible -f win32 -g
nop

































































nop
ret
;;;; --reproducible -f win64 -g
nop

































































nop
ret
;;;; --reproducible -f macho32 -g
nop

































































nop
ret
;;;; --reproducible -f macho64 -g
nop

































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 65 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 65 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 65 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 935+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop































































































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop































































































































nop
ret
;;;; --reproducible -f elf64 -g
nop































































































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop































































































































nop
ret
;;;; --reproducible -f elfx32 -g
nop































































































































nop
ret
;;;; --reproducible -f win32 -g
nop































































































































nop
ret
;;;; --reproducible -f win64 -g
nop































































































































nop
ret
;;;; --reproducible -f macho32 -g
nop































































































































nop
ret
;;;; --reproducible -f macho64 -g
nop































































































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 127 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 127 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 127 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 873+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop
































































































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
































































































































nop
ret
;;;; --reproducible -f elf64 -g
nop
































































































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
































































































































nop
ret
;;;; --reproducible -f elfx32 -g
nop
































































































































nop
ret
;;;; --reproducible -f win32 -g
nop
































































































































nop
ret
;;;; --reproducible -f win64 -g
nop
































































































































nop
ret
;;;; --reproducible -f macho32 -g
nop
































































































































nop
ret
;;;; --reproducible -f macho64 -g
nop
































































































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 128 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 128 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 128 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 872+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop

































































































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop

































































































































nop
ret
;;;; --reproducible -f elf64 -g
nop

































































































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop

































































































































nop
ret
;;;; --reproducible -f elfx32 -g
nop

































































































































nop
ret
;;;; --reproducible -f win32 -g
nop

































































































































nop
ret
;;;; --reproducible -f win64 -g
nop

































































































































nop
ret
;;;; --reproducible -f macho32 -g
nop

































































































































nop
ret
;;;; --reproducible -f macho64 -g
nop

































































































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 129 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 129 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 129 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 871+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f elf64 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f elfx32 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f win32 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f win64 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f macho32 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f macho64 -g
nop












































































































































































































































































































nop
ret
;;;; --reproducible -f elf32 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
nop
times 300 nop
nop
ret
;;;; --reproducible -f elf64 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
nop
times 300 nop
nop
ret
;;;; --reproducible -f elfx32 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f win32 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f win64 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f macho32 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f macho64 -g
nop
times 300 nop
nop
ret
;;;; --reproducible -f elf32 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g -F stabs
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f elf64 -g -F stabs
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f elfx32 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f win32 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f win64 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f macho32 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f macho64 -g
%line 1000+1 case.asm
nop
%line 700+1 case.asm
nop
ret
;;;; --reproducible -f elf32 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f elf32 -g -F stabs
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f elf64 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f elf64 -g -F stabs
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f elfx32 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f win32 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f win64 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f macho32 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f macho64 -g
%line 100000+0 case.asm
nop
nop
%line 2147483647+1 case.asm
nop
nop
%line 0+0 case.asm
nop
%line 5+1 case.asm
nop
;;;; --reproducible -f elf32 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 250 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 255 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 256 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 4000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 40000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g -F stabs
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf64 -g -F stabs
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elfx32 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win32 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f win64 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho32 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f macho64 -g
nop
times 70000 nop
nop
[section .data]
times 3 db 1
;;;; --reproducible -f elf32 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g -F stabs
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g -F stabs
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elfx32 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win32 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win64 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho32 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho64 -g
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g -F stabs
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g -F stabs
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elfx32 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win32 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win64 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho32 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho64 -g
nop
%include "a.inc"
nop
%include "./sub/../sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f elf32 -g -F stabs
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f elf64 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f elf64 -g -F stabs
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f elfx32 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f win32 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f win64 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f macho32 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f macho64 -g
%include "a.inc"
;;;+ a.inc
nop
x: nop
;;;; --reproducible -f elf32 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f elf32 -g -F stabs
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f elf64 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f elf64 -g -F stabs
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f elfx32 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f win32 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f win64 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f macho32 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f macho64 -g
%include "a.inc"
nop
;;;+ a.inc
x equ 1
;;;; --reproducible -f elf32 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f elf32 -g -F stabs
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f elf64 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f elf64 -g -F stabs
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f elfx32 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f win32 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f win64 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f macho32 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f macho64 -g
%include "a.inc"
[section .data]
db 1
;;;+ a.inc
nop
;;;; --reproducible -f elf32 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf64 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elfx32 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elfx32 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win32 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win32 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win64 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f win64 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho32 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho32 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho64 -g -I sub/
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f macho64 -g -P a.inc
nop
%include "a.inc"
nop
%include "sub/b.inc"
ret
%include "a.inc"
;;;+ a.inc
nop
ret
;;;+ sub/b.inc
nop
call $
;;;; --reproducible -f elf32 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f elf32 -g -F stabs
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f elf64 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f elf64 -g -F stabs
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f elfx32 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f win32 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f win64 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f macho32 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f macho64 -g
%include "sub/a.inc"
%include "sub/b.inc"
%include "s2/a.inc"
%include "s2/deep/a.inc"
;;;+ sub/a.inc
nop
;;;+ sub/b.inc
nop
;;;+ s2/a.inc
nop
;;;+ s2/deep/a.inc
nop
;;;; --reproducible -f elf64 -g
%include "f0.inc"
%include "f1.inc"
%include "f2.inc"
%include "f3.inc"
%include "f4.inc"
%include "f5.inc"
%include "f6.inc"
%include "f7.inc"
%include "f8.inc"
%include "f9.inc"
%include "f10.inc"
%include "f11.inc"
%include "f12.inc"
%include "f13.inc"
%include "f14.inc"
%include "f15.inc"
%include "f16.inc"
%include "f17.inc"
%include "f18.inc"
%include "f19.inc"
%include "f20.inc"
%include "f21.inc"
%include "f22.inc"
%include "f23.inc"
%include "f24.inc"
%include "f25.inc"
%include "f26.inc"
%include "f27.inc"
%include "f28.inc"
%include "f29.inc"
%include "f30.inc"
%include "f31.inc"
%include "f32.inc"
%include "f33.inc"
%include "f34.inc"
%include "f35.inc"
%include "f36.inc"
%include "f37.inc"
%include "f38.inc"
%include "f39.inc"
%include "f40.inc"
%include "f41.inc"
%include "f42.inc"
%include "f43.inc"
%include "f44.inc"
%include "f45.inc"
%include "f46.inc"
%include "f47.inc"
%include "f48.inc"
%include "f49.inc"
%include "f50.inc"
%include "f51.inc"
%include "f52.inc"
%include "f53.inc"
%include "f54.inc"
%include "f55.inc"
%include "f56.inc"
%include "f57.inc"
%include "f58.inc"
%include "f59.inc"
%include "f60.inc"
%include "f61.inc"
%include "f62.inc"
%include "f63.inc"
%include "f64.inc"
%include "f65.inc"
%include "f66.inc"
%include "f67.inc"
%include "f68.inc"
%include "f69.inc"
%include "f70.inc"
%include "f71.inc"
%include "f72.inc"
%include "f73.inc"
%include "f74.inc"
%include "f75.inc"
%include "f76.inc"
%include "f77.inc"
%include "f78.inc"
%include "f79.inc"
%include "f80.inc"
%include "f81.inc"
%include "f82.inc"
%include "f83.inc"
%include "f84.inc"
%include "f85.inc"
%include "f86.inc"
%include "f87.inc"
%include "f88.inc"
%include "f89.inc"
%include "f90.inc"
%include "f91.inc"
%include "f92.inc"
%include "f93.inc"
%include "f94.inc"
%include "f95.inc"
%include "f96.inc"
%include "f97.inc"
%include "f98.inc"
%include "f99.inc"
%include "f100.inc"
%include "f101.inc"
%include "f102.inc"
%include "f103.inc"
%include "f104.inc"
%include "f105.inc"
%include "f106.inc"
%include "f107.inc"
%include "f108.inc"
%include "f109.inc"
%include "f110.inc"
%include "f111.inc"
%include "f112.inc"
%include "f113.inc"
%include "f114.inc"
%include "f115.inc"
%include "f116.inc"
%include "f117.inc"
%include "f118.inc"
%include "f119.inc"
%include "f120.inc"
%include "f121.inc"
%include "f122.inc"
%include "f123.inc"
%include "f124.inc"
%include "f125.inc"
%include "f126.inc"
%include "f127.inc"
%include "f128.inc"
%include "f129.inc"
%include "f130.inc"
%include "f131.inc"
%include "f132.inc"
%include "f133.inc"
%include "f134.inc"
%include "f135.inc"
%include "f136.inc"
%include "f137.inc"
%include "f138.inc"
%include "f139.inc"
;;;+ f0.inc
nop
;;;+ f1.inc
nop
;;;+ f2.inc
nop
;;;+ f3.inc
nop
;;;+ f4.inc
nop
;;;+ f5.inc
nop
;;;+ f6.inc
nop
;;;+ f7.inc
nop
;;;+ f8.inc
nop
;;;+ f9.inc
nop
;;;+ f10.inc
nop
;;;+ f11.inc
nop
;;;+ f12.inc
nop
;;;+ f13.inc
nop
;;;+ f14.inc
nop
;;;+ f15.inc
nop
;;;+ f16.inc
nop
;;;+ f17.inc
nop
;;;+ f18.inc
nop
;;;+ f19.inc
nop
;;;+ f20.inc
nop
;;;+ f21.inc
nop
;;;+ f22.inc
nop
;;;+ f23.inc
nop
;;;+ f24.inc
nop
;;;+ f25.inc
nop
;;;+ f26.inc
nop
;;;+ f27.inc
nop
;;;+ f28.inc
nop
;;;+ f29.inc
nop
;;;+ f30.inc
nop
;;;+ f31.inc
nop
;;;+ f32.inc
nop
;;;+ f33.inc
nop
;;;+ f34.inc
nop
;;;+ f35.inc
nop
;;;+ f36.inc
nop
;;;+ f37.inc
nop
;;;+ f38.inc
nop
;;;+ f39.inc
nop
;;;+ f40.inc
nop
;;;+ f41.inc
nop
;;;+ f42.inc
nop
;;;+ f43.inc
nop
;;;+ f44.inc
nop
;;;+ f45.inc
nop
;;;+ f46.inc
nop
;;;+ f47.inc
nop
;;;+ f48.inc
nop
;;;+ f49.inc
nop
;;;+ f50.inc
nop
;;;+ f51.inc
nop
;;;+ f52.inc
nop
;;;+ f53.inc
nop
;;;+ f54.inc
nop
;;;+ f55.inc
nop
;;;+ f56.inc
nop
;;;+ f57.inc
nop
;;;+ f58.inc
nop
;;;+ f59.inc
nop
;;;+ f60.inc
nop
;;;+ f61.inc
nop
;;;+ f62.inc
nop
;;;+ f63.inc
nop
;;;+ f64.inc
nop
;;;+ f65.inc
nop
;;;+ f66.inc
nop
;;;+ f67.inc
nop
;;;+ f68.inc
nop
;;;+ f69.inc
nop
;;;+ f70.inc
nop
;;;+ f71.inc
nop
;;;+ f72.inc
nop
;;;+ f73.inc
nop
;;;+ f74.inc
nop
;;;+ f75.inc
nop
;;;+ f76.inc
nop
;;;+ f77.inc
nop
;;;+ f78.inc
nop
;;;+ f79.inc
nop
;;;+ f80.inc
nop
;;;+ f81.inc
nop
;;;+ f82.inc
nop
;;;+ f83.inc
nop
;;;+ f84.inc
nop
;;;+ f85.inc
nop
;;;+ f86.inc
nop
;;;+ f87.inc
nop
;;;+ f88.inc
nop
;;;+ f89.inc
nop
;;;+ f90.inc
nop
;;;+ f91.inc
nop
;;;+ f92.inc
nop
;;;+ f93.inc
nop
;;;+ f94.inc
nop
;;;+ f95.inc
nop
;;;+ f96.inc
nop
;;;+ f97.inc
nop
;;;+ f98.inc
nop
;;;+ f99.inc
nop
;;;+ f100.inc
nop
;;;+ f101.inc
nop
;;;+ f102.inc
nop
;;;+ f103.inc
nop
;;;+ f104.inc
nop
;;;+ f105.inc
nop
;;;+ f106.inc
nop
;;;+ f107.inc
nop
;;;+ f108.inc
nop
;;;+ f109.inc
nop
;;;+ f110.inc
nop
;;;+ f111.inc
nop
;;;+ f112.inc
nop
;;;+ f113.inc
nop
;;;+ f114.inc
nop
;;;+ f115.inc
nop
;;;+ f116.inc
nop
;;;+ f117.inc
nop
;;;+ f118.inc
nop
;;;+ f119.inc
nop
;;;+ f120.inc
nop
;;;+ f121.inc
nop
;;;+ f122.inc
nop
;;;+ f123.inc
nop
;;;+ f124.inc
nop
;;;+ f125.inc
nop
;;;+ f126.inc
nop
;;;+ f127.inc
nop
;;;+ f128.inc
nop
;;;+ f129.inc
nop
;;;+ f130.inc
nop
;;;+ f131.inc
nop
;;;+ f132.inc
nop
;;;+ f133.inc
nop
;;;+ f134.inc
nop
;;;+ f135.inc
nop
;;;+ f136.inc
nop
;;;+ f137.inc
nop
;;;+ f138.inc
nop
;;;+ f139.inc
nop
;;;; --reproducible -f win64 -g
%include "f0.inc"
%include "f1.inc"
%include "f2.inc"
%include "f3.inc"
%include "f4.inc"
%include "f5.inc"
%include "f6.inc"
%include "f7.inc"
%include "f8.inc"
%include "f9.inc"
%include "f10.inc"
%include "f11.inc"
%include "f12.inc"
%include "f13.inc"
%include "f14.inc"
%include "f15.inc"
%include "f16.inc"
%include "f17.inc"
%include "f18.inc"
%include "f19.inc"
%include "f20.inc"
%include "f21.inc"
%include "f22.inc"
%include "f23.inc"
%include "f24.inc"
%include "f25.inc"
%include "f26.inc"
%include "f27.inc"
%include "f28.inc"
%include "f29.inc"
%include "f30.inc"
%include "f31.inc"
%include "f32.inc"
%include "f33.inc"
%include "f34.inc"
%include "f35.inc"
%include "f36.inc"
%include "f37.inc"
%include "f38.inc"
%include "f39.inc"
%include "f40.inc"
%include "f41.inc"
%include "f42.inc"
%include "f43.inc"
%include "f44.inc"
%include "f45.inc"
%include "f46.inc"
%include "f47.inc"
%include "f48.inc"
%include "f49.inc"
%include "f50.inc"
%include "f51.inc"
%include "f52.inc"
%include "f53.inc"
%include "f54.inc"
%include "f55.inc"
%include "f56.inc"
%include "f57.inc"
%include "f58.inc"
%include "f59.inc"
%include "f60.inc"
%include "f61.inc"
%include "f62.inc"
%include "f63.inc"
%include "f64.inc"
%include "f65.inc"
%include "f66.inc"
%include "f67.inc"
%include "f68.inc"
%include "f69.inc"
%include "f70.inc"
%include "f71.inc"
%include "f72.inc"
%include "f73.inc"
%include "f74.inc"
%include "f75.inc"
%include "f76.inc"
%include "f77.inc"
%include "f78.inc"
%include "f79.inc"
%include "f80.inc"
%include "f81.inc"
%include "f82.inc"
%include "f83.inc"
%include "f84.inc"
%include "f85.inc"
%include "f86.inc"
%include "f87.inc"
%include "f88.inc"
%include "f89.inc"
%include "f90.inc"
%include "f91.inc"
%include "f92.inc"
%include "f93.inc"
%include "f94.inc"
%include "f95.inc"
%include "f96.inc"
%include "f97.inc"
%include "f98.inc"
%include "f99.inc"
%include "f100.inc"
%include "f101.inc"
%include "f102.inc"
%include "f103.inc"
%include "f104.inc"
%include "f105.inc"
%include "f106.inc"
%include "f107.inc"
%include "f108.inc"
%include "f109.inc"
%include "f110.inc"
%include "f111.inc"
%include "f112.inc"
%include "f113.inc"
%include "f114.inc"
%include "f115.inc"
%include "f116.inc"
%include "f117.inc"
%include "f118.inc"
%include "f119.inc"
%include "f120.inc"
%include "f121.inc"
%include "f122.inc"
%include "f123.inc"
%include "f124.inc"
%include "f125.inc"
%include "f126.inc"
%include "f127.inc"
%include "f128.inc"
%include "f129.inc"
%include "f130.inc"
%include "f131.inc"
%include "f132.inc"
%include "f133.inc"
%include "f134.inc"
%include "f135.inc"
%include "f136.inc"
%include "f137.inc"
%include "f138.inc"
%include "f139.inc"
;;;+ f0.inc
nop
;;;+ f1.inc
nop
;;;+ f2.inc
nop
;;;+ f3.inc
nop
;;;+ f4.inc
nop
;;;+ f5.inc
nop
;;;+ f6.inc
nop
;;;+ f7.inc
nop
;;;+ f8.inc
nop
;;;+ f9.inc
nop
;;;+ f10.inc
nop
;;;+ f11.inc
nop
;;;+ f12.inc
nop
;;;+ f13.inc
nop
;;;+ f14.inc
nop
;;;+ f15.inc
nop
;;;+ f16.inc
nop
;;;+ f17.inc
nop
;;;+ f18.inc
nop
;;;+ f19.inc
nop
;;;+ f20.inc
nop
;;;+ f21.inc
nop
;;;+ f22.inc
nop
;;;+ f23.inc
nop
;;;+ f24.inc
nop
;;;+ f25.inc
nop
;;;+ f26.inc
nop
;;;+ f27.inc
nop
;;;+ f28.inc
nop
;;;+ f29.inc
nop
;;;+ f30.inc
nop
;;;+ f31.inc
nop
;;;+ f32.inc
nop
;;;+ f33.inc
nop
;;;+ f34.inc
nop
;;;+ f35.inc
nop
;;;+ f36.inc
nop
;;;+ f37.inc
nop
;;;+ f38.inc
nop
;;;+ f39.inc
nop
;;;+ f40.inc
nop
;;;+ f41.inc
nop
;;;+ f42.inc
nop
;;;+ f43.inc
nop
;;;+ f44.inc
nop
;;;+ f45.inc
nop
;;;+ f46.inc
nop
;;;+ f47.inc
nop
;;;+ f48.inc
nop
;;;+ f49.inc
nop
;;;+ f50.inc
nop
;;;+ f51.inc
nop
;;;+ f52.inc
nop
;;;+ f53.inc
nop
;;;+ f54.inc
nop
;;;+ f55.inc
nop
;;;+ f56.inc
nop
;;;+ f57.inc
nop
;;;+ f58.inc
nop
;;;+ f59.inc
nop
;;;+ f60.inc
nop
;;;+ f61.inc
nop
;;;+ f62.inc
nop
;;;+ f63.inc
nop
;;;+ f64.inc
nop
;;;+ f65.inc
nop
;;;+ f66.inc
nop
;;;+ f67.inc
nop
;;;+ f68.inc
nop
;;;+ f69.inc
nop
;;;+ f70.inc
nop
;;;+ f71.inc
nop
;;;+ f72.inc
nop
;;;+ f73.inc
nop
;;;+ f74.inc
nop
;;;+ f75.inc
nop
;;;+ f76.inc
nop
;;;+ f77.inc
nop
;;;+ f78.inc
nop
;;;+ f79.inc
nop
;;;+ f80.inc
nop
;;;+ f81.inc
nop
;;;+ f82.inc
nop
;;;+ f83.inc
nop
;;;+ f84.inc
nop
;;;+ f85.inc
nop
;;;+ f86.inc
nop
;;;+ f87.inc
nop
;;;+ f88.inc
nop
;;;+ f89.inc
nop
;;;+ f90.inc
nop
;;;+ f91.inc
nop
;;;+ f92.inc
nop
;;;+ f93.inc
nop
;;;+ f94.inc
nop
;;;+ f95.inc
nop
;;;+ f96.inc
nop
;;;+ f97.inc
nop
;;;+ f98.inc
nop
;;;+ f99.inc
nop
;;;+ f100.inc
nop
;;;+ f101.inc
nop
;;;+ f102.inc
nop
;;;+ f103.inc
nop
;;;+ f104.inc
nop
;;;+ f105.inc
nop
;;;+ f106.inc
nop
;;;+ f107.inc
nop
;;;+ f108.inc
nop
;;;+ f109.inc
nop
;;;+ f110.inc
nop
;;;+ f111.inc
nop
;;;+ f112.inc
nop
;;;+ f113.inc
nop
;;;+ f114.inc
nop
;;;+ f115.inc
nop
;;;+ f116.inc
nop
;;;+ f117.inc
nop
;;;+ f118.inc
nop
;;;+ f119.inc
nop
;;;+ f120.inc
nop
;;;+ f121.inc
nop
;;;+ f122.inc
nop
;;;+ f123.inc
nop
;;;+ f124.inc
nop
;;;+ f125.inc
nop
;;;+ f126.inc
nop
;;;+ f127.inc
nop
;;;+ f128.inc
nop
;;;+ f129.inc
nop
;;;+ f130.inc
nop
;;;+ f131.inc
nop
;;;+ f132.inc
nop
;;;+ f133.inc
nop
;;;+ f134.inc
nop
;;;+ f135.inc
nop
;;;+ f136.inc
nop
;;;+ f137.inc
nop
;;;+ f138.inc
nop
;;;+ f139.inc
nop
;;;; --reproducible -f macho64 -g
%include "f0.inc"
%include "f1.inc"
%include "f2.inc"
%include "f3.inc"
%include "f4.inc"
%include "f5.inc"
%include "f6.inc"
%include "f7.inc"
%include "f8.inc"
%include "f9.inc"
%include "f10.inc"
%include "f11.inc"
%include "f12.inc"
%include "f13.inc"
%include "f14.inc"
%include "f15.inc"
%include "f16.inc"
%include "f17.inc"
%include "f18.inc"
%include "f19.inc"
%include "f20.inc"
%include "f21.inc"
%include "f22.inc"
%include "f23.inc"
%include "f24.inc"
%include "f25.inc"
%include "f26.inc"
%include "f27.inc"
%include "f28.inc"
%include "f29.inc"
%include "f30.inc"
%include "f31.inc"
%include "f32.inc"
%include "f33.inc"
%include "f34.inc"
%include "f35.inc"
%include "f36.inc"
%include "f37.inc"
%include "f38.inc"
%include "f39.inc"
%include "f40.inc"
%include "f41.inc"
%include "f42.inc"
%include "f43.inc"
%include "f44.inc"
%include "f45.inc"
%include "f46.inc"
%include "f47.inc"
%include "f48.inc"
%include "f49.inc"
%include "f50.inc"
%include "f51.inc"
%include "f52.inc"
%include "f53.inc"
%include "f54.inc"
%include "f55.inc"
%include "f56.inc"
%include "f57.inc"
%include "f58.inc"
%include "f59.inc"
%include "f60.inc"
%include "f61.inc"
%include "f62.inc"
%include "f63.inc"
%include "f64.inc"
%include "f65.inc"
%include "f66.inc"
%include "f67.inc"
%include "f68.inc"
%include "f69.inc"
%include "f70.inc"
%include "f71.inc"
%include "f72.inc"
%include "f73.inc"
%include "f74.inc"
%include "f75.inc"
%include "f76.inc"
%include "f77.inc"
%include "f78.inc"
%include "f79.inc"
%include "f80.inc"
%include "f81.inc"
%include "f82.inc"
%include "f83.inc"
%include "f84.inc"
%include "f85.inc"
%include "f86.inc"
%include "f87.inc"
%include "f88.inc"
%include "f89.inc"
%include "f90.inc"
%include "f91.inc"
%include "f92.inc"
%include "f93.inc"
%include "f94.inc"
%include "f95.inc"
%include "f96.inc"
%include "f97.inc"
%include "f98.inc"
%include "f99.inc"
%include "f100.inc"
%include "f101.inc"
%include "f102.inc"
%include "f103.inc"
%include "f104.inc"
%include "f105.inc"
%include "f106.inc"
%include "f107.inc"
%include "f108.inc"
%include "f109.inc"
%include "f110.inc"
%include "f111.inc"
%include "f112.inc"
%include "f113.inc"
%include "f114.inc"
%include "f115.inc"
%include "f116.inc"
%include "f117.inc"
%include "f118.inc"
%include "f119.inc"
%include "f120.inc"
%include "f121.inc"
%include "f122.inc"
%include "f123.inc"
%include "f124.inc"
%include "f125.inc"
%include "f126.inc"
%include "f127.inc"
%include "f128.inc"
%include "f129.inc"
%include "f130.inc"
%include "f131.inc"
%include "f132.inc"
%include "f133.inc"
%include "f134.inc"
%include "f135.inc"
%include "f136.inc"
%include "f137.inc"
%include "f138.inc"
%include "f139.inc"
;;;+ f0.inc
nop
;;;+ f1.inc
nop
;;;+ f2.inc
nop
;;;+ f3.inc
nop
;;;+ f4.inc
nop
;;;+ f5.inc
nop
;;;+ f6.inc
nop
;;;+ f7.inc
nop
;;;+ f8.inc
nop
;;;+ f9.inc
nop
;;;+ f10.inc
nop
;;;+ f11.inc
nop
;;;+ f12.inc
nop
;;;+ f13.inc
nop
;;;+ f14.inc
nop
;;;+ f15.inc
nop
;;;+ f16.inc
nop
;;;+ f17.inc
nop
;;;+ f18.inc
nop
;;;+ f19.inc
nop
;;;+ f20.inc
nop
;;;+ f21.inc
nop
;;;+ f22.inc
nop
;;;+ f23.inc
nop
;;;+ f24.inc
nop
;;;+ f25.inc
nop
;;;+ f26.inc
nop
;;;+ f27.inc
nop
;;;+ f28.inc
nop
;;;+ f29.inc
nop
;;;+ f30.inc
nop
;;;+ f31.inc
nop
;;;+ f32.inc
nop
;;;+ f33.inc
nop
;;;+ f34.inc
nop
;;;+ f35.inc
nop
;;;+ f36.inc
nop
;;;+ f37.inc
nop
;;;+ f38.inc
nop
;;;+ f39.inc
nop
;;;+ f40.inc
nop
;;;+ f41.inc
nop
;;;+ f42.inc
nop
;;;+ f43.inc
nop
;;;+ f44.inc
nop
;;;+ f45.inc
nop
;;;+ f46.inc
nop
;;;+ f47.inc
nop
;;;+ f48.inc
nop
;;;+ f49.inc
nop
;;;+ f50.inc
nop
;;;+ f51.inc
nop
;;;+ f52.inc
nop
;;;+ f53.inc
nop
;;;+ f54.inc
nop
;;;+ f55.inc
nop
;;;+ f56.inc
nop
;;;+ f57.inc
nop
;;;+ f58.inc
nop
;;;+ f59.inc
nop
;;;+ f60.inc
nop
;;;+ f61.inc
nop
;;;+ f62.inc
nop
;;;+ f63.inc
nop
;;;+ f64.inc
nop
;;;+ f65.inc
nop
;;;+ f66.inc
nop
;;;+ f67.inc
nop
;;;+ f68.inc
nop
;;;+ f69.inc
nop
;;;+ f70.inc
nop
;;;+ f71.inc
nop
;;;+ f72.inc
nop
;;;+ f73.inc
nop
;;;+ f74.inc
nop
;;;+ f75.inc
nop
;;;+ f76.inc
nop
;;;+ f77.inc
nop
;;;+ f78.inc
nop
;;;+ f79.inc
nop
;;;+ f80.inc
nop
;;;+ f81.inc
nop
;;;+ f82.inc
nop
;;;+ f83.inc
nop
;;;+ f84.inc
nop
;;;+ f85.inc
nop
;;;+ f86.inc
nop
;;;+ f87.inc
nop
;;;+ f88.inc
nop
;;;+ f89.inc
nop
;;;+ f90.inc
nop
;;;+ f91.inc
nop
;;;+ f92.inc
nop
;;;+ f93.inc
nop
;;;+ f94.inc
nop
;;;+ f95.inc
nop
;;;+ f96.inc
nop
;;;+ f97.inc
nop
;;;+ f98.inc
nop
;;;+ f99.inc
nop
;;;+ f100.inc
nop
;;;+ f101.inc
nop
;;;+ f102.inc
nop
;;;+ f103.inc
nop
;;;+ f104.inc
nop
;;;+ f105.inc
nop
;;;+ f106.inc
nop
;;;+ f107.inc
nop
;;;+ f108.inc
nop
;;;+ f109.inc
nop
;;;+ f110.inc
nop
;;;+ f111.inc
nop
;;;+ f112.inc
nop
;;;+ f113.inc
nop
;;;+ f114.inc
nop
;;;+ f115.inc
nop
;;;+ f116.inc
nop
;;;+ f117.inc
nop
;;;+ f118.inc
nop
;;;+ f119.inc
nop
;;;+ f120.inc
nop
;;;+ f121.inc
nop
;;;+ f122.inc
nop
;;;+ f123.inc
nop
;;;+ f124.inc
nop
;;;+ f125.inc
nop
;;;+ f126.inc
nop
;;;+ f127.inc
nop
;;;+ f128.inc
nop
;;;+ f129.inc
nop
;;;+ f130.inc
nop
;;;+ f131.inc
nop
;;;+ f132.inc
nop
;;;+ f133.inc
nop
;;;+ f134.inc
nop
;;;+ f135.inc
nop
;;;+ f136.inc
nop
;;;+ f137.inc
nop
;;;+ f138.inc
nop
;;;+ f139.inc
nop
;;;; --reproducible -f elf32 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 /abs/foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 ../foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 ./foo.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 foo/
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 /
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 foo//bar.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 .
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f elfx32 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f win32 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f win64 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f macho32 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f macho64 -g
%line 5+1 a b.c
nop
ret
x: db 1
;;;; --reproducible -f elf32 -g
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f elf32 -g -F stabs
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f elf64 -g
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f elf64 -g -F stabs
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f elfx32 -g
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f macho32 -g
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f macho64 -g
nop
%line 5+1 foo.c
nop
%line 5+1 bar.c
nop
%line 9+1 foo.c
nop
;;;; --reproducible -f elf32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f elf32 -g -F stabs
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f elf64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f elf64 -g -F stabs
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f elfx32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f win32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f win64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f macho32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f macho64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
nop
m 2
;;;; --reproducible -f elf32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f elf32 -g -F stabs
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f elf64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f elf64 -g -F stabs
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f elfx32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f win32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f win64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f macho32 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f macho64 -g
%macro m 1
nop
mov eax,%1
%%l: jmp %%l
%endmacro
x: m 1
y: m 2
;;;; --reproducible -f elf32 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f elf32 -g -F stabs
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f elf64 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f elf64 -g -F stabs
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f elfx32 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f win32 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f win64 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f macho32 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f macho64 -g
%macro m 1.nolist
nop
mov eax,%1
%%l: jmp %%l
%endmacro
m 1
m 2
;;;; --reproducible -f elf32 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f elf32 -g -F stabs
%rep 5
nop
%endrep
ret
;;;; --reproducible -f elf64 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f elf64 -g -F stabs
%rep 5
nop
%endrep
ret
;;;; --reproducible -f elfx32 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f win32 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f win64 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f macho32 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f macho64 -g
%rep 5
nop
%endrep
ret
;;;; --reproducible -f elf32 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f elf32 -g -F stabs
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f elf64 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f elf64 -g -F stabs
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f elfx32 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f win32 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f win64 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f macho32 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f macho64 -g
%rep 3
x%+ __?LINE?__: nop
ret
%exitrep
%endrep
;;;; --reproducible -f elf32 -g
[debug maxdump]
nop
;;;; --reproducible -f elf32 -g -F stabs
[debug maxdump]
nop
;;;; --reproducible -f elf64 -g
[debug maxdump]
nop
;;;; --reproducible -f elf64 -g -F stabs
[debug maxdump]
nop
;;;; --reproducible -f elfx32 -g
[debug maxdump]
nop
;;;; --reproducible -f win32 -g
[debug maxdump]
nop
;;;; --reproducible -f win64 -g
[debug maxdump]
nop
;;;; --reproducible -f macho32 -g
[debug maxdump]
nop
;;;; --reproducible -f macho64 -g
[debug maxdump]
nop
;;;; --reproducible -f elf32 -g
[debug bogus x]
nop
;;;; --reproducible -f elf32 -g -F stabs
[debug bogus x]
nop
;;;; --reproducible -f elf64 -g
[debug bogus x]
nop
;;;; --reproducible -f elf64 -g -F stabs
[debug bogus x]
nop
;;;; --reproducible -f elfx32 -g
[debug bogus x]
nop
;;;; --reproducible -f win32 -g
[debug bogus x]
nop
;;;; --reproducible -f win64 -g
[debug bogus x]
nop
;;;; --reproducible -f macho32 -g
[debug bogus x]
nop
;;;; --reproducible -f macho64 -g
[debug bogus x]
nop
;;;; --reproducible -f elf32 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f elf32 -g -F stabs
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f elf64 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f elf64 -g -F stabs
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f elfx32 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f win32 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f win64 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f macho32 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f macho64 -g
%pragma debug foo
nop
%pragma dwarf foo
%pragma cv8 foo
%pragma stabs foo
;;;; --reproducible -f elf32 -g
[section .text]
nop
[section .foo code]
nop
[section .bar exec]
ret
[section .text]
ret
[section .foo]
ret
ret
;;;; --reproducible -f elf32 -g -F stabs
[section .text]
nop
[section .foo code]
nop
[section .bar exec]
ret
[section .text]
ret
[section .foo]
ret
ret
;;;; --reproducible -f elf64 -g
[section .text]
nop
[section .foo code]
nop
[section .bar exec]
ret
[section .text]
ret
[section .foo]
ret
ret
;;;; --reproducible -f elf64 -g -F stabs
[section .text]
nop
[section .foo code]
nop
[section .bar exec]
ret
[section .text]
ret
[section .foo]
ret
ret
;;;; --reproducible -f elfx32 -g
[section .text]
nop
[section .foo code]
nop
[section .bar exec]
ret
[section .text]
ret
[section .foo]
ret
ret
;;;; --reproducible -f elf32 -g
[section .foo exec]
nop
[section .bar exec align=16]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f elf32 -g -F stabs
[section .foo exec]
nop
[section .bar exec align=16]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f elf64 -g
[section .foo exec]
nop
[section .bar exec align=16]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f elf64 -g -F stabs
[section .foo exec]
nop
[section .bar exec align=16]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f elfx32 -g
[section .foo exec]
nop
[section .bar exec align=16]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f win32 -g
nop
[section .foo code]
nop
[section .bar code]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f win64 -g
nop
[section .foo code]
nop
[section .bar code]
ret
x: nop
[section .text]
db 1
[section .foo]
ret
;;;; --reproducible -f macho32 -g
nop
[section __TEXT,__foo code]
nop
[section __A,__b code]
ret
x: nop
[section .text]
db 1
[section __TEXT,__foo]
ret
;;;; --reproducible -f macho64 -g
nop
[section __TEXT,__foo code]
nop
[section __A,__b code]
ret
x: nop
[section .text]
db 1
[section __TEXT,__foo]
ret
;;;; --reproducible -f elf32 -g
[section .foo exec nobits]
resb 5
x: resb 1
;;;; --reproducible -f elf32 -g -F stabs
[section .foo exec nobits]
resb 5
x: resb 1
;;;; --reproducible -f elf64 -g
[section .foo exec nobits]
resb 5
x: resb 1
;;;; --reproducible -f elf64 -g -F stabs
[section .foo exec nobits]
resb 5
x: resb 1
;;;; --reproducible -f elfx32 -g
[section .foo exec nobits]
resb 5
x: resb 1
;;;; --reproducible -f elf32 -g
[section .foo noexec]
nop
x: db 1
;;;; --reproducible -f elf32 -g -F stabs
[section .foo noexec]
nop
x: db 1
;;;; --reproducible -f elf64 -g
[section .foo noexec]
nop
x: db 1
;;;; --reproducible -f elf64 -g -F stabs
[section .foo noexec]
nop
x: db 1
;;;; --reproducible -f elfx32 -g
[section .foo noexec]
nop
x: db 1
;;;; --reproducible -f elf32 -g
[section .text]
;;;; --reproducible -f elf32 -g -F stabs
[section .text]
;;;; --reproducible -f elf64 -g
[section .text]
;;;; --reproducible -f elf64 -g -F stabs
[section .text]
;;;; --reproducible -f elfx32 -g
[section .text]
;;;; --reproducible -f win32 -g
[section .text]
;;;; --reproducible -f win64 -g
[section .text]
;;;; --reproducible -f macho32 -g
[section .text]
;;;; --reproducible -f macho64 -g
[section .text]
;;;; --reproducible -f win32 -g
[section .foo code]
resb 1
;;;; --reproducible -f win64 -g
[section .foo code]
resb 1
;;;; --reproducible -f win32 -g
[section .pdata]
x: dd 1
[section .xdata]
y: dd 1
[section .rdata]
z: dd 1
;;;; --reproducible -f win64 -g
[section .pdata]
x: dd 1
[section .xdata]
y: dd 1
[section .rdata]
z: dd 1
;;;; --reproducible -f win32 -g
nop
x: ret
[section .debug$S]
db 1,2,3
;;;; --reproducible -f win64 -g
nop
x: ret
[section .debug$S]
db 1,2,3
;;;; --reproducible -f win32 -g
nop
[section .debug$S align=4]
x: dd 1
;;;; --reproducible -f win64 -g
nop
[section .debug$S align=4]
x: dd 1
;;;; --reproducible -f win32 -g
nop
x: ret
[section .debug$T]
db 1,2,3
;;;; --reproducible -f win64 -g
nop
x: ret
[section .debug$T]
db 1,2,3
;;;; --reproducible -f win32 -g
nop
[section .debug$T align=4]
x: dd 1
;;;; --reproducible -f win64 -g
nop
[section .debug$T align=4]
x: dd 1
;;;; --reproducible -f win32 -g
export x
x: nop
;;;; --reproducible -f win64 -g
export x
x: nop
;;;; --reproducible -f win32 -g
extern a
import a k.dll b
call a
;;;; --reproducible -f win64 -g
extern a
import a k.dll b
call a
;;;; --reproducible -f win32 -g
safeseh x
x: nop
;;;; --reproducible -f win32 -g
x: nop
$@feat.00 equ 1
call x
;;;; --reproducible -f win64 -g
x: nop
$@feat.00 equ 1
call x
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_aranges]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_aranges]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_aranges]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_aranges]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_aranges]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_frame]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_frame]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_frame]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_frame]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_frame]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .debug_loc]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .debug_loc]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .debug_loc]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .debug_loc]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .debug_loc]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .stab]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .stab]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .stab]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .stab]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .stab]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .stabstr]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .stabstr]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .stabstr]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .stabstr]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .stabstr]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .symtab]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .symtab]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .symtab]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .symtab]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .symtab]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .shstrtab]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .shstrtab]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .shstrtab]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .shstrtab]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .shstrtab]
db 1,2,3
;;;; --reproducible -f elf32 -g
nop
x: ret
[section .strtab]
db 1,2,3
;;;; --reproducible -f elf32 -g -F stabs
nop
x: ret
[section .strtab]
db 1,2,3
;;;; --reproducible -f elf64 -g
nop
x: ret
[section .strtab]
db 1,2,3
;;;; --reproducible -f elf64 -g -F stabs
nop
x: ret
[section .strtab]
db 1,2,3
;;;; --reproducible -f elfx32 -g
nop
x: ret
[section .strtab]
db 1,2,3
;;;; --reproducible -f macho32 -g
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f macho64 -g
nop
x: ret
[section .debug_info]
db 1,2,3
;;;; --reproducible -f macho32 -g
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f macho64 -g
nop
x: ret
[section .debug_line]
db 1,2,3
;;;; --reproducible -f macho32 -g
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f macho64 -g
nop
x: ret
[section .debug_abbrev]
db 1,2,3
;;;; --reproducible -f macho32 -g
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f macho64 -g
nop
x: ret
[section .debug_str]
db 1,2,3
;;;; --reproducible -f macho32 -g
%pragma macho subsections_via_symbols
global a,b
a: nop
nop
b: ret
ret
[section .data]
c: db 1
[section .text]
a2: nop
b3: ret
;;;; --reproducible -f macho64 -g
%pragma macho subsections_via_symbols
global a,b
a: nop
nop
b: ret
ret
[section .data]
c: db 1
[section .text]
a2: nop
b3: ret
;;;; --reproducible -f macho32 -g
nop
global a
a: nop
%pragma macho subsections_via_symbols
global b
b: ret
;;;; --reproducible -f macho64 -g
nop
global a
a: nop
%pragma macho subsections_via_symbols
global b
b: ret
;;;; --reproducible -f elf32 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f elf32 -g -F stabs
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f elf64 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f elf64 -g -F stabs
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f elfx32 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f win32 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f win64 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f macho32 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f macho64 -g
absolute 5
x: resb 1
[section .text]
nop
absolute 7
y: resd 1
;;;; --reproducible -f elf32 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f elf32 -g -F stabs
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f elf64 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f elf64 -g -F stabs
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f elfx32 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f win32 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f win64 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f macho32 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f macho64 -g
x equ 5
y equ x+1
z: nop
w equ z+1
v equ $
;;;; --reproducible -f elf32 -g
extern x
equ1 equ x
;;;; --reproducible -f elf32 -g -F stabs
extern x
equ1 equ x
;;;; --reproducible -f elf64 -g
extern x
equ1 equ x
;;;; --reproducible -f elf64 -g -F stabs
extern x
equ1 equ x
;;;; --reproducible -f elfx32 -g
extern x
equ1 equ x
;;;; --reproducible -f win32 -g
extern x
equ1 equ x
;;;; --reproducible -f win64 -g
extern x
equ1 equ x
;;;; --reproducible -f macho32 -g
extern x
equ1 equ x
;;;; --reproducible -f macho64 -g
extern x
equ1 equ x
;;;; --reproducible -f elf32 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f elf32 -g -F stabs
common c 4
common d 4:4
extern q
;;;; --reproducible -f elf64 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f elf64 -g -F stabs
common c 4
common d 4:4
extern q
;;;; --reproducible -f elfx32 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f win32 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f win64 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f macho32 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f macho64 -g
common c 4
common d 4:4
extern q
;;;; --reproducible -f elf32 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f elf32 -g -F stabs
extern q
call q
jmp q
dd q
;;;; --reproducible -f elf64 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f elf64 -g -F stabs
extern q
call q
jmp q
dd q
;;;; --reproducible -f elfx32 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f win32 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f win64 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f macho32 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f macho64 -g
extern q
call q
jmp q
dd q
;;;; --reproducible -f elf32 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f elf32 -g -F stabs
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f elf64 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f elf64 -g -F stabs
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f elfx32 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f win32 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f win64 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f macho32 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f macho64 -g
..@foo: nop
..@5: nop
..@5x: nop
..foo: nop
x: nop
..@7.a: db 1
;;;; --reproducible -f elf32 -g
..start: nop
;;;; --reproducible -f elf32 -g -F stabs
..start: nop
;;;; --reproducible -f elf64 -g
..start: nop
;;;; --reproducible -f elf64 -g -F stabs
..start: nop
;;;; --reproducible -f elfx32 -g
..start: nop
;;;; --reproducible -f macho32 -g
..start: nop
;;;; --reproducible -f macho64 -g
..start: nop
;;;; --reproducible -f elf32 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f elf32 -g -F stabs
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f elf64 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f elf64 -g -F stabs
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f elfx32 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f win32 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f win64 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f macho32 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f macho64 -g
a:b: nop
cc: dd: ee: ret
[section .data]
ff: gg: dd 1
;;;; --reproducible -f elf32 -g
x: nop
x: nop
;;;; --reproducible -f elf32 -g -F stabs
x: nop
x: nop
;;;; --reproducible -f elf64 -g
x: nop
x: nop
;;;; --reproducible -f elf64 -g -F stabs
x: nop
x: nop
;;;; --reproducible -f elfx32 -g
x: nop
x: nop
;;;; --reproducible -f win32 -g
x: nop
x: nop
;;;; --reproducible -f win64 -g
x: nop
x: nop
;;;; --reproducible -f macho32 -g
x: nop
x: nop
;;;; --reproducible -f macho64 -g
x: nop
x: nop
;;;; --reproducible -f elf32 -g
nop
foo bar
nop
;;;; --reproducible -f elf32 -g -F stabs
nop
foo bar
nop
;;;; --reproducible -f elf64 -g
nop
foo bar
nop
;;;; --reproducible -f elf64 -g -F stabs
nop
foo bar
nop
;;;; --reproducible -f elfx32 -g
nop
foo bar
nop
;;;; --reproducible -f win32 -g
nop
foo bar
nop
;;;; --reproducible -f win64 -g
nop
foo bar
nop
;;;; --reproducible -f macho32 -g
nop
foo bar
nop
;;;; --reproducible -f macho64 -g
nop
foo bar
nop
;;;; --reproducible -f elf32 -g --gprefix _
x: nop
;;;; --reproducible -f elf32 -g --lpostfix zz
x: nop
;;;; --reproducible -f elf32 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f elf64 -g --gprefix _
x: nop
;;;; --reproducible -f elf64 -g --lpostfix zz
x: nop
;;;; --reproducible -f elf64 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f elfx32 -g --gprefix _
x: nop
;;;; --reproducible -f elfx32 -g --lpostfix zz
x: nop
;;;; --reproducible -f elfx32 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f win32 -g --gprefix _
x: nop
;;;; --reproducible -f win32 -g --lpostfix zz
x: nop
;;;; --reproducible -f win32 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f win64 -g --gprefix _
x: nop
;;;; --reproducible -f win64 -g --lpostfix zz
x: nop
;;;; --reproducible -f win64 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f macho32 -g --gprefix _
x: nop
;;;; --reproducible -f macho32 -g --lpostfix zz
x: nop
;;;; --reproducible -f macho32 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f macho64 -g --gprefix _
x: nop
;;;; --reproducible -f macho64 -g --lpostfix zz
x: nop
;;;; --reproducible -f macho64 -g --gprefix _ --lprefix L
x: nop
;;;; --reproducible -f elf32 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f elf32 -g -F stabs
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f elf64 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f elf64 -g -F stabs
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f elfx32 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f win32 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f win64 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f macho32 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f macho64 -g
x: nop
.a: nop
.b: db 1
y:
.a: dd 1
;;;; --reproducible -f elf32 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f elf32 -g -F stabs
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f elf64 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f elf64 -g -F stabs
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f elfx32 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f win32 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f win64 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f macho32 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f macho64 -g
struc s
.a: resd 1
.b: resw 1
endstruc
[section .data]
q: istruc s
at s.a, dd 5
iend
z: db 1
;;;; --reproducible -f elf32 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f elf32 -g -F stabs
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f elf64 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f elf64 -g -F stabs
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f elfx32 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f win32 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f win64 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f macho32 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f macho64 -g
global x
x:
nop
global y
y:
[section .data]
db 1
;;;; --reproducible -f elf64 -g
x: nop
[section .data]
y: db 1
;;;; --reproducible -f elf64 -g -F stabs
x: nop
[section .data]
y: db 1
;;;; --reproducible -f win32 -g
x: nop
[section .data]
y: db 1
;;;; --reproducible -f elf64 -g
qx: nop
[section .data]
wy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qx: nop
[section .data]
wy: db 1
;;;; --reproducible -f win32 -g
qx: nop
[section .data]
wy: db 1
;;;; --reproducible -f elf64 -g
qqx: nop
[section .data]
wwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqx: nop
[section .data]
wwy: db 1
;;;; --reproducible -f win32 -g
qqx: nop
[section .data]
wwy: db 1
;;;; --reproducible -f elf64 -g
qqqx: nop
[section .data]
wwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqx: nop
[section .data]
wwwy: db 1
;;;; --reproducible -f win32 -g
qqqx: nop
[section .data]
wwwy: db 1
;;;; --reproducible -f elf64 -g
qqqqx: nop
[section .data]
wwwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqqx: nop
[section .data]
wwwwy: db 1
;;;; --reproducible -f win32 -g
qqqqx: nop
[section .data]
wwwwy: db 1
;;;; --reproducible -f elf64 -g
qqqqqx: nop
[section .data]
wwwwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqqqx: nop
[section .data]
wwwwwy: db 1
;;;; --reproducible -f win32 -g
qqqqqx: nop
[section .data]
wwwwwy: db 1
;;;; --reproducible -f elf64 -g
qqqqqqx: nop
[section .data]
wwwwwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqqqqx: nop
[section .data]
wwwwwwy: db 1
;;;; --reproducible -f win32 -g
qqqqqqx: nop
[section .data]
wwwwwwy: db 1
;;;; --reproducible -f elf64 -g
qqqqqqqx: nop
[section .data]
wwwwwwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqqqqqx: nop
[section .data]
wwwwwwwy: db 1
;;;; --reproducible -f win32 -g
qqqqqqqx: nop
[section .data]
wwwwwwwy: db 1
;;;; --reproducible -f elf64 -g
qqqqqqqqx: nop
[section .data]
wwwwwwwwy: db 1
;;;; --reproducible -f elf64 -g -F stabs
qqqqqqqqx: nop
[section .data]
wwwwwwwwy: db 1
;;;; --reproducible -f win32 -g
qqqqqqqqx: nop
[section .data]
wwwwwwwwy: db 1
;;;; --reproducible -f elf32 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f elf32 -g -F stabs
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f elf64 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f elf64 -g -F stabs
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f elfx32 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f win32 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f win64 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f macho32 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f macho64 -g
align 16
nop
align 16
nop
align 64
ret
;;;; --reproducible -f elf32 -g
bits 16
nop
mov ax,5
jmp $
;;;; --reproducible -f elf32 -g -F stabs
bits 16
nop
mov ax,5
jmp $
;;;; --reproducible -f win32 -g
bits 16
nop
mov ax,5
jmp $
;;;; --reproducible -f macho32 -g
bits 16
nop
mov ax,5
jmp $
;;;; --reproducible -f elf64 -g
bits 64
default rel
[section .data]
x: dq 1
[section .text]
mov rax,[x]
lea rcx,[rel x]
call y
y: ret
;;;; --reproducible -f elf64 -g -F stabs
bits 64
default rel
[section .data]
x: dq 1
[section .text]
mov rax,[x]
lea rcx,[rel x]
call y
y: ret
;;;; --reproducible -f elfx32 -g
bits 64
default rel
[section .data]
x: dq 1
[section .text]
mov rax,[x]
lea rcx,[rel x]
call y
y: ret
;;;; --reproducible -f win64 -g
bits 64
default rel
[section .data]
x: dq 1
[section .text]
mov rax,[x]
lea rcx,[rel x]
call y
y: ret
;;;; --reproducible -f macho64 -g
bits 64
default rel
[section .data]
x: dq 1
[section .text]
mov rax,[x]
lea rcx,[rel x]
call y
y: ret
;;;; --reproducible -f elf64 -g
l0: mov eax,0
l1: mov eax,1
l2: mov eax,2
l3: mov eax,3
l4: mov eax,4
l5: mov eax,5
l6: mov eax,6
l7: mov eax,7
l8: mov eax,8
l9: mov eax,9
l10: mov eax,10
l11: mov eax,11
l12: mov eax,12
l13: mov eax,13
l14: mov eax,14
l15: mov eax,15
l16: mov eax,16
l17: mov eax,17
l18: mov eax,18
l19: mov eax,19
l20: mov eax,20
l21: mov eax,21
l22: mov eax,22
l23: mov eax,23
l24: mov eax,24
l25: mov eax,25
l26: mov eax,26
l27: mov eax,27
l28: mov eax,28
l29: mov eax,29
l30: mov eax,30
l31: mov eax,31
l32: mov eax,32
l33: mov eax,33
l34: mov eax,34
l35: mov eax,35
l36: mov eax,36
l37: mov eax,37
l38: mov eax,38
l39: mov eax,39
l40: mov eax,40
l41: mov eax,41
l42: mov eax,42
l43: mov eax,43
l44: mov eax,44
l45: mov eax,45
l46: mov eax,46
l47: mov eax,47
l48: mov eax,48
l49: mov eax,49
l50: mov eax,50
l51: mov eax,51
l52: mov eax,52
l53: mov eax,53
l54: mov eax,54
l55: mov eax,55
l56: mov eax,56
l57: mov eax,57
l58: mov eax,58
l59: mov eax,59
l60: mov eax,60
l61: mov eax,61
l62: mov eax,62
l63: mov eax,63
l64: mov eax,64
l65: mov eax,65
l66: mov eax,66
l67: mov eax,67
l68: mov eax,68
l69: mov eax,69
l70: mov eax,70
l71: mov eax,71
l72: mov eax,72
l73: mov eax,73
l74: mov eax,74
l75: mov eax,75
l76: mov eax,76
l77: mov eax,77
l78: mov eax,78
l79: mov eax,79
l80: mov eax,80
l81: mov eax,81
l82: mov eax,82
l83: mov eax,83
l84: mov eax,84
l85: mov eax,85
l86: mov eax,86
l87: mov eax,87
l88: mov eax,88
l89: mov eax,89
l90: mov eax,90
l91: mov eax,91
l92: mov eax,92
l93: mov eax,93
l94: mov eax,94
l95: mov eax,95
l96: mov eax,96
l97: mov eax,97
l98: mov eax,98
l99: mov eax,99
l100: mov eax,100
l101: mov eax,101
l102: mov eax,102
l103: mov eax,103
l104: mov eax,104
l105: mov eax,105
l106: mov eax,106
l107: mov eax,107
l108: mov eax,108
l109: mov eax,109
l110: mov eax,110
l111: mov eax,111
l112: mov eax,112
l113: mov eax,113
l114: mov eax,114
l115: mov eax,115
l116: mov eax,116
l117: mov eax,117
l118: mov eax,118
l119: mov eax,119
l120: mov eax,120
l121: mov eax,121
l122: mov eax,122
l123: mov eax,123
l124: mov eax,124
l125: mov eax,125
l126: mov eax,126
l127: mov eax,127
l128: mov eax,128
l129: mov eax,129
l130: mov eax,130
l131: mov eax,131
l132: mov eax,132
l133: mov eax,133
l134: mov eax,134
l135: mov eax,135
l136: mov eax,136
l137: mov eax,137
l138: mov eax,138
l139: mov eax,139
l140: mov eax,140
l141: mov eax,141
l142: mov eax,142
l143: mov eax,143
l144: mov eax,144
l145: mov eax,145
l146: mov eax,146
l147: mov eax,147
l148: mov eax,148
l149: mov eax,149
[section .data]
d0: dd 0
d1: dd 1
d2: dd 2
d3: dd 3
d4: dd 4
d5: dd 5
d6: dd 6
d7: dd 7
d8: dd 8
d9: dd 9
d10: dd 10
d11: dd 11
d12: dd 12
d13: dd 13
d14: dd 14
d15: dd 15
d16: dd 16
d17: dd 17
d18: dd 18
d19: dd 19
;;;; --reproducible -f elf64 -g -F stabs
l0: mov eax,0
l1: mov eax,1
l2: mov eax,2
l3: mov eax,3
l4: mov eax,4
l5: mov eax,5
l6: mov eax,6
l7: mov eax,7
l8: mov eax,8
l9: mov eax,9
l10: mov eax,10
l11: mov eax,11
l12: mov eax,12
l13: mov eax,13
l14: mov eax,14
l15: mov eax,15
l16: mov eax,16
l17: mov eax,17
l18: mov eax,18
l19: mov eax,19
l20: mov eax,20
l21: mov eax,21
l22: mov eax,22
l23: mov eax,23
l24: mov eax,24
l25: mov eax,25
l26: mov eax,26
l27: mov eax,27
l28: mov eax,28
l29: mov eax,29
l30: mov eax,30
l31: mov eax,31
l32: mov eax,32
l33: mov eax,33
l34: mov eax,34
l35: mov eax,35
l36: mov eax,36
l37: mov eax,37
l38: mov eax,38
l39: mov eax,39
l40: mov eax,40
l41: mov eax,41
l42: mov eax,42
l43: mov eax,43
l44: mov eax,44
l45: mov eax,45
l46: mov eax,46
l47: mov eax,47
l48: mov eax,48
l49: mov eax,49
l50: mov eax,50
l51: mov eax,51
l52: mov eax,52
l53: mov eax,53
l54: mov eax,54
l55: mov eax,55
l56: mov eax,56
l57: mov eax,57
l58: mov eax,58
l59: mov eax,59
l60: mov eax,60
l61: mov eax,61
l62: mov eax,62
l63: mov eax,63
l64: mov eax,64
l65: mov eax,65
l66: mov eax,66
l67: mov eax,67
l68: mov eax,68
l69: mov eax,69
l70: mov eax,70
l71: mov eax,71
l72: mov eax,72
l73: mov eax,73
l74: mov eax,74
l75: mov eax,75
l76: mov eax,76
l77: mov eax,77
l78: mov eax,78
l79: mov eax,79
l80: mov eax,80
l81: mov eax,81
l82: mov eax,82
l83: mov eax,83
l84: mov eax,84
l85: mov eax,85
l86: mov eax,86
l87: mov eax,87
l88: mov eax,88
l89: mov eax,89
l90: mov eax,90
l91: mov eax,91
l92: mov eax,92
l93: mov eax,93
l94: mov eax,94
l95: mov eax,95
l96: mov eax,96
l97: mov eax,97
l98: mov eax,98
l99: mov eax,99
l100: mov eax,100
l101: mov eax,101
l102: mov eax,102
l103: mov eax,103
l104: mov eax,104
l105: mov eax,105
l106: mov eax,106
l107: mov eax,107
l108: mov eax,108
l109: mov eax,109
l110: mov eax,110
l111: mov eax,111
l112: mov eax,112
l113: mov eax,113
l114: mov eax,114
l115: mov eax,115
l116: mov eax,116
l117: mov eax,117
l118: mov eax,118
l119: mov eax,119
l120: mov eax,120
l121: mov eax,121
l122: mov eax,122
l123: mov eax,123
l124: mov eax,124
l125: mov eax,125
l126: mov eax,126
l127: mov eax,127
l128: mov eax,128
l129: mov eax,129
l130: mov eax,130
l131: mov eax,131
l132: mov eax,132
l133: mov eax,133
l134: mov eax,134
l135: mov eax,135
l136: mov eax,136
l137: mov eax,137
l138: mov eax,138
l139: mov eax,139
l140: mov eax,140
l141: mov eax,141
l142: mov eax,142
l143: mov eax,143
l144: mov eax,144
l145: mov eax,145
l146: mov eax,146
l147: mov eax,147
l148: mov eax,148
l149: mov eax,149
[section .data]
d0: dd 0
d1: dd 1
d2: dd 2
d3: dd 3
d4: dd 4
d5: dd 5
d6: dd 6
d7: dd 7
d8: dd 8
d9: dd 9
d10: dd 10
d11: dd 11
d12: dd 12
d13: dd 13
d14: dd 14
d15: dd 15
d16: dd 16
d17: dd 17
d18: dd 18
d19: dd 19
;;;; --reproducible -f win64 -g
l0: mov eax,0
l1: mov eax,1
l2: mov eax,2
l3: mov eax,3
l4: mov eax,4
l5: mov eax,5
l6: mov eax,6
l7: mov eax,7
l8: mov eax,8
l9: mov eax,9
l10: mov eax,10
l11: mov eax,11
l12: mov eax,12
l13: mov eax,13
l14: mov eax,14
l15: mov eax,15
l16: mov eax,16
l17: mov eax,17
l18: mov eax,18
l19: mov eax,19
l20: mov eax,20
l21: mov eax,21
l22: mov eax,22
l23: mov eax,23
l24: mov eax,24
l25: mov eax,25
l26: mov eax,26
l27: mov eax,27
l28: mov eax,28
l29: mov eax,29
l30: mov eax,30
l31: mov eax,31
l32: mov eax,32
l33: mov eax,33
l34: mov eax,34
l35: mov eax,35
l36: mov eax,36
l37: mov eax,37
l38: mov eax,38
l39: mov eax,39
l40: mov eax,40
l41: mov eax,41
l42: mov eax,42
l43: mov eax,43
l44: mov eax,44
l45: mov eax,45
l46: mov eax,46
l47: mov eax,47
l48: mov eax,48
l49: mov eax,49
l50: mov eax,50
l51: mov eax,51
l52: mov eax,52
l53: mov eax,53
l54: mov eax,54
l55: mov eax,55
l56: mov eax,56
l57: mov eax,57
l58: mov eax,58
l59: mov eax,59
l60: mov eax,60
l61: mov eax,61
l62: mov eax,62
l63: mov eax,63
l64: mov eax,64
l65: mov eax,65
l66: mov eax,66
l67: mov eax,67
l68: mov eax,68
l69: mov eax,69
l70: mov eax,70
l71: mov eax,71
l72: mov eax,72
l73: mov eax,73
l74: mov eax,74
l75: mov eax,75
l76: mov eax,76
l77: mov eax,77
l78: mov eax,78
l79: mov eax,79
l80: mov eax,80
l81: mov eax,81
l82: mov eax,82
l83: mov eax,83
l84: mov eax,84
l85: mov eax,85
l86: mov eax,86
l87: mov eax,87
l88: mov eax,88
l89: mov eax,89
l90: mov eax,90
l91: mov eax,91
l92: mov eax,92
l93: mov eax,93
l94: mov eax,94
l95: mov eax,95
l96: mov eax,96
l97: mov eax,97
l98: mov eax,98
l99: mov eax,99
l100: mov eax,100
l101: mov eax,101
l102: mov eax,102
l103: mov eax,103
l104: mov eax,104
l105: mov eax,105
l106: mov eax,106
l107: mov eax,107
l108: mov eax,108
l109: mov eax,109
l110: mov eax,110
l111: mov eax,111
l112: mov eax,112
l113: mov eax,113
l114: mov eax,114
l115: mov eax,115
l116: mov eax,116
l117: mov eax,117
l118: mov eax,118
l119: mov eax,119
l120: mov eax,120
l121: mov eax,121
l122: mov eax,122
l123: mov eax,123
l124: mov eax,124
l125: mov eax,125
l126: mov eax,126
l127: mov eax,127
l128: mov eax,128
l129: mov eax,129
l130: mov eax,130
l131: mov eax,131
l132: mov eax,132
l133: mov eax,133
l134: mov eax,134
l135: mov eax,135
l136: mov eax,136
l137: mov eax,137
l138: mov eax,138
l139: mov eax,139
l140: mov eax,140
l141: mov eax,141
l142: mov eax,142
l143: mov eax,143
l144: mov eax,144
l145: mov eax,145
l146: mov eax,146
l147: mov eax,147
l148: mov eax,148
l149: mov eax,149
[section .data]
d0: dd 0
d1: dd 1
d2: dd 2
d3: dd 3
d4: dd 4
d5: dd 5
d6: dd 6
d7: dd 7
d8: dd 8
d9: dd 9
d10: dd 10
d11: dd 11
d12: dd 12
d13: dd 13
d14: dd 14
d15: dd 15
d16: dd 16
d17: dd 17
d18: dd 18
d19: dd 19
;;;; --reproducible -f macho32 -g
l0: mov eax,0
l1: mov eax,1
l2: mov eax,2
l3: mov eax,3
l4: mov eax,4
l5: mov eax,5
l6: mov eax,6
l7: mov eax,7
l8: mov eax,8
l9: mov eax,9
l10: mov eax,10
l11: mov eax,11
l12: mov eax,12
l13: mov eax,13
l14: mov eax,14
l15: mov eax,15
l16: mov eax,16
l17: mov eax,17
l18: mov eax,18
l19: mov eax,19
l20: mov eax,20
l21: mov eax,21
l22: mov eax,22
l23: mov eax,23
l24: mov eax,24
l25: mov eax,25
l26: mov eax,26
l27: mov eax,27
l28: mov eax,28
l29: mov eax,29
l30: mov eax,30
l31: mov eax,31
l32: mov eax,32
l33: mov eax,33
l34: mov eax,34
l35: mov eax,35
l36: mov eax,36
l37: mov eax,37
l38: mov eax,38
l39: mov eax,39
l40: mov eax,40
l41: mov eax,41
l42: mov eax,42
l43: mov eax,43
l44: mov eax,44
l45: mov eax,45
l46: mov eax,46
l47: mov eax,47
l48: mov eax,48
l49: mov eax,49
l50: mov eax,50
l51: mov eax,51
l52: mov eax,52
l53: mov eax,53
l54: mov eax,54
l55: mov eax,55
l56: mov eax,56
l57: mov eax,57
l58: mov eax,58
l59: mov eax,59
l60: mov eax,60
l61: mov eax,61
l62: mov eax,62
l63: mov eax,63
l64: mov eax,64
l65: mov eax,65
l66: mov eax,66
l67: mov eax,67
l68: mov eax,68
l69: mov eax,69
l70: mov eax,70
l71: mov eax,71
l72: mov eax,72
l73: mov eax,73
l74: mov eax,74
l75: mov eax,75
l76: mov eax,76
l77: mov eax,77
l78: mov eax,78
l79: mov eax,79
l80: mov eax,80
l81: mov eax,81
l82: mov eax,82
l83: mov eax,83
l84: mov eax,84
l85: mov eax,85
l86: mov eax,86
l87: mov eax,87
l88: mov eax,88
l89: mov eax,89
l90: mov eax,90
l91: mov eax,91
l92: mov eax,92
l93: mov eax,93
l94: mov eax,94
l95: mov eax,95
l96: mov eax,96
l97: mov eax,97
l98: mov eax,98
l99: mov eax,99
l100: mov eax,100
l101: mov eax,101
l102: mov eax,102
l103: mov eax,103
l104: mov eax,104
l105: mov eax,105
l106: mov eax,106
l107: mov eax,107
l108: mov eax,108
l109: mov eax,109
l110: mov eax,110
l111: mov eax,111
l112: mov eax,112
l113: mov eax,113
l114: mov eax,114
l115: mov eax,115
l116: mov eax,116
l117: mov eax,117
l118: mov eax,118
l119: mov eax,119
l120: mov eax,120
l121: mov eax,121
l122: mov eax,122
l123: mov eax,123
l124: mov eax,124
l125: mov eax,125
l126: mov eax,126
l127: mov eax,127
l128: mov eax,128
l129: mov eax,129
l130: mov eax,130
l131: mov eax,131
l132: mov eax,132
l133: mov eax,133
l134: mov eax,134
l135: mov eax,135
l136: mov eax,136
l137: mov eax,137
l138: mov eax,138
l139: mov eax,139
l140: mov eax,140
l141: mov eax,141
l142: mov eax,142
l143: mov eax,143
l144: mov eax,144
l145: mov eax,145
l146: mov eax,146
l147: mov eax,147
l148: mov eax,148
l149: mov eax,149
[section .data]
d0: dd 0
d1: dd 1
d2: dd 2
d3: dd 3
d4: dd 4
d5: dd 5
d6: dd 6
d7: dd 7
d8: dd 8
d9: dd 9
d10: dd 10
d11: dd 11
d12: dd 12
d13: dd 13
d14: dd 14
d15: dd 15
d16: dd 16
d17: dd 17
d18: dd 18
d19: dd 19
;;;; --reproducible -f elf32 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f elf32 -g -F stabs
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f elf64 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f elf64 -g -F stabs
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f elfx32 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f win32 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f win64 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f macho32 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f macho64 -g
jmp x
times 200 nop
x: jmp x
jz x
times 200 nop
jmp x
jz y
y: ret
;;;; --reproducible -f elf32 -g
global x:function (x.end-x)
x: nop
ret
.end:
nop
global y:object 4
[section .data]
y: dd 1
;;;; --reproducible -f elf32 -g -F stabs
global x:function (x.end-x)
x: nop
ret
.end:
nop
global y:object 4
[section .data]
y: dd 1
;;;; --reproducible -f elf64 -g
global x:function (x.end-x)
x: nop
ret
.end:
nop
global y:object 4
[section .data]
y: dd 1
;;;; --reproducible -f elf64 -g -F stabs
global x:function (x.end-x)
x: nop
ret
.end:
nop
global y:object 4
[section .data]
y: dd 1
;;;; --reproducible -f elfx32 -g
global x:function (x.end-x)
x: nop
ret
.end:
nop
global y:object 4
[section .data]
y: dd 1
;;;; --reproducible -f elf32 -g
global x:function hidden
x: nop
global w:weak data
w: nop
;;;; --reproducible -f elf32 -g -F stabs
global x:function hidden
x: nop
global w:weak data
w: nop
;;;; --reproducible -f elf64 -g
global x:function hidden
x: nop
global w:weak data
w: nop
;;;; --reproducible -f elf64 -g -F stabs
global x:function hidden
x: nop
global w:weak data
w: nop
;;;; --reproducible -f elfx32 -g
global x:function hidden
x: nop
global w:weak data
w: nop
;;;; --reproducible -f elf32 -g
[section .foo progbits alloc exec write]
nop
nop
nop
[section .bar]
db 1
[section .text]
resb 5
ret
;;;; --reproducible -f elf32 -g -F stabs
[section .foo progbits alloc exec write]
nop
nop
nop
[section .bar]
db 1
[section .text]
resb 5
ret
;;;; --reproducible -f elf64 -g
[section .foo progbits alloc exec write]
nop
nop
nop
[section .bar]
db 1
[section .text]
resb 5
ret
;;;; --reproducible -f elf64 -g -F stabs
[section .foo progbits alloc exec write]
nop
nop
nop
[section .bar]
db 1
[section .text]
resb 5
ret
;;;; --reproducible -f elfx32 -g
[section .foo progbits alloc exec write]
nop
nop
nop
[section .bar]
db 1
[section .text]
resb 5
ret
;;;; --reproducible -f elf32 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f elf32 -g -F stabs
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f elf64 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f elf64 -g -F stabs
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f elfx32 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f win32 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f win64 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f macho32 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f macho64 -g
nop
incbin "a.bin"
nop
;;;+ a.bin
hello
;;;; --reproducible -f elf32 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f elf32 -g -F stabs
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f elf64 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f elf64 -g -F stabs
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f elfx32 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f win32 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f win64 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f macho32 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f macho64 -g
x: times 0 nop
y: nop
[section .data]
z: times 0 dd 1
dw 5
;;;; --reproducible -f elf32 -gdwarf -Ov
nop
;;;; --reproducible -f elf32 -g -Z err.txt
nop
;;;; --reproducible -f elf32 -g -Xgnu -w+all
nop
;;;; --reproducible -f elf32 -g --no-line
nop
;;;; --reproducible -f elf64 -gdwarf -Ov
nop
;;;; --reproducible -f elf64 -g -Z err.txt
nop
;;;; --reproducible -f elf64 -g -Xgnu -w+all
nop
;;;; --reproducible -f elf64 -g --no-line
nop
;;;; --reproducible -f elfx32 -gdwarf -Ov
nop
;;;; --reproducible -f elfx32 -g -Z err.txt
nop
;;;; --reproducible -f elfx32 -g -Xgnu -w+all
nop
;;;; --reproducible -f elfx32 -g --no-line
nop
;;;; --reproducible -f win32 -gdwarf -Ov
nop
;;;; --reproducible -f win32 -g -Z err.txt
nop
;;;; --reproducible -f win32 -g -Xgnu -w+all
nop
;;;; --reproducible -f win32 -g --no-line
nop
;;;; --reproducible -f win64 -gdwarf -Ov
nop
;;;; --reproducible -f win64 -g -Z err.txt
nop
;;;; --reproducible -f win64 -g -Xgnu -w+all
nop
;;;; --reproducible -f win64 -g --no-line
nop
;;;; --reproducible -f macho32 -gdwarf -Ov
nop
;;;; --reproducible -f macho32 -g -Z err.txt
nop
;;;; --reproducible -f macho32 -g -Xgnu -w+all
nop
;;;; --reproducible -f macho32 -g --no-line
nop
;;;; --reproducible -f macho64 -gdwarf -Ov
nop
;;;; --reproducible -f macho64 -g -Z err.txt
nop
;;;; --reproducible -f macho64 -g -Xgnu -w+all
nop
;;;; --reproducible -f macho64 -g --no-line
nop
;;;; --reproducible -f elf32 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f elf64 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f elfx32 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f win32 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f win64 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f macho32 -g --no-line
%line 7+1 foo.c
nop
ret
;;;; --reproducible -f macho64 -g --no-line
%line 7+1 foo.c
nop
ret
