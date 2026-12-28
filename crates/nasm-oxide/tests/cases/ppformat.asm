;;;; --reproducible -f ieee
segment code private
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code public
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code common
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code use16
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code use32
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code PRIVATE
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code Common Use32
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code private align=4
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code align=0
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code align=3
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code align=512
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code align=x
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code absolute=5
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code ABSOLUTE=0x100
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code absolute=x
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code other
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code absolutely
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
segment code use32 common align=256
..start:
db 0
x: mov ax, [x]
dd x
segment data
db 1
dw code
db 1
;;;; --reproducible -f ieee
[bits 32]
segment code use16
..start:
nop
mov eax, 1
segment data
mov eax, 1
segment code
mov eax, 1
;;;; --reproducible -f ieee -w+all
segment code align=2
..start:
nop
segment data
nop
segment code align=4
nop
;;;; --reproducible -f ieee
segment code
..start:
nop
align 16
nop
segment data align=16
nop
align 4
nop
align 16
nop
align 32
nop
sectalign 512
nop
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1019 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1020 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1021 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1022 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1023 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 1025 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
extern other
segment code use32
..start:
times 2044 db 7
dd other
db 1
dd code_
code_:
;;;; --reproducible -f ieee
segment code
..start:
times 1024 db 1
;;;; --reproducible -f ieee
segment code
..start:
times 2048 db 1
segment data
times 1025 db 2
;;;; --reproducible -f ieee
segment code
..start:
resb 1024
db 1
;;;; --reproducible -f ieee
segment code
..start:
resb 5
db 1
resb 2000
db 3
resb 7
;;;; --reproducible -f ieee
%assign i 0
%rep 300
extern e%[i]
%assign i i+1
%endrep
segment code use32
..start:
db 1
dd e0, e1, e15, e16, e254, e255, e256, e257, e299
;;;; --reproducible -f ieee
extern one, two
segment code
..start:
db 1
dw one wrt code
dw two wrt data
dw x wrt data
x:
segment data
db 1
dw x wrt code
dw x wrt 5
;;;; --reproducible -f ieee
extern one
segment code
..start:
db 1
x: dw x wrt one
dw seg one
dw seg x
;;;; --reproducible -f ieee
extern one
segment code
..start:
jmp x wrt data
x:
segment data
nop
;;;; --reproducible -f ieee -g
segment data
..start:
one: db 1
two: db 1
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dw 1
two: dw 1
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dd 1
two: dd 1
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dq 1
two: dq 1
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dt 1.0
two: dt 1.0
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dd 1.0
two: dd 1.0
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: db 1,2,3
two: db 1,2,3
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dw 1,2
two: dw 1,2
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dd 1,2,3,4
two: dd 1,2,3,4
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dq 1,2
two: dq 1,2
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: dt 1.0,2.0
two: dt 1.0,2.0
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: resb 5
two: resb 5
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: resw 5
two: resw 5
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: resd 5
two: resd 5
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: resq 5
two: resq 5
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: rest 5
two: rest 5
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: nop
two: nop
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: do 1
two: do 1
last: db 1
;;;; --reproducible -f ieee -g
segment data
..start:
one: resb 1
two: resb 1
last: db 1
;;;; --reproducible -f ieee -g
segment code
..start:
start: nop
[absolute 5]
here: resb 1
segment code
nop
mov ax, start
;;;; --reproducible -f ieee -g -F ladsoft
%macro m 0
nop
nop
%endmacro
segment code
..start:
nop
m
segment data
m
;;;; --reproducible -f ieee
global x, y, z
x equ 0x1000
segment code
..start:
y:
segment data absolute=5
z: db 1
;;;; --reproducible -f ieee
segment code
..start:
nop
..other:
nop
..@local:
nop
;;;; --reproducible -f ieee
nop
segment data
..start:
nop
;;;; --reproducible -f ieee
section code
section data
..start:
;;;; -f elf64
extern other
section .data
x: db 1
section .text
db x-$, other-$
dw x-$, other-$
dd x-$, other-$
x2: dd x2-$, x-x2
;;;; -f elf64
extern other
section .text
dq other-$
;;;; -f elf64
extern other
section .text
db other-$ wrt ..got
;;;; -f elf64
extern other
bits 64
section .text
jmp other
jmp short other
call other wrt ..plt
lea eax, [rel other]
lea eax, [rel other+5]
loop other
jmp near 5
call 0x10
jmp short 5
;;;; -f elf64
section .text
dd seg x-$
x:
;;;; -f elf64
bits 32
section .text
jmp seg x
x:
;;;; -f elf64
osabi 5
nop
;;;; -f elf64
osabi 0
nop
;;;; -f elf64
osabi 255
nop
;;;; -f elf64
osabi 256
nop
;;;; -f elf64
osabi -1
nop
;;;; -f elf64
osabi x
nop
;;;; -f elf64
osabi 
nop
;;;; -f elf64
osabi 5,1
nop
;;;; -f elf64
osabi 5,0
nop
;;;; -f elf64
osabi 5,255
nop
;;;; -f elf64
osabi 5,256
nop
;;;; -f elf64
osabi 5,x
nop
;;;; -f elf64
osabi 5,
nop
;;;; -f elf64
osabi  7 , 3 
nop
;;;; -f elf64
[osabi 9]
osabi 3,2
[osabi 6]
nop
;;;; -f elf64 -w+all
%pragma elf nothing
nop
;;;; -f elf64 -w+all
%pragma elf32 nothing
nop
;;;; -f elf64 -w+all
%pragma elf64 nothing
nop
;;;; -f elf64 -w+all
%pragma elfx32 nothing
nop
;;;; -f elf64 -w+all
%pragma output nothing
nop
;;;; -f elf64 -w+all
%pragma win nothing
nop
;;;; -f elf64 -w+all
%pragma ELF nothing
nop
;;;; -f elf64
global a:function weak, b:data hidden, c:object protected (c.end-c), d:notype internal, e:default strong
section .data
a: db 1
b: db 1
c: dw 1
.end:
d: db 2
e: db 1
common f 8:4
extern g:weak, h:data
;;;; -f elf64
[absolute 5]
resb 5
global x
x: resb 1
section .bss
resb 5
align 16
resb 1
section .text
mov eax, x
;;;; -f elf64
[absolute 5]
nop
;;;; -f elfx32
extern other
section .data
x: db 1
section .text
db x-$, other-$
dw x-$, other-$
dd x-$, other-$
x2: dd x2-$, x-x2
;;;; -f elfx32
extern other
section .text
dq other-$
;;;; -f elfx32
extern other
section .text
db other-$ wrt ..got
;;;; -f elfx32
extern other
bits 64
section .text
jmp other
jmp short other
call other wrt ..plt
lea eax, [rel other]
lea eax, [rel other+5]
loop other
jmp near 5
call 0x10
jmp short 5
;;;; -f elfx32
section .text
dd seg x-$
x:
;;;; -f elfx32
bits 32
section .text
jmp seg x
x:
;;;; -f elfx32
osabi 5
nop
;;;; -f elfx32
osabi 0
nop
;;;; -f elfx32
osabi 255
nop
;;;; -f elfx32
osabi 256
nop
;;;; -f elfx32
osabi -1
nop
;;;; -f elfx32
osabi x
nop
;;;; -f elfx32
osabi 
nop
;;;; -f elfx32
osabi 5,1
nop
;;;; -f elfx32
osabi 5,0
nop
;;;; -f elfx32
osabi 5,255
nop
;;;; -f elfx32
osabi 5,256
nop
;;;; -f elfx32
osabi 5,x
nop
;;;; -f elfx32
osabi 5,
nop
;;;; -f elfx32
osabi  7 , 3 
nop
;;;; -f elfx32
[osabi 9]
osabi 3,2
[osabi 6]
nop
;;;; -f elfx32 -w+all
%pragma elf nothing
nop
;;;; -f elfx32 -w+all
%pragma elf32 nothing
nop
;;;; -f elfx32 -w+all
%pragma elf64 nothing
nop
;;;; -f elfx32 -w+all
%pragma elfx32 nothing
nop
;;;; -f elfx32 -w+all
%pragma output nothing
nop
;;;; -f elfx32 -w+all
%pragma win nothing
nop
;;;; -f elfx32 -w+all
%pragma ELF nothing
nop
;;;; -f elfx32
global a:function weak, b:data hidden, c:object protected (c.end-c), d:notype internal, e:default strong
section .data
a: db 1
b: db 1
c: dw 1
.end:
d: db 2
e: db 1
common f 8:4
extern g:weak, h:data
;;;; -f elfx32
[absolute 5]
resb 5
global x
x: resb 1
section .bss
resb 5
align 16
resb 1
section .text
mov eax, x
;;;; -f elfx32
[absolute 5]
nop
;;;; -f elf32
extern other
section .data
x: db 1
section .text
db x-$, other-$
dw x-$, other-$
dd x-$, other-$
x2: dd x2-$, x-x2
;;;; -f elf32
extern other
section .text
dq other-$
;;;; -f elf32
extern other
section .text
db other-$ wrt ..got
;;;; -f elf32
extern other
bits 64
section .text
jmp other
jmp short other
call other wrt ..plt
lea eax, [rel other]
lea eax, [rel other+5]
loop other
jmp near 5
call 0x10
jmp short 5
;;;; -f elf32
section .text
dd seg x-$
x:
;;;; -f elf32
bits 32
section .text
jmp seg x
x:
;;;; -f elf32
osabi 5
nop
;;;; -f elf32
osabi 0
nop
;;;; -f elf32
osabi 255
nop
;;;; -f elf32
osabi 256
nop
;;;; -f elf32
osabi -1
nop
;;;; -f elf32
osabi x
nop
;;;; -f elf32
osabi 
nop
;;;; -f elf32
osabi 5,1
nop
;;;; -f elf32
osabi 5,0
nop
;;;; -f elf32
osabi 5,255
nop
;;;; -f elf32
osabi 5,256
nop
;;;; -f elf32
osabi 5,x
nop
;;;; -f elf32
osabi 5,
nop
;;;; -f elf32
osabi  7 , 3 
nop
;;;; -f elf32
[osabi 9]
osabi 3,2
[osabi 6]
nop
;;;; -f elf32 -w+all
%pragma elf nothing
nop
;;;; -f elf32 -w+all
%pragma elf32 nothing
nop
;;;; -f elf32 -w+all
%pragma elf64 nothing
nop
;;;; -f elf32 -w+all
%pragma elfx32 nothing
nop
;;;; -f elf32 -w+all
%pragma output nothing
nop
;;;; -f elf32 -w+all
%pragma win nothing
nop
;;;; -f elf32 -w+all
%pragma ELF nothing
nop
;;;; -f elf32
global a:function weak, b:data hidden, c:object protected (c.end-c), d:notype internal, e:default strong
section .data
a: db 1
b: db 1
c: dw 1
.end:
d: db 2
e: db 1
common f 8:4
extern g:weak, h:data
;;;; -f elf32
[absolute 5]
resb 5
global x
x: resb 1
section .bss
resb 5
align 16
resb 1
section .text
mov eax, x
;;;; -f elf32
[absolute 5]
nop
;;;; -f elf64 -g -F stabs
section .bss
x: resb 4
section .text
y: nop
section .data
z: dd 1
section .text
nop
;;;; -f elf32 -g -F stabs
section .bss
x: resb 4
section .text
y: nop
section .data
z: dd 1
section .text
nop
;;;; -f macho64 -w+all
section .text
nop
;;;; -f macho64 -w+all
section .data
nop
;;;; -f macho64 -w+all
section .rodata
nop
;;;; -f macho64 -w+all
section .bss
resb 1
;;;; -f macho64 -w+all
section __TEXT,__text
nop
;;;; -f macho64 -w+all
section __DATA,__data
nop
;;;; -f macho64 -w+all
section __DATA,__const align=16
nop
;;;; -f macho64 -w+all
section __TEXT,__const data
nop
;;;; -f macho64 -w+all
section __DATA,__bss bss
resb 1
;;;; -f macho64 -w+all
section __DATA,__bss zerofill
resb 1
;;;; -f macho64 -w+all
section __TEXT,__text exec
nop
;;;; -f macho64 -w+all
section __TEXT,__other mixed
nop
;;;; -f macho64 -w+all
section __TEXT,__text code no_dead_strip
nop
;;;; -f macho64 -w+all
section __DATA,__data live_support
nop
;;;; -f macho64 -w+all
section __DATA,__data strip_static_syms
nop
;;;; -f macho64 -w+all
section __DATA,__other nothing
nop
;;;; -f macho64 -w+all
section __DATA
nop
;;;; -f macho64 -w+all
section __LONGSEGMENTNAMEXX,__text
nop
;;;; -f macho64 -w+all
section __TEXT,__averyverylongname
nop
;;;; -f macho64 -w+all
section .text align=3
nop
;;;; -f macho64 -w+all
section .text align=x
nop
;;;; -f macho64 -w+all
section .text align=4 data
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10,14
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10, 14, 2
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 11, 0 sdk_version 12, 1
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 11,0 sdk_version 12,1,5
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version ios 9,1
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version tvos 1,2
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version watchos 1,2
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version other 1,2
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10,x
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 300,1
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10,256
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10,1,256
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 65535,255,255
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 65536,1
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 10,14 sdk 1
section .text
nop
;;;; -f macho64 -w+all
%pragma macho build_version macos 0x10,010
section .text
nop
;;;; -f macho64 -w+all
extern other
section .text
sub: nop
section .data
dd sub-x
x: dd x-sub, other-$
section .text
subsections_via_symbols
nop
;;;; -f macho64 -w+all
%pragma macho subsections_via_symbols
%pragma macho nothing
global x
section .text
x: nop
%pragma output lprefix L
L1: nop
;;;; -f macho32 -w+all
section .text
nop
;;;; -f macho32 -w+all
section .data
nop
;;;; -f macho32 -w+all
section .rodata
nop
;;;; -f macho32 -w+all
section .bss
resb 1
;;;; -f macho32 -w+all
section __TEXT,__text
nop
;;;; -f macho32 -w+all
section __DATA,__data
nop
;;;; -f macho32 -w+all
section __DATA,__const align=16
nop
;;;; -f macho32 -w+all
section __TEXT,__const data
nop
;;;; -f macho32 -w+all
section __DATA,__bss bss
resb 1
;;;; -f macho32 -w+all
section __DATA,__bss zerofill
resb 1
;;;; -f macho32 -w+all
section __TEXT,__text exec
nop
;;;; -f macho32 -w+all
section __TEXT,__other mixed
nop
;;;; -f macho32 -w+all
section __TEXT,__text code no_dead_strip
nop
;;;; -f macho32 -w+all
section __DATA,__data live_support
nop
;;;; -f macho32 -w+all
section __DATA,__data strip_static_syms
nop
;;;; -f macho32 -w+all
section __DATA,__other nothing
nop
;;;; -f macho32 -w+all
section __DATA
nop
;;;; -f macho32 -w+all
section __LONGSEGMENTNAMEXX,__text
nop
;;;; -f macho32 -w+all
section __TEXT,__averyverylongname
nop
;;;; -f macho32 -w+all
section .text align=3
nop
;;;; -f macho32 -w+all
section .text align=x
nop
;;;; -f macho32 -w+all
section .text align=4 data
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10,14
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10, 14, 2
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 11, 0 sdk_version 12, 1
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 11,0 sdk_version 12,1,5
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version ios 9,1
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version tvos 1,2
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version watchos 1,2
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version other 1,2
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10,x
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 300,1
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10,256
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10,1,256
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 65535,255,255
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 65536,1
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 10,14 sdk 1
section .text
nop
;;;; -f macho32 -w+all
%pragma macho build_version macos 0x10,010
section .text
nop
;;;; -f macho32 -w+all
extern other
section .text
sub: nop
section .data
dd sub-x
x: dd x-sub, other-$
section .text
subsections_via_symbols
nop
;;;; -f macho32 -w+all
%pragma macho subsections_via_symbols
%pragma macho nothing
global x
section .text
x: nop
%pragma output lprefix L
L1: nop
;;;; --reproducible -f obj
extern other
import imp lib.dll
import imp2 lib.dll name
import imp3 lib.dll 5
export x
export x ext
export x ext 5
export x ext nodata resident parm=3
segment code
global x
x: nop
dw other, seg other
;;;; --reproducible -f obj
group g code data
segment code public align=4 class=c1 overlay=o
nop
segment data private use32
dd x
x:
segment stack stack
resb 64
stacktop:
segment com common
resb 5
segment abs absolute=0x40
y: resb 1
;;;; --reproducible -f obj
segment code
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
;;;; --reproducible -f obj
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
segment code
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop
;;;; --reproducible -f obj
extern e0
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
segment code
dw e0
dw e1
dw e126
dw e127
dw e128
dw e129
dw e139
