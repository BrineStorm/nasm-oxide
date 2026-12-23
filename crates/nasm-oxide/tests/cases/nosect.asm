;;;; --reproducible -f coff
[global first]
first: ret
local: nop
;;;; --reproducible -f coff
[extern other]
[global first]
first: call other
 jmp first
local: nop
 dd local
[section .data]
d: dd first
[section .text]
last: ret
;;;; --reproducible -f win32
[global first]
first: ret
local: nop
;;;; --reproducible -f win32
[extern other]
[global first]
first: call other
 jmp first
local: nop
 dd local
[section .data]
d: dd first
[section .text]
last: ret
;;;; --reproducible -f win64
[global first]
first: ret
local: nop
;;;; --reproducible -f win64
[extern other]
[global first]
first: call other
 jmp first
local: nop
 dd local
[section .data]
d: dd first
[section .text]
last: ret
