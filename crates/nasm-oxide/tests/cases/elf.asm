;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext 
dw ext 
dd ext 
dq ext
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext 
call ext 
o16 call ext
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob 
dw glob 
dd glob 
dq glob
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob 
call glob 
o16 call glob
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 
dw glob+1 
dd glob+1 
dq glob+1
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 
call glob+1 
o16 call glob+1
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc 
dw loc 
dd loc 
dq loc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc 
call loc 
o16 call loc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotpc
dw ext wrt ..gotpc
dd ext wrt ..gotpc
dq ext wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..gotpc
call ext wrt ..gotpc
o16 call ext wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotpc
dw glob wrt ..gotpc
dd glob wrt ..gotpc
dq glob wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..gotpc
call glob wrt ..gotpc
o16 call glob wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotpc
dw glob+1 wrt ..gotpc
dd glob+1 wrt ..gotpc
dq glob+1 wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..gotpc
call glob+1 wrt ..gotpc
o16 call glob+1 wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotpc
dw loc wrt ..gotpc
dd loc wrt ..gotpc
dq loc wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..gotpc
call loc wrt ..gotpc
o16 call loc wrt ..gotpc
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotoff
dw ext wrt ..gotoff
dd ext wrt ..gotoff
dq ext wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..gotoff
call ext wrt ..gotoff
o16 call ext wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotoff
dw glob wrt ..gotoff
dd glob wrt ..gotoff
dq glob wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..gotoff
call glob wrt ..gotoff
o16 call glob wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotoff
dw glob+1 wrt ..gotoff
dd glob+1 wrt ..gotoff
dq glob+1 wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..gotoff
call glob+1 wrt ..gotoff
o16 call glob+1 wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotoff
dw loc wrt ..gotoff
dd loc wrt ..gotoff
dq loc wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..gotoff
call loc wrt ..gotoff
o16 call loc wrt ..gotoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..got
dw ext wrt ..got
dd ext wrt ..got
dq ext wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..got
call ext wrt ..got
o16 call ext wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..got
dw glob wrt ..got
dd glob wrt ..got
dq glob wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..got
call glob wrt ..got
o16 call glob wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..got
dw glob+1 wrt ..got
dd glob+1 wrt ..got
dq glob+1 wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..got
call glob+1 wrt ..got
o16 call glob+1 wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..got
dw loc wrt ..got
dd loc wrt ..got
dq loc wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..got
call loc wrt ..got
o16 call loc wrt ..got
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..plt
dw ext wrt ..plt
dd ext wrt ..plt
dq ext wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..plt
call ext wrt ..plt
o16 call ext wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..plt
dw glob wrt ..plt
dd glob wrt ..plt
dq glob wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..plt
call glob wrt ..plt
o16 call glob wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..plt
dw glob+1 wrt ..plt
dd glob+1 wrt ..plt
dq glob+1 wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..plt
call glob+1 wrt ..plt
o16 call glob+1 wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..plt
dw loc wrt ..plt
dd loc wrt ..plt
dq loc wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..plt
call loc wrt ..plt
o16 call loc wrt ..plt
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..sym
dw ext wrt ..sym
dd ext wrt ..sym
dq ext wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..sym
call ext wrt ..sym
o16 call ext wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..sym
dw glob wrt ..sym
dd glob wrt ..sym
dq glob wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..sym
call glob wrt ..sym
o16 call glob wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..sym
dw glob+1 wrt ..sym
dd glob+1 wrt ..sym
dq glob+1 wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..sym
call glob+1 wrt ..sym
o16 call glob+1 wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..sym
dw loc wrt ..sym
dd loc wrt ..sym
dq loc wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..sym
call loc wrt ..sym
o16 call loc wrt ..sym
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gottpoff
dw ext wrt ..gottpoff
dd ext wrt ..gottpoff
dq ext wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..gottpoff
call ext wrt ..gottpoff
o16 call ext wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gottpoff
dw glob wrt ..gottpoff
dd glob wrt ..gottpoff
dq glob wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..gottpoff
call glob wrt ..gottpoff
o16 call glob wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gottpoff
dw glob+1 wrt ..gottpoff
dd glob+1 wrt ..gottpoff
dq glob+1 wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..gottpoff
call glob+1 wrt ..gottpoff
o16 call glob+1 wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gottpoff
dw loc wrt ..gottpoff
dd loc wrt ..gottpoff
dq loc wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..gottpoff
call loc wrt ..gottpoff
o16 call loc wrt ..gottpoff
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..tlsie
dw ext wrt ..tlsie
dd ext wrt ..tlsie
dq ext wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt ..tlsie
call ext wrt ..tlsie
o16 call ext wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..tlsie
dw glob wrt ..tlsie
dd glob wrt ..tlsie
dq glob wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt ..tlsie
call glob wrt ..tlsie
o16 call glob wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..tlsie
dw glob+1 wrt ..tlsie
dd glob+1 wrt ..tlsie
dq glob+1 wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt ..tlsie
call glob+1 wrt ..tlsie
o16 call glob+1 wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..tlsie
dw loc wrt ..tlsie
dd loc wrt ..tlsie
dq loc wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt ..tlsie
call loc wrt ..tlsie
o16 call loc wrt ..tlsie
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt foo
dw ext wrt foo
dd ext wrt foo
dq ext wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short ext wrt foo
call ext wrt foo
o16 call ext wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt foo
dw glob wrt foo
dd glob wrt foo
dq glob wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob wrt foo
call glob wrt foo
o16 call glob wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt foo
dw glob+1 wrt foo
dd glob+1 wrt foo
dq glob+1 wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short glob+1 wrt foo
call glob+1 wrt foo
o16 call glob+1 wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt foo
dw loc wrt foo
dd loc wrt foo
dq loc wrt foo
;;;; -f elf32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 32]
jmp short loc wrt foo
call loc wrt foo
o16 call loc wrt foo
;;;; -f elf32
dd seg x
x: dt x
 do x
;;;; -f elf32
[bits 64]
extern e
dq e-$
dq e-$$
dd e-$, e+5-$
dw e-$
db e-$
dq $-e
;;;; -f elf32
[section foo align=16]
x: db 1
[section .init_array align=16]
db 2
[section foo align=16]
[section .data align=16]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo align=3]
x: db 1
[section .init_array align=3]
db 2
[section foo align=3]
[section .data align=3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo align]
x: db 1
[section .init_array align]
db 2
[section foo align]
[section .data align]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo align=0]
x: db 1
[section .init_array align=0]
db 2
[section foo align=0]
[section .data align=0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo align = 32 write]
x: db 1
[section .init_array align = 32 write]
db 2
[section foo align = 32 write]
[section .data align = 32 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo align= 8 exec]
x: db 1
[section .init_array align= 8 exec]
db 2
[section foo align= 8 exec]
[section .data align= 8 exec]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo nobits]
x: db 1
[section .init_array nobits]
db 2
[section foo nobits]
[section .data nobits]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo progbits write]
x: db 1
[section .init_array progbits write]
db 2
[section foo progbits write]
[section .data progbits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo note]
x: db 1
[section .init_array note]
db 2
[section foo note]
[section .data note]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo init_array]
x: db 1
[section .init_array init_array]
db 2
[section foo init_array]
[section .data init_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo fini_array]
x: db 1
[section .init_array fini_array]
db 2
[section foo fini_array]
[section .data fini_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo preinit_array align=2]
x: db 1
[section .init_array preinit_array align=2]
db 2
[section foo preinit_array align=2]
[section .data preinit_array align=2]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo merge]
x: db 1
[section .init_array merge]
db 2
[section foo merge]
[section .data merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo merge strings]
x: db 1
[section .init_array merge strings]
db 2
[section foo merge strings]
[section .data merge strings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo strings merge]
x: db 1
[section .init_array strings merge]
db 2
[section foo strings merge]
[section .data strings merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo merge byte]
x: db 1
[section .init_array merge byte]
db 2
[section foo merge byte]
[section .data merge byte]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo merge qword*3]
x: db 1
[section .init_array merge qword*3]
db 2
[section foo merge qword*3]
[section .data merge qword*3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo dword*2 merge]
x: db 1
[section .init_array dword*2 merge]
db 2
[section foo dword*2 merge]
[section .data dword*2 merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo byte*x]
x: db 1
[section .init_array byte*x]
db 2
[section foo byte*x]
[section .data byte*x]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo *4]
x: db 1
[section .init_array *4]
db 2
[section foo *4]
[section .data *4]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo bogus]
x: db 1
[section .init_array bogus]
db 2
[section foo bogus]
[section .data bogus]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo bogus=5 alloc]
x: db 1
[section .init_array bogus=5 alloc]
db 2
[section foo bogus=5 alloc]
[section .data bogus=5 alloc]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo =5 write]
x: db 1
[section .init_array =5 write]
db 2
[section foo =5 write]
[section .data =5 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo noalloc noexec nowrite]
x: db 1
[section .init_array noalloc noexec nowrite]
db 2
[section foo noalloc noexec nowrite]
[section .data noalloc noexec nowrite]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo tls write]
x: db 1
[section .init_array tls write]
db 2
[section foo tls write]
[section .data tls write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo tls nobits write]
x: db 1
[section .init_array tls nobits write]
db 2
[section foo tls nobits write]
[section .data tls nobits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo pointer merge]
x: db 1
[section .init_array pointer merge]
db 2
[section foo pointer merge]
[section .data pointer merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo pointer*2 align=64]
x: db 1
[section .init_array pointer*2 align=64]
db 2
[section foo pointer*2 align=64]
[section .data pointer*2 align=64]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo ALIGN=64 WRITE]
x: db 1
[section .init_array ALIGN=64 WRITE]
db 2
[section foo ALIGN=64 WRITE]
[section .data ALIGN=64 WRITE]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo ALIGN=0x20 readonly]
x: db 1
[section .init_array ALIGN=0x20 readonly]
db 2
[section foo ALIGN=0x20 readonly]
[section .data ALIGN=0x20 readonly]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo notls nomerge nostrings]
x: db 1
[section .init_array notls nomerge nostrings]
db 2
[section foo notls nomerge nostrings]
[section .data notls nomerge nostrings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo xword]
x: db 1
[section .init_array xword]
db 2
[section foo xword]
[section .data xword]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section foo zword*0]
x: db 1
[section .init_array zword*0]
db 2
[section foo zword*0]
[section .data zword*0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf32
[section .shstrtab]
db 1
[section .symtab align=3]
[section .strtab bogus]
[section .symtab_shndx]
;;;; -f elf32
[section .text]
resb 3
l0: db 0
dd l0
[section .rodata]
resb 3
l1: db 1
dd l1
[section .lrodata]
resb 3
l2: db 2
dd l2
[section .data]
resb 3
l3: db 3
dd l3
[section .ldata]
resb 3
l4: db 4
dd l4
[section .bss]
resb 3
l5: db 5
dd l5
[section .lbss]
resb 3
l6: db 6
dd l6
[section .tdata]
resb 3
l7: db 7
dd l7
[section .tbss]
resb 3
l8: db 8
dd l8
[section .comment]
resb 3
l9: db 9
dd l9
[section .preinit_array]
resb 3
l10: db 10
dd l10
[section .init_array]
resb 3
l11: db 11
dd l11
[section .fini_array]
resb 3
l12: db 12
dd l12
[section .note]
resb 3
l13: db 13
dd l13
[section other]
resb 3
l14: db 14
dd l14
;;;; -f elf32
global g:data
static s:data
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data
t: db 3
;;;; -f elf32
extern g:data
required h:data
dd g
dd h
;;;; -f elf32
common c 16:data
common d 16:8 data
common k 4
dd c,d,k
;;;; -f elf32
global g:object 5
static s:object 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:object 5
t: db 3
;;;; -f elf32
extern g:object 5
required h:object 5
dd g
dd h
;;;; -f elf32
common c 16:object 5
common d 16:8 object 5
common k 4
dd c,d,k
;;;; -f elf32
global g:function (e-g)
static s:function (e-g)
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function (e-g)
t: db 3
;;;; -f elf32
extern g:function (e-g)
required h:function (e-g)
dd g
dd h
;;;; -f elf32
common c 16:function (e-g)
common d 16:8 function (e-g)
common k 4
dd c,d,k
;;;; -f elf32
global g:function e-g
static s:function e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function e-g
t: db 3
;;;; -f elf32
extern g:function e-g
required h:function e-g
dd g
dd h
;;;; -f elf32
common c 16:function e-g
common d 16:8 function e-g
common k 4
dd c,d,k
;;;; -f elf32
global g:function hidden
static s:function hidden
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden
t: db 3
;;;; -f elf32
extern g:function hidden
required h:function hidden
dd g
dd h
;;;; -f elf32
common c 16:function hidden
common d 16:8 function hidden
common k 4
dd c,d,k
;;;; -f elf32
global g:function hidden e-g
static s:function hidden e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden e-g
t: db 3
;;;; -f elf32
extern g:function hidden e-g
required h:function hidden e-g
dd g
dd h
;;;; -f elf32
common c 16:function hidden e-g
common d 16:8 function hidden e-g
common k 4
dd c,d,k
;;;; -f elf32
global g:internal
static s:internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal
t: db 3
;;;; -f elf32
extern g:internal
required h:internal
dd g
dd h
;;;; -f elf32
common c 16:internal
common d 16:8 internal
common k 4
dd c,d,k
;;;; -f elf32
global g:internal 5
static s:internal 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal 5
t: db 3
;;;; -f elf32
extern g:internal 5
required h:internal 5
dd g
dd h
;;;; -f elf32
common c 16:internal 5
common d 16:8 internal 5
common k 4
dd c,d,k
;;;; -f elf32
global g:function internal
static s:function internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function internal
t: db 3
;;;; -f elf32
extern g:function internal
required h:function internal
dd g
dd h
;;;; -f elf32
common c 16:function internal
common d 16:8 function internal
common k 4
dd c,d,k
;;;; -f elf32
global g:protected 8
static s:protected 8
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:protected 8
t: db 3
;;;; -f elf32
extern g:protected 8
required h:protected 8
dd g
dd h
;;;; -f elf32
common c 16:protected 8
common d 16:8 protected 8
common k 4
dd c,d,k
;;;; -f elf32
global g:gnu_ifunc
static s:gnu_ifunc
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:gnu_ifunc
t: db 3
;;;; -f elf32
extern g:gnu_ifunc
required h:gnu_ifunc
dd g
dd h
;;;; -f elf32
common c 16:gnu_ifunc
common d 16:8 gnu_ifunc
common k 4
dd c,d,k
;;;; -f elf32
global g:weak
static s:weak
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak
t: db 3
;;;; -f elf32
extern g:weak
required h:weak
dd g
dd h
;;;; -f elf32
common c 16:weak
common d 16:8 weak
common k 4
dd c,d,k
;;;; -f elf32
global g:strong
static s:strong
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:strong
t: db 3
;;;; -f elf32
extern g:strong
required h:strong
dd g
dd h
;;;; -f elf32
common c 16:strong
common d 16:8 strong
common k 4
dd c,d,k
;;;; -f elf32
global g:weak function
static s:weak function
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak function
t: db 3
;;;; -f elf32
extern g:weak function
required h:weak function
dd g
dd h
;;;; -f elf32
common c 16:weak function
common d 16:8 weak function
common k 4
dd c,d,k
;;;; -f elf32
global g:notype default 7
static s:notype default 7
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:notype default 7
t: db 3
;;;; -f elf32
extern g:notype default 7
required h:notype default 7
dd g
dd h
;;;; -f elf32
common c 16:notype default 7
common d 16:8 notype default 7
common k 4
dd c,d,k
;;;; -f elf32
global g:bogus
static s:bogus
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:bogus
t: db 3
;;;; -f elf32
extern g:bogus
required h:bogus
dd g
dd h
;;;; -f elf32
common c 16:bogus
common d 16:8 bogus
common k 4
dd c,d,k
;;;; -f elf32
global g:5
static s:5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:5
t: db 3
;;;; -f elf32
extern g:5
required h:5
dd g
dd h
;;;; -f elf32
common c 16:5
common d 16:8 5
common k 4
dd c,d,k
;;;; -f elf32
global g:g
static s:g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:g
t: db 3
;;;; -f elf32
extern g:g
required h:g
dd g
dd h
;;;; -f elf32
common c 16:g
common d 16:8 g
common k 4
dd c,d,k
;;;; -f elf32
global g:function g
static s:function g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function g
t: db 3
;;;; -f elf32
extern g:function g
required h:function g
dd g
dd h
;;;; -f elf32
common c 16:function g
common d 16:8 function g
common k 4
dd c,d,k
;;;; -f elf32
global g:data weak hidden 4
static s:data weak hidden 4
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data weak hidden 4
t: db 3
;;;; -f elf32
extern g:data weak hidden 4
required h:data weak hidden 4
dd g
dd h
;;;; -f elf32
common c 16:data weak hidden 4
common d 16:8 data weak hidden 4
common k 4
dd c,d,k
;;;; -f elf32
global g:DATA
static s:DATA
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:DATA
t: db 3
;;;; -f elf32
extern g:DATA
required h:DATA
dd g
dd h
;;;; -f elf32
common c 16:DATA
common d 16:8 DATA
common k 4
dd c,d,k
;;;; -f elf32
common c 16:3
dd c
;;;; -f elf32
common c 16:0
dd c
;;;; -f elf32
common c 16:16
dd c
;;;; -f elf32
common c 16:x
dd c
;;;; -f elf32
common c 16:8 hidden
dd c
;;;; -f elf32
common c 16:4 data 5
dd c
;;;; -f elf32
[osabi]
db 1
;;;; -f elf32
[osabi 9]
db 1
;;;; -f elf32
[osabi 9,1]
db 1
;;;; -f elf32
[osabi 256]
db 1
;;;; -f elf32
[osabi 9,256]
db 1
;;;; -f elf32
[osabi x]
db 1
;;;; -f elf32
[osabi 3,]
db 1
;;;; -f elf32
[osabi -1]
db 1
;;;; -f elf32
[org 5]
db 1
;;;; -f elf32
[map all]
db 1
;;;; -f elf32
global ..foo
..foo: db 1
..@bar: db 2
global ..@baz
..@baz: db 3
..got: db 1
;;;; -f elf32
[absolute 5]
q: resb 3
db 1
global q2
q2: resb 1
[section .text]
dd q,q2
;;;; -f elf32
sectalign 32
db 1
section .bss
sectalign 64
resb 1
align 16
section .data
align 32
db 1
align 32
;;;; -f elf32
%pragma elf foo
%pragma output foo
foo equ 5
global foo
global bar
bar equ foo+1
extern unused
global undefd
extern e
extern e
dd e
;;;; -f elf32
global g0
global g1
global g2
global g3
global g4
global g5
global g6
global g7
global g8
global g9
global g10
global g11
global g12
global g13
global g14
global g15
global g16
global g17
global g18
global g19
global g20
global g21
global g22
global g23
global h0
global h3
global h6
global h9
global h12
global h15
global h18
global h21
[section .data]
g0: db 0
h0:
g1: db 1
g2: db 2
g3: db 3
h3:
g4: db 4
g5: db 5
g6: db 6
h6:
g7: db 7
g8: db 8
g9: db 9
h9:
g10: db 10
g11: db 11
g12: db 12
h12:
g13: db 13
g14: db 14
g15: db 15
h15:
g16: db 16
g17: db 17
g18: db 18
h18:
g19: db 19
g20: db 20
g21: db 21
h21:
g22: db 22
g23: db 23
i5 equ g5
global i5
i6 equ g6
global i6
i7 equ g7
global i7
i8 equ g8
global i8
[section .text]
dd g0 wrt ..sym, h0 wrt ..sym
dd g1 wrt ..sym, h0 wrt ..sym
dd g2 wrt ..sym, h0 wrt ..sym
dd g3 wrt ..sym, h3 wrt ..sym
dd g4 wrt ..sym, h3 wrt ..sym
dd g5 wrt ..sym, h3 wrt ..sym
dd g6 wrt ..sym, h6 wrt ..sym
dd g7 wrt ..sym, h6 wrt ..sym
dd g8 wrt ..sym, h6 wrt ..sym
dd g9 wrt ..sym, h9 wrt ..sym
dd g10 wrt ..sym, h9 wrt ..sym
dd g11 wrt ..sym, h9 wrt ..sym
dd g12 wrt ..sym, h12 wrt ..sym
dd g13 wrt ..sym, h12 wrt ..sym
dd g14 wrt ..sym, h12 wrt ..sym
dd g15 wrt ..sym, h15 wrt ..sym
dd g16 wrt ..sym, h15 wrt ..sym
dd g17 wrt ..sym, h15 wrt ..sym
dd g18 wrt ..sym, h18 wrt ..sym
dd g19 wrt ..sym, h18 wrt ..sym
dd g20 wrt ..sym, h18 wrt ..sym
dd g21 wrt ..sym, h21 wrt ..sym
dd g22 wrt ..sym, h21 wrt ..sym
dd g23 wrt ..sym, h21 wrt ..sym
;;;; -f elf32
%ifidn __OUTPUT_FORMAT__,elf
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elf32
%ifidn __OUTPUT_FORMAT__,elf32
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elf32
%ifidn __OUTPUT_FORMAT__,x
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext 
dw ext 
dd ext 
dq ext
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext 
call ext 
nop
mov eax,[rel ext ]
mov eax,[abs ext ]
mov rax,ext 
mov dword [rel ext ],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob 
dw glob 
dd glob 
dq glob
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob 
call glob 
nop
mov eax,[rel glob ]
mov eax,[abs glob ]
mov rax,glob 
mov dword [rel glob ],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 
dw glob+1 
dd glob+1 
dq glob+1
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 
call glob+1 
nop
mov eax,[rel glob+1 ]
mov eax,[abs glob+1 ]
mov rax,glob+1 
mov dword [rel glob+1 ],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc 
dw loc 
dd loc 
dq loc
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc 
call loc 
nop
mov eax,[rel loc ]
mov eax,[abs loc ]
mov rax,loc 
mov dword [rel loc ],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotpc
dw ext wrt ..gotpc
dd ext wrt ..gotpc
dq ext wrt ..gotpc
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gotpc
call ext wrt ..gotpc
nop
mov eax,[rel ext wrt ..gotpc]
mov eax,[abs ext wrt ..gotpc]
mov rax,ext wrt ..gotpc
mov dword [rel ext wrt ..gotpc],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotpc
dw glob wrt ..gotpc
dd glob wrt ..gotpc
dq glob wrt ..gotpc
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gotpc
call glob wrt ..gotpc
nop
mov eax,[rel glob wrt ..gotpc]
mov eax,[abs glob wrt ..gotpc]
mov rax,glob wrt ..gotpc
mov dword [rel glob wrt ..gotpc],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotpc
dw glob+1 wrt ..gotpc
dd glob+1 wrt ..gotpc
dq glob+1 wrt ..gotpc
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gotpc
call glob+1 wrt ..gotpc
nop
mov eax,[rel glob+1 wrt ..gotpc]
mov eax,[abs glob+1 wrt ..gotpc]
mov rax,glob+1 wrt ..gotpc
mov dword [rel glob+1 wrt ..gotpc],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotpc
dw loc wrt ..gotpc
dd loc wrt ..gotpc
dq loc wrt ..gotpc
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gotpc
call loc wrt ..gotpc
nop
mov eax,[rel loc wrt ..gotpc]
mov eax,[abs loc wrt ..gotpc]
mov rax,loc wrt ..gotpc
mov dword [rel loc wrt ..gotpc],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotoff
dw ext wrt ..gotoff
dd ext wrt ..gotoff
dq ext wrt ..gotoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gotoff
call ext wrt ..gotoff
nop
mov eax,[rel ext wrt ..gotoff]
mov eax,[abs ext wrt ..gotoff]
mov rax,ext wrt ..gotoff
mov dword [rel ext wrt ..gotoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotoff
dw glob wrt ..gotoff
dd glob wrt ..gotoff
dq glob wrt ..gotoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gotoff
call glob wrt ..gotoff
nop
mov eax,[rel glob wrt ..gotoff]
mov eax,[abs glob wrt ..gotoff]
mov rax,glob wrt ..gotoff
mov dword [rel glob wrt ..gotoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotoff
dw glob+1 wrt ..gotoff
dd glob+1 wrt ..gotoff
dq glob+1 wrt ..gotoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gotoff
call glob+1 wrt ..gotoff
nop
mov eax,[rel glob+1 wrt ..gotoff]
mov eax,[abs glob+1 wrt ..gotoff]
mov rax,glob+1 wrt ..gotoff
mov dword [rel glob+1 wrt ..gotoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotoff
dw loc wrt ..gotoff
dd loc wrt ..gotoff
dq loc wrt ..gotoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gotoff
call loc wrt ..gotoff
nop
mov eax,[rel loc wrt ..gotoff]
mov eax,[abs loc wrt ..gotoff]
mov rax,loc wrt ..gotoff
mov dword [rel loc wrt ..gotoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..got
dw ext wrt ..got
dd ext wrt ..got
dq ext wrt ..got
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..got
call ext wrt ..got
nop
mov eax,[rel ext wrt ..got]
mov eax,[abs ext wrt ..got]
mov rax,ext wrt ..got
mov dword [rel ext wrt ..got],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..got
dw glob wrt ..got
dd glob wrt ..got
dq glob wrt ..got
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..got
call glob wrt ..got
nop
mov eax,[rel glob wrt ..got]
mov eax,[abs glob wrt ..got]
mov rax,glob wrt ..got
mov dword [rel glob wrt ..got],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..got
dw glob+1 wrt ..got
dd glob+1 wrt ..got
dq glob+1 wrt ..got
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..got
call glob+1 wrt ..got
nop
mov eax,[rel glob+1 wrt ..got]
mov eax,[abs glob+1 wrt ..got]
mov rax,glob+1 wrt ..got
mov dword [rel glob+1 wrt ..got],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..got
dw loc wrt ..got
dd loc wrt ..got
dq loc wrt ..got
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..got
call loc wrt ..got
nop
mov eax,[rel loc wrt ..got]
mov eax,[abs loc wrt ..got]
mov rax,loc wrt ..got
mov dword [rel loc wrt ..got],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..plt
dw ext wrt ..plt
dd ext wrt ..plt
dq ext wrt ..plt
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..plt
call ext wrt ..plt
nop
mov eax,[rel ext wrt ..plt]
mov eax,[abs ext wrt ..plt]
mov rax,ext wrt ..plt
mov dword [rel ext wrt ..plt],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..plt
dw glob wrt ..plt
dd glob wrt ..plt
dq glob wrt ..plt
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..plt
call glob wrt ..plt
nop
mov eax,[rel glob wrt ..plt]
mov eax,[abs glob wrt ..plt]
mov rax,glob wrt ..plt
mov dword [rel glob wrt ..plt],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..plt
dw glob+1 wrt ..plt
dd glob+1 wrt ..plt
dq glob+1 wrt ..plt
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..plt
call glob+1 wrt ..plt
nop
mov eax,[rel glob+1 wrt ..plt]
mov eax,[abs glob+1 wrt ..plt]
mov rax,glob+1 wrt ..plt
mov dword [rel glob+1 wrt ..plt],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..plt
dw loc wrt ..plt
dd loc wrt ..plt
dq loc wrt ..plt
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..plt
call loc wrt ..plt
nop
mov eax,[rel loc wrt ..plt]
mov eax,[abs loc wrt ..plt]
mov rax,loc wrt ..plt
mov dword [rel loc wrt ..plt],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..sym
dw ext wrt ..sym
dd ext wrt ..sym
dq ext wrt ..sym
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..sym
call ext wrt ..sym
nop
mov eax,[rel ext wrt ..sym]
mov eax,[abs ext wrt ..sym]
mov rax,ext wrt ..sym
mov dword [rel ext wrt ..sym],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..sym
dw glob wrt ..sym
dd glob wrt ..sym
dq glob wrt ..sym
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..sym
call glob wrt ..sym
nop
mov eax,[rel glob wrt ..sym]
mov eax,[abs glob wrt ..sym]
mov rax,glob wrt ..sym
mov dword [rel glob wrt ..sym],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..sym
dw glob+1 wrt ..sym
dd glob+1 wrt ..sym
dq glob+1 wrt ..sym
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..sym
call glob+1 wrt ..sym
nop
mov eax,[rel glob+1 wrt ..sym]
mov eax,[abs glob+1 wrt ..sym]
mov rax,glob+1 wrt ..sym
mov dword [rel glob+1 wrt ..sym],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..sym
dw loc wrt ..sym
dd loc wrt ..sym
dq loc wrt ..sym
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..sym
call loc wrt ..sym
nop
mov eax,[rel loc wrt ..sym]
mov eax,[abs loc wrt ..sym]
mov rax,loc wrt ..sym
mov dword [rel loc wrt ..sym],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gottpoff
dw ext wrt ..gottpoff
dd ext wrt ..gottpoff
dq ext wrt ..gottpoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gottpoff
call ext wrt ..gottpoff
nop
mov eax,[rel ext wrt ..gottpoff]
mov eax,[abs ext wrt ..gottpoff]
mov rax,ext wrt ..gottpoff
mov dword [rel ext wrt ..gottpoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gottpoff
dw glob wrt ..gottpoff
dd glob wrt ..gottpoff
dq glob wrt ..gottpoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gottpoff
call glob wrt ..gottpoff
nop
mov eax,[rel glob wrt ..gottpoff]
mov eax,[abs glob wrt ..gottpoff]
mov rax,glob wrt ..gottpoff
mov dword [rel glob wrt ..gottpoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gottpoff
dw glob+1 wrt ..gottpoff
dd glob+1 wrt ..gottpoff
dq glob+1 wrt ..gottpoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gottpoff
call glob+1 wrt ..gottpoff
nop
mov eax,[rel glob+1 wrt ..gottpoff]
mov eax,[abs glob+1 wrt ..gottpoff]
mov rax,glob+1 wrt ..gottpoff
mov dword [rel glob+1 wrt ..gottpoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gottpoff
dw loc wrt ..gottpoff
dd loc wrt ..gottpoff
dq loc wrt ..gottpoff
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gottpoff
call loc wrt ..gottpoff
nop
mov eax,[rel loc wrt ..gottpoff]
mov eax,[abs loc wrt ..gottpoff]
mov rax,loc wrt ..gottpoff
mov dword [rel loc wrt ..gottpoff],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..tlsie
dw ext wrt ..tlsie
dd ext wrt ..tlsie
dq ext wrt ..tlsie
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..tlsie
call ext wrt ..tlsie
nop
mov eax,[rel ext wrt ..tlsie]
mov eax,[abs ext wrt ..tlsie]
mov rax,ext wrt ..tlsie
mov dword [rel ext wrt ..tlsie],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..tlsie
dw glob wrt ..tlsie
dd glob wrt ..tlsie
dq glob wrt ..tlsie
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..tlsie
call glob wrt ..tlsie
nop
mov eax,[rel glob wrt ..tlsie]
mov eax,[abs glob wrt ..tlsie]
mov rax,glob wrt ..tlsie
mov dword [rel glob wrt ..tlsie],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..tlsie
dw glob+1 wrt ..tlsie
dd glob+1 wrt ..tlsie
dq glob+1 wrt ..tlsie
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..tlsie
call glob+1 wrt ..tlsie
nop
mov eax,[rel glob+1 wrt ..tlsie]
mov eax,[abs glob+1 wrt ..tlsie]
mov rax,glob+1 wrt ..tlsie
mov dword [rel glob+1 wrt ..tlsie],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..tlsie
dw loc wrt ..tlsie
dd loc wrt ..tlsie
dq loc wrt ..tlsie
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..tlsie
call loc wrt ..tlsie
nop
mov eax,[rel loc wrt ..tlsie]
mov eax,[abs loc wrt ..tlsie]
mov rax,loc wrt ..tlsie
mov dword [rel loc wrt ..tlsie],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt foo
dw ext wrt foo
dd ext wrt foo
dq ext wrt foo
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt foo
call ext wrt foo
nop
mov eax,[rel ext wrt foo]
mov eax,[abs ext wrt foo]
mov rax,ext wrt foo
mov dword [rel ext wrt foo],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt foo
dw glob wrt foo
dd glob wrt foo
dq glob wrt foo
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt foo
call glob wrt foo
nop
mov eax,[rel glob wrt foo]
mov eax,[abs glob wrt foo]
mov rax,glob wrt foo
mov dword [rel glob wrt foo],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt foo
dw glob+1 wrt foo
dd glob+1 wrt foo
dq glob+1 wrt foo
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt foo
call glob+1 wrt foo
nop
mov eax,[rel glob+1 wrt foo]
mov eax,[abs glob+1 wrt foo]
mov rax,glob+1 wrt foo
mov dword [rel glob+1 wrt foo],5
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt foo
dw loc wrt foo
dd loc wrt foo
dq loc wrt foo
;;;; -f elfx32
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt foo
call loc wrt foo
nop
mov eax,[rel loc wrt foo]
mov eax,[abs loc wrt foo]
mov rax,loc wrt foo
mov dword [rel loc wrt foo],5
;;;; -f elfx32
dd seg x
x: dt x
 do x
;;;; -f elfx32
[bits 64]
extern e
dq e-$
dq e-$$
dd e-$, e+5-$
dw e-$
db e-$
dq $-e
;;;; -f elfx32
[section foo align=16]
x: db 1
[section .init_array align=16]
db 2
[section foo align=16]
[section .data align=16]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo align=3]
x: db 1
[section .init_array align=3]
db 2
[section foo align=3]
[section .data align=3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo align]
x: db 1
[section .init_array align]
db 2
[section foo align]
[section .data align]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo align=0]
x: db 1
[section .init_array align=0]
db 2
[section foo align=0]
[section .data align=0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo align = 32 write]
x: db 1
[section .init_array align = 32 write]
db 2
[section foo align = 32 write]
[section .data align = 32 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo align= 8 exec]
x: db 1
[section .init_array align= 8 exec]
db 2
[section foo align= 8 exec]
[section .data align= 8 exec]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo nobits]
x: db 1
[section .init_array nobits]
db 2
[section foo nobits]
[section .data nobits]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo progbits write]
x: db 1
[section .init_array progbits write]
db 2
[section foo progbits write]
[section .data progbits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo note]
x: db 1
[section .init_array note]
db 2
[section foo note]
[section .data note]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo init_array]
x: db 1
[section .init_array init_array]
db 2
[section foo init_array]
[section .data init_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo fini_array]
x: db 1
[section .init_array fini_array]
db 2
[section foo fini_array]
[section .data fini_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo preinit_array align=2]
x: db 1
[section .init_array preinit_array align=2]
db 2
[section foo preinit_array align=2]
[section .data preinit_array align=2]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo merge]
x: db 1
[section .init_array merge]
db 2
[section foo merge]
[section .data merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo merge strings]
x: db 1
[section .init_array merge strings]
db 2
[section foo merge strings]
[section .data merge strings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo strings merge]
x: db 1
[section .init_array strings merge]
db 2
[section foo strings merge]
[section .data strings merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo merge byte]
x: db 1
[section .init_array merge byte]
db 2
[section foo merge byte]
[section .data merge byte]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo merge qword*3]
x: db 1
[section .init_array merge qword*3]
db 2
[section foo merge qword*3]
[section .data merge qword*3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo dword*2 merge]
x: db 1
[section .init_array dword*2 merge]
db 2
[section foo dword*2 merge]
[section .data dword*2 merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo byte*x]
x: db 1
[section .init_array byte*x]
db 2
[section foo byte*x]
[section .data byte*x]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo *4]
x: db 1
[section .init_array *4]
db 2
[section foo *4]
[section .data *4]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo bogus]
x: db 1
[section .init_array bogus]
db 2
[section foo bogus]
[section .data bogus]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo bogus=5 alloc]
x: db 1
[section .init_array bogus=5 alloc]
db 2
[section foo bogus=5 alloc]
[section .data bogus=5 alloc]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo =5 write]
x: db 1
[section .init_array =5 write]
db 2
[section foo =5 write]
[section .data =5 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo noalloc noexec nowrite]
x: db 1
[section .init_array noalloc noexec nowrite]
db 2
[section foo noalloc noexec nowrite]
[section .data noalloc noexec nowrite]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo tls write]
x: db 1
[section .init_array tls write]
db 2
[section foo tls write]
[section .data tls write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo tls nobits write]
x: db 1
[section .init_array tls nobits write]
db 2
[section foo tls nobits write]
[section .data tls nobits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo pointer merge]
x: db 1
[section .init_array pointer merge]
db 2
[section foo pointer merge]
[section .data pointer merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo pointer*2 align=64]
x: db 1
[section .init_array pointer*2 align=64]
db 2
[section foo pointer*2 align=64]
[section .data pointer*2 align=64]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo ALIGN=64 WRITE]
x: db 1
[section .init_array ALIGN=64 WRITE]
db 2
[section foo ALIGN=64 WRITE]
[section .data ALIGN=64 WRITE]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo ALIGN=0x20 readonly]
x: db 1
[section .init_array ALIGN=0x20 readonly]
db 2
[section foo ALIGN=0x20 readonly]
[section .data ALIGN=0x20 readonly]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo notls nomerge nostrings]
x: db 1
[section .init_array notls nomerge nostrings]
db 2
[section foo notls nomerge nostrings]
[section .data notls nomerge nostrings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo xword]
x: db 1
[section .init_array xword]
db 2
[section foo xword]
[section .data xword]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section foo zword*0]
x: db 1
[section .init_array zword*0]
db 2
[section foo zword*0]
[section .data zword*0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elfx32
[section .shstrtab]
db 1
[section .symtab align=3]
[section .strtab bogus]
[section .symtab_shndx]
;;;; -f elfx32
[section .text]
resb 3
l0: db 0
dd l0
[section .rodata]
resb 3
l1: db 1
dd l1
[section .lrodata]
resb 3
l2: db 2
dd l2
[section .data]
resb 3
l3: db 3
dd l3
[section .ldata]
resb 3
l4: db 4
dd l4
[section .bss]
resb 3
l5: db 5
dd l5
[section .lbss]
resb 3
l6: db 6
dd l6
[section .tdata]
resb 3
l7: db 7
dd l7
[section .tbss]
resb 3
l8: db 8
dd l8
[section .comment]
resb 3
l9: db 9
dd l9
[section .preinit_array]
resb 3
l10: db 10
dd l10
[section .init_array]
resb 3
l11: db 11
dd l11
[section .fini_array]
resb 3
l12: db 12
dd l12
[section .note]
resb 3
l13: db 13
dd l13
[section other]
resb 3
l14: db 14
dd l14
;;;; -f elfx32
global g:data
static s:data
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data
t: db 3
;;;; -f elfx32
extern g:data
required h:data
dd g
dd h
;;;; -f elfx32
common c 16:data
common d 16:8 data
common k 4
dd c,d,k
;;;; -f elfx32
global g:object 5
static s:object 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:object 5
t: db 3
;;;; -f elfx32
extern g:object 5
required h:object 5
dd g
dd h
;;;; -f elfx32
common c 16:object 5
common d 16:8 object 5
common k 4
dd c,d,k
;;;; -f elfx32
global g:function (e-g)
static s:function (e-g)
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function (e-g)
t: db 3
;;;; -f elfx32
extern g:function (e-g)
required h:function (e-g)
dd g
dd h
;;;; -f elfx32
common c 16:function (e-g)
common d 16:8 function (e-g)
common k 4
dd c,d,k
;;;; -f elfx32
global g:function e-g
static s:function e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function e-g
t: db 3
;;;; -f elfx32
extern g:function e-g
required h:function e-g
dd g
dd h
;;;; -f elfx32
common c 16:function e-g
common d 16:8 function e-g
common k 4
dd c,d,k
;;;; -f elfx32
global g:function hidden
static s:function hidden
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden
t: db 3
;;;; -f elfx32
extern g:function hidden
required h:function hidden
dd g
dd h
;;;; -f elfx32
common c 16:function hidden
common d 16:8 function hidden
common k 4
dd c,d,k
;;;; -f elfx32
global g:function hidden e-g
static s:function hidden e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden e-g
t: db 3
;;;; -f elfx32
extern g:function hidden e-g
required h:function hidden e-g
dd g
dd h
;;;; -f elfx32
common c 16:function hidden e-g
common d 16:8 function hidden e-g
common k 4
dd c,d,k
;;;; -f elfx32
global g:internal
static s:internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal
t: db 3
;;;; -f elfx32
extern g:internal
required h:internal
dd g
dd h
;;;; -f elfx32
common c 16:internal
common d 16:8 internal
common k 4
dd c,d,k
;;;; -f elfx32
global g:internal 5
static s:internal 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal 5
t: db 3
;;;; -f elfx32
extern g:internal 5
required h:internal 5
dd g
dd h
;;;; -f elfx32
common c 16:internal 5
common d 16:8 internal 5
common k 4
dd c,d,k
;;;; -f elfx32
global g:function internal
static s:function internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function internal
t: db 3
;;;; -f elfx32
extern g:function internal
required h:function internal
dd g
dd h
;;;; -f elfx32
common c 16:function internal
common d 16:8 function internal
common k 4
dd c,d,k
;;;; -f elfx32
global g:protected 8
static s:protected 8
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:protected 8
t: db 3
;;;; -f elfx32
extern g:protected 8
required h:protected 8
dd g
dd h
;;;; -f elfx32
common c 16:protected 8
common d 16:8 protected 8
common k 4
dd c,d,k
;;;; -f elfx32
global g:gnu_ifunc
static s:gnu_ifunc
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:gnu_ifunc
t: db 3
;;;; -f elfx32
extern g:gnu_ifunc
required h:gnu_ifunc
dd g
dd h
;;;; -f elfx32
common c 16:gnu_ifunc
common d 16:8 gnu_ifunc
common k 4
dd c,d,k
;;;; -f elfx32
global g:weak
static s:weak
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak
t: db 3
;;;; -f elfx32
extern g:weak
required h:weak
dd g
dd h
;;;; -f elfx32
common c 16:weak
common d 16:8 weak
common k 4
dd c,d,k
;;;; -f elfx32
global g:strong
static s:strong
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:strong
t: db 3
;;;; -f elfx32
extern g:strong
required h:strong
dd g
dd h
;;;; -f elfx32
common c 16:strong
common d 16:8 strong
common k 4
dd c,d,k
;;;; -f elfx32
global g:weak function
static s:weak function
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak function
t: db 3
;;;; -f elfx32
extern g:weak function
required h:weak function
dd g
dd h
;;;; -f elfx32
common c 16:weak function
common d 16:8 weak function
common k 4
dd c,d,k
;;;; -f elfx32
global g:notype default 7
static s:notype default 7
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:notype default 7
t: db 3
;;;; -f elfx32
extern g:notype default 7
required h:notype default 7
dd g
dd h
;;;; -f elfx32
common c 16:notype default 7
common d 16:8 notype default 7
common k 4
dd c,d,k
;;;; -f elfx32
global g:bogus
static s:bogus
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:bogus
t: db 3
;;;; -f elfx32
extern g:bogus
required h:bogus
dd g
dd h
;;;; -f elfx32
common c 16:bogus
common d 16:8 bogus
common k 4
dd c,d,k
;;;; -f elfx32
global g:5
static s:5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:5
t: db 3
;;;; -f elfx32
extern g:5
required h:5
dd g
dd h
;;;; -f elfx32
common c 16:5
common d 16:8 5
common k 4
dd c,d,k
;;;; -f elfx32
global g:g
static s:g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:g
t: db 3
;;;; -f elfx32
extern g:g
required h:g
dd g
dd h
;;;; -f elfx32
common c 16:g
common d 16:8 g
common k 4
dd c,d,k
;;;; -f elfx32
global g:function g
static s:function g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function g
t: db 3
;;;; -f elfx32
extern g:function g
required h:function g
dd g
dd h
;;;; -f elfx32
common c 16:function g
common d 16:8 function g
common k 4
dd c,d,k
;;;; -f elfx32
global g:data weak hidden 4
static s:data weak hidden 4
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data weak hidden 4
t: db 3
;;;; -f elfx32
extern g:data weak hidden 4
required h:data weak hidden 4
dd g
dd h
;;;; -f elfx32
common c 16:data weak hidden 4
common d 16:8 data weak hidden 4
common k 4
dd c,d,k
;;;; -f elfx32
global g:DATA
static s:DATA
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:DATA
t: db 3
;;;; -f elfx32
extern g:DATA
required h:DATA
dd g
dd h
;;;; -f elfx32
common c 16:DATA
common d 16:8 DATA
common k 4
dd c,d,k
;;;; -f elfx32
common c 16:3
dd c
;;;; -f elfx32
common c 16:0
dd c
;;;; -f elfx32
common c 16:16
dd c
;;;; -f elfx32
common c 16:x
dd c
;;;; -f elfx32
common c 16:8 hidden
dd c
;;;; -f elfx32
common c 16:4 data 5
dd c
;;;; -f elfx32
[osabi]
db 1
;;;; -f elfx32
[osabi 9]
db 1
;;;; -f elfx32
[osabi 9,1]
db 1
;;;; -f elfx32
[osabi 256]
db 1
;;;; -f elfx32
[osabi 9,256]
db 1
;;;; -f elfx32
[osabi x]
db 1
;;;; -f elfx32
[osabi 3,]
db 1
;;;; -f elfx32
[osabi -1]
db 1
;;;; -f elfx32
[org 5]
db 1
;;;; -f elfx32
[map all]
db 1
;;;; -f elfx32
global ..foo
..foo: db 1
..@bar: db 2
global ..@baz
..@baz: db 3
..got: db 1
;;;; -f elfx32
[absolute 5]
q: resb 3
db 1
global q2
q2: resb 1
[section .text]
dd q,q2
;;;; -f elfx32
sectalign 32
db 1
section .bss
sectalign 64
resb 1
align 16
section .data
align 32
db 1
align 32
;;;; -f elfx32
%pragma elf foo
%pragma output foo
foo equ 5
global foo
global bar
bar equ foo+1
extern unused
global undefd
extern e
extern e
dd e
;;;; -f elfx32
global g0
global g1
global g2
global g3
global g4
global g5
global g6
global g7
global g8
global g9
global g10
global g11
global g12
global g13
global g14
global g15
global g16
global g17
global g18
global g19
global g20
global g21
global g22
global g23
global h0
global h3
global h6
global h9
global h12
global h15
global h18
global h21
[section .data]
g0: db 0
h0:
g1: db 1
g2: db 2
g3: db 3
h3:
g4: db 4
g5: db 5
g6: db 6
h6:
g7: db 7
g8: db 8
g9: db 9
h9:
g10: db 10
g11: db 11
g12: db 12
h12:
g13: db 13
g14: db 14
g15: db 15
h15:
g16: db 16
g17: db 17
g18: db 18
h18:
g19: db 19
g20: db 20
g21: db 21
h21:
g22: db 22
g23: db 23
i5 equ g5
global i5
i6 equ g6
global i6
i7 equ g7
global i7
i8 equ g8
global i8
[section .text]
dd g0 wrt ..sym, h0 wrt ..sym
dd g1 wrt ..sym, h0 wrt ..sym
dd g2 wrt ..sym, h0 wrt ..sym
dd g3 wrt ..sym, h3 wrt ..sym
dd g4 wrt ..sym, h3 wrt ..sym
dd g5 wrt ..sym, h3 wrt ..sym
dd g6 wrt ..sym, h6 wrt ..sym
dd g7 wrt ..sym, h6 wrt ..sym
dd g8 wrt ..sym, h6 wrt ..sym
dd g9 wrt ..sym, h9 wrt ..sym
dd g10 wrt ..sym, h9 wrt ..sym
dd g11 wrt ..sym, h9 wrt ..sym
dd g12 wrt ..sym, h12 wrt ..sym
dd g13 wrt ..sym, h12 wrt ..sym
dd g14 wrt ..sym, h12 wrt ..sym
dd g15 wrt ..sym, h15 wrt ..sym
dd g16 wrt ..sym, h15 wrt ..sym
dd g17 wrt ..sym, h15 wrt ..sym
dd g18 wrt ..sym, h18 wrt ..sym
dd g19 wrt ..sym, h18 wrt ..sym
dd g20 wrt ..sym, h18 wrt ..sym
dd g21 wrt ..sym, h21 wrt ..sym
dd g22 wrt ..sym, h21 wrt ..sym
dd g23 wrt ..sym, h21 wrt ..sym
;;;; -f elfx32
%ifidn __OUTPUT_FORMAT__,elf
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elfx32
%ifidn __OUTPUT_FORMAT__,elf32
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elfx32
%ifidn __OUTPUT_FORMAT__,x
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext 
dw ext 
dd ext 
dq ext
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext 
call ext 
nop
mov eax,[rel ext ]
mov eax,[abs ext ]
mov rax,ext 
mov dword [rel ext ],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob 
dw glob 
dd glob 
dq glob
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob 
call glob 
nop
mov eax,[rel glob ]
mov eax,[abs glob ]
mov rax,glob 
mov dword [rel glob ],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 
dw glob+1 
dd glob+1 
dq glob+1
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 
call glob+1 
nop
mov eax,[rel glob+1 ]
mov eax,[abs glob+1 ]
mov rax,glob+1 
mov dword [rel glob+1 ],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc 
dw loc 
dd loc 
dq loc
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc 
call loc 
nop
mov eax,[rel loc ]
mov eax,[abs loc ]
mov rax,loc 
mov dword [rel loc ],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotpc
dw ext wrt ..gotpc
dd ext wrt ..gotpc
dq ext wrt ..gotpc
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gotpc
call ext wrt ..gotpc
nop
mov eax,[rel ext wrt ..gotpc]
mov eax,[abs ext wrt ..gotpc]
mov rax,ext wrt ..gotpc
mov dword [rel ext wrt ..gotpc],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotpc
dw glob wrt ..gotpc
dd glob wrt ..gotpc
dq glob wrt ..gotpc
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gotpc
call glob wrt ..gotpc
nop
mov eax,[rel glob wrt ..gotpc]
mov eax,[abs glob wrt ..gotpc]
mov rax,glob wrt ..gotpc
mov dword [rel glob wrt ..gotpc],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotpc
dw glob+1 wrt ..gotpc
dd glob+1 wrt ..gotpc
dq glob+1 wrt ..gotpc
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gotpc
call glob+1 wrt ..gotpc
nop
mov eax,[rel glob+1 wrt ..gotpc]
mov eax,[abs glob+1 wrt ..gotpc]
mov rax,glob+1 wrt ..gotpc
mov dword [rel glob+1 wrt ..gotpc],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotpc
dw loc wrt ..gotpc
dd loc wrt ..gotpc
dq loc wrt ..gotpc
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gotpc
call loc wrt ..gotpc
nop
mov eax,[rel loc wrt ..gotpc]
mov eax,[abs loc wrt ..gotpc]
mov rax,loc wrt ..gotpc
mov dword [rel loc wrt ..gotpc],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gotoff
dw ext wrt ..gotoff
dd ext wrt ..gotoff
dq ext wrt ..gotoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gotoff
call ext wrt ..gotoff
nop
mov eax,[rel ext wrt ..gotoff]
mov eax,[abs ext wrt ..gotoff]
mov rax,ext wrt ..gotoff
mov dword [rel ext wrt ..gotoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gotoff
dw glob wrt ..gotoff
dd glob wrt ..gotoff
dq glob wrt ..gotoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gotoff
call glob wrt ..gotoff
nop
mov eax,[rel glob wrt ..gotoff]
mov eax,[abs glob wrt ..gotoff]
mov rax,glob wrt ..gotoff
mov dword [rel glob wrt ..gotoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gotoff
dw glob+1 wrt ..gotoff
dd glob+1 wrt ..gotoff
dq glob+1 wrt ..gotoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gotoff
call glob+1 wrt ..gotoff
nop
mov eax,[rel glob+1 wrt ..gotoff]
mov eax,[abs glob+1 wrt ..gotoff]
mov rax,glob+1 wrt ..gotoff
mov dword [rel glob+1 wrt ..gotoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gotoff
dw loc wrt ..gotoff
dd loc wrt ..gotoff
dq loc wrt ..gotoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gotoff
call loc wrt ..gotoff
nop
mov eax,[rel loc wrt ..gotoff]
mov eax,[abs loc wrt ..gotoff]
mov rax,loc wrt ..gotoff
mov dword [rel loc wrt ..gotoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..got
dw ext wrt ..got
dd ext wrt ..got
dq ext wrt ..got
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..got
call ext wrt ..got
nop
mov eax,[rel ext wrt ..got]
mov eax,[abs ext wrt ..got]
mov rax,ext wrt ..got
mov dword [rel ext wrt ..got],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..got
dw glob wrt ..got
dd glob wrt ..got
dq glob wrt ..got
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..got
call glob wrt ..got
nop
mov eax,[rel glob wrt ..got]
mov eax,[abs glob wrt ..got]
mov rax,glob wrt ..got
mov dword [rel glob wrt ..got],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..got
dw glob+1 wrt ..got
dd glob+1 wrt ..got
dq glob+1 wrt ..got
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..got
call glob+1 wrt ..got
nop
mov eax,[rel glob+1 wrt ..got]
mov eax,[abs glob+1 wrt ..got]
mov rax,glob+1 wrt ..got
mov dword [rel glob+1 wrt ..got],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..got
dw loc wrt ..got
dd loc wrt ..got
dq loc wrt ..got
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..got
call loc wrt ..got
nop
mov eax,[rel loc wrt ..got]
mov eax,[abs loc wrt ..got]
mov rax,loc wrt ..got
mov dword [rel loc wrt ..got],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..plt
dw ext wrt ..plt
dd ext wrt ..plt
dq ext wrt ..plt
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..plt
call ext wrt ..plt
nop
mov eax,[rel ext wrt ..plt]
mov eax,[abs ext wrt ..plt]
mov rax,ext wrt ..plt
mov dword [rel ext wrt ..plt],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..plt
dw glob wrt ..plt
dd glob wrt ..plt
dq glob wrt ..plt
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..plt
call glob wrt ..plt
nop
mov eax,[rel glob wrt ..plt]
mov eax,[abs glob wrt ..plt]
mov rax,glob wrt ..plt
mov dword [rel glob wrt ..plt],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..plt
dw glob+1 wrt ..plt
dd glob+1 wrt ..plt
dq glob+1 wrt ..plt
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..plt
call glob+1 wrt ..plt
nop
mov eax,[rel glob+1 wrt ..plt]
mov eax,[abs glob+1 wrt ..plt]
mov rax,glob+1 wrt ..plt
mov dword [rel glob+1 wrt ..plt],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..plt
dw loc wrt ..plt
dd loc wrt ..plt
dq loc wrt ..plt
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..plt
call loc wrt ..plt
nop
mov eax,[rel loc wrt ..plt]
mov eax,[abs loc wrt ..plt]
mov rax,loc wrt ..plt
mov dword [rel loc wrt ..plt],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..sym
dw ext wrt ..sym
dd ext wrt ..sym
dq ext wrt ..sym
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..sym
call ext wrt ..sym
nop
mov eax,[rel ext wrt ..sym]
mov eax,[abs ext wrt ..sym]
mov rax,ext wrt ..sym
mov dword [rel ext wrt ..sym],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..sym
dw glob wrt ..sym
dd glob wrt ..sym
dq glob wrt ..sym
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..sym
call glob wrt ..sym
nop
mov eax,[rel glob wrt ..sym]
mov eax,[abs glob wrt ..sym]
mov rax,glob wrt ..sym
mov dword [rel glob wrt ..sym],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..sym
dw glob+1 wrt ..sym
dd glob+1 wrt ..sym
dq glob+1 wrt ..sym
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..sym
call glob+1 wrt ..sym
nop
mov eax,[rel glob+1 wrt ..sym]
mov eax,[abs glob+1 wrt ..sym]
mov rax,glob+1 wrt ..sym
mov dword [rel glob+1 wrt ..sym],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..sym
dw loc wrt ..sym
dd loc wrt ..sym
dq loc wrt ..sym
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..sym
call loc wrt ..sym
nop
mov eax,[rel loc wrt ..sym]
mov eax,[abs loc wrt ..sym]
mov rax,loc wrt ..sym
mov dword [rel loc wrt ..sym],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..gottpoff
dw ext wrt ..gottpoff
dd ext wrt ..gottpoff
dq ext wrt ..gottpoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..gottpoff
call ext wrt ..gottpoff
nop
mov eax,[rel ext wrt ..gottpoff]
mov eax,[abs ext wrt ..gottpoff]
mov rax,ext wrt ..gottpoff
mov dword [rel ext wrt ..gottpoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..gottpoff
dw glob wrt ..gottpoff
dd glob wrt ..gottpoff
dq glob wrt ..gottpoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..gottpoff
call glob wrt ..gottpoff
nop
mov eax,[rel glob wrt ..gottpoff]
mov eax,[abs glob wrt ..gottpoff]
mov rax,glob wrt ..gottpoff
mov dword [rel glob wrt ..gottpoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..gottpoff
dw glob+1 wrt ..gottpoff
dd glob+1 wrt ..gottpoff
dq glob+1 wrt ..gottpoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..gottpoff
call glob+1 wrt ..gottpoff
nop
mov eax,[rel glob+1 wrt ..gottpoff]
mov eax,[abs glob+1 wrt ..gottpoff]
mov rax,glob+1 wrt ..gottpoff
mov dword [rel glob+1 wrt ..gottpoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..gottpoff
dw loc wrt ..gottpoff
dd loc wrt ..gottpoff
dq loc wrt ..gottpoff
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..gottpoff
call loc wrt ..gottpoff
nop
mov eax,[rel loc wrt ..gottpoff]
mov eax,[abs loc wrt ..gottpoff]
mov rax,loc wrt ..gottpoff
mov dword [rel loc wrt ..gottpoff],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt ..tlsie
dw ext wrt ..tlsie
dd ext wrt ..tlsie
dq ext wrt ..tlsie
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt ..tlsie
call ext wrt ..tlsie
nop
mov eax,[rel ext wrt ..tlsie]
mov eax,[abs ext wrt ..tlsie]
mov rax,ext wrt ..tlsie
mov dword [rel ext wrt ..tlsie],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt ..tlsie
dw glob wrt ..tlsie
dd glob wrt ..tlsie
dq glob wrt ..tlsie
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt ..tlsie
call glob wrt ..tlsie
nop
mov eax,[rel glob wrt ..tlsie]
mov eax,[abs glob wrt ..tlsie]
mov rax,glob wrt ..tlsie
mov dword [rel glob wrt ..tlsie],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt ..tlsie
dw glob+1 wrt ..tlsie
dd glob+1 wrt ..tlsie
dq glob+1 wrt ..tlsie
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt ..tlsie
call glob+1 wrt ..tlsie
nop
mov eax,[rel glob+1 wrt ..tlsie]
mov eax,[abs glob+1 wrt ..tlsie]
mov rax,glob+1 wrt ..tlsie
mov dword [rel glob+1 wrt ..tlsie],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt ..tlsie
dw loc wrt ..tlsie
dd loc wrt ..tlsie
dq loc wrt ..tlsie
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt ..tlsie
call loc wrt ..tlsie
nop
mov eax,[rel loc wrt ..tlsie]
mov eax,[abs loc wrt ..tlsie]
mov rax,loc wrt ..tlsie
mov dword [rel loc wrt ..tlsie],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db ext wrt foo
dw ext wrt foo
dd ext wrt foo
dq ext wrt foo
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short ext wrt foo
call ext wrt foo
nop
mov eax,[rel ext wrt foo]
mov eax,[abs ext wrt foo]
mov rax,ext wrt foo
mov dword [rel ext wrt foo],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob wrt foo
dw glob wrt foo
dd glob wrt foo
dq glob wrt foo
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob wrt foo
call glob wrt foo
nop
mov eax,[rel glob wrt foo]
mov eax,[abs glob wrt foo]
mov rax,glob wrt foo
mov dword [rel glob wrt foo],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db glob+1 wrt foo
dw glob+1 wrt foo
dd glob+1 wrt foo
dq glob+1 wrt foo
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short glob+1 wrt foo
call glob+1 wrt foo
nop
mov eax,[rel glob+1 wrt foo]
mov eax,[abs glob+1 wrt foo]
mov rax,glob+1 wrt foo
mov dword [rel glob+1 wrt foo],5
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
db loc wrt foo
dw loc wrt foo
dd loc wrt foo
dq loc wrt foo
;;;; -f elf64
extern ext
extern foo
global glob
[section .data]
db 1
loc: db 2
glob: db 3
[section .text]
nop
[bits 64]
jmp short loc wrt foo
call loc wrt foo
nop
mov eax,[rel loc wrt foo]
mov eax,[abs loc wrt foo]
mov rax,loc wrt foo
mov dword [rel loc wrt foo],5
;;;; -f elf64
dd seg x
x: dt x
 do x
;;;; -f elf64
[bits 64]
extern e
dq e-$
dq e-$$
dd e-$, e+5-$
dw e-$
db e-$
dq $-e
;;;; -f elf64
[section foo align=16]
x: db 1
[section .init_array align=16]
db 2
[section foo align=16]
[section .data align=16]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo align=3]
x: db 1
[section .init_array align=3]
db 2
[section foo align=3]
[section .data align=3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo align]
x: db 1
[section .init_array align]
db 2
[section foo align]
[section .data align]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo align=0]
x: db 1
[section .init_array align=0]
db 2
[section foo align=0]
[section .data align=0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo align = 32 write]
x: db 1
[section .init_array align = 32 write]
db 2
[section foo align = 32 write]
[section .data align = 32 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo align= 8 exec]
x: db 1
[section .init_array align= 8 exec]
db 2
[section foo align= 8 exec]
[section .data align= 8 exec]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo nobits]
x: db 1
[section .init_array nobits]
db 2
[section foo nobits]
[section .data nobits]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo progbits write]
x: db 1
[section .init_array progbits write]
db 2
[section foo progbits write]
[section .data progbits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo note]
x: db 1
[section .init_array note]
db 2
[section foo note]
[section .data note]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo init_array]
x: db 1
[section .init_array init_array]
db 2
[section foo init_array]
[section .data init_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo fini_array]
x: db 1
[section .init_array fini_array]
db 2
[section foo fini_array]
[section .data fini_array]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo preinit_array align=2]
x: db 1
[section .init_array preinit_array align=2]
db 2
[section foo preinit_array align=2]
[section .data preinit_array align=2]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo merge]
x: db 1
[section .init_array merge]
db 2
[section foo merge]
[section .data merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo merge strings]
x: db 1
[section .init_array merge strings]
db 2
[section foo merge strings]
[section .data merge strings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo strings merge]
x: db 1
[section .init_array strings merge]
db 2
[section foo strings merge]
[section .data strings merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo merge byte]
x: db 1
[section .init_array merge byte]
db 2
[section foo merge byte]
[section .data merge byte]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo merge qword*3]
x: db 1
[section .init_array merge qword*3]
db 2
[section foo merge qword*3]
[section .data merge qword*3]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo dword*2 merge]
x: db 1
[section .init_array dword*2 merge]
db 2
[section foo dword*2 merge]
[section .data dword*2 merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo byte*x]
x: db 1
[section .init_array byte*x]
db 2
[section foo byte*x]
[section .data byte*x]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo *4]
x: db 1
[section .init_array *4]
db 2
[section foo *4]
[section .data *4]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo bogus]
x: db 1
[section .init_array bogus]
db 2
[section foo bogus]
[section .data bogus]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo bogus=5 alloc]
x: db 1
[section .init_array bogus=5 alloc]
db 2
[section foo bogus=5 alloc]
[section .data bogus=5 alloc]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo =5 write]
x: db 1
[section .init_array =5 write]
db 2
[section foo =5 write]
[section .data =5 write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo noalloc noexec nowrite]
x: db 1
[section .init_array noalloc noexec nowrite]
db 2
[section foo noalloc noexec nowrite]
[section .data noalloc noexec nowrite]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo tls write]
x: db 1
[section .init_array tls write]
db 2
[section foo tls write]
[section .data tls write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo tls nobits write]
x: db 1
[section .init_array tls nobits write]
db 2
[section foo tls nobits write]
[section .data tls nobits write]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo pointer merge]
x: db 1
[section .init_array pointer merge]
db 2
[section foo pointer merge]
[section .data pointer merge]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo pointer*2 align=64]
x: db 1
[section .init_array pointer*2 align=64]
db 2
[section foo pointer*2 align=64]
[section .data pointer*2 align=64]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo ALIGN=64 WRITE]
x: db 1
[section .init_array ALIGN=64 WRITE]
db 2
[section foo ALIGN=64 WRITE]
[section .data ALIGN=64 WRITE]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo ALIGN=0x20 readonly]
x: db 1
[section .init_array ALIGN=0x20 readonly]
db 2
[section foo ALIGN=0x20 readonly]
[section .data ALIGN=0x20 readonly]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo notls nomerge nostrings]
x: db 1
[section .init_array notls nomerge nostrings]
db 2
[section foo notls nomerge nostrings]
[section .data notls nomerge nostrings]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo xword]
x: db 1
[section .init_array xword]
db 2
[section foo xword]
[section .data xword]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section foo zword*0]
x: db 1
[section .init_array zword*0]
db 2
[section foo zword*0]
[section .data zword*0]
db 5
[section foo write]
[section foo align=128 dword]
;;;; -f elf64
[section .shstrtab]
db 1
[section .symtab align=3]
[section .strtab bogus]
[section .symtab_shndx]
;;;; -f elf64
[section .text]
resb 3
l0: db 0
dd l0
[section .rodata]
resb 3
l1: db 1
dd l1
[section .lrodata]
resb 3
l2: db 2
dd l2
[section .data]
resb 3
l3: db 3
dd l3
[section .ldata]
resb 3
l4: db 4
dd l4
[section .bss]
resb 3
l5: db 5
dd l5
[section .lbss]
resb 3
l6: db 6
dd l6
[section .tdata]
resb 3
l7: db 7
dd l7
[section .tbss]
resb 3
l8: db 8
dd l8
[section .comment]
resb 3
l9: db 9
dd l9
[section .preinit_array]
resb 3
l10: db 10
dd l10
[section .init_array]
resb 3
l11: db 11
dd l11
[section .fini_array]
resb 3
l12: db 12
dd l12
[section .note]
resb 3
l13: db 13
dd l13
[section other]
resb 3
l14: db 14
dd l14
;;;; -f elf64
global g:data
static s:data
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data
t: db 3
;;;; -f elf64
extern g:data
required h:data
dd g
dd h
;;;; -f elf64
common c 16:data
common d 16:8 data
common k 4
dd c,d,k
;;;; -f elf64
global g:object 5
static s:object 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:object 5
t: db 3
;;;; -f elf64
extern g:object 5
required h:object 5
dd g
dd h
;;;; -f elf64
common c 16:object 5
common d 16:8 object 5
common k 4
dd c,d,k
;;;; -f elf64
global g:function (e-g)
static s:function (e-g)
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function (e-g)
t: db 3
;;;; -f elf64
extern g:function (e-g)
required h:function (e-g)
dd g
dd h
;;;; -f elf64
common c 16:function (e-g)
common d 16:8 function (e-g)
common k 4
dd c,d,k
;;;; -f elf64
global g:function e-g
static s:function e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function e-g
t: db 3
;;;; -f elf64
extern g:function e-g
required h:function e-g
dd g
dd h
;;;; -f elf64
common c 16:function e-g
common d 16:8 function e-g
common k 4
dd c,d,k
;;;; -f elf64
global g:function hidden
static s:function hidden
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden
t: db 3
;;;; -f elf64
extern g:function hidden
required h:function hidden
dd g
dd h
;;;; -f elf64
common c 16:function hidden
common d 16:8 function hidden
common k 4
dd c,d,k
;;;; -f elf64
global g:function hidden e-g
static s:function hidden e-g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function hidden e-g
t: db 3
;;;; -f elf64
extern g:function hidden e-g
required h:function hidden e-g
dd g
dd h
;;;; -f elf64
common c 16:function hidden e-g
common d 16:8 function hidden e-g
common k 4
dd c,d,k
;;;; -f elf64
global g:internal
static s:internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal
t: db 3
;;;; -f elf64
extern g:internal
required h:internal
dd g
dd h
;;;; -f elf64
common c 16:internal
common d 16:8 internal
common k 4
dd c,d,k
;;;; -f elf64
global g:internal 5
static s:internal 5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:internal 5
t: db 3
;;;; -f elf64
extern g:internal 5
required h:internal 5
dd g
dd h
;;;; -f elf64
common c 16:internal 5
common d 16:8 internal 5
common k 4
dd c,d,k
;;;; -f elf64
global g:function internal
static s:function internal
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function internal
t: db 3
;;;; -f elf64
extern g:function internal
required h:function internal
dd g
dd h
;;;; -f elf64
common c 16:function internal
common d 16:8 function internal
common k 4
dd c,d,k
;;;; -f elf64
global g:protected 8
static s:protected 8
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:protected 8
t: db 3
;;;; -f elf64
extern g:protected 8
required h:protected 8
dd g
dd h
;;;; -f elf64
common c 16:protected 8
common d 16:8 protected 8
common k 4
dd c,d,k
;;;; -f elf64
global g:gnu_ifunc
static s:gnu_ifunc
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:gnu_ifunc
t: db 3
;;;; -f elf64
extern g:gnu_ifunc
required h:gnu_ifunc
dd g
dd h
;;;; -f elf64
common c 16:gnu_ifunc
common d 16:8 gnu_ifunc
common k 4
dd c,d,k
;;;; -f elf64
global g:weak
static s:weak
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak
t: db 3
;;;; -f elf64
extern g:weak
required h:weak
dd g
dd h
;;;; -f elf64
common c 16:weak
common d 16:8 weak
common k 4
dd c,d,k
;;;; -f elf64
global g:strong
static s:strong
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:strong
t: db 3
;;;; -f elf64
extern g:strong
required h:strong
dd g
dd h
;;;; -f elf64
common c 16:strong
common d 16:8 strong
common k 4
dd c,d,k
;;;; -f elf64
global g:weak function
static s:weak function
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:weak function
t: db 3
;;;; -f elf64
extern g:weak function
required h:weak function
dd g
dd h
;;;; -f elf64
common c 16:weak function
common d 16:8 weak function
common k 4
dd c,d,k
;;;; -f elf64
global g:notype default 7
static s:notype default 7
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:notype default 7
t: db 3
;;;; -f elf64
extern g:notype default 7
required h:notype default 7
dd g
dd h
;;;; -f elf64
common c 16:notype default 7
common d 16:8 notype default 7
common k 4
dd c,d,k
;;;; -f elf64
global g:bogus
static s:bogus
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:bogus
t: db 3
;;;; -f elf64
extern g:bogus
required h:bogus
dd g
dd h
;;;; -f elf64
common c 16:bogus
common d 16:8 bogus
common k 4
dd c,d,k
;;;; -f elf64
global g:5
static s:5
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:5
t: db 3
;;;; -f elf64
extern g:5
required h:5
dd g
dd h
;;;; -f elf64
common c 16:5
common d 16:8 5
common k 4
dd c,d,k
;;;; -f elf64
global g:g
static s:g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:g
t: db 3
;;;; -f elf64
extern g:g
required h:g
dd g
dd h
;;;; -f elf64
common c 16:g
common d 16:8 g
common k 4
dd c,d,k
;;;; -f elf64
global g:function g
static s:function g
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:function g
t: db 3
;;;; -f elf64
extern g:function g
required h:function g
dd g
dd h
;;;; -f elf64
common c 16:function g
common d 16:8 function g
common k 4
dd c,d,k
;;;; -f elf64
global g:data weak hidden 4
static s:data weak hidden 4
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:data weak hidden 4
t: db 3
;;;; -f elf64
extern g:data weak hidden 4
required h:data weak hidden 4
dd g
dd h
;;;; -f elf64
common c 16:data weak hidden 4
common d 16:8 data weak hidden 4
common k 4
dd c,d,k
;;;; -f elf64
global g:DATA
static s:DATA
[section .data]
db 1
g: db 1,2
s: db 5
e:
[section .tdata]
global t:DATA
t: db 3
;;;; -f elf64
extern g:DATA
required h:DATA
dd g
dd h
;;;; -f elf64
common c 16:DATA
common d 16:8 DATA
common k 4
dd c,d,k
;;;; -f elf64
common c 16:3
dd c
;;;; -f elf64
common c 16:0
dd c
;;;; -f elf64
common c 16:16
dd c
;;;; -f elf64
common c 16:x
dd c
;;;; -f elf64
common c 16:8 hidden
dd c
;;;; -f elf64
common c 16:4 data 5
dd c
;;;; -f elf64
[osabi]
db 1
;;;; -f elf64
[osabi 9]
db 1
;;;; -f elf64
[osabi 9,1]
db 1
;;;; -f elf64
[osabi 256]
db 1
;;;; -f elf64
[osabi 9,256]
db 1
;;;; -f elf64
[osabi x]
db 1
;;;; -f elf64
[osabi 3,]
db 1
;;;; -f elf64
[osabi -1]
db 1
;;;; -f elf64
[org 5]
db 1
;;;; -f elf64
[map all]
db 1
;;;; -f elf64
global ..foo
..foo: db 1
..@bar: db 2
global ..@baz
..@baz: db 3
..got: db 1
;;;; -f elf64
[absolute 5]
q: resb 3
db 1
global q2
q2: resb 1
[section .text]
dd q,q2
;;;; -f elf64
sectalign 32
db 1
section .bss
sectalign 64
resb 1
align 16
section .data
align 32
db 1
align 32
;;;; -f elf64
%pragma elf foo
%pragma output foo
foo equ 5
global foo
global bar
bar equ foo+1
extern unused
global undefd
extern e
extern e
dd e
;;;; -f elf64
global g0
global g1
global g2
global g3
global g4
global g5
global g6
global g7
global g8
global g9
global g10
global g11
global g12
global g13
global g14
global g15
global g16
global g17
global g18
global g19
global g20
global g21
global g22
global g23
global h0
global h3
global h6
global h9
global h12
global h15
global h18
global h21
[section .data]
g0: db 0
h0:
g1: db 1
g2: db 2
g3: db 3
h3:
g4: db 4
g5: db 5
g6: db 6
h6:
g7: db 7
g8: db 8
g9: db 9
h9:
g10: db 10
g11: db 11
g12: db 12
h12:
g13: db 13
g14: db 14
g15: db 15
h15:
g16: db 16
g17: db 17
g18: db 18
h18:
g19: db 19
g20: db 20
g21: db 21
h21:
g22: db 22
g23: db 23
i5 equ g5
global i5
i6 equ g6
global i6
i7 equ g7
global i7
i8 equ g8
global i8
[section .text]
dd g0 wrt ..sym, h0 wrt ..sym
dd g1 wrt ..sym, h0 wrt ..sym
dd g2 wrt ..sym, h0 wrt ..sym
dd g3 wrt ..sym, h3 wrt ..sym
dd g4 wrt ..sym, h3 wrt ..sym
dd g5 wrt ..sym, h3 wrt ..sym
dd g6 wrt ..sym, h6 wrt ..sym
dd g7 wrt ..sym, h6 wrt ..sym
dd g8 wrt ..sym, h6 wrt ..sym
dd g9 wrt ..sym, h9 wrt ..sym
dd g10 wrt ..sym, h9 wrt ..sym
dd g11 wrt ..sym, h9 wrt ..sym
dd g12 wrt ..sym, h12 wrt ..sym
dd g13 wrt ..sym, h12 wrt ..sym
dd g14 wrt ..sym, h12 wrt ..sym
dd g15 wrt ..sym, h15 wrt ..sym
dd g16 wrt ..sym, h15 wrt ..sym
dd g17 wrt ..sym, h15 wrt ..sym
dd g18 wrt ..sym, h18 wrt ..sym
dd g19 wrt ..sym, h18 wrt ..sym
dd g20 wrt ..sym, h18 wrt ..sym
dd g21 wrt ..sym, h21 wrt ..sym
dd g22 wrt ..sym, h21 wrt ..sym
dd g23 wrt ..sym, h21 wrt ..sym
;;;; -f elf64
%ifidn __OUTPUT_FORMAT__,elf
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elf64
%ifidn __OUTPUT_FORMAT__,elf32
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
;;;; -f elf64
%ifidn __OUTPUT_FORMAT__,x
db 1
%endif
section .text
times 20 db 7
foo: jmp foo
call bar
bar:
