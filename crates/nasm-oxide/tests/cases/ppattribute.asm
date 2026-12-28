;;;; -f elf32 --reproducible -w+all
section some noalloc
db 1
;;;; -f elf32 --reproducible -w+all
section some alloc
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc noalloc
db 1
;;;; -f elfx32 --reproducible -w+all
section some noalloc alloc
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc noalloc alloc
db 1
;;;; -f elf32 --reproducible -w+all
section some alloc exec write noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section some alloc exec write merge strings tls noalloc
db 1
;;;; -f elf32 --reproducible -w+all
section some noexec
db 1
;;;; -f elf64 --reproducible -w+all
section some exec
db 1
;;;; -f elf32 --reproducible -w+all
section some exec noexec
db 1
;;;; -f elf32 --reproducible -w+all
section some noexec exec
db 1
;;;; -f elf32 --reproducible -w+all
section some exec noexec exec
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc exec write noexec
db 1
;;;; -f elf32 --reproducible -w+all
section some alloc exec write merge strings tls noexec
db 1
;;;; -f elfx32 --reproducible -w+all
section some nowrite
db 1
;;;; -f elfx32 --reproducible -w+all
section some write
db 1
;;;; -f elf64 --reproducible -w+all
section some write nowrite
db 1
;;;; -f elfx32 --reproducible -w+all
section some nowrite write
db 1
;;;; -f elf64 --reproducible -w+all
section some write nowrite write
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc exec write nowrite
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc exec write merge strings tls nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section some notls
db 1
;;;; -f elf32 --reproducible -w+all
section some tls
db 1
;;;; -f elf32 --reproducible -w+all
section some tls notls
db 1
;;;; -f elf64 --reproducible -w+all
section some notls tls
db 1
;;;; -f elf32 --reproducible -w+all
section some tls notls tls
db 1
;;;; -f elf64 --reproducible -w+all
section some alloc exec write notls
db 1
;;;; -f elf64 --reproducible -w+all
section some alloc exec write merge strings tls notls
db 1
;;;; -f elfx32 --reproducible -w+all
section some nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section some merge
db 1
;;;; -f elf64 --reproducible -w+all
section some merge nomerge
db 1
;;;; -f elfx32 --reproducible -w+all
section some nomerge merge
db 1
;;;; -f elfx32 --reproducible -w+all
section some merge nomerge merge
db 1
;;;; -f elf32 --reproducible -w+all
section some alloc exec write nomerge
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc exec write merge strings tls nomerge
db 1
;;;; -f elf32 --reproducible -w+all
section some nostrings
db 1
;;;; -f elf64 --reproducible -w+all
section some strings
db 1
;;;; -f elf64 --reproducible -w+all
section some strings nostrings
db 1
;;;; -f elf64 --reproducible -w+all
section some nostrings strings
db 1
;;;; -f elfx32 --reproducible -w+all
section some strings nostrings strings
db 1
;;;; -f elfx32 --reproducible -w+all
section some alloc exec write nostrings
db 1
;;;; -f elf64 --reproducible -w+all
section some alloc exec write merge strings tls nostrings
db 1
;;;; -f elf64 --reproducible -w+all
section some write readonly
db 1
;;;; -f elf64 --reproducible -w+all
section some readonly write
db 1
;;;; -f elf64 --reproducible -w+all
section .text nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section .text noexec
db 1
;;;; -f elf64 --reproducible -w+all
section .text noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section .text write
db 1
;;;; -f elf64 --reproducible -w+all
section .text exec
db 1
;;;; -f elf64 --reproducible -w+all
section .text nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .text progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .text align=1
db 1
;;;; -f elf64 --reproducible -w+all
section .text notls
db 1
;;;; -f elf64 --reproducible -w+all
section .text nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section .data nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section .data noexec
db 1
;;;; -f elf64 --reproducible -w+all
section .data noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section .data write
db 1
;;;; -f elf64 --reproducible -w+all
section .data exec
db 1
;;;; -f elf64 --reproducible -w+all
section .data nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .data progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .data align=1
db 1
;;;; -f elf64 --reproducible -w+all
section .data notls
db 1
;;;; -f elf64 --reproducible -w+all
section .data nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section .bss nowrite
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss noexec
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss noalloc
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss write
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss exec
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .bss align=1
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss notls
resb 1
;;;; -f elf64 --reproducible -w+all
section .bss nomerge
resb 1
;;;; -f elf64 --reproducible -w+all
section .rodata nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata noexec
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata write
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata exec
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .rodata progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata align=1
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata notls
db 1
;;;; -f elf64 --reproducible -w+all
section .rodata nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata noexec
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata write
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata exec
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .tdata progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata align=1
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata notls
db 1
;;;; -f elf64 --reproducible -w+all
section .tdata nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section .tbss nowrite
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss noexec
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss noalloc
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss write
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss exec
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .tbss align=1
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss notls
resb 1
;;;; -f elf64 --reproducible -w+all
section .tbss nomerge
resb 1
;;;; -f elf64 --reproducible -w+all
section .comment nowrite
db 1
;;;; -f elf64 --reproducible -w+all
section .comment noexec
db 1
;;;; -f elf64 --reproducible -w+all
section .comment noalloc
db 1
;;;; -f elf64 --reproducible -w+all
section .comment write
db 1
;;;; -f elf64 --reproducible -w+all
section .comment exec
db 1
;;;; -f elf64 --reproducible -w+all
section .comment nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .comment progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .comment align=1
db 1
;;;; -f elf64 --reproducible -w+all
section .comment notls
db 1
;;;; -f elf64 --reproducible -w+all
section .comment nomerge
db 1
;;;; -f elf64 --reproducible -w+all
section .lbss nowrite
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss noexec
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss noalloc
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss write
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss exec
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss nobits
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss progbits
db 1
;;;; -f elf64 --reproducible -w+all
section .lbss align=1
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss notls
resb 1
;;;; -f elf64 --reproducible -w+all
section .lbss nomerge
resb 1
;;;; -f elf64 --reproducible -w+all
section some progbits
dq 1
;;;; -f elf32 --reproducible -w+all
section some progbits progbits
resb 1
;;;; -f elf64 --reproducible -w+all
section some nobits
resb 1
;;;; -f elf32 --reproducible -w+all
section some nobits preinit_array
resb 1
;;;; -f elf64 --reproducible -w+all
section some note
dq 1
;;;; -f elf32 --reproducible -w+all
section some note preinit_array
resb 1
;;;; -f elf64 --reproducible -w+all
section some preinit_array
dq 1
;;;; -f elf32 --reproducible -w+all
section some preinit_array progbits
resb 1
;;;; -f elf64 --reproducible -w+all
section some init_array
dq 1
;;;; -f elf32 --reproducible -w+all
section some init_array fini_array
resb 1
;;;; -f elf64 --reproducible -w+all
section some fini_array
dq 1
;;;; -f elf32 --reproducible -w+all
section some fini_array preinit_array
resb 1
;;;; -f elf64 --reproducible -w+all
section some merge byte
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge byte
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge word
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge word
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge dword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge dword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge qword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge qword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge tword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge tword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge oword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge oword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge yword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge yword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge zword
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge zword
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge pointer
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge pointer
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge ptr
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge ptr
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge byte*3
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge byte*3
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge word*2
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge word*2
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge pointer*4
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge pointer*4
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge qword*0
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge qword*0
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge dword*
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge dword*
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge dword*x
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge dword*x
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge rel
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge rel
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge rela
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge rela
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge sym
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge sym
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge dyn
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge dyn
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge hash
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge hash
db "abcdefgh"
;;;; -f elf64 --reproducible -w+all
section some merge symbol
db "abcdefgh"
;;;; -f elf32 --reproducible -w+all
section some merge symbol
db "abcdefgh"
;;;; -f dbg --reproducible -w+all
bits 64
extern e
db e-$
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dw e-$
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dd e-$
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e-$
;;;; -f dbg --reproducible -w+all
bits 64
extern e
db e-$+1
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dw e-$+1
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dd e-$+1
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e-$+1
;;;; -f dbg --reproducible -w+all
bits 64
extern e
db e-$+2
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dw e-$+2
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dd e-$+2
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e-$+2
;;;; -f dbg --reproducible -w+all
bits 64
extern e
db e-$+4
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dw e-$+4
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dd e-$+4
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e-$+4
;;;; -f dbg --reproducible -w+all
bits 64
extern e
db e-$+8
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dw e-$+8
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dd e-$+8
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e-$+8
;;;; -f dbg --reproducible -w+all
bits 64
extern e
call e
;;;; -f dbg --reproducible -w+all
bits 64
extern e
jmp e
;;;; -f dbg --reproducible -w+all
bits 64
extern e
jz e
;;;; -f dbg --reproducible -w+all
bits 64
extern e
lea rax,[rel e]
;;;; -f dbg --reproducible -w+all
bits 64
extern e
mov rax,[rel e+8]
;;;; -f dbg --reproducible -w+all
bits 64
extern e
mov rax,e
;;;; -f dbg --reproducible -w+all
bits 64
extern e
jmp short e
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq e wrt rip
;;;; -f dbg --reproducible -w+all
bits 64
extern e
dq $-e
