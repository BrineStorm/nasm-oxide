;;;; -f elf64
global f:function "ab"
f: nop
;;;; -f elf64 -g
global f:function "ab"+e-f
f: nop
e:
;;;; -f elf64
global f:function (e-f)+"a"-"a"
f: nop
e:
;;;; -f elf64
global f:function (e-f) hidden
f: nop
e:
;;;; -f elf64
global f:data 'a'+1
f: nop
global f:data a
;;;; -f elf64
global f:data 'a'
global f:data 'a'
f: nop
;;;; -f elf64
f: nop
global f:data 'a'
;;;; -f elf64
common c 4:'a'
common c 4:'a'
mov eax,[rel c]
;;;; -f elf64
common c 4:4 'a'
mov eax,[rel c]
;;;; -f elf64
extern x:data 'a'
call x
;;;; -f elf64
required x:data 'a'
call x
;;;; -f elf64
global f:function `a\0b`+1
f: nop
;;;; -f elf64
global f:function ''+1
f: nop
;;;; -f elf32
global f:`\u{110000}`
f: nop
;;;; -f elfx32
global g:internal `\u{110000}`
g: nop
;;;; -f elfx32
section .data
static s:fun "a.inc" weak hidden 4
s: db 5
;;;; -f elf32
x: db x-$
 dw x-$
 dd x-$
;;;; -f aoutb
global f:function 'ab'
f: nop
;;;; -f aoutb
global f:function 'ab'+e-f
f: nop
e:
;;;; -f aout
global f:function 'ab'
f: nop
;;;; -f obj
common c 4:'a'
 mov ax,[c]
;;;; -f obj
common c 4:far 'a'
 mov ax,[c]
;;;; -f obj
common c 4:'a':5
 mov ax,[c]
;;;; -f obj
common c 4:5:'a'
 mov ax,[c]
;;;; -f obj
common c 4:'a'+'b':'c'
 mov ax,[c]
;;;; -f obj
common c 4:wrt x:'a'
segment x
 mov ax,[c]
;;;; -M
 nop
%include "case.asm"
;;;; -M -MG
%include "one.inc"
%include "missing.inc"
;;;+ one.inc
%include "two.inc"
;;;+ two.inc
 incbin "bin.b"
%include "one.inc"
;;;; -M -MG
%include "one.inc"
;;;+ one.inc
%include "one.inc"
%include "two.inc"
;;;+ two.inc
%include "one.inc"
;;;; -f elf64
f: nop
global f:foo bar 'a'
;;;; -f elf64
f: nop
global f:foo bar 'a' 'b'
;;;; -f elf64
f: nop
global f:bar 'a'
;;;; -f elf64
f: nop
global f:1+foo 'ab' `c`
;;;; -f aoutb
f: nop
global f:function foo bar 'a'
;;;; -f aoutb
f: nop
global f:function foo bar 'a' 'b'
;;;; -f aoutb
f: nop
global f:function bar 'a'
;;;; -f aoutb
f: nop
global f:function 1+foo 'ab' `c`
