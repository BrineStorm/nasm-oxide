;;;; -f obj --reproducible -w+all
segment a align=0
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 0
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 0
db 2
;;;; -f obj --reproducible -w+all
segment a align=1
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 1
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 1
db 2
;;;; -f obj --reproducible -w+all
segment a align=2
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 2
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 2
db 2
;;;; -f obj --reproducible -w+all
segment a align=3
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 3
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 3
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 4
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 4
db 2
;;;; -f obj --reproducible -w+all
segment a align=8
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 8
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 8
db 2
;;;; -f obj --reproducible -w+all
segment a align=16
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 16
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 16
db 2
;;;; -f obj --reproducible -w+all
segment a align=32
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 32
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 32
db 2
;;;; -f obj --reproducible -w+all
segment a align=64
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 64
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 64
db 2
;;;; -f obj --reproducible -w+all
segment a align=128
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 128
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 128
db 2
;;;; -f obj --reproducible -w+all
segment a align=256
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 256
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 256
db 2
;;;; -f obj --reproducible -w+all
segment a align=512
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 512
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 512
db 2
;;;; -f obj --reproducible -w+all
segment a align=1024
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 1024
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 1024
db 2
;;;; -f obj --reproducible -w+all
segment a align=2048
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 2048
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 2048
db 2
;;;; -f obj --reproducible -w+all
segment a align=4096
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 4096
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 4096
db 2
;;;; -f obj --reproducible -w+all
segment a align=4373
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 4373
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 4373
db 2
;;;; -f obj --reproducible -w+all
segment a align=8192
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 8192
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 8192
db 2
;;;; -f obj --reproducible -w+all
segment a align=65536
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign 65536
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align 65536
db 2
;;;; -f obj --reproducible -w+all
segment a align=-1
db 1
segment b
db 2
;;;; -f obj --reproducible -w+all
segment a
db 1
sectalign -1
db 2
;;;; -f obj --reproducible -w+all
segment a align=4
db 1
align -1
db 2
;;;; -f obj --reproducible -w+all
segment a public
nop
segment b
nop
segment a private
nop
;;;; -f obj --reproducible -w+all
segment a align=8
nop
segment b
nop
segment a
nop
;;;; -f obj --reproducible -w+all
segment a absolute=0xb800
x: resb 4
segment b
mov ax, a
mov ax, x
mov ax, seg x
segment a
y: resb 1
;;;; -f obj --reproducible -w+all
segment a.b..c
nop
;;;; -f obj --reproducible -w+all
segment a use32 class=CODE overlay=O stack
nop
;;;; -f obj --reproducible -w+all
segment a use32 flat
x: dd x
;;;; -f obj --reproducible -w+all
segment a common
resb 5
;;;; -f obj --reproducible -w+all
segment a class=
nop
;;;; -f obj --reproducible -w+all
segment a nonsense
nop
;;;; -f obj --reproducible -w+all
segment a align=x
nop
;;;; -f obj --reproducible -w+all
segment a absolute=x
nop
;;;; -f obj --reproducible -w+all
extern x
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:wrt a
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:wrt g
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:wrt later
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:wrt none
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:far
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:near
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:near 4
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:far 3:4
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:word
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:dword 5
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:wrt
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
extern x:nonsense
extern y:wrt later
extern z:wrt other
segment a
mov ax, x
mov ax, seg x
call far x
mov ax, y
mov ax, z
call x
jmp x wrt a
segment later
nop
segment other
nop
segment b
nop
group g a b
mov ax, y
;;;; -f obj --reproducible -w+all
segment a
common x 4
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 4:near
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 4:far
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 10:far 5
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 10:far 3
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 4:wrt a
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 128
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 70000
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 0
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
common x 4:nonsense
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
global x:5
x: nop
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
global x
x equ 5
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
global x
x equ y+1
y: nop
mov ax, x
;;;; -f obj --reproducible -w+all
segment a
global x
absolute 0x40
x: resw 1
mov ax, x
;;;; -f obj --reproducible -w+all
extern x
import x lib
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x lib y
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x lib 5
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x lib 0x10
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x lib -1
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import 
segment a
call far x
;;;; -f obj --reproducible -w+all
extern x
import x lib y z
segment a
call far x
;;;; -f obj --reproducible -w+all
global x
export x
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y 5
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x x 5 resident
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y resident
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y nodata
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=3
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=0
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=31
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=32
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=255
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y nodata resident parm=7 9
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y resident resident nodata nodata
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=1 parm=1 parm=2
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y 5 6
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y parm=x
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y none
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export 
segment a
x: nop
;;;; -f obj --reproducible -w+all
global x
export x y RESIDENT NoData PARM=2
segment a
x: nop
;;;; -f obj --reproducible -w+all
uppercase yes
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase no
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase on
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase off
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase 
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase 5
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase 0
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
uppercase x
extern ExT
global Pub
segment Aa class=Cc
Pub: call ExT
group Gg Aa
export Pub Name
import ExT Lib Nm
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g a b
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g a a
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g a none
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group a b
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g a b
group g a
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g a
group h a
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group flat a
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group FLAT a b
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
segment a
x: dw 1
segment b
y: dw x, y
group g none
mov ax, x
mov ax, seg x
mov ax, x wrt a
mov ax, y wrt b
call far y
dd x, y
dd seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw seg x
segment b
nop
x2: dw seg x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw seg x
segment b
nop
x2: dw seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd seg x
segment b
nop
x2: dd seg x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd seg x
segment b
nop
x2: dd seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd (seg x)+1
segment b
nop
x2: dd (seg x)+1
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd (seg x)+1
segment b
nop
x2: dd (seg x)+1
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd (seg x)+0x10000
segment b
nop
x2: dd (seg x)+0x10000
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd (seg x)+0x10000
segment b
nop
x2: dd (seg x)+0x10000
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dq seg x
segment b
nop
x2: dq seg x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dq seg x
segment b
nop
x2: dq seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
db seg x
segment b
nop
x2: db seg x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
db seg x
segment b
nop
x2: db seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw x
segment b
nop
x2: dw x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw x
segment b
nop
x2: dw x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd x
segment b
nop
x2: dd x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd x
segment b
nop
x2: dd x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
db x
segment b
nop
x2: db x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
db x
segment b
nop
x2: db x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dq x
segment b
nop
x2: dq x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dq x
segment b
nop
x2: dq x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw x-$
segment b
nop
x2: dw x-$
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw x-$
segment b
nop
x2: dw x-$
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd x-$
segment b
nop
x2: dd x-$
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd x-$
segment b
nop
x2: dd x-$
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
db x-$
segment b
nop
x2: db x-$
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
db x-$
segment b
nop
x2: db x-$
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw e
segment b
nop
x2: dw e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw e
segment b
nop
x2: dw e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd e
segment b
nop
x2: dd e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd e
segment b
nop
x2: dd e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
db e
segment b
nop
x2: db e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
db e
segment b
nop
x2: db e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dd seg e
segment b
nop
x2: dd seg e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dd seg e
segment b
nop
x2: dd seg e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw seg e
segment b
nop
x2: dw seg e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw seg e
segment b
nop
x2: dw seg e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw e wrt b
segment b
nop
x2: dw e wrt b
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw e wrt b
segment b
nop
x2: dw e wrt b
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw e-$
segment b
nop
x2: dw e-$
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw e-$
segment b
nop
x2: dw e-$
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw x wrt x
segment b
nop
x2: dw x wrt x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw x wrt x
segment b
nop
x2: dw x wrt x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw x wrt e
segment b
nop
x2: dw x wrt e
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw x wrt e
segment b
nop
x2: dw x wrt e
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw x wrt seg x
segment b
nop
x2: dw x wrt seg x
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw x wrt seg x
segment b
nop
x2: dw x wrt seg x
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw a
segment b
nop
x2: dw a
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw a
segment b
nop
x2: dw a
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw seg a
segment b
nop
x2: dw seg a
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw seg a
segment b
nop
x2: dw seg a
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw 5 wrt b
segment b
nop
x2: dw 5 wrt b
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw 5 wrt b
segment b
nop
x2: dw 5 wrt b
;;;; -f obj --reproducible -w+all
extern e
segment a 
x: db 1
times 5 db 2
dw b wrt a
segment b
nop
x2: dw b wrt a
;;;; -f obj --reproducible -w+all
extern e
segment a use32
x: db 1
times 5 db 2
dw b wrt a
segment b
nop
x2: dw b wrt a
;;;; -f obj --reproducible -w+all
segment a
..start:
nop
;;;; -f obj --reproducible -w+all
segment a
..start:
segment b
..start: nop
;;;; -f obj --reproducible -w+all
[pragma obj nodepend]
segment a
nop
;;;; -f obj --reproducible -w+all
%pragma obj nodepend
segment a
nop
;;;; -f obj --reproducible -w+all
%pragma obj other
segment a
nop
;;;; -f obj --reproducible -w+all
%pragma output nodepend
segment a
nop
;;;; -f obj --reproducible -w+all
segment a
times 1100 db 0
resb 1030
db 1
times 300 dw a
segment b
times 129 db 5
;;;; -f obj --reproducible -w+all
%assign i 0
%rep 140
extern e%[i]
%assign i i+1
%endrep
segment a
dw e0, e126, e127, e128, e139
;;;; -f obj --reproducible -w+all
%assign i 0
%rep 135
segment s%[i]
x%[i]: db i
global x%[i]
%assign i i+1
%endrep
dw x0, x126, x127, x128, x134
;;;; -f obj --reproducible -g -F borland
segment a
x: db 1
y: dw 2, 3
z: dd 4
w: resb 5
q: nop
.l: jmp .l
;;;; -f obj --reproducible -g -F borland
segment a
x: dq 1
dt 1.0
t: dt 1.0
resw 4
segment b
u: resd 3
k equ 5
extern e
global g
g: call e
common c 4
;;;; -f obj --reproducible -g -F borland
x: nop
y equ x
absolute 5
z: resb 1
;;;; -f obj --reproducible -g -F borland
segment a use32
times 200 nop
x: nop
%line 5+1 other.asm
nop
nop
%line 70000 third.asm
nop
;;;; -f obj --reproducible -g -F borland
struc s
.a: resw 1
endstruc
segment a
istruc s
at .a, dw 5
iend
l: db s_size
;;;; -f obj
segment fixed absolute=0x40
w: resb 5
segment _TEXT
%assign i (seg w)
dw i
%substr s 'abcdef' 2, seg w
db s
%if seg w
db 1
%else
db 2
%endif
times seg w db 3
db seg w dup (4)
[sectalign seg w]
%rep seg w
db 5
%endrep
dw seg w
dw seg w + 3
dw w
;;;; -f obj
segment one
a: db 1
segment two
b: db 2
group dgroup one two
segment three
%if (seg a) == (seg b)
db 'same'
%else
db 'different'
%endif
db (seg a) == (seg b)
%if (seg a) == dgroup
db 'same'
%else
db 'different'
%endif
;;;; -f obj
segment one
a: db 1
segment two
b: db 2
segment three
extern far1:wrt one
%if (seg far1) == (seg a)
db 'same'
%else
db 'different'
%endif
db (seg far1) == (seg a)
;;;; -f ieee
segment one
a: db 1
segment two
b: db 2
segment fixed absolute=0x40
w: resb 5
segment three
..start:
%assign i (seg w)
dw i
%if (seg a) == (seg b)
db 'same'
%else
db 'different'
%endif
