;;;; -f bin
[map all]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map brief]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map sections]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map segments]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map symbols]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map ALL]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map Brief stdout]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map all stdout]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map stdout]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map symbols brief]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map symbols sections]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map all stdout stderr]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map all stdout stdout]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map ]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map   all]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map all  symbols]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map stdout symbols]
org 0x100
extern_none equ 5
section .text
first: nop
.local: nop
section .data align=8
db 1,2,3
section .bss
buf: resb 7
section extra follows=.data vstart=0x100
x: dw first, x, buf
;;;; -f bin
[map all]
section a
section b vstart=5
l1: nop
section c nobits
l2: resb 5
longlonglonglonglonglabel: resb 1
k equ 7
section d align=16
nop
;;;; -f bin
[map all]
nop
;;;; -f bin
[map all]
;;;; -f bin
[map all]
k equ 7
;;;; -f bin
[map symbols]
section a
section b vstart=5
l1: nop
section c nobits
l2: resb 5
longlonglonglonglonglabel: resb 1
k equ 7
section d align=16
nop
;;;; -f bin
[map symbols]
nop
;;;; -f bin
[map symbols]
;;;; -f bin
[map symbols]
k equ 7
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=0x20
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=16
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=16
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=b
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vstart=0x100
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a valign=32
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vfollows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vfollows=b
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a progbits
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=(5+3)
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=("a")
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=('b')
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=((1+2)*3)
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=(1
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start="a
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=x
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=3
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=0
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=x
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a valign=5
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a valign=0
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a other
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=none
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vfollows=none
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=5 align=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=8 align=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=0x20 vstart=0
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=8 valign=16
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a valign=8 vfollows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vstart=5 valign=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vstart=8 valign=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=.text start=0x20
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vfollows=.text vstart=0x20
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a progbits nobits
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits progbits
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=0x20 start=0x30
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=4 align=8
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a follows=a
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits align=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits start=0x40
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits vstart=0x40
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits align=4 valign=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits follows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a nobits vfollows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start = 5
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a START=0x20 ALIGN=4
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=-1
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=0
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a vstart=(first)
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a start=0x20 follows=.text
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map sections]
first equ 6
section .text
db 1,2,3
section b
db 4
section a align=4 nobits valign=8
y: resb 3
section .data
dw y
;;;; -f bin -w+all
[map brief]
org 5
org 5
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org 5
org 6
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org -1
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org x
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org 0x100
section .text start=0x80
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org 0x100
section .text start=0x180
nop
section .data
x: db 1
;;;; -f bin -w+all
[map brief]
org 0x103
section .text align=16
nop
section .data
x: db 1
;;;; -f bin -w+all
[map all]
section a start=0x30
db 1
section b start=0x10
db 2
section c start=0x20
db 3
section d start=0x20
db 4
;;;; -f bin -w+all
[map all]
section a start=0x30
db 1
section b start=0x10
db 2
section c start=0x20
db 3
section e follows=b
db 5
section f follows=e align=4
db 6
section g
db 7
;;;; -f bin -w+all
section a start=0x10
times 32 db 1
section b start=0x20
db 2
;;;; -f bin -w+all
section a vfollows=b
nop
section b vfollows=a
nop
;;;; -f bin -w+all
section a vfollows=b
nop
section b vfollows=c
nop
section c vfollows=none
nop
;;;; -f bin -w+all
[map all]
section a vfollows=b
nop
section b vfollows=c valign=8
nop
section c vstart=0x55
x: nop
section .text
dd section.a.start, section.a.vstart, section.a.length, section.b.vstart, section.c.vstart, section.c.start, x
;;;; -f bin -w+all
[map all]
section a nobits
x: resb 5
section b nobits align=16
y: resb 5
section c nobits follows=a
z: resb 5
section .data
dw x, y, z, section.c.vstart
;;;; -f bin -w+all
section a nobits
db 1
section a progbits
nop
;;;; -f bin -w+all
section a
resb 5
section a
db 1
section b
db 1
resb 3
db 1
;;;; -f bin -w+all
section a align=8
nop
section a align=16
nop
section a start=0x20
nop
;;;; -f bin -w+all
extern e
section .data
x: db x
db x-$
db e
db seg x
db $-x
db x+5
db x wrt x
;;;; -f bin -w+all
extern e
section .data
x: dw x
dw x-$
dw e
dw seg x
dw $-x
dw x+5
dw x wrt x
;;;; -f bin -w+all
extern e
section .data
x: dd x
dd x-$
dd e
dd seg x
dd $-x
dd x+5
dd x wrt x
;;;; -f bin -w+all
extern e
section .data
x: dq x
dq x-$
dq e
dq seg x
dq $-x
dq x+5
dq x wrt x
;;;; -f bin -w+all
extern e
section .data
x: do x
do x-$
do e
do seg x
do $-x
do x+5
do x wrt x
;;;; -f bin -w+all
extern e
bits 32
section .data
x: db 1
section .text
call x
call e
jmp far x
mov eax, [x]
mov ax, [x]
mov al, x
call near [x]
section .bss
resd 1
mov eax, x
;;;; -f bin -w+all
bits 64
default rel
section .data
x: db 1
section .text
lea rax, [x]
mov rax, x
mov eax, [x]
jmp x
jmp short x
loop x
;;;; -f bin -w+all
org 0xfff0
section .data
x: db 1
times 32 db 0
y: db x
dw y, x
dd y
;;;; -f bin -w+all
common c 4
extern e
global g
g: nop
mov ax, c
;;;; -f bin -w+all
section
nop
section .text
nop
;;;; -f bin -w+all
[section .data]
nop
__?SECT?__
nop
section .data
nop
[section .text]
;;;; -f bin -w+all
[map none.map]
nop
;;;; -f bin -w+all
[map all none.map]
nop
