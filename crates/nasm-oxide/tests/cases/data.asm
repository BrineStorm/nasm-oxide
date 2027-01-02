;;;; -f bin
db 1, 2, -1, 255, 256, -128, -129, 'a', 'ab', "abc", `a\n\x41\u263a`
dw 1, 'a', 'abc', 65536, -32768, -65536, 1.5
dd 1, 'abcde', 1.5, -1.5, 1e10, 0x1p3, 4294967296
dq 1, 'abcdefghi', 1.5, 9223372036854775807, -1
dt 1.5, 'a', 0p12345, 0p1_2
do 1.5, 'abc'
dy 'a'
dz 'a'
;;;; -f bin -w+all
db 1.5
dt 5
do 5
dy 5
dz 1.5
;;;; -f bin
db 3 dup (1, 2, 'a')
db 2 dup (3 dup (?), 5)
dw 2 dup 'abc'
db 0 dup (1)
db ?
dw ?, ?
dq 4 dup (?)
dd 2 dup (1.5, 'xyz', byte 5, word 6)
;;;; -f bin
db %(1, 2, 3)
dw byte %(1, 2), 3
db 2 dup word %(1, 'abc', ?)
dd (1, 2)
db ()
;;;; -f bin
db -1 dup (1)
;;;; -f bin
db x dup (1)
x equ 3
;;;; -f bin
db 1,
db
db ,1
db 1 2
db 'abc' + 1
db 'abc' 'def'
db ('abc')
db 1 +
;;;; -f bin
x: db 1
y dw x, y, z - x
z:
.a: dd z.a - x, $ - $$, $$
.b dq .a, z.b, w
w equ 5
v equ w + 2
db v, w
u equ x
dw u
;;;; -f bin
equ 5
a: equ 5:6
b equ 5:x
c equ
d equ eax
e equ 1, 2
f equ 5 wrt 6
x:
;;;; -f bin
a equ 5
a equ 6
a:
b:
b:
;;;; -f bin
times 3 db 1
times 0 db 1
times 5 db 'abc', 7
a: times 4 dw $ - a
times 2 dd ?
times x db 0
times 2 times 3 db 1
x:
;;;; -f bin
times -5 db 1
times 1.5 db 1
times
times 5
times 3:
;;;; -f bin
db 1
resb 5
resw 2
resd 1
resq 1
rest 1
reso 1
resy 1
resz 1
resb 0
db 2
resb 20
times 3 resb 2
x: resw x - x + 1
;;;; -f bin
incbin "case.asm"
incbin "case.asm", 5
incbin "case.asm", 5, 3
incbin "case.asm", 500
incbin "case.asm", 5, 0
times 2 incbin "case.asm", 1, 4
a: dw a
;;;; -f bin
incbin "nosuch"
times 3 incbin "nosuch"
incbin
incbin 5
incbin "case.asm", x
incbin "case.asm", 1, 2, 3
incbin "case.asm", eax
;;;; -f bin
incbin "nosuch"
;;;; -f bin
db seg x
dw seg x
x:
dw x wrt 5
dw 5 wrt x
dw x wrt x
;;;; -f bin
[extern e]
dw e
dw seg e
db e
dd e - x
dd e - $
dq rel e
x:
;;;; -f bin
[bits 64]
x: db x
dw x
dd x
dq x
dq rel x
dd rel x
dw x - $
dt x
;;;; -f bin
[absolute 100]
a: resb 5
b: resw 1
c: db 5
[section .text]
dw a, b, c
;;;; -f bin
[absolute x]
[absolute 5 + 5]
a:
[absolute a]
resb 1
b:
[section .text]
x: dw a, b
;;;; -f bin -w+all
a:
b
c dw 1
db 256
dw 65536
dd 4294967296
db -256
dw -65537
nop:
lone
;;;; -f bin
$a: db 1
$db: dw $a, $db
a.b: db 1
..@c: db 2
.d: dw a.b, ..@c, a.d
1a: db 1
@x: db 1
?y: dw @x, ?y
~z: db 1
;;;; -f bin
db utf16('a')
db __?utf16?__('abc'), __?utf32?__('a')
dw __?utf16be?__("xy")
dw __?utf32le?__(5)
dw __?utf16?__(`\xff`)
;;;; -f bin
dd __?infinity?__, -__?infinity?__, __?nan?__, __?snan?__
dq __?infinity?__, __?qnan?__
dt __?infinity?__
dw __?infinity?__
dw 1e100, 1e-100
dd 1e50, 1e-50, 1e-45
db 1e10
[float daz]
dd 1e-45
[float up]
dd 0.1
[float down]
dd 0.1
[float zero]
dd -0.1
[float nosuch]
[float default]
dd 0.1
;;;; -f bin
dt 0p, 0p1, 0p123456789012345678, 0p1234567890123456789, 12p, -5p, 123_456p
dq 5p
;;;; -f bin -Lp
a: db b - a
times 3 dw 1
b: db 1
;;;; -f bin -L+
times 20 db 1, 2, 3
a: db 'this is a long string that has to go over more than one line of the listing'
incbin "case.asm"
[list -]
db 1
[list +]
db 2
;;;; -f bin -Lb -Ld -Le -Lf -Lm -Ls -Lw
db 1, 256
times 3 dw 1
;;;; -f bin -Ox
a: db (b - a) / 100, 2
times (300 - ($ - a)) db 0
b:
;;;; -f bin
a: times (b - a) db 0
b: db 0
;;;; -f bin
a: times (b - a + 1) db 0
b: db 0
;;;; -f bin
a equ b + 1
b equ a + 1
db a
;;;; -f bin
a equ 0x10:5
times a - a + 3 db 1
times 2 * (a - a + 3) db 2
times -(a - a + 3) db 3
times (a - a + 3) + 2 db 4
times 1 ? a - a + 3 : 5 db 5
times 0 ? a - a + 3 : 5 db 6
;;;; -f bin
a equ 0x10:5
db a - a + 3 dup (1)
;;;; -f obj
[segment a absolute=0x40]
[sectalign seg $]
[sectalign 0 * seg $]
[sectalign seg $ + 16]
