;;;; -f bin
[org 0x7c00]
[map all]
x: dw x, y
[section .data]
y: dw x, y
[section .bss]
z: resb 5
[section .text]
dw z, section..data.start, section..bss.vstart, section..text.start
;;;; -f ith
[org 0x1fff0]
x: times 50 db 5
dd x
;;;; -f srec
[org 0x1fff0]
x: times 50 db 5
dd x
;;;; -f srec
db 1, 2, 3
;;;; -f srec
[org 0xfffffff0]
db 1, 2, 3
;;;; -f ith
;;;; -f srec
;;;; -f bin
[map all]
[section a start=16]
db 1
[section b follows=a align=8]
db 2
[section c vstart=0x100]
x: dw x
[section d vfollows=c valign=32]
y: dw y
[section e nobits]
z: resb 3
[section f nobits vfollows=d]
w: resb 3
[section .text]
dw x, y, z, w
;;;; -f bin
[map symbols brief]
[section .text]
q equ 5
db 1
[section a align=16]
db 2
[section b align=(8*2)]
db 3
;;;; -f bin
[map sections stderr]
db 1
;;;; -f bin
[map stdout stderr]
db 1
;;;; -f bin
[map]
[map nosuch.map]
db 1
;;;; -f bin
[section a follows=nosuch]
db 1
;;;; -f bin
[section a follows=a]
db 1
;;;; -f bin
[section a follows=.text]
db 1
[section b follows=.text]
db 2
;;;; -f bin
[section a follows=c]
db 1
[section b]
db 2
[section c]
db 3
;;;; -f bin
[map brief]
[section a]
db 1
[section b]
db 2
[section c]
db 3
[section d follows=a]
db 4
[section e follows=.text]
db 5
[section f follows=e]
db 6
;;;; -f bin
[section a start=10]
db 1
[section b start=10]
db 2
;;;; -f bin
[section a start=10]
times 5 db 1
[section b start=12]
db 2
;;;; -f bin
[org 100]
[section a start=10]
db 2
;;;; -f bin
[org 100]
db 1
[section a start=10]
db 2
;;;; -f bin
[section .text start=10]
[section .text start=11]
[section .text align=3]
[section .text align=8]
[section .text follows=a]
[section .text nobits]
[section a align=8 start=4]
[section a vstart=3 valign=4]
[section b vfollows=a vstart=5]
[section c vstart=5 vfollows=a]
[section d nobits progbits]
[section e start=x]
[section f start=]
[section g start=(5]
[section i nosuch what=5]
[section j follows=]
[section k vfollows= x]
[section l vstart=5 vstart=6]
[section m valign=0 valign=4 valign=2 valign=16]
[section n align=eax]
[section o ALIGN=4 PROGBITS]
[section p align=(2 * (1 + 1))]
[section q nobitsx]
x:
;;;; -f bin
[section a vfollows=b]
db 1
[section b vfollows=a]
db 1
;;;; -f bin
[section a vfollows=nosuch]
db 1
;;;; -f bin
[section a nobits start=5 vstart=6]
resb 1
;;;; -f bin
[section a nobits]
db 1
resb 1
[section .bss]
dw 1
times 3 resb 2
;;;; -f bin
[section a nobits start=0x100]
x: resb 1
[section b nobits align=16]
y: resb 1
[section .text]
dw x, y
;;;; -f bin
[org x]
[org eax]
[org 5]
[org 6]
[org]
x:
;;;; -f bin
[section a]
db 1
[sectalign 16]
db 2
[section .text]
db 3
;;;; -f bin
[common c 5]
[global g]
[extern e]
g: db 1
;;;; -f bin
[common c 5]
;;;; -f bin
[global g:special]
g: db 1
;;;; -f bin
..start: db 1
;;;; -f bin
[section a]
x: db 1, 2
[section b]
y: dd y - x
dw $ - $$
dd rel x
dq rel x
db rel x
db x
dd section.a.start, section.b.vstart
;;;; -f bin -Lp
[section a]
x: resb 5
db 1
;;;; -f bin
[segment a]
[segment]
[section]
[section ]
db 1
;;;; -f ith
[section a start=0x100]
db 1
[section b start=0x20010]
times 40 db 2
