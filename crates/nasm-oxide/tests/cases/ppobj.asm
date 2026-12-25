;;;; --reproducible -f obj
[pragma obj nodepend]

;;;; --reproducible -f obj2
[pragma obj nodepend]

;;;; --reproducible -f obj
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
x: nop
global y
y: ret
;;;; --reproducible -f obj2
[pragma obj nodepend]
x: nop
global y
y: ret
;;;; --reproducible -f obj
[pragma obj nodepend]
dw 1,2
resb 5
db 3
;;;; --reproducible -f obj2
[pragma obj nodepend]
dw 1,2
resb 5
db 3
;;;; --reproducible -f obj
[pragma obj nodepend]
segment code use16 class=CODE align=16
..start: mov ax,data
mov ds,ax
mov ax,seg x
mov dx,x
mov cx,x wrt dgroup
call far f
jmp f
segment data class=DATA align=4 common
x: dw x, data, dgroup, x wrt data
dd x
segment stack stack class=STACK
resb 64
group dgroup data stack
extern f
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment code use16 class=CODE align=16
..start: mov ax,data
mov ds,ax
mov ax,seg x
mov dx,x
mov cx,x wrt dgroup
call far f
jmp f
segment data class=DATA align=4 common
x: dw x, data, dgroup, x wrt data
dd x
segment stack stack class=STACK
resb 64
group dgroup data stack
extern f
;;;; --reproducible -f obj
[pragma obj nodepend]
group g a b c a
segment a
db 1
segment c overlay=OV private
db 3
segment b use32
dd q
q: db 2
group g d
group h a
segment d
db 4
dw d, g, h
;;;; --reproducible -f obj2
[pragma obj nodepend]
group g a b c a
segment a
db 1
segment c overlay=OV private
db 3
segment b use32
dd q
q: db 2
group g d
group h a
segment d
db 4
dw d, g, h
;;;; --reproducible -f obj
[pragma obj nodepend]
group g missing
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
group g missing
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
group g
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
group g
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
group
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
group
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=0
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=0
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=1
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=1
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=2
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=2
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=3
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=3
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=4
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=4
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=8
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=8
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=16
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=16
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=32
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=32
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=64
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=64
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=128
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=128
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=256
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=256
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=512
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=512
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=1024
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=1024
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=4096
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=4096
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=4375
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=4375
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=8192
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=8192
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=-1
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=-1
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s align=zz
nop
segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s align=zz
nop
segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0x40
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0x40
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0xb800
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0xb800
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0x12345
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0x12345
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0x40000000
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0x40000000
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=-1
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=-1
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=zz
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=zz
v: resw 1
segment t
mov ax,s
mov ax,seg v
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use16 flat
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use16 flat
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use32 flat
mov eax,x
x: ret
segment t flat use32
dd x
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use32 flat
mov eax,x
x: ret
segment t flat use32
dd x
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
segment s use32
nop
segment s
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
segment s use32
nop
segment s
;;;; --reproducible -f obj
[pragma obj nodepend]
segment .text
nop
segment ..x.y
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment .text
nop
segment ..x.y
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment CODE
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment TEXT
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment CODE32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment TEXT32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment CONST
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment CONST32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment DATA
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment DATA32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment BSS
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment BSS32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment STACK
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment STACK32
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment .text
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment .data
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment .bss
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment .rodata
resb 1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment code
resb 1
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s common public
nop
segment t bogus class= overlay=
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s common public
nop
segment t bogus class= overlay=
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
extern a, b:wrt s, c:wrt g, d:wrt later, e:wrt later2
segment s
dw a,b,c,d,e
dw seg a, seg b, seg c, seg d, seg e
dw a wrt b, a wrt s, a wrt g, s wrt g
call a
call far a
segment later
db 1
group later2 later
group g s
;;;; --reproducible -f obj2
[pragma obj nodepend]
extern a, b:wrt s, c:wrt g, d:wrt later, e:wrt later2
segment s
dw a,b,c,d,e
dw seg a, seg b, seg c, seg d, seg e
dw a wrt b, a wrt s, a wrt g, s wrt g
call a
call far a
segment later
db 1
group later2 later
group g s
;;;; --reproducible -f obj
[pragma obj nodepend]
extern e:wrt nowhere
dw e
dw seg e
;;;; --reproducible -f obj2
[pragma obj nodepend]
extern e:wrt nowhere
dw e
dw seg e
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use32
extern a,b:wrt s
dd a,b,s,seg a
dw a
call a
jmp short x
x: push word a
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use32
extern a,b:wrt s
dd a,b,s,seg a
dw a
call a
jmp short x
x: push word a
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:far
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:far
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:near
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:near
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:3
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:3
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:far 4
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:far 4
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:near 4
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:near 4
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:far:5
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:far:5
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:2+2
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:2+2
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:wrt s
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:wrt s
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:wrt s:far
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:wrt s:far
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:wrt s: far 7
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:wrt s: far 7
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:0
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:0
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:s
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:s
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:-1
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:-1
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
common v 300:zz
mov [v],ax
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
common v 300:zz
mov [v],ax
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 0
common w 0:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 0
common w 0:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 1
common w 1:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 1
common w 1:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 127
common w 127:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 127
common w 127:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 128
common w 128:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 128
common w 128:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 129
common w 129:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 129
common w 129:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 255
common w 255:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 255
common w 255:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 65535
common w 65535:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 65535
common w 65535:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 65536
common w 65536:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 65536
common w 65536:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 16777215
common w 16777215:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 16777215
common w 16777215:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v 16777216
common w 16777216:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v 16777216
common w 16777216:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
common v -1
common w -1:near
extern z
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
common v -1
common w -1:near
extern z
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:far
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:far
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:near
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:near
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:5
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:5
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:wrt
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:wrt
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:wrt s:5
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:wrt s:5
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:5:wrt s
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:5:wrt s
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v::
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v::
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
extern v:::
dw v
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
extern v:::
dw v
;;;; --reproducible -f obj
[pragma obj nodepend]
global x:5
x: nop
global k:3
k equ 5
;;;; --reproducible -f obj2
[pragma obj nodepend]
global x:5
x: nop
global k:3
k equ 5
;;;; --reproducible -f obj
[pragma obj nodepend]
global k,l
k equ 5
l equ 0x12345678
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
global k,l
k equ 5
l equ 0x12345678
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
absolute 0x40
global m,n
m: resb 4
n:
segment s
mov ax,[m]
;;;; --reproducible -f obj2
[pragma obj nodepend]
absolute 0x40
global m,n
m: resb 4
n:
segment s
mov ax,[m]
;;;; --reproducible -f obj
[pragma obj nodepend]
..foo: nop
global ..foo
;;;; --reproducible -f obj2
[pragma obj nodepend]
..foo: nop
global ..foo
;;;; --reproducible -f obj
[pragma obj nodepend]
..start equ 5
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
..start equ 5
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
extern ..start
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
extern ..start
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use32
..start: nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use32
..start: nop
;;;; --reproducible -f obj
[pragma obj nodepend]
group g s
segment s
nop
..start: nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
group g s
segment s
nop
..start: nop
;;;; --reproducible -f obj
[pragma obj nodepend]
import f lib.dll
import g lib.dll G@1
import h lib.dll 25
import
import x
export f
export f G
export f G 5 resident nodata parm=3
export f G parm=zz
export f G bogus
export
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
import f lib.dll
import g lib.dll G@1
import h lib.dll 25
import
import x
export f
export f G
export f G 5 resident nodata parm=3
export f G parm=zz
export f G bogus
export
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
uppercase
global aBc
aBc: nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
uppercase
global aBc
aBc: nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[uppercase]
[uppercase no]
segment abC
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[uppercase]
[uppercase no]
segment abC
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[uppercase maybe]
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[uppercase maybe]
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[uppercase yes]
segment abC class=dEf
global aBc
extern eXt
import aa Bb cC
export dd Ee
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[uppercase yes]
segment abC class=dEf
global aBc
extern eXt
import aa Bb cC
export dd Ee
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
db 1
sectalign 8
db 2
sectalign 64
db 3
sectalign 8192
sectalign 3
;;;; --reproducible -f obj2
[pragma obj nodepend]
db 1
sectalign 8
db 2
sectalign 64
db 3
sectalign 8192
sectalign 3
;;;; --reproducible -f obj
[pragma obj nodepend]
times 900 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 900 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1017 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1017 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1018 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1018 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1019 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1019 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1020 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1020 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1021 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1021 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 1022 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 1022 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 2034 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 2034 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 2035 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 2035 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 2036 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 2036 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 2037 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 2037 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 3000 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 3000 db 1
dw x
x: db 2
call far x
;;;; --reproducible -f obj
[pragma obj nodepend]
times 400 dw x
x:
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 400 dw x
x:
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use32
times 600 dd x
x:
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use32
times 600 dd x
x:
;;;; --reproducible -f obj
[pragma obj nodepend]
times 200 call e
extern e
;;;; --reproducible -f obj2
[pragma obj nodepend]
times 200 call e
extern e
;;;; --reproducible -f obj
[pragma obj nodepend]
resb 70000
x: dd x
call x
;;;; --reproducible -f obj2
[pragma obj nodepend]
resb 70000
x: dd x
call x
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s use32
resb 70000
global x
x: dd x
call x
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s use32
resb 70000
global x
x: dd x
call x
;;;; --reproducible -f obj
[pragma obj nodepend]
resb 65536
;;;; --reproducible -f obj2
[pragma obj nodepend]
resb 65536
;;;; --reproducible -f obj
[pragma obj nodepend]
resb 65535
;;;; --reproducible -f obj2
[pragma obj nodepend]
resb 65535
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s
resb 65534
db 1
x: dw x
resb 4
dw x
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s
resb 65534
db 1
x: dw x
resb 4
dw x
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s0
dw s1
segment s1
dw s2
segment s2
dw s3
segment s3
dw s4
segment s4
dw s5
segment s5
dw s6
segment s6
dw s7
segment s7
dw s8
segment s8
dw s9
segment s9
dw s10
segment s10
dw s11
segment s11
dw s12
segment s12
dw s13
segment s13
dw s14
segment s14
dw s15
segment s15
dw s16
segment s16
dw s17
segment s17
dw s18
segment s18
dw s19
segment s19
dw s20
segment s20
dw s21
segment s21
dw s22
segment s22
dw s23
segment s23
dw s24
segment s24
dw s25
segment s25
dw s26
segment s26
dw s27
segment s27
dw s28
segment s28
dw s29
segment s29
dw s30
segment s30
dw s31
segment s31
dw s32
segment s32
dw s33
segment s33
dw s34
segment s34
dw s35
segment s35
dw s36
segment s36
dw s37
segment s37
dw s38
segment s38
dw s39
segment s39
dw s40
segment s40
dw s41
segment s41
dw s42
segment s42
dw s43
segment s43
dw s44
segment s44
dw s45
segment s45
dw s46
segment s46
dw s47
segment s47
dw s48
segment s48
dw s49
segment s49
dw s50
segment s50
dw s51
segment s51
dw s52
segment s52
dw s53
segment s53
dw s54
segment s54
dw s55
segment s55
dw s56
segment s56
dw s57
segment s57
dw s58
segment s58
dw s59
segment s59
dw s60
segment s60
dw s61
segment s61
dw s62
segment s62
dw s63
segment s63
dw s64
segment s64
dw s65
segment s65
dw s66
segment s66
dw s67
segment s67
dw s68
segment s68
dw s69
segment s69
dw s70
segment s70
dw s71
segment s71
dw s72
segment s72
dw s73
segment s73
dw s74
segment s74
dw s75
segment s75
dw s76
segment s76
dw s77
segment s77
dw s78
segment s78
dw s79
segment s79
dw s80
segment s80
dw s81
segment s81
dw s82
segment s82
dw s83
segment s83
dw s84
segment s84
dw s85
segment s85
dw s86
segment s86
dw s87
segment s87
dw s88
segment s88
dw s89
segment s89
dw s90
segment s90
dw s91
segment s91
dw s92
segment s92
dw s93
segment s93
dw s94
segment s94
dw s95
segment s95
dw s96
segment s96
dw s97
segment s97
dw s98
segment s98
dw s99
segment s99
dw s100
segment s100
dw s101
segment s101
dw s102
segment s102
dw s103
segment s103
dw s104
segment s104
dw s105
segment s105
dw s106
segment s106
dw s107
segment s107
dw s108
segment s108
dw s109
segment s109
dw s110
segment s110
dw s111
segment s111
dw s112
segment s112
dw s113
segment s113
dw s114
segment s114
dw s115
segment s115
dw s116
segment s116
dw s117
segment s117
dw s118
segment s118
dw s119
segment s119
dw s120
segment s120
dw s121
segment s121
dw s122
segment s122
dw s123
segment s123
dw s124
segment s124
dw s125
segment s125
dw s126
segment s126
dw s127
segment s127
dw s128
segment s128
dw s129
segment s129
dw s130
segment s130
dw s131
segment s131
dw s132
segment s132
dw s133
segment s133
dw s134
segment s134
dw s135
segment s135
dw s136
segment s136
dw s137
segment s137
dw s138
segment s138
dw s139
segment s139
dw s0
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s0
dw s1
segment s1
dw s2
segment s2
dw s3
segment s3
dw s4
segment s4
dw s5
segment s5
dw s6
segment s6
dw s7
segment s7
dw s8
segment s8
dw s9
segment s9
dw s10
segment s10
dw s11
segment s11
dw s12
segment s12
dw s13
segment s13
dw s14
segment s14
dw s15
segment s15
dw s16
segment s16
dw s17
segment s17
dw s18
segment s18
dw s19
segment s19
dw s20
segment s20
dw s21
segment s21
dw s22
segment s22
dw s23
segment s23
dw s24
segment s24
dw s25
segment s25
dw s26
segment s26
dw s27
segment s27
dw s28
segment s28
dw s29
segment s29
dw s30
segment s30
dw s31
segment s31
dw s32
segment s32
dw s33
segment s33
dw s34
segment s34
dw s35
segment s35
dw s36
segment s36
dw s37
segment s37
dw s38
segment s38
dw s39
segment s39
dw s40
segment s40
dw s41
segment s41
dw s42
segment s42
dw s43
segment s43
dw s44
segment s44
dw s45
segment s45
dw s46
segment s46
dw s47
segment s47
dw s48
segment s48
dw s49
segment s49
dw s50
segment s50
dw s51
segment s51
dw s52
segment s52
dw s53
segment s53
dw s54
segment s54
dw s55
segment s55
dw s56
segment s56
dw s57
segment s57
dw s58
segment s58
dw s59
segment s59
dw s60
segment s60
dw s61
segment s61
dw s62
segment s62
dw s63
segment s63
dw s64
segment s64
dw s65
segment s65
dw s66
segment s66
dw s67
segment s67
dw s68
segment s68
dw s69
segment s69
dw s70
segment s70
dw s71
segment s71
dw s72
segment s72
dw s73
segment s73
dw s74
segment s74
dw s75
segment s75
dw s76
segment s76
dw s77
segment s77
dw s78
segment s78
dw s79
segment s79
dw s80
segment s80
dw s81
segment s81
dw s82
segment s82
dw s83
segment s83
dw s84
segment s84
dw s85
segment s85
dw s86
segment s86
dw s87
segment s87
dw s88
segment s88
dw s89
segment s89
dw s90
segment s90
dw s91
segment s91
dw s92
segment s92
dw s93
segment s93
dw s94
segment s94
dw s95
segment s95
dw s96
segment s96
dw s97
segment s97
dw s98
segment s98
dw s99
segment s99
dw s100
segment s100
dw s101
segment s101
dw s102
segment s102
dw s103
segment s103
dw s104
segment s104
dw s105
segment s105
dw s106
segment s106
dw s107
segment s107
dw s108
segment s108
dw s109
segment s109
dw s110
segment s110
dw s111
segment s111
dw s112
segment s112
dw s113
segment s113
dw s114
segment s114
dw s115
segment s115
dw s116
segment s116
dw s117
segment s117
dw s118
segment s118
dw s119
segment s119
dw s120
segment s120
dw s121
segment s121
dw s122
segment s122
dw s123
segment s123
dw s124
segment s124
dw s125
segment s125
dw s126
segment s126
dw s127
segment s127
dw s128
segment s128
dw s129
segment s129
dw s130
segment s130
dw s131
segment s131
dw s132
segment s132
dw s133
segment s133
dw s134
segment s134
dw s135
segment s135
dw s136
segment s136
dw s137
segment s137
dw s138
segment s138
dw s139
segment s139
dw s0
;;;; --reproducible -f obj
[pragma obj nodepend]
global symbol_number_0
symbol_number_0: nop
global symbol_number_1
symbol_number_1: nop
global symbol_number_2
symbol_number_2: nop
global symbol_number_3
symbol_number_3: nop
global symbol_number_4
symbol_number_4: nop
global symbol_number_5
symbol_number_5: nop
global symbol_number_6
symbol_number_6: nop
global symbol_number_7
symbol_number_7: nop
global symbol_number_8
symbol_number_8: nop
global symbol_number_9
symbol_number_9: nop
global symbol_number_10
symbol_number_10: nop
global symbol_number_11
symbol_number_11: nop
global symbol_number_12
symbol_number_12: nop
global symbol_number_13
symbol_number_13: nop
global symbol_number_14
symbol_number_14: nop
global symbol_number_15
symbol_number_15: nop
global symbol_number_16
symbol_number_16: nop
global symbol_number_17
symbol_number_17: nop
global symbol_number_18
symbol_number_18: nop
global symbol_number_19
symbol_number_19: nop
global symbol_number_20
symbol_number_20: nop
global symbol_number_21
symbol_number_21: nop
global symbol_number_22
symbol_number_22: nop
global symbol_number_23
symbol_number_23: nop
global symbol_number_24
symbol_number_24: nop
global symbol_number_25
symbol_number_25: nop
global symbol_number_26
symbol_number_26: nop
global symbol_number_27
symbol_number_27: nop
global symbol_number_28
symbol_number_28: nop
global symbol_number_29
symbol_number_29: nop
global symbol_number_30
symbol_number_30: nop
global symbol_number_31
symbol_number_31: nop
global symbol_number_32
symbol_number_32: nop
global symbol_number_33
symbol_number_33: nop
global symbol_number_34
symbol_number_34: nop
global symbol_number_35
symbol_number_35: nop
global symbol_number_36
symbol_number_36: nop
global symbol_number_37
symbol_number_37: nop
global symbol_number_38
symbol_number_38: nop
global symbol_number_39
symbol_number_39: nop
global symbol_number_40
symbol_number_40: nop
global symbol_number_41
symbol_number_41: nop
global symbol_number_42
symbol_number_42: nop
global symbol_number_43
symbol_number_43: nop
global symbol_number_44
symbol_number_44: nop
global symbol_number_45
symbol_number_45: nop
global symbol_number_46
symbol_number_46: nop
global symbol_number_47
symbol_number_47: nop
global symbol_number_48
symbol_number_48: nop
global symbol_number_49
symbol_number_49: nop
global symbol_number_50
symbol_number_50: nop
global symbol_number_51
symbol_number_51: nop
global symbol_number_52
symbol_number_52: nop
global symbol_number_53
symbol_number_53: nop
global symbol_number_54
symbol_number_54: nop
global symbol_number_55
symbol_number_55: nop
global symbol_number_56
symbol_number_56: nop
global symbol_number_57
symbol_number_57: nop
global symbol_number_58
symbol_number_58: nop
global symbol_number_59
symbol_number_59: nop
global symbol_number_60
symbol_number_60: nop
global symbol_number_61
symbol_number_61: nop
global symbol_number_62
symbol_number_62: nop
global symbol_number_63
symbol_number_63: nop
global symbol_number_64
symbol_number_64: nop
global symbol_number_65
symbol_number_65: nop
global symbol_number_66
symbol_number_66: nop
global symbol_number_67
symbol_number_67: nop
global symbol_number_68
symbol_number_68: nop
global symbol_number_69
symbol_number_69: nop
global symbol_number_70
symbol_number_70: nop
global symbol_number_71
symbol_number_71: nop
global symbol_number_72
symbol_number_72: nop
global symbol_number_73
symbol_number_73: nop
global symbol_number_74
symbol_number_74: nop
global symbol_number_75
symbol_number_75: nop
global symbol_number_76
symbol_number_76: nop
global symbol_number_77
symbol_number_77: nop
global symbol_number_78
symbol_number_78: nop
global symbol_number_79
symbol_number_79: nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
global symbol_number_0
symbol_number_0: nop
global symbol_number_1
symbol_number_1: nop
global symbol_number_2
symbol_number_2: nop
global symbol_number_3
symbol_number_3: nop
global symbol_number_4
symbol_number_4: nop
global symbol_number_5
symbol_number_5: nop
global symbol_number_6
symbol_number_6: nop
global symbol_number_7
symbol_number_7: nop
global symbol_number_8
symbol_number_8: nop
global symbol_number_9
symbol_number_9: nop
global symbol_number_10
symbol_number_10: nop
global symbol_number_11
symbol_number_11: nop
global symbol_number_12
symbol_number_12: nop
global symbol_number_13
symbol_number_13: nop
global symbol_number_14
symbol_number_14: nop
global symbol_number_15
symbol_number_15: nop
global symbol_number_16
symbol_number_16: nop
global symbol_number_17
symbol_number_17: nop
global symbol_number_18
symbol_number_18: nop
global symbol_number_19
symbol_number_19: nop
global symbol_number_20
symbol_number_20: nop
global symbol_number_21
symbol_number_21: nop
global symbol_number_22
symbol_number_22: nop
global symbol_number_23
symbol_number_23: nop
global symbol_number_24
symbol_number_24: nop
global symbol_number_25
symbol_number_25: nop
global symbol_number_26
symbol_number_26: nop
global symbol_number_27
symbol_number_27: nop
global symbol_number_28
symbol_number_28: nop
global symbol_number_29
symbol_number_29: nop
global symbol_number_30
symbol_number_30: nop
global symbol_number_31
symbol_number_31: nop
global symbol_number_32
symbol_number_32: nop
global symbol_number_33
symbol_number_33: nop
global symbol_number_34
symbol_number_34: nop
global symbol_number_35
symbol_number_35: nop
global symbol_number_36
symbol_number_36: nop
global symbol_number_37
symbol_number_37: nop
global symbol_number_38
symbol_number_38: nop
global symbol_number_39
symbol_number_39: nop
global symbol_number_40
symbol_number_40: nop
global symbol_number_41
symbol_number_41: nop
global symbol_number_42
symbol_number_42: nop
global symbol_number_43
symbol_number_43: nop
global symbol_number_44
symbol_number_44: nop
global symbol_number_45
symbol_number_45: nop
global symbol_number_46
symbol_number_46: nop
global symbol_number_47
symbol_number_47: nop
global symbol_number_48
symbol_number_48: nop
global symbol_number_49
symbol_number_49: nop
global symbol_number_50
symbol_number_50: nop
global symbol_number_51
symbol_number_51: nop
global symbol_number_52
symbol_number_52: nop
global symbol_number_53
symbol_number_53: nop
global symbol_number_54
symbol_number_54: nop
global symbol_number_55
symbol_number_55: nop
global symbol_number_56
symbol_number_56: nop
global symbol_number_57
symbol_number_57: nop
global symbol_number_58
symbol_number_58: nop
global symbol_number_59
symbol_number_59: nop
global symbol_number_60
symbol_number_60: nop
global symbol_number_61
symbol_number_61: nop
global symbol_number_62
symbol_number_62: nop
global symbol_number_63
symbol_number_63: nop
global symbol_number_64
symbol_number_64: nop
global symbol_number_65
symbol_number_65: nop
global symbol_number_66
symbol_number_66: nop
global symbol_number_67
symbol_number_67: nop
global symbol_number_68
symbol_number_68: nop
global symbol_number_69
symbol_number_69: nop
global symbol_number_70
symbol_number_70: nop
global symbol_number_71
symbol_number_71: nop
global symbol_number_72
symbol_number_72: nop
global symbol_number_73
symbol_number_73: nop
global symbol_number_74
symbol_number_74: nop
global symbol_number_75
symbol_number_75: nop
global symbol_number_76
symbol_number_76: nop
global symbol_number_77
symbol_number_77: nop
global symbol_number_78
symbol_number_78: nop
global symbol_number_79
symbol_number_79: nop
;;;; --reproducible -f obj
[pragma obj nodepend]
extern external_number_0
dw external_number_0
extern external_number_1
dw external_number_1
extern external_number_2
dw external_number_2
extern external_number_3
dw external_number_3
extern external_number_4
dw external_number_4
extern external_number_5
dw external_number_5
extern external_number_6
dw external_number_6
extern external_number_7
dw external_number_7
extern external_number_8
dw external_number_8
extern external_number_9
dw external_number_9
extern external_number_10
dw external_number_10
extern external_number_11
dw external_number_11
extern external_number_12
dw external_number_12
extern external_number_13
dw external_number_13
extern external_number_14
dw external_number_14
extern external_number_15
dw external_number_15
extern external_number_16
dw external_number_16
extern external_number_17
dw external_number_17
extern external_number_18
dw external_number_18
extern external_number_19
dw external_number_19
extern external_number_20
dw external_number_20
extern external_number_21
dw external_number_21
extern external_number_22
dw external_number_22
extern external_number_23
dw external_number_23
extern external_number_24
dw external_number_24
extern external_number_25
dw external_number_25
extern external_number_26
dw external_number_26
extern external_number_27
dw external_number_27
extern external_number_28
dw external_number_28
extern external_number_29
dw external_number_29
extern external_number_30
dw external_number_30
extern external_number_31
dw external_number_31
extern external_number_32
dw external_number_32
extern external_number_33
dw external_number_33
extern external_number_34
dw external_number_34
extern external_number_35
dw external_number_35
extern external_number_36
dw external_number_36
extern external_number_37
dw external_number_37
extern external_number_38
dw external_number_38
extern external_number_39
dw external_number_39
extern external_number_40
dw external_number_40
extern external_number_41
dw external_number_41
extern external_number_42
dw external_number_42
extern external_number_43
dw external_number_43
extern external_number_44
dw external_number_44
extern external_number_45
dw external_number_45
extern external_number_46
dw external_number_46
extern external_number_47
dw external_number_47
extern external_number_48
dw external_number_48
extern external_number_49
dw external_number_49
extern external_number_50
dw external_number_50
extern external_number_51
dw external_number_51
extern external_number_52
dw external_number_52
extern external_number_53
dw external_number_53
extern external_number_54
dw external_number_54
extern external_number_55
dw external_number_55
extern external_number_56
dw external_number_56
extern external_number_57
dw external_number_57
extern external_number_58
dw external_number_58
extern external_number_59
dw external_number_59
extern external_number_60
dw external_number_60
extern external_number_61
dw external_number_61
extern external_number_62
dw external_number_62
extern external_number_63
dw external_number_63
extern external_number_64
dw external_number_64
extern external_number_65
dw external_number_65
extern external_number_66
dw external_number_66
extern external_number_67
dw external_number_67
extern external_number_68
dw external_number_68
extern external_number_69
dw external_number_69
extern external_number_70
dw external_number_70
extern external_number_71
dw external_number_71
extern external_number_72
dw external_number_72
extern external_number_73
dw external_number_73
extern external_number_74
dw external_number_74
extern external_number_75
dw external_number_75
extern external_number_76
dw external_number_76
extern external_number_77
dw external_number_77
extern external_number_78
dw external_number_78
extern external_number_79
dw external_number_79
extern external_number_80
dw external_number_80
extern external_number_81
dw external_number_81
extern external_number_82
dw external_number_82
extern external_number_83
dw external_number_83
extern external_number_84
dw external_number_84
extern external_number_85
dw external_number_85
extern external_number_86
dw external_number_86
extern external_number_87
dw external_number_87
extern external_number_88
dw external_number_88
extern external_number_89
dw external_number_89
extern external_number_90
dw external_number_90
extern external_number_91
dw external_number_91
extern external_number_92
dw external_number_92
extern external_number_93
dw external_number_93
extern external_number_94
dw external_number_94
extern external_number_95
dw external_number_95
extern external_number_96
dw external_number_96
extern external_number_97
dw external_number_97
extern external_number_98
dw external_number_98
extern external_number_99
dw external_number_99
extern external_number_100
dw external_number_100
extern external_number_101
dw external_number_101
extern external_number_102
dw external_number_102
extern external_number_103
dw external_number_103
extern external_number_104
dw external_number_104
extern external_number_105
dw external_number_105
extern external_number_106
dw external_number_106
extern external_number_107
dw external_number_107
extern external_number_108
dw external_number_108
extern external_number_109
dw external_number_109
extern external_number_110
dw external_number_110
extern external_number_111
dw external_number_111
extern external_number_112
dw external_number_112
extern external_number_113
dw external_number_113
extern external_number_114
dw external_number_114
extern external_number_115
dw external_number_115
extern external_number_116
dw external_number_116
extern external_number_117
dw external_number_117
extern external_number_118
dw external_number_118
extern external_number_119
dw external_number_119
extern external_number_120
dw external_number_120
extern external_number_121
dw external_number_121
extern external_number_122
dw external_number_122
extern external_number_123
dw external_number_123
extern external_number_124
dw external_number_124
extern external_number_125
dw external_number_125
extern external_number_126
dw external_number_126
extern external_number_127
dw external_number_127
extern external_number_128
dw external_number_128
extern external_number_129
dw external_number_129
extern external_number_130
dw external_number_130
extern external_number_131
dw external_number_131
extern external_number_132
dw external_number_132
extern external_number_133
dw external_number_133
extern external_number_134
dw external_number_134
extern external_number_135
dw external_number_135
extern external_number_136
dw external_number_136
extern external_number_137
dw external_number_137
extern external_number_138
dw external_number_138
extern external_number_139
dw external_number_139
extern external_number_140
dw external_number_140
extern external_number_141
dw external_number_141
extern external_number_142
dw external_number_142
extern external_number_143
dw external_number_143
extern external_number_144
dw external_number_144
extern external_number_145
dw external_number_145
extern external_number_146
dw external_number_146
extern external_number_147
dw external_number_147
extern external_number_148
dw external_number_148
extern external_number_149
dw external_number_149
extern external_number_150
dw external_number_150
extern external_number_151
dw external_number_151
extern external_number_152
dw external_number_152
extern external_number_153
dw external_number_153
extern external_number_154
dw external_number_154
extern external_number_155
dw external_number_155
extern external_number_156
dw external_number_156
extern external_number_157
dw external_number_157
extern external_number_158
dw external_number_158
extern external_number_159
dw external_number_159
extern external_number_160
dw external_number_160
extern external_number_161
dw external_number_161
extern external_number_162
dw external_number_162
extern external_number_163
dw external_number_163
extern external_number_164
dw external_number_164
extern external_number_165
dw external_number_165
extern external_number_166
dw external_number_166
extern external_number_167
dw external_number_167
extern external_number_168
dw external_number_168
extern external_number_169
dw external_number_169
extern external_number_170
dw external_number_170
extern external_number_171
dw external_number_171
extern external_number_172
dw external_number_172
extern external_number_173
dw external_number_173
extern external_number_174
dw external_number_174
extern external_number_175
dw external_number_175
extern external_number_176
dw external_number_176
extern external_number_177
dw external_number_177
extern external_number_178
dw external_number_178
extern external_number_179
dw external_number_179
extern external_number_180
dw external_number_180
extern external_number_181
dw external_number_181
extern external_number_182
dw external_number_182
extern external_number_183
dw external_number_183
extern external_number_184
dw external_number_184
extern external_number_185
dw external_number_185
extern external_number_186
dw external_number_186
extern external_number_187
dw external_number_187
extern external_number_188
dw external_number_188
extern external_number_189
dw external_number_189
extern external_number_190
dw external_number_190
extern external_number_191
dw external_number_191
extern external_number_192
dw external_number_192
extern external_number_193
dw external_number_193
extern external_number_194
dw external_number_194
extern external_number_195
dw external_number_195
extern external_number_196
dw external_number_196
extern external_number_197
dw external_number_197
extern external_number_198
dw external_number_198
extern external_number_199
dw external_number_199
extern external_number_200
dw external_number_200
extern external_number_201
dw external_number_201
extern external_number_202
dw external_number_202
extern external_number_203
dw external_number_203
extern external_number_204
dw external_number_204
extern external_number_205
dw external_number_205
extern external_number_206
dw external_number_206
extern external_number_207
dw external_number_207
extern external_number_208
dw external_number_208
extern external_number_209
dw external_number_209
extern external_number_210
dw external_number_210
extern external_number_211
dw external_number_211
extern external_number_212
dw external_number_212
extern external_number_213
dw external_number_213
extern external_number_214
dw external_number_214
extern external_number_215
dw external_number_215
extern external_number_216
dw external_number_216
extern external_number_217
dw external_number_217
extern external_number_218
dw external_number_218
extern external_number_219
dw external_number_219
extern external_number_220
dw external_number_220
extern external_number_221
dw external_number_221
extern external_number_222
dw external_number_222
extern external_number_223
dw external_number_223
extern external_number_224
dw external_number_224
extern external_number_225
dw external_number_225
extern external_number_226
dw external_number_226
extern external_number_227
dw external_number_227
extern external_number_228
dw external_number_228
extern external_number_229
dw external_number_229
extern external_number_230
dw external_number_230
extern external_number_231
dw external_number_231
extern external_number_232
dw external_number_232
extern external_number_233
dw external_number_233
extern external_number_234
dw external_number_234
extern external_number_235
dw external_number_235
extern external_number_236
dw external_number_236
extern external_number_237
dw external_number_237
extern external_number_238
dw external_number_238
extern external_number_239
dw external_number_239
extern external_number_240
dw external_number_240
extern external_number_241
dw external_number_241
extern external_number_242
dw external_number_242
extern external_number_243
dw external_number_243
extern external_number_244
dw external_number_244
extern external_number_245
dw external_number_245
extern external_number_246
dw external_number_246
extern external_number_247
dw external_number_247
extern external_number_248
dw external_number_248
extern external_number_249
dw external_number_249
extern external_number_250
dw external_number_250
extern external_number_251
dw external_number_251
extern external_number_252
dw external_number_252
extern external_number_253
dw external_number_253
extern external_number_254
dw external_number_254
extern external_number_255
dw external_number_255
extern external_number_256
dw external_number_256
extern external_number_257
dw external_number_257
extern external_number_258
dw external_number_258
extern external_number_259
dw external_number_259
extern external_number_260
dw external_number_260
extern external_number_261
dw external_number_261
extern external_number_262
dw external_number_262
extern external_number_263
dw external_number_263
extern external_number_264
dw external_number_264
extern external_number_265
dw external_number_265
extern external_number_266
dw external_number_266
extern external_number_267
dw external_number_267
extern external_number_268
dw external_number_268
extern external_number_269
dw external_number_269
extern external_number_270
dw external_number_270
extern external_number_271
dw external_number_271
extern external_number_272
dw external_number_272
extern external_number_273
dw external_number_273
extern external_number_274
dw external_number_274
extern external_number_275
dw external_number_275
extern external_number_276
dw external_number_276
extern external_number_277
dw external_number_277
extern external_number_278
dw external_number_278
extern external_number_279
dw external_number_279
extern external_number_280
dw external_number_280
extern external_number_281
dw external_number_281
extern external_number_282
dw external_number_282
extern external_number_283
dw external_number_283
extern external_number_284
dw external_number_284
extern external_number_285
dw external_number_285
extern external_number_286
dw external_number_286
extern external_number_287
dw external_number_287
extern external_number_288
dw external_number_288
extern external_number_289
dw external_number_289
extern external_number_290
dw external_number_290
extern external_number_291
dw external_number_291
extern external_number_292
dw external_number_292
extern external_number_293
dw external_number_293
extern external_number_294
dw external_number_294
extern external_number_295
dw external_number_295
extern external_number_296
dw external_number_296
extern external_number_297
dw external_number_297
extern external_number_298
dw external_number_298
extern external_number_299
dw external_number_299
;;;; --reproducible -f obj2
[pragma obj nodepend]
extern external_number_0
dw external_number_0
extern external_number_1
dw external_number_1
extern external_number_2
dw external_number_2
extern external_number_3
dw external_number_3
extern external_number_4
dw external_number_4
extern external_number_5
dw external_number_5
extern external_number_6
dw external_number_6
extern external_number_7
dw external_number_7
extern external_number_8
dw external_number_8
extern external_number_9
dw external_number_9
extern external_number_10
dw external_number_10
extern external_number_11
dw external_number_11
extern external_number_12
dw external_number_12
extern external_number_13
dw external_number_13
extern external_number_14
dw external_number_14
extern external_number_15
dw external_number_15
extern external_number_16
dw external_number_16
extern external_number_17
dw external_number_17
extern external_number_18
dw external_number_18
extern external_number_19
dw external_number_19
extern external_number_20
dw external_number_20
extern external_number_21
dw external_number_21
extern external_number_22
dw external_number_22
extern external_number_23
dw external_number_23
extern external_number_24
dw external_number_24
extern external_number_25
dw external_number_25
extern external_number_26
dw external_number_26
extern external_number_27
dw external_number_27
extern external_number_28
dw external_number_28
extern external_number_29
dw external_number_29
extern external_number_30
dw external_number_30
extern external_number_31
dw external_number_31
extern external_number_32
dw external_number_32
extern external_number_33
dw external_number_33
extern external_number_34
dw external_number_34
extern external_number_35
dw external_number_35
extern external_number_36
dw external_number_36
extern external_number_37
dw external_number_37
extern external_number_38
dw external_number_38
extern external_number_39
dw external_number_39
extern external_number_40
dw external_number_40
extern external_number_41
dw external_number_41
extern external_number_42
dw external_number_42
extern external_number_43
dw external_number_43
extern external_number_44
dw external_number_44
extern external_number_45
dw external_number_45
extern external_number_46
dw external_number_46
extern external_number_47
dw external_number_47
extern external_number_48
dw external_number_48
extern external_number_49
dw external_number_49
extern external_number_50
dw external_number_50
extern external_number_51
dw external_number_51
extern external_number_52
dw external_number_52
extern external_number_53
dw external_number_53
extern external_number_54
dw external_number_54
extern external_number_55
dw external_number_55
extern external_number_56
dw external_number_56
extern external_number_57
dw external_number_57
extern external_number_58
dw external_number_58
extern external_number_59
dw external_number_59
extern external_number_60
dw external_number_60
extern external_number_61
dw external_number_61
extern external_number_62
dw external_number_62
extern external_number_63
dw external_number_63
extern external_number_64
dw external_number_64
extern external_number_65
dw external_number_65
extern external_number_66
dw external_number_66
extern external_number_67
dw external_number_67
extern external_number_68
dw external_number_68
extern external_number_69
dw external_number_69
extern external_number_70
dw external_number_70
extern external_number_71
dw external_number_71
extern external_number_72
dw external_number_72
extern external_number_73
dw external_number_73
extern external_number_74
dw external_number_74
extern external_number_75
dw external_number_75
extern external_number_76
dw external_number_76
extern external_number_77
dw external_number_77
extern external_number_78
dw external_number_78
extern external_number_79
dw external_number_79
extern external_number_80
dw external_number_80
extern external_number_81
dw external_number_81
extern external_number_82
dw external_number_82
extern external_number_83
dw external_number_83
extern external_number_84
dw external_number_84
extern external_number_85
dw external_number_85
extern external_number_86
dw external_number_86
extern external_number_87
dw external_number_87
extern external_number_88
dw external_number_88
extern external_number_89
dw external_number_89
extern external_number_90
dw external_number_90
extern external_number_91
dw external_number_91
extern external_number_92
dw external_number_92
extern external_number_93
dw external_number_93
extern external_number_94
dw external_number_94
extern external_number_95
dw external_number_95
extern external_number_96
dw external_number_96
extern external_number_97
dw external_number_97
extern external_number_98
dw external_number_98
extern external_number_99
dw external_number_99
extern external_number_100
dw external_number_100
extern external_number_101
dw external_number_101
extern external_number_102
dw external_number_102
extern external_number_103
dw external_number_103
extern external_number_104
dw external_number_104
extern external_number_105
dw external_number_105
extern external_number_106
dw external_number_106
extern external_number_107
dw external_number_107
extern external_number_108
dw external_number_108
extern external_number_109
dw external_number_109
extern external_number_110
dw external_number_110
extern external_number_111
dw external_number_111
extern external_number_112
dw external_number_112
extern external_number_113
dw external_number_113
extern external_number_114
dw external_number_114
extern external_number_115
dw external_number_115
extern external_number_116
dw external_number_116
extern external_number_117
dw external_number_117
extern external_number_118
dw external_number_118
extern external_number_119
dw external_number_119
extern external_number_120
dw external_number_120
extern external_number_121
dw external_number_121
extern external_number_122
dw external_number_122
extern external_number_123
dw external_number_123
extern external_number_124
dw external_number_124
extern external_number_125
dw external_number_125
extern external_number_126
dw external_number_126
extern external_number_127
dw external_number_127
extern external_number_128
dw external_number_128
extern external_number_129
dw external_number_129
extern external_number_130
dw external_number_130
extern external_number_131
dw external_number_131
extern external_number_132
dw external_number_132
extern external_number_133
dw external_number_133
extern external_number_134
dw external_number_134
extern external_number_135
dw external_number_135
extern external_number_136
dw external_number_136
extern external_number_137
dw external_number_137
extern external_number_138
dw external_number_138
extern external_number_139
dw external_number_139
extern external_number_140
dw external_number_140
extern external_number_141
dw external_number_141
extern external_number_142
dw external_number_142
extern external_number_143
dw external_number_143
extern external_number_144
dw external_number_144
extern external_number_145
dw external_number_145
extern external_number_146
dw external_number_146
extern external_number_147
dw external_number_147
extern external_number_148
dw external_number_148
extern external_number_149
dw external_number_149
extern external_number_150
dw external_number_150
extern external_number_151
dw external_number_151
extern external_number_152
dw external_number_152
extern external_number_153
dw external_number_153
extern external_number_154
dw external_number_154
extern external_number_155
dw external_number_155
extern external_number_156
dw external_number_156
extern external_number_157
dw external_number_157
extern external_number_158
dw external_number_158
extern external_number_159
dw external_number_159
extern external_number_160
dw external_number_160
extern external_number_161
dw external_number_161
extern external_number_162
dw external_number_162
extern external_number_163
dw external_number_163
extern external_number_164
dw external_number_164
extern external_number_165
dw external_number_165
extern external_number_166
dw external_number_166
extern external_number_167
dw external_number_167
extern external_number_168
dw external_number_168
extern external_number_169
dw external_number_169
extern external_number_170
dw external_number_170
extern external_number_171
dw external_number_171
extern external_number_172
dw external_number_172
extern external_number_173
dw external_number_173
extern external_number_174
dw external_number_174
extern external_number_175
dw external_number_175
extern external_number_176
dw external_number_176
extern external_number_177
dw external_number_177
extern external_number_178
dw external_number_178
extern external_number_179
dw external_number_179
extern external_number_180
dw external_number_180
extern external_number_181
dw external_number_181
extern external_number_182
dw external_number_182
extern external_number_183
dw external_number_183
extern external_number_184
dw external_number_184
extern external_number_185
dw external_number_185
extern external_number_186
dw external_number_186
extern external_number_187
dw external_number_187
extern external_number_188
dw external_number_188
extern external_number_189
dw external_number_189
extern external_number_190
dw external_number_190
extern external_number_191
dw external_number_191
extern external_number_192
dw external_number_192
extern external_number_193
dw external_number_193
extern external_number_194
dw external_number_194
extern external_number_195
dw external_number_195
extern external_number_196
dw external_number_196
extern external_number_197
dw external_number_197
extern external_number_198
dw external_number_198
extern external_number_199
dw external_number_199
extern external_number_200
dw external_number_200
extern external_number_201
dw external_number_201
extern external_number_202
dw external_number_202
extern external_number_203
dw external_number_203
extern external_number_204
dw external_number_204
extern external_number_205
dw external_number_205
extern external_number_206
dw external_number_206
extern external_number_207
dw external_number_207
extern external_number_208
dw external_number_208
extern external_number_209
dw external_number_209
extern external_number_210
dw external_number_210
extern external_number_211
dw external_number_211
extern external_number_212
dw external_number_212
extern external_number_213
dw external_number_213
extern external_number_214
dw external_number_214
extern external_number_215
dw external_number_215
extern external_number_216
dw external_number_216
extern external_number_217
dw external_number_217
extern external_number_218
dw external_number_218
extern external_number_219
dw external_number_219
extern external_number_220
dw external_number_220
extern external_number_221
dw external_number_221
extern external_number_222
dw external_number_222
extern external_number_223
dw external_number_223
extern external_number_224
dw external_number_224
extern external_number_225
dw external_number_225
extern external_number_226
dw external_number_226
extern external_number_227
dw external_number_227
extern external_number_228
dw external_number_228
extern external_number_229
dw external_number_229
extern external_number_230
dw external_number_230
extern external_number_231
dw external_number_231
extern external_number_232
dw external_number_232
extern external_number_233
dw external_number_233
extern external_number_234
dw external_number_234
extern external_number_235
dw external_number_235
extern external_number_236
dw external_number_236
extern external_number_237
dw external_number_237
extern external_number_238
dw external_number_238
extern external_number_239
dw external_number_239
extern external_number_240
dw external_number_240
extern external_number_241
dw external_number_241
extern external_number_242
dw external_number_242
extern external_number_243
dw external_number_243
extern external_number_244
dw external_number_244
extern external_number_245
dw external_number_245
extern external_number_246
dw external_number_246
extern external_number_247
dw external_number_247
extern external_number_248
dw external_number_248
extern external_number_249
dw external_number_249
extern external_number_250
dw external_number_250
extern external_number_251
dw external_number_251
extern external_number_252
dw external_number_252
extern external_number_253
dw external_number_253
extern external_number_254
dw external_number_254
extern external_number_255
dw external_number_255
extern external_number_256
dw external_number_256
extern external_number_257
dw external_number_257
extern external_number_258
dw external_number_258
extern external_number_259
dw external_number_259
extern external_number_260
dw external_number_260
extern external_number_261
dw external_number_261
extern external_number_262
dw external_number_262
extern external_number_263
dw external_number_263
extern external_number_264
dw external_number_264
extern external_number_265
dw external_number_265
extern external_number_266
dw external_number_266
extern external_number_267
dw external_number_267
extern external_number_268
dw external_number_268
extern external_number_269
dw external_number_269
extern external_number_270
dw external_number_270
extern external_number_271
dw external_number_271
extern external_number_272
dw external_number_272
extern external_number_273
dw external_number_273
extern external_number_274
dw external_number_274
extern external_number_275
dw external_number_275
extern external_number_276
dw external_number_276
extern external_number_277
dw external_number_277
extern external_number_278
dw external_number_278
extern external_number_279
dw external_number_279
extern external_number_280
dw external_number_280
extern external_number_281
dw external_number_281
extern external_number_282
dw external_number_282
extern external_number_283
dw external_number_283
extern external_number_284
dw external_number_284
extern external_number_285
dw external_number_285
extern external_number_286
dw external_number_286
extern external_number_287
dw external_number_287
extern external_number_288
dw external_number_288
extern external_number_289
dw external_number_289
extern external_number_290
dw external_number_290
extern external_number_291
dw external_number_291
extern external_number_292
dw external_number_292
extern external_number_293
dw external_number_293
extern external_number_294
dw external_number_294
extern external_number_295
dw external_number_295
extern external_number_296
dw external_number_296
extern external_number_297
dw external_number_297
extern external_number_298
dw external_number_298
extern external_number_299
dw external_number_299
;;;; --reproducible -f obj
[pragma obj nodepend]
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop
extern xnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
segment snnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
global nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn: nop
extern xnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
segment snnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
db 1
dq x
x: db x
dq e
extern e
db e
;;;; --reproducible -f obj2
[pragma obj nodepend]
db 1
dq x
x: db x
dq e
extern e
db e
;;;; --reproducible -f obj
[pragma obj nodepend]
dt x
x:
;;;; --reproducible -f obj2
[pragma obj nodepend]
dt x
x:
;;;; --reproducible -f obj
[pragma obj nodepend]
mov eax,seg x
x: dd seg x
dd seg x + 1
dd seg x+0x10000
;;;; --reproducible -f obj2
[pragma obj nodepend]
mov eax,seg x
x: dd seg x
dd seg x + 1
dd seg x+0x10000
;;;; --reproducible -f obj
[pragma obj nodepend]
dw e - $
extern e
dw $$ - e
dw e-x
x: jmp 5
call 5
dd e - $
;;;; --reproducible -f obj2
[pragma obj nodepend]
dw e - $
extern e
dw $$ - e
dw e-x
x: jmp 5
call 5
dd e - $
;;;; --reproducible -f obj
[pragma obj nodepend]
dw x wrt 0x40
x:
;;;; --reproducible -f obj2
[pragma obj nodepend]
dw x wrt 0x40
x:
;;;; --reproducible -f obj
[pragma obj nodepend]
dw x wrt y
x:
y equ 4
;;;; --reproducible -f obj2
[pragma obj nodepend]
dw x wrt y
x:
y equ 4
;;;; --reproducible -f obj
[pragma obj nodepend]
dw s
absolute 5
s:
;;;; --reproducible -f obj2
[pragma obj nodepend]
dw s
absolute 5
s:
;;;; --reproducible -f obj
[pragma obj nodepend]
bits 64
lea rax,[rel x]
mov dword [rel e],5
x: call e
extern e
;;;; --reproducible -f obj2
[pragma obj nodepend]
bits 64
lea rax,[rel x]
mov dword [rel e],5
x: call e
extern e
;;;; --reproducible -f obj -g
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj -g
[pragma obj nodepend]

;;;; --reproducible -f obj2 -g
[pragma obj nodepend]

;;;; --reproducible -f obj -g
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
nop
;;;; --reproducible -f obj -g
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj -g -F borland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj2 -g -F borland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj -g -F borland
[pragma obj nodepend]

;;;; --reproducible -f obj2 -g -F borland
[pragma obj nodepend]

;;;; --reproducible -f obj -g -F borland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2 -g -F borland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj -g -F borland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj2 -g -F borland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj -g -F null
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj2 -g -F null
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj -g -F null
[pragma obj nodepend]

;;;; --reproducible -f obj2 -g -F null
[pragma obj nodepend]

;;;; --reproducible -f obj -g -F null
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2 -g -F null
[pragma obj nodepend]
nop
;;;; --reproducible -f obj -g -F null
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj2 -g -F null
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj -F borland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj2 -F borland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj -F borland
[pragma obj nodepend]

;;;; --reproducible -f obj2 -F borland
[pragma obj nodepend]

;;;; --reproducible -f obj -F borland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2 -F borland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj -F borland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj2 -F borland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj -gborland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj2 -gborland
[pragma obj nodepend]
segment code use16 class=CODE
..start: mov ax,1
l1: db 1
l2: dw 1,2,3
l3: dd 1
l4: dq 1
l5: dt 1.0
l6: resd 10
l7: dd 1.5
l8: db 'hello'
.loc: nop
segment dat use32
a1: dw 5
  nop
group g dat
global a1
k equ 5
;;;; --reproducible -f obj -gborland
[pragma obj nodepend]

;;;; --reproducible -f obj2 -gborland
[pragma obj nodepend]

;;;; --reproducible -f obj -gborland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj2 -gborland
[pragma obj nodepend]
nop
;;;; --reproducible -f obj -gborland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj2 -gborland
[pragma obj nodepend]
x: nop
y: dw 4
;;;; --reproducible -f obj -g
[pragma obj nodepend]
%line 5+1 One.ASM
nop
nop
%line 9+1 two.asm
nop
%line 3+1 one.asm
nop
segment t
nop
segment u use32
resb 70000
nop
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
%line 5+1 One.ASM
nop
nop
%line 9+1 two.asm
nop
%line 3+1 one.asm
nop
segment t
nop
segment u use32
resb 70000
nop
;;;; --reproducible -f obj -g
[pragma obj nodepend]
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
;;;; --reproducible -f obj -g
[pragma obj nodepend]
label_0: dw 1,2
label_1: dw 1,2
label_2: dw 1,2
label_3: dw 1,2
label_4: dw 1,2
label_5: dw 1,2
label_6: dw 1,2
label_7: dw 1,2
label_8: dw 1,2
label_9: dw 1,2
label_10: dw 1,2
label_11: dw 1,2
label_12: dw 1,2
label_13: dw 1,2
label_14: dw 1,2
label_15: dw 1,2
label_16: dw 1,2
label_17: dw 1,2
label_18: dw 1,2
label_19: dw 1,2
label_20: dw 1,2
label_21: dw 1,2
label_22: dw 1,2
label_23: dw 1,2
label_24: dw 1,2
label_25: dw 1,2
label_26: dw 1,2
label_27: dw 1,2
label_28: dw 1,2
label_29: dw 1,2
label_30: dw 1,2
label_31: dw 1,2
label_32: dw 1,2
label_33: dw 1,2
label_34: dw 1,2
label_35: dw 1,2
label_36: dw 1,2
label_37: dw 1,2
label_38: dw 1,2
label_39: dw 1,2
label_40: dw 1,2
label_41: dw 1,2
label_42: dw 1,2
label_43: dw 1,2
label_44: dw 1,2
label_45: dw 1,2
label_46: dw 1,2
label_47: dw 1,2
label_48: dw 1,2
label_49: dw 1,2
label_50: dw 1,2
label_51: dw 1,2
label_52: dw 1,2
label_53: dw 1,2
label_54: dw 1,2
label_55: dw 1,2
label_56: dw 1,2
label_57: dw 1,2
label_58: dw 1,2
label_59: dw 1,2
label_60: dw 1,2
label_61: dw 1,2
label_62: dw 1,2
label_63: dw 1,2
label_64: dw 1,2
label_65: dw 1,2
label_66: dw 1,2
label_67: dw 1,2
label_68: dw 1,2
label_69: dw 1,2
label_70: dw 1,2
label_71: dw 1,2
label_72: dw 1,2
label_73: dw 1,2
label_74: dw 1,2
label_75: dw 1,2
label_76: dw 1,2
label_77: dw 1,2
label_78: dw 1,2
label_79: dw 1,2
label_80: dw 1,2
label_81: dw 1,2
label_82: dw 1,2
label_83: dw 1,2
label_84: dw 1,2
label_85: dw 1,2
label_86: dw 1,2
label_87: dw 1,2
label_88: dw 1,2
label_89: dw 1,2
label_90: dw 1,2
label_91: dw 1,2
label_92: dw 1,2
label_93: dw 1,2
label_94: dw 1,2
label_95: dw 1,2
label_96: dw 1,2
label_97: dw 1,2
label_98: dw 1,2
label_99: dw 1,2
label_100: dw 1,2
label_101: dw 1,2
label_102: dw 1,2
label_103: dw 1,2
label_104: dw 1,2
label_105: dw 1,2
label_106: dw 1,2
label_107: dw 1,2
label_108: dw 1,2
label_109: dw 1,2
label_110: dw 1,2
label_111: dw 1,2
label_112: dw 1,2
label_113: dw 1,2
label_114: dw 1,2
label_115: dw 1,2
label_116: dw 1,2
label_117: dw 1,2
label_118: dw 1,2
label_119: dw 1,2
label_120: dw 1,2
label_121: dw 1,2
label_122: dw 1,2
label_123: dw 1,2
label_124: dw 1,2
label_125: dw 1,2
label_126: dw 1,2
label_127: dw 1,2
label_128: dw 1,2
label_129: dw 1,2
label_130: dw 1,2
label_131: dw 1,2
label_132: dw 1,2
label_133: dw 1,2
label_134: dw 1,2
label_135: dw 1,2
label_136: dw 1,2
label_137: dw 1,2
label_138: dw 1,2
label_139: dw 1,2
label_140: dw 1,2
label_141: dw 1,2
label_142: dw 1,2
label_143: dw 1,2
label_144: dw 1,2
label_145: dw 1,2
label_146: dw 1,2
label_147: dw 1,2
label_148: dw 1,2
label_149: dw 1,2
label_150: dw 1,2
label_151: dw 1,2
label_152: dw 1,2
label_153: dw 1,2
label_154: dw 1,2
label_155: dw 1,2
label_156: dw 1,2
label_157: dw 1,2
label_158: dw 1,2
label_159: dw 1,2
label_160: dw 1,2
label_161: dw 1,2
label_162: dw 1,2
label_163: dw 1,2
label_164: dw 1,2
label_165: dw 1,2
label_166: dw 1,2
label_167: dw 1,2
label_168: dw 1,2
label_169: dw 1,2
label_170: dw 1,2
label_171: dw 1,2
label_172: dw 1,2
label_173: dw 1,2
label_174: dw 1,2
label_175: dw 1,2
label_176: dw 1,2
label_177: dw 1,2
label_178: dw 1,2
label_179: dw 1,2
label_180: dw 1,2
label_181: dw 1,2
label_182: dw 1,2
label_183: dw 1,2
label_184: dw 1,2
label_185: dw 1,2
label_186: dw 1,2
label_187: dw 1,2
label_188: dw 1,2
label_189: dw 1,2
label_190: dw 1,2
label_191: dw 1,2
label_192: dw 1,2
label_193: dw 1,2
label_194: dw 1,2
label_195: dw 1,2
label_196: dw 1,2
label_197: dw 1,2
label_198: dw 1,2
label_199: dw 1,2
;;;; --reproducible -f obj2 -g
[pragma obj nodepend]
label_0: dw 1,2
label_1: dw 1,2
label_2: dw 1,2
label_3: dw 1,2
label_4: dw 1,2
label_5: dw 1,2
label_6: dw 1,2
label_7: dw 1,2
label_8: dw 1,2
label_9: dw 1,2
label_10: dw 1,2
label_11: dw 1,2
label_12: dw 1,2
label_13: dw 1,2
label_14: dw 1,2
label_15: dw 1,2
label_16: dw 1,2
label_17: dw 1,2
label_18: dw 1,2
label_19: dw 1,2
label_20: dw 1,2
label_21: dw 1,2
label_22: dw 1,2
label_23: dw 1,2
label_24: dw 1,2
label_25: dw 1,2
label_26: dw 1,2
label_27: dw 1,2
label_28: dw 1,2
label_29: dw 1,2
label_30: dw 1,2
label_31: dw 1,2
label_32: dw 1,2
label_33: dw 1,2
label_34: dw 1,2
label_35: dw 1,2
label_36: dw 1,2
label_37: dw 1,2
label_38: dw 1,2
label_39: dw 1,2
label_40: dw 1,2
label_41: dw 1,2
label_42: dw 1,2
label_43: dw 1,2
label_44: dw 1,2
label_45: dw 1,2
label_46: dw 1,2
label_47: dw 1,2
label_48: dw 1,2
label_49: dw 1,2
label_50: dw 1,2
label_51: dw 1,2
label_52: dw 1,2
label_53: dw 1,2
label_54: dw 1,2
label_55: dw 1,2
label_56: dw 1,2
label_57: dw 1,2
label_58: dw 1,2
label_59: dw 1,2
label_60: dw 1,2
label_61: dw 1,2
label_62: dw 1,2
label_63: dw 1,2
label_64: dw 1,2
label_65: dw 1,2
label_66: dw 1,2
label_67: dw 1,2
label_68: dw 1,2
label_69: dw 1,2
label_70: dw 1,2
label_71: dw 1,2
label_72: dw 1,2
label_73: dw 1,2
label_74: dw 1,2
label_75: dw 1,2
label_76: dw 1,2
label_77: dw 1,2
label_78: dw 1,2
label_79: dw 1,2
label_80: dw 1,2
label_81: dw 1,2
label_82: dw 1,2
label_83: dw 1,2
label_84: dw 1,2
label_85: dw 1,2
label_86: dw 1,2
label_87: dw 1,2
label_88: dw 1,2
label_89: dw 1,2
label_90: dw 1,2
label_91: dw 1,2
label_92: dw 1,2
label_93: dw 1,2
label_94: dw 1,2
label_95: dw 1,2
label_96: dw 1,2
label_97: dw 1,2
label_98: dw 1,2
label_99: dw 1,2
label_100: dw 1,2
label_101: dw 1,2
label_102: dw 1,2
label_103: dw 1,2
label_104: dw 1,2
label_105: dw 1,2
label_106: dw 1,2
label_107: dw 1,2
label_108: dw 1,2
label_109: dw 1,2
label_110: dw 1,2
label_111: dw 1,2
label_112: dw 1,2
label_113: dw 1,2
label_114: dw 1,2
label_115: dw 1,2
label_116: dw 1,2
label_117: dw 1,2
label_118: dw 1,2
label_119: dw 1,2
label_120: dw 1,2
label_121: dw 1,2
label_122: dw 1,2
label_123: dw 1,2
label_124: dw 1,2
label_125: dw 1,2
label_126: dw 1,2
label_127: dw 1,2
label_128: dw 1,2
label_129: dw 1,2
label_130: dw 1,2
label_131: dw 1,2
label_132: dw 1,2
label_133: dw 1,2
label_134: dw 1,2
label_135: dw 1,2
label_136: dw 1,2
label_137: dw 1,2
label_138: dw 1,2
label_139: dw 1,2
label_140: dw 1,2
label_141: dw 1,2
label_142: dw 1,2
label_143: dw 1,2
label_144: dw 1,2
label_145: dw 1,2
label_146: dw 1,2
label_147: dw 1,2
label_148: dw 1,2
label_149: dw 1,2
label_150: dw 1,2
label_151: dw 1,2
label_152: dw 1,2
label_153: dw 1,2
label_154: dw 1,2
label_155: dw 1,2
label_156: dw 1,2
label_157: dw 1,2
label_158: dw 1,2
label_159: dw 1,2
label_160: dw 1,2
label_161: dw 1,2
label_162: dw 1,2
label_163: dw 1,2
label_164: dw 1,2
label_165: dw 1,2
label_166: dw 1,2
label_167: dw 1,2
label_168: dw 1,2
label_169: dw 1,2
label_170: dw 1,2
label_171: dw 1,2
label_172: dw 1,2
label_173: dw 1,2
label_174: dw 1,2
label_175: dw 1,2
label_176: dw 1,2
label_177: dw 1,2
label_178: dw 1,2
label_179: dw 1,2
label_180: dw 1,2
label_181: dw 1,2
label_182: dw 1,2
label_183: dw 1,2
label_184: dw 1,2
label_185: dw 1,2
label_186: dw 1,2
label_187: dw 1,2
label_188: dw 1,2
label_189: dw 1,2
label_190: dw 1,2
label_191: dw 1,2
label_192: dw 1,2
label_193: dw 1,2
label_194: dw 1,2
label_195: dw 1,2
label_196: dw 1,2
label_197: dw 1,2
label_198: dw 1,2
label_199: dw 1,2
;;;; --reproducible -f obj --gprefix _
[pragma obj nodepend]
segment s
x: nop
global x
extern e
call e
;;;; --reproducible -f obj2 --gprefix _
[pragma obj nodepend]
segment s
x: nop
global x
extern e
call e
;;;; --reproducible -f obj --prefix p_
[pragma obj nodepend]
segment s
group g s
x: dw s
segment s
nop
;;;; --reproducible -f obj2 --prefix p_
[pragma obj nodepend]
segment s
group g s
x: dw s
segment s
nop
;;;; --reproducible -f obj --gpostfix _z --lprefix l_
[pragma obj nodepend]
segment s
x: nop
global x
;;;; --reproducible -f obj2 --gpostfix _z --lprefix l_
[pragma obj nodepend]
segment s
x: nop
global x
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s s
section t align=16 use32 class=C
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s s
section t align=16 use32 class=C
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[section]
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[section]
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[segment s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[segment s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
[group g s
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
[group g s
nop
;;;; --reproducible -f obj
[pragma obj nodepend]
safeseh x
nop
;;;; --reproducible -f obj2
[pragma obj nodepend]
safeseh x
nop
;;;; --reproducible -f obj -O0
[pragma obj nodepend]
db 'x'
;;;; --reproducible -f obj2 -O0
[pragma obj nodepend]
db 'x'
;;;; --reproducible -f obj
[pragma obj nodepend]
absolute 0x40
dq e
extern e
;;;; --reproducible -f obj2
[pragma obj nodepend]
absolute 0x40
dq e
extern e
;;;; --reproducible -f obj
[pragma obj nodepend]
segment s absolute=0
resb 65535
l: dd 1
..start: mov ax,1
;;;; --reproducible -f obj2
[pragma obj nodepend]
segment s absolute=0
resb 65535
l: dd 1
..start: mov ax,1
