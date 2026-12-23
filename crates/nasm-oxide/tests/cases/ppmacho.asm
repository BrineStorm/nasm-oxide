;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext
dd loc
dd glob
dd here
dd bb
dd com
dd 5
dd absv
dd loc+3
dd ext-7
dd com+4
dd loc-1
dd loc-2
dd -1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext
dd loc
dd glob
dd here
dd bb
dd com
dd 5
dd absv
dd loc+3
dd ext-7
dd com+4
dd loc-1
dd loc-2
dd -1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext
dq loc
dq glob
dq here
dq bb
dq com
dq 5
dq absv
dq loc+3
dq ext-7
dq com+4
dq loc-1
dq loc-2
dq -1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext
dq loc
dq glob
dq here
dq bb
dq com
dq 5
dq absv
dq loc+3
dq ext-7
dq com+4
dq loc-1
dq loc-2
dq -1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext
call loc
call glob
call here
call bb
call com
call 5
call absv
call loc+3
call ext-7
call com+4
call loc-1
call loc-2
call -1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext
call loc
call glob
call here
call bb
call com
call 5
call absv
call loc+3
call ext-7
call com+4
call loc-1
call loc-2
call -1
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call ext
call loc
call glob
call here
call bb
call com
call 5
call absv
call loc+3
call ext-7
call com+4
call loc-1
call loc-2
call -1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
mov eax,[ext]
mov eax,loc
mov byte [com],5
mov ax,ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[rel ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov byte [rel loc],5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
lea rcx,[rel com+4]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[abs ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov qword [rel ext],123456
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,[rel ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov r9,[rel ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel glob]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel loc+1]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
add rax,[rel ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rdi,[rel bb]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jz near ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jmp ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call [rel ext]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
cmp qword [rel ext],1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..tlvp
dd loc wrt ..tlvp
dd glob wrt ..tlvp
dd here wrt ..tlvp
dd bb wrt ..tlvp
dd com wrt ..tlvp
dd 5 wrt ..tlvp
dd absv wrt ..tlvp
dd loc+3 wrt ..tlvp
dd ext-7 wrt ..tlvp
dd com+4 wrt ..tlvp
dd loc-1 wrt ..tlvp
dd loc-2 wrt ..tlvp
dd -1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..tlvp
dd loc wrt ..tlvp
dd glob wrt ..tlvp
dd here wrt ..tlvp
dd bb wrt ..tlvp
dd com wrt ..tlvp
dd 5 wrt ..tlvp
dd absv wrt ..tlvp
dd loc+3 wrt ..tlvp
dd ext-7 wrt ..tlvp
dd com+4 wrt ..tlvp
dd loc-1 wrt ..tlvp
dd loc-2 wrt ..tlvp
dd -1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..tlvp
dq loc wrt ..tlvp
dq glob wrt ..tlvp
dq here wrt ..tlvp
dq bb wrt ..tlvp
dq com wrt ..tlvp
dq 5 wrt ..tlvp
dq absv wrt ..tlvp
dq loc+3 wrt ..tlvp
dq ext-7 wrt ..tlvp
dq com+4 wrt ..tlvp
dq loc-1 wrt ..tlvp
dq loc-2 wrt ..tlvp
dq -1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..tlvp
dq loc wrt ..tlvp
dq glob wrt ..tlvp
dq here wrt ..tlvp
dq bb wrt ..tlvp
dq com wrt ..tlvp
dq 5 wrt ..tlvp
dq absv wrt ..tlvp
dq loc+3 wrt ..tlvp
dq ext-7 wrt ..tlvp
dq com+4 wrt ..tlvp
dq loc-1 wrt ..tlvp
dq loc-2 wrt ..tlvp
dq -1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt ..tlvp
call loc wrt ..tlvp
call glob wrt ..tlvp
call here wrt ..tlvp
call bb wrt ..tlvp
call com wrt ..tlvp
call 5 wrt ..tlvp
call absv wrt ..tlvp
call loc+3 wrt ..tlvp
call ext-7 wrt ..tlvp
call com+4 wrt ..tlvp
call loc-1 wrt ..tlvp
call loc-2 wrt ..tlvp
call -1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt ..tlvp
call loc wrt ..tlvp
call glob wrt ..tlvp
call here wrt ..tlvp
call bb wrt ..tlvp
call com wrt ..tlvp
call 5 wrt ..tlvp
call absv wrt ..tlvp
call loc+3 wrt ..tlvp
call ext-7 wrt ..tlvp
call com+4 wrt ..tlvp
call loc-1 wrt ..tlvp
call loc-2 wrt ..tlvp
call -1 wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call ext wrt ..tlvp
call loc wrt ..tlvp
call glob wrt ..tlvp
call here wrt ..tlvp
call bb wrt ..tlvp
call com wrt ..tlvp
call 5 wrt ..tlvp
call absv wrt ..tlvp
call loc+3 wrt ..tlvp
call ext-7 wrt ..tlvp
call com+4 wrt ..tlvp
call loc-1 wrt ..tlvp
call loc-2 wrt ..tlvp
call -1 wrt ..tlvp
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
mov eax,[ext wrt ..tlvp]
mov eax,loc wrt ..tlvp
mov byte [com wrt ..tlvp],5
mov ax,ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[rel ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov byte [rel loc wrt ..tlvp],5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,loc wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
lea rcx,[rel com+4 wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[abs ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov qword [rel ext wrt ..tlvp],123456
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,[rel ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov r9,[rel ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel glob wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel loc+1 wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
add rax,[rel ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rdi,[rel bb wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jz near ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jmp ext wrt ..tlvp
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call [rel ext wrt ..tlvp]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
cmp qword [rel ext wrt ..tlvp],1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..gotpcrel
dd loc wrt ..gotpcrel
dd glob wrt ..gotpcrel
dd here wrt ..gotpcrel
dd bb wrt ..gotpcrel
dd com wrt ..gotpcrel
dd 5 wrt ..gotpcrel
dd absv wrt ..gotpcrel
dd loc+3 wrt ..gotpcrel
dd ext-7 wrt ..gotpcrel
dd com+4 wrt ..gotpcrel
dd loc-1 wrt ..gotpcrel
dd loc-2 wrt ..gotpcrel
dd -1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt ..gotpcrel
dd loc wrt ..gotpcrel
dd glob wrt ..gotpcrel
dd here wrt ..gotpcrel
dd bb wrt ..gotpcrel
dd com wrt ..gotpcrel
dd 5 wrt ..gotpcrel
dd absv wrt ..gotpcrel
dd loc+3 wrt ..gotpcrel
dd ext-7 wrt ..gotpcrel
dd com+4 wrt ..gotpcrel
dd loc-1 wrt ..gotpcrel
dd loc-2 wrt ..gotpcrel
dd -1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..gotpcrel
dq loc wrt ..gotpcrel
dq glob wrt ..gotpcrel
dq here wrt ..gotpcrel
dq bb wrt ..gotpcrel
dq com wrt ..gotpcrel
dq 5 wrt ..gotpcrel
dq absv wrt ..gotpcrel
dq loc+3 wrt ..gotpcrel
dq ext-7 wrt ..gotpcrel
dq com+4 wrt ..gotpcrel
dq loc-1 wrt ..gotpcrel
dq loc-2 wrt ..gotpcrel
dq -1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt ..gotpcrel
dq loc wrt ..gotpcrel
dq glob wrt ..gotpcrel
dq here wrt ..gotpcrel
dq bb wrt ..gotpcrel
dq com wrt ..gotpcrel
dq 5 wrt ..gotpcrel
dq absv wrt ..gotpcrel
dq loc+3 wrt ..gotpcrel
dq ext-7 wrt ..gotpcrel
dq com+4 wrt ..gotpcrel
dq loc-1 wrt ..gotpcrel
dq loc-2 wrt ..gotpcrel
dq -1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt ..gotpcrel
call loc wrt ..gotpcrel
call glob wrt ..gotpcrel
call here wrt ..gotpcrel
call bb wrt ..gotpcrel
call com wrt ..gotpcrel
call 5 wrt ..gotpcrel
call absv wrt ..gotpcrel
call loc+3 wrt ..gotpcrel
call ext-7 wrt ..gotpcrel
call com+4 wrt ..gotpcrel
call loc-1 wrt ..gotpcrel
call loc-2 wrt ..gotpcrel
call -1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt ..gotpcrel
call loc wrt ..gotpcrel
call glob wrt ..gotpcrel
call here wrt ..gotpcrel
call bb wrt ..gotpcrel
call com wrt ..gotpcrel
call 5 wrt ..gotpcrel
call absv wrt ..gotpcrel
call loc+3 wrt ..gotpcrel
call ext-7 wrt ..gotpcrel
call com+4 wrt ..gotpcrel
call loc-1 wrt ..gotpcrel
call loc-2 wrt ..gotpcrel
call -1 wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call ext wrt ..gotpcrel
call loc wrt ..gotpcrel
call glob wrt ..gotpcrel
call here wrt ..gotpcrel
call bb wrt ..gotpcrel
call com wrt ..gotpcrel
call 5 wrt ..gotpcrel
call absv wrt ..gotpcrel
call loc+3 wrt ..gotpcrel
call ext-7 wrt ..gotpcrel
call com+4 wrt ..gotpcrel
call loc-1 wrt ..gotpcrel
call loc-2 wrt ..gotpcrel
call -1 wrt ..gotpcrel
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
mov eax,[ext wrt ..gotpcrel]
mov eax,loc wrt ..gotpcrel
mov byte [com wrt ..gotpcrel],5
mov ax,ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[rel ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov byte [rel loc wrt ..gotpcrel],5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,loc wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
lea rcx,[rel com+4 wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[abs ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov qword [rel ext wrt ..gotpcrel],123456
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,[rel ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov r9,[rel ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel glob wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel loc+1 wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
add rax,[rel ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rdi,[rel bb wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jz near ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jmp ext wrt ..gotpcrel
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call [rel ext wrt ..gotpcrel]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
cmp qword [rel ext wrt ..gotpcrel],1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc+1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc+1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc+1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc+1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt foo
dd loc wrt foo
dd glob wrt foo
dd here wrt foo
dd bb wrt foo
dd com wrt foo
dd 5 wrt foo
dd absv wrt foo
dd loc+3 wrt foo
dd ext-7 wrt foo
dd com+4 wrt foo
dd loc-1 wrt foo
dd loc-2 wrt foo
dd -1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext wrt foo
dd loc wrt foo
dd glob wrt foo
dd here wrt foo
dd bb wrt foo
dd com wrt foo
dd 5 wrt foo
dd absv wrt foo
dd loc+3 wrt foo
dd ext-7 wrt foo
dd com+4 wrt foo
dd loc-1 wrt foo
dd loc-2 wrt foo
dd -1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt foo
dq loc wrt foo
dq glob wrt foo
dq here wrt foo
dq bb wrt foo
dq com wrt foo
dq 5 wrt foo
dq absv wrt foo
dq loc+3 wrt foo
dq ext-7 wrt foo
dq com+4 wrt foo
dq loc-1 wrt foo
dq loc-2 wrt foo
dq -1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext wrt foo
dq loc wrt foo
dq glob wrt foo
dq here wrt foo
dq bb wrt foo
dq com wrt foo
dq 5 wrt foo
dq absv wrt foo
dq loc+3 wrt foo
dq ext-7 wrt foo
dq com+4 wrt foo
dq loc-1 wrt foo
dq loc-2 wrt foo
dq -1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt foo
call loc wrt foo
call glob wrt foo
call here wrt foo
call bb wrt foo
call com wrt foo
call 5 wrt foo
call absv wrt foo
call loc+3 wrt foo
call ext-7 wrt foo
call com+4 wrt foo
call loc-1 wrt foo
call loc-2 wrt foo
call -1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call ext wrt foo
call loc wrt foo
call glob wrt foo
call here wrt foo
call bb wrt foo
call com wrt foo
call 5 wrt foo
call absv wrt foo
call loc+3 wrt foo
call ext-7 wrt foo
call com+4 wrt foo
call loc-1 wrt foo
call loc-2 wrt foo
call -1 wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call ext wrt foo
call loc wrt foo
call glob wrt foo
call here wrt foo
call bb wrt foo
call com wrt foo
call 5 wrt foo
call absv wrt foo
call loc+3 wrt foo
call ext-7 wrt foo
call com+4 wrt foo
call loc-1 wrt foo
call loc-2 wrt foo
call -1 wrt foo
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
mov eax,[ext wrt foo]
mov eax,loc wrt foo
mov byte [com wrt foo],5
mov ax,ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[rel ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov byte [rel loc wrt foo],5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,loc wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
lea rcx,[rel com+4 wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov eax,[abs ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov qword [rel ext wrt foo],123456
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rax,[rel ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov r9,[rel ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel glob wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rcx,[rel loc+1 wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
add rax,[rel ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
mov rdi,[rel bb wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jz near ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
jmp ext wrt foo
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
call [rel ext wrt foo]
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 64]
cmp qword [rel ext wrt foo],1
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp ext
jz near ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp ext
jz near ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext-$
dd $-ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd ext-$
dd $-ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq ext-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw ext-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db ext-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp loc
jz near loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp loc
jz near loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc-$
dd $-loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd loc-$
dd $-loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq loc-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw loc-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db loc-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short here
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short here
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp here
jz near here
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp here
jz near here
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call here
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call here
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp here
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd here-$
dd $-here
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd here-$
dd $-here
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq here-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq here-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw here-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw here-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db here-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db here-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp 5
jz near 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp 5
jz near 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call 5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp 5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5-$
dd $-5
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd 5-$
dd $-5
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq 5-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw 5-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db 5-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp com
jz near com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp com
jz near com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com-$
dd $-com
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd com-$
dd $-com
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq com-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw com-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db com-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short absv
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp short absv
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp absv
jz near absv
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
jmp absv
jz near absv
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call absv
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 call absv
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
o16 jmp absv
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd absv-$
dd $-absv
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd absv-$
dd $-absv
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq absv-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq absv-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw absv-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw absv-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db absv-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
db absv-$
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd seg loc
dd seg ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dd seg loc
dd seg ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq seg loc
dq seg ext
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dq seg loc
dq seg ext
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
[bits 32]
call seg loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
call seg loc
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
call seg loc
;;;; --reproducible -f macho32
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw seg loc-$
;;;; --reproducible -f macho64
extern ext
extern foo
global glob
common com 8
absv equ 5
[section .data]
db 1
loc: db 2
glob: db 3
[section .bss]
bb: resb 4
[section .text]
nop
here: nop
dw seg loc-$
;;;; --reproducible -f macho32
extern e
[section .text]
x: dd 1
resb 3
[section .text]
nop
[section .text]
dq 2
;;;; --reproducible -f macho64
extern e
[section .text]
x: dd 1
resb 3
[section .text]
nop
[section .text]
dq 2
;;;; --reproducible -f macho32
section .text
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .text
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data]
x: dd 1
resb 3
[section .text]
nop
[section .data]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data]
x: dd 1
resb 3
[section .text]
nop
[section .data]
dq 2
;;;; --reproducible -f macho32
section .data
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .rodata]
x: dd 1
resb 3
[section .text]
nop
[section .rodata]
dq 2
;;;; --reproducible -f macho64
extern e
[section .rodata]
x: dd 1
resb 3
[section .text]
nop
[section .rodata]
dq 2
;;;; --reproducible -f macho32
section .rodata
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .rodata
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .bss]
x: dd 1
resb 3
[section .text]
nop
[section .bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section .bss]
x: dd 1
resb 3
[section .text]
nop
[section .bss]
dq 2
;;;; --reproducible -f macho32
section .bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .foo]
x: dd 1
resb 3
[section .text]
nop
[section .foo]
dq 2
;;;; --reproducible -f macho64
extern e
[section .foo]
x: dd 1
resb 3
[section .text]
nop
[section .foo]
dq 2
;;;; --reproducible -f macho32
section .foo
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .foo
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .TEXT]
x: dd 1
resb 3
[section .text]
nop
[section .TEXT]
dq 2
;;;; --reproducible -f macho64
extern e
[section .TEXT]
x: dd 1
resb 3
[section .text]
nop
[section .TEXT]
dq 2
;;;; --reproducible -f macho32
section .TEXT
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .TEXT
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .text code]
x: dd 1
resb 3
[section .text]
nop
[section .text code]
dq 2
;;;; --reproducible -f macho64
extern e
[section .text code]
x: dd 1
resb 3
[section .text]
nop
[section .text code]
dq 2
;;;; --reproducible -f macho32
section .text code
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .text code
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .text data]
x: dd 1
resb 3
[section .text]
nop
[section .text data]
dq 2
;;;; --reproducible -f macho64
extern e
[section .text data]
x: dd 1
resb 3
[section .text]
nop
[section .text data]
dq 2
;;;; --reproducible -f macho32
section .text data
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .text data
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data code]
x: dd 1
resb 3
[section .text]
nop
[section .data code]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data code]
x: dd 1
resb 3
[section .text]
nop
[section .data code]
dq 2
;;;; --reproducible -f macho32
section .data code
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data code
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .bss data]
x: dd 1
resb 3
[section .text]
nop
[section .bss data]
dq 2
;;;; --reproducible -f macho64
extern e
[section .bss data]
x: dd 1
resb 3
[section .text]
nop
[section .bss data]
dq 2
;;;; --reproducible -f macho32
section .bss data
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .bss data
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data bss]
x: dd 1
resb 3
[section .text]
nop
[section .data bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data bss]
x: dd 1
resb 3
[section .text]
nop
[section .data bss]
dq 2
;;;; --reproducible -f macho32
section .data bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=1]
x: dd 1
resb 3
[section .text]
nop
[section .data align=1]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=1]
x: dd 1
resb 3
[section .text]
nop
[section .data align=1]
dq 2
;;;; --reproducible -f macho32
section .data align=1
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=1
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=16]
x: dd 1
resb 3
[section .text]
nop
[section .data align=16]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=16]
x: dd 1
resb 3
[section .text]
nop
[section .data align=16]
dq 2
;;;; --reproducible -f macho32
section .data align=16
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=16
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=3]
x: dd 1
resb 3
[section .text]
nop
[section .data align=3]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=3]
x: dd 1
resb 3
[section .text]
nop
[section .data align=3]
dq 2
;;;; --reproducible -f macho32
section .data align=3
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=3
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0]
dq 2
;;;; --reproducible -f macho32
section .data align=0
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=]
x: dd 1
resb 3
[section .text]
nop
[section .data align=]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=]
x: dd 1
resb 3
[section .text]
nop
[section .data align=]
dq 2
;;;; --reproducible -f macho32
section .data align=
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=x]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=x]
dq 2
;;;; --reproducible -f macho32
section .data align=x
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=x
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0x10]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x10]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0x10]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x10]
dq 2
;;;; --reproducible -f macho32
section .data align=0x10
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0x10
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0b100]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0b100]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0b100]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0b100]
dq 2
;;;; --reproducible -f macho32
section .data align=0b100
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0b100
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=010]
x: dd 1
resb 3
[section .text]
nop
[section .data align=010]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=010]
x: dd 1
resb 3
[section .text]
nop
[section .data align=010]
dq 2
;;;; --reproducible -f macho32
section .data align=010
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=010
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=-1]
x: dd 1
resb 3
[section .text]
nop
[section .data align=-1]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=-1]
x: dd 1
resb 3
[section .text]
nop
[section .data align=-1]
dq 2
;;;; --reproducible -f macho32
section .data align=-1
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=-1
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=4x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=4x]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=4x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=4x]
dq 2
;;;; --reproducible -f macho32
section .data align=4x
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=4x
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0x80000000]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x80000000]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0x80000000]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x80000000]
dq 2
;;;; --reproducible -f macho32
section .data align=0x80000000
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0x80000000
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0x100000000]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x100000000]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0x100000000]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x100000000]
dq 2
;;;; --reproducible -f macho32
section .data align=0x100000000
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0x100000000
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=99999999999999999999]
x: dd 1
resb 3
[section .text]
nop
[section .data align=99999999999999999999]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=99999999999999999999]
x: dd 1
resb 3
[section .text]
nop
[section .data align=99999999999999999999]
dq 2
;;;; --reproducible -f macho32
section .data align=99999999999999999999
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=99999999999999999999
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=0x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=0x]
x: dd 1
resb 3
[section .text]
nop
[section .data align=0x]
dq 2
;;;; --reproducible -f macho32
section .data align=0x
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=0x
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data ALIGN=8]
x: dd 1
resb 3
[section .text]
nop
[section .data ALIGN=8]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data ALIGN=8]
x: dd 1
resb 3
[section .text]
nop
[section .data ALIGN=8]
dq 2
;;;; --reproducible -f macho32
section .data ALIGN=8
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data ALIGN=8
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data align=8 align=2 align=32]
x: dd 1
resb 3
[section .text]
nop
[section .data align=8 align=2 align=32]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data align=8 align=2 align=32]
x: dd 1
resb 3
[section .text]
nop
[section .data align=8 align=2 align=32]
dq 2
;;;; --reproducible -f macho32
section .data align=8 align=2 align=32
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data align=8 align=2 align=32
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data bogus]
x: dd 1
resb 3
[section .text]
nop
[section .data bogus]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data bogus]
x: dd 1
resb 3
[section .text]
nop
[section .data bogus]
dq 2
;;;; --reproducible -f macho32
section .data bogus
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data bogus
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data bogus word]
x: dd 1
resb 3
[section .text]
nop
[section .data bogus word]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data bogus word]
x: dd 1
resb 3
[section .text]
nop
[section .data bogus word]
dq 2
;;;; --reproducible -f macho32
section .data bogus word
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data bogus word
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section .data no_dead_strip]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section .data no_dead_strip]
dq 2
;;;; --reproducible -f macho32
section .data no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data live_support strip_static_syms debug]
x: dd 1
resb 3
[section .text]
nop
[section .data live_support strip_static_syms debug]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data live_support strip_static_syms debug]
x: dd 1
resb 3
[section .text]
nop
[section .data live_support strip_static_syms debug]
dq 2
;;;; --reproducible -f macho32
section .data live_support strip_static_syms debug
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data live_support strip_static_syms debug
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data mixed]
x: dd 1
resb 3
[section .text]
nop
[section .data mixed]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data mixed]
x: dd 1
resb 3
[section .text]
nop
[section .data mixed]
dq 2
;;;; --reproducible -f macho32
section .data mixed
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data mixed
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data MIXED no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section .data MIXED no_dead_strip]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data MIXED no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section .data MIXED no_dead_strip]
dq 2
;;;; --reproducible -f macho32
section .data MIXED no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data MIXED no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .data zerofill]
x: dd 1
resb 3
[section .text]
nop
[section .data zerofill]
dq 2
;;;; --reproducible -f macho64
extern e
[section .data zerofill]
x: dd 1
resb 3
[section .text]
nop
[section .data zerofill]
dq 2
;;;; --reproducible -f macho32
section .data zerofill
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .data zerofill
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .debug_info]
x: dd 1
resb 3
[section .text]
nop
[section .debug_info]
dq 2
;;;; --reproducible -f macho64
extern e
[section .debug_info]
x: dd 1
resb 3
[section .text]
nop
[section .debug_info]
dq 2
;;;; --reproducible -f macho32
section .debug_info
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .debug_info
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .debug_line]
x: dd 1
resb 3
[section .text]
nop
[section .debug_line]
dq 2
;;;; --reproducible -f macho64
extern e
[section .debug_line]
x: dd 1
resb 3
[section .text]
nop
[section .debug_line]
dq 2
;;;; --reproducible -f macho32
section .debug_line
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .debug_line
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .debug_str]
x: dd 1
resb 3
[section .text]
nop
[section .debug_str]
dq 2
;;;; --reproducible -f macho64
extern e
[section .debug_str]
x: dd 1
resb 3
[section .text]
nop
[section .debug_str]
dq 2
;;;; --reproducible -f macho32
section .debug_str
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .debug_str
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section .debug_abbrev]
x: dd 1
resb 3
[section .text]
nop
[section .debug_abbrev]
dq 2
;;;; --reproducible -f macho64
extern e
[section .debug_abbrev]
x: dd 1
resb 3
[section .text]
nop
[section .debug_abbrev]
dq 2
;;;; --reproducible -f macho32
section .debug_abbrev
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section .debug_abbrev
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __TEXT,__text]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__text]
dq 2
;;;; --reproducible -f macho64
extern e
[section __TEXT,__text]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__text]
dq 2
;;;; --reproducible -f macho32
section __TEXT,__text
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __TEXT,__text
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __TEXT,__const]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__const]
dq 2
;;;; --reproducible -f macho64
extern e
[section __TEXT,__const]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__const]
dq 2
;;;; --reproducible -f macho32
section __TEXT,__const
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __TEXT,__const
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __DATA,__const]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__const]
dq 2
;;;; --reproducible -f macho64
extern e
[section __DATA,__const]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__const]
dq 2
;;;; --reproducible -f macho32
section __DATA,__const
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __DATA,__const
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __DATA,__data]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__data]
dq 2
;;;; --reproducible -f macho64
extern e
[section __DATA,__data]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__data]
dq 2
;;;; --reproducible -f macho32
section __DATA,__data
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __DATA,__data
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __DATA,__bss]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section __DATA,__bss]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__bss]
dq 2
;;;; --reproducible -f macho32
section __DATA,__bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __DATA,__bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bss]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bss]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bss]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__text]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__text]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__text]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__text]
dq 2
;;;; --reproducible -f macho32
section __FOO,__text
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__text
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar code]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar code]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar code]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar code]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar code
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar code
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar bss]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar bss]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar bss]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar data align=32]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar data align=32]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar data align=32]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar data align=32]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar data align=32
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar data align=32
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar bogus align=3]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar bogus align=3]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar bogus align=3]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar bogus align=3]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar bogus align=3
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar bogus align=3
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section ,__bar]
x: dd 1
resb 3
[section .text]
nop
[section ,__bar]
dq 2
;;;; --reproducible -f macho64
extern e
[section ,__bar]
x: dd 1
resb 3
[section .text]
nop
[section ,__bar]
dq 2
;;;; --reproducible -f macho32
section ,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section ,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,]
dq 2
;;;; --reproducible -f macho32
section __FOO,
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section ,]
x: dd 1
resb 3
[section .text]
nop
[section ,]
dq 2
;;;; --reproducible -f macho64
extern e
[section ,]
x: dd 1
resb 3
[section .text]
nop
[section ,]
dq 2
;;;; --reproducible -f macho32
section ,
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section ,
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__bar,baz]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar,baz]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__bar,baz]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__bar,baz]
dq 2
;;;; --reproducible -f macho32
section __FOO,__bar,baz
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__bar,baz
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __DWARF,__debug_info]
x: dd 1
resb 3
[section .text]
nop
[section __DWARF,__debug_info]
dq 2
;;;; --reproducible -f macho64
extern e
[section __DWARF,__debug_info]
x: dd 1
resb 3
[section .text]
nop
[section __DWARF,__debug_info]
dq 2
;;;; --reproducible -f macho32
section __DWARF,__debug_info
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __DWARF,__debug_info
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __0123456789abcd,__0123456789abcd]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcd,__0123456789abcd]
dq 2
;;;; --reproducible -f macho64
extern e
[section __0123456789abcd,__0123456789abcd]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcd,__0123456789abcd]
dq 2
;;;; --reproducible -f macho32
section __0123456789abcd,__0123456789abcd
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __0123456789abcd,__0123456789abcd
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __0123456789abcde,__bar]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcde,__bar]
dq 2
;;;; --reproducible -f macho64
extern e
[section __0123456789abcde,__bar]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcde,__bar]
dq 2
;;;; --reproducible -f macho32
section __0123456789abcde,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __0123456789abcde,__bar
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __FOO,__0123456789abcde]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__0123456789abcde]
dq 2
;;;; --reproducible -f macho64
extern e
[section __FOO,__0123456789abcde]
x: dd 1
resb 3
[section .text]
nop
[section __FOO,__0123456789abcde]
dq 2
;;;; --reproducible -f macho32
section __FOO,__0123456789abcde
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __FOO,__0123456789abcde
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __0123456789abcdefghijk,__0123456789abcdefghijk]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcdefghijk,__0123456789abcdefghijk]
dq 2
;;;; --reproducible -f macho64
extern e
[section __0123456789abcdefghijk,__0123456789abcdefghijk]
x: dd 1
resb 3
[section .text]
nop
[section __0123456789abcdefghijk,__0123456789abcdefghijk]
dq 2
;;;; --reproducible -f macho32
section __0123456789abcdefghijk,__0123456789abcdefghijk
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __0123456789abcdefghijk,__0123456789abcdefghijk
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __LD,__compact_unwind]
x: dd 1
resb 3
[section .text]
nop
[section __LD,__compact_unwind]
dq 2
;;;; --reproducible -f macho64
extern e
[section __LD,__compact_unwind]
x: dd 1
resb 3
[section .text]
nop
[section __LD,__compact_unwind]
dq 2
;;;; --reproducible -f macho32
section __LD,__compact_unwind
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __LD,__compact_unwind
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __LD,__compact_unwind bss]
x: dd 1
resb 3
[section .text]
nop
[section __LD,__compact_unwind bss]
dq 2
;;;; --reproducible -f macho64
extern e
[section __LD,__compact_unwind bss]
x: dd 1
resb 3
[section .text]
nop
[section __LD,__compact_unwind bss]
dq 2
;;;; --reproducible -f macho32
section __LD,__compact_unwind bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __LD,__compact_unwind bss
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __TEXT,__cstring align=1 no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__cstring align=1 no_dead_strip]
dq 2
;;;; --reproducible -f macho64
extern e
[section __TEXT,__cstring align=1 no_dead_strip]
x: dd 1
resb 3
[section .text]
nop
[section __TEXT,__cstring align=1 no_dead_strip]
dq 2
;;;; --reproducible -f macho32
section __TEXT,__cstring align=1 no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __TEXT,__cstring align=1 no_dead_strip
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section __DATA,__thread_vars data]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__thread_vars data]
dq 2
;;;; --reproducible -f macho64
extern e
[section __DATA,__thread_vars data]
x: dd 1
resb 3
[section .text]
nop
[section __DATA,__thread_vars data]
dq 2
;;;; --reproducible -f macho32
section __DATA,__thread_vars data
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section __DATA,__thread_vars data
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
extern e
[section   .data   align=4	code ]
x: dd 1
resb 3
[section .text]
nop
[section   .data   align=4	code ]
dq 2
;;;; --reproducible -f macho64
extern e
[section   .data   align=4	code ]
x: dd 1
resb 3
[section .text]
nop
[section   .data   align=4	code ]
dq 2
;;;; --reproducible -f macho32
section   .data   align=4	code 
y: resb 5
section .text
nop
;;;; --reproducible -f macho64
section   .data   align=4	code 
y: resb 5
section .text
nop
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data data]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data data]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b data]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b data]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data code]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data code]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b code]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b code]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data mixed]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data mixed]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b mixed]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b mixed]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data bss]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data bss]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b bss]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b bss]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data align=8]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data align=8]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b align=8]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b align=8]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data debug]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data debug]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b debug]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b debug]
db 2
;;;; --reproducible -f macho32
[section .data]
db 1
[section .data no_dead_strip]
db 2
[section .data]
db 3
;;;; --reproducible -f macho64
[section .data]
db 1
[section .data no_dead_strip]
db 2
[section .data]
db 3
;;;; --reproducible -f macho32
[section __A,__b code]
db 1
[section __A,__b no_dead_strip]
db 2
;;;; --reproducible -f macho64
[section __A,__b code]
db 1
[section __A,__b no_dead_strip]
db 2
;;;; --reproducible -f macho32
[section __A0123456789abcdef,__b]
db 1
[section __A0123456789abcdef,__c]
db 2
;;;; --reproducible -f macho64
[section __A0123456789abcdef,__b]
db 1
[section __A0123456789abcdef,__c]
db 2
;;;; --reproducible -f macho32
[section __A,__0123456789abcdefg]
db 1
[section __A,__0123456789abcdefh]
db 2
;;;; --reproducible -f macho64
[section __A,__0123456789abcdefg]
db 1
[section __A,__0123456789abcdefh]
db 2
;;;; --reproducible -f macho32
[section .rodata]
db 1
;;;; --reproducible -f macho64
[section .rodata]
db 1
;;;; --reproducible -f macho32
extern e
[section .rodata]
dq e
;;;; --reproducible -f macho64
extern e
[section .rodata]
dq e
;;;; --reproducible -f macho32
[section .rodata]
db 1
[section __TEXT,__const]
db 2
;;;; --reproducible -f macho64
[section .rodata]
db 1
[section __TEXT,__const]
db 2
;;;; --reproducible -f macho32
[section .rodata]
db 1
[section __DATA,__const]
db 2
;;;; --reproducible -f macho64
[section .rodata]
db 1
[section __DATA,__const]
db 2
;;;; --reproducible -f macho32
extern e
[section .rodata]
dq e
[section __TEXT,__const]
dq e
db 2
;;;; --reproducible -f macho64
extern e
[section .rodata]
dq e
[section __TEXT,__const]
dq e
db 2
;;;; --reproducible -f macho32

;;;; --reproducible -f macho64

;;;; --reproducible -f macho32
extern a
;;;; --reproducible -f macho64
extern a
;;;; --reproducible -f macho32
extern a
db a wrt x
;;;; --reproducible -f macho64
extern a
db a wrt x
;;;; --reproducible -f macho32
x equ 5
;;;; --reproducible -f macho64
x equ 5
;;;; --reproducible -f macho32
global x
x equ 5
;;;; --reproducible -f macho64
global x
x equ 5
;;;; --reproducible -f macho32
extern a
x equ a+5
;;;; --reproducible -f macho64
extern a
x equ a+5
;;;; --reproducible -f macho32
common x 8
;;;; --reproducible -f macho64
common x 8
;;;; --reproducible -f macho32
common x 0
;;;; --reproducible -f macho64
common x 0
;;;; --reproducible -f macho32
nop
absolute 100h
x: resb 4
y: resb 1
[section .text]
dd x,y
;;;; --reproducible -f macho64
nop
absolute 100h
x: resb 4
y: resb 1
[section .text]
dd x,y
;;;; --reproducible -f macho32
absolute 100h
x: resb 4
[section .text]
call y
call 7
y:
;;;; --reproducible -f macho64
absolute 100h
x: resb 4
[section .text]
call y
call 7
y:
;;;; --reproducible -f macho32
call 100h
;;;; --reproducible -f macho64
call 100h
;;;; --reproducible -f macho32
jmp 0
;;;; --reproducible -f macho64
jmp 0
;;;; --reproducible -f macho32
x equ 80h
call 100h
call 80h
call 7fh
;;;; --reproducible -f macho64
x equ 80h
call 100h
call 80h
call 7fh
;;;; --reproducible -f macho32
dq 100h
mov eax,[100h]
;;;; --reproducible -f macho64
dq 100h
mov eax,[100h]
;;;; --reproducible -f macho32
global x
x: nop
;;;; --reproducible -f macho64
global x
x: nop
;;;; --reproducible -f macho32
x: nop
global x
;;;; --reproducible -f macho64
x: nop
global x
;;;; --reproducible -f macho32
extern x
dq x
;;;; --reproducible -f macho64
extern x
dq x
;;;; --reproducible -f macho32
common x 4
;;;; --reproducible -f macho64
common x 4
;;;; --reproducible -f macho32
static x
x: nop
;;;; --reproducible -f macho64
static x
x: nop
;;;; --reproducible -f macho32
nop
call x
global x
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x
x: nop
dq x
;;;; --reproducible -f macho32
global x:private_extern
x: nop
;;;; --reproducible -f macho64
global x:private_extern
x: nop
;;;; --reproducible -f macho32
x: nop
global x:private_extern
;;;; --reproducible -f macho64
x: nop
global x:private_extern
;;;; --reproducible -f macho32
extern x:private_extern
dq x
;;;; --reproducible -f macho64
extern x:private_extern
dq x
;;;; --reproducible -f macho32
common x:private_extern 4
;;;; --reproducible -f macho64
common x:private_extern 4
;;;; --reproducible -f macho32
static x:private_extern
x: nop
;;;; --reproducible -f macho64
static x:private_extern
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:private_extern
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:private_extern
x: nop
dq x
;;;; --reproducible -f macho32
global x:private
x: nop
;;;; --reproducible -f macho64
global x:private
x: nop
;;;; --reproducible -f macho32
x: nop
global x:private
;;;; --reproducible -f macho64
x: nop
global x:private
;;;; --reproducible -f macho32
extern x:private
dq x
;;;; --reproducible -f macho64
extern x:private
dq x
;;;; --reproducible -f macho32
common x:private 4
;;;; --reproducible -f macho64
common x:private 4
;;;; --reproducible -f macho32
static x:private
x: nop
;;;; --reproducible -f macho64
static x:private
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:private
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:private
x: nop
dq x
;;;; --reproducible -f macho32
global x:PRIVATE_EXTERN
x: nop
;;;; --reproducible -f macho64
global x:PRIVATE_EXTERN
x: nop
;;;; --reproducible -f macho32
x: nop
global x:PRIVATE_EXTERN
;;;; --reproducible -f macho64
x: nop
global x:PRIVATE_EXTERN
;;;; --reproducible -f macho32
extern x:PRIVATE_EXTERN
dq x
;;;; --reproducible -f macho64
extern x:PRIVATE_EXTERN
dq x
;;;; --reproducible -f macho32
common x:PRIVATE_EXTERN 4
;;;; --reproducible -f macho64
common x:PRIVATE_EXTERN 4
;;;; --reproducible -f macho32
static x:PRIVATE_EXTERN
x: nop
;;;; --reproducible -f macho64
static x:PRIVATE_EXTERN
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:PRIVATE_EXTERN
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:PRIVATE_EXTERN
x: nop
dq x
;;;; --reproducible -f macho32
global x:private_extern foo
x: nop
;;;; --reproducible -f macho64
global x:private_extern foo
x: nop
;;;; --reproducible -f macho32
x: nop
global x:private_extern foo
;;;; --reproducible -f macho64
x: nop
global x:private_extern foo
;;;; --reproducible -f macho32
extern x:private_extern foo
dq x
;;;; --reproducible -f macho64
extern x:private_extern foo
dq x
;;;; --reproducible -f macho32
common x:private_extern foo 4
;;;; --reproducible -f macho64
common x:private_extern foo 4
;;;; --reproducible -f macho32
static x:private_extern foo
x: nop
;;;; --reproducible -f macho64
static x:private_extern foo
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:private_extern foo
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:private_extern foo
x: nop
dq x
;;;; --reproducible -f macho32
global x:private_externx
x: nop
;;;; --reproducible -f macho64
global x:private_externx
x: nop
;;;; --reproducible -f macho32
x: nop
global x:private_externx
;;;; --reproducible -f macho64
x: nop
global x:private_externx
;;;; --reproducible -f macho32
extern x:private_externx
dq x
;;;; --reproducible -f macho64
extern x:private_externx
dq x
;;;; --reproducible -f macho32
common x:private_externx 4
;;;; --reproducible -f macho64
common x:private_externx 4
;;;; --reproducible -f macho32
static x:private_externx
x: nop
;;;; --reproducible -f macho64
static x:private_externx
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:private_externx
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:private_externx
x: nop
dq x
;;;; --reproducible -f macho32
global x:bogus
x: nop
;;;; --reproducible -f macho64
global x:bogus
x: nop
;;;; --reproducible -f macho32
x: nop
global x:bogus
;;;; --reproducible -f macho64
x: nop
global x:bogus
;;;; --reproducible -f macho32
extern x:bogus
dq x
;;;; --reproducible -f macho64
extern x:bogus
dq x
;;;; --reproducible -f macho32
common x:bogus 4
;;;; --reproducible -f macho64
common x:bogus 4
;;;; --reproducible -f macho32
static x:bogus
x: nop
;;;; --reproducible -f macho64
static x:bogus
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:bogus
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:bogus
x: nop
dq x
;;;; --reproducible -f macho32
global x: 
x: nop
;;;; --reproducible -f macho64
global x: 
x: nop
;;;; --reproducible -f macho32
x: nop
global x: 
;;;; --reproducible -f macho64
x: nop
global x: 
;;;; --reproducible -f macho32
extern x: 
dq x
;;;; --reproducible -f macho64
extern x: 
dq x
;;;; --reproducible -f macho32
common x:  4
;;;; --reproducible -f macho64
common x:  4
;;;; --reproducible -f macho32
static x: 
x: nop
;;;; --reproducible -f macho64
static x: 
x: nop
;;;; --reproducible -f macho32
nop
call x
global x: 
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x: 
x: nop
dq x
;;;; --reproducible -f macho32
global x:function
x: nop
;;;; --reproducible -f macho64
global x:function
x: nop
;;;; --reproducible -f macho32
x: nop
global x:function
;;;; --reproducible -f macho64
x: nop
global x:function
;;;; --reproducible -f macho32
extern x:function
dq x
;;;; --reproducible -f macho64
extern x:function
dq x
;;;; --reproducible -f macho32
common x:function 4
;;;; --reproducible -f macho64
common x:function 4
;;;; --reproducible -f macho32
static x:function
x: nop
;;;; --reproducible -f macho64
static x:function
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:function
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:function
x: nop
dq x
;;;; --reproducible -f macho32
global x:p
x: nop
;;;; --reproducible -f macho64
global x:p
x: nop
;;;; --reproducible -f macho32
x: nop
global x:p
;;;; --reproducible -f macho64
x: nop
global x:p
;;;; --reproducible -f macho32
extern x:p
dq x
;;;; --reproducible -f macho64
extern x:p
dq x
;;;; --reproducible -f macho32
common x:p 4
;;;; --reproducible -f macho64
common x:p 4
;;;; --reproducible -f macho32
static x:p
x: nop
;;;; --reproducible -f macho64
static x:p
x: nop
;;;; --reproducible -f macho32
nop
call x
global x:p
x: nop
dq x
;;;; --reproducible -f macho64
nop
call x
global x:p
x: nop
dq x
;;;; --reproducible -f macho32
common x 4:8
;;;; --reproducible -f macho64
common x 4:8
;;;; --reproducible -f macho32
common x 4:private_extern
;;;; --reproducible -f macho64
common x 4:private_extern
;;;; --reproducible -f macho32
global x:private_extern
common x 4
;;;; --reproducible -f macho64
global x:private_extern
common x 4
;;;; --reproducible -f macho32
required x
;;;; --reproducible -f macho64
required x
;;;; --reproducible -f macho32
required x
dq x
;;;; --reproducible -f macho64
required x
dq x
;;;; --reproducible -f macho32
global ..@x
..@x: nop
;;;; --reproducible -f macho64
global ..@x
..@x: nop
;;;; --reproducible -f macho32
global ..x
..x: nop
;;;; --reproducible -f macho64
global ..x
..x: nop
;;;; --reproducible -f macho32
..start: nop
;;;; --reproducible -f macho64
..start: nop
;;;; --reproducible -f macho32
..foo: nop
;;;; --reproducible -f macho64
..foo: nop
;;;; --reproducible -f macho32
extern ..foo
;;;; --reproducible -f macho64
extern ..foo
;;;; --reproducible -f macho32
global ..gotpcrel
;;;; --reproducible -f macho64
global ..gotpcrel
;;;; --reproducible -f macho32
dq ..tlvp
;;;; --reproducible -f macho64
dq ..tlvp
;;;; --reproducible -f macho32
dq ..gotpcrel
;;;; --reproducible -f macho64
dq ..gotpcrel
;;;; --reproducible -f macho32
..tlvp: nop
;;;; --reproducible -f macho64
..tlvp: nop
;;;; --reproducible -f macho32
global zz,aa,mm
extern y,b,q
zz: nop
l1: nop
aa: nop
l2:nop
.a: nop
mm: nop
dq b,y,q,zz,aa,l2,l2.a
common c 4
;;;; --reproducible -f macho64
global zz,aa,mm
extern y,b,q
zz: nop
l1: nop
aa: nop
l2:nop
.a: nop
mm: nop
dq b,y,q,zz,aa,l2,l2.a
common c 4
;;;; --reproducible -f macho32
global a,b
a:b: nop
cc: dd: ee: nop
[section .data]
dq a,b,cc,dd,ee
dq a+1,cc-1,ee+1
;;;; --reproducible -f macho64
global a,b
a:b: nop
cc: dd: ee: nop
[section .data]
dq a,b,cc,dd,ee
dq a+1,cc-1,ee+1
;;;; --reproducible -f macho32
x: times 7 db 1
y: times 5 db 2
z: db 3
[section .data]
dq x+0
dq x+1
dq x+2
dq x+3
dq x+4
dq x+5
dq x+6
dq x+7
dq x+8
dq x+9
dq x+10
dq x+11
dq x+12
dq x+13
;;;; --reproducible -f macho64
x: times 7 db 1
y: times 5 db 2
z: db 3
[section .data]
dq x+0
dq x+1
dq x+2
dq x+3
dq x+4
dq x+5
dq x+6
dq x+7
dq x+8
dq x+9
dq x+10
dq x+11
dq x+12
dq x+13
;;;; --reproducible -f macho32
[section .data]
l0: db 0
l7: db 1
l14: db 2
l21: db 3
l28: db 4
l4: db 5
l11: db 6
l18: db 7
l25: db 8
l1: db 9
l8: db 10
l15: db 11
l22: db 12
l29: db 13
l5: db 14
l12: db 15
l19: db 16
l26: db 17
l2: db 18
l9: db 19
l16: db 20
l23: db 21
l30: db 22
l6: db 23
l13: db 24
l20: db 25
l27: db 26
l3: db 27
l10: db 28
l17: db 29
l24: db 30
[section .text]
dq l0+1
dq l1+1
dq l2+1
dq l3+1
dq l4+1
dq l5+1
dq l6+1
dq l7+1
dq l8+1
dq l9+1
dq l10+1
dq l11+1
dq l12+1
dq l13+1
dq l14+1
dq l15+1
dq l16+1
dq l17+1
dq l18+1
dq l19+1
dq l20+1
dq l21+1
dq l22+1
dq l23+1
dq l24+1
dq l25+1
dq l26+1
dq l27+1
dq l28+1
dq l29+1
dq l30+1
;;;; --reproducible -f macho64
[section .data]
l0: db 0
l7: db 1
l14: db 2
l21: db 3
l28: db 4
l4: db 5
l11: db 6
l18: db 7
l25: db 8
l1: db 9
l8: db 10
l15: db 11
l22: db 12
l29: db 13
l5: db 14
l12: db 15
l19: db 16
l26: db 17
l2: db 18
l9: db 19
l16: db 20
l23: db 21
l30: db 22
l6: db 23
l13: db 24
l20: db 25
l27: db 26
l3: db 27
l10: db 28
l17: db 29
l24: db 30
[section .text]
dq l0+1
dq l1+1
dq l2+1
dq l3+1
dq l4+1
dq l5+1
dq l6+1
dq l7+1
dq l8+1
dq l9+1
dq l10+1
dq l11+1
dq l12+1
dq l13+1
dq l14+1
dq l15+1
dq l16+1
dq l17+1
dq l18+1
dq l19+1
dq l20+1
dq l21+1
dq l22+1
dq l23+1
dq l24+1
dq l25+1
dq l26+1
dq l27+1
dq l28+1
dq l29+1
dq l30+1
;;;; --reproducible -f macho32
[section .data]
x: db 1
y: db 2
[section .bss]
resb 7
z: resq 1
[section .text]
nop
mov eax,[z]
mov eax,[x]
call w
jmp w
w: dd z,x,y,w
;;;; --reproducible -f macho64
default rel
extern e
[section .data align=16]
x: dq 1
[section .bss align=32]
z: resq 1
[section .text]
mov rax,[z]
mov rcx,[e wrt ..gotpcrel]
mov rdi,[e wrt ..tlvp]
lea rdi,[rel x]
call e
jz e
jmp w
w: dq z,x,w
movaps xmm0,[x]
pshufd xmm1,[x],3
cmp dword [x],100000
;;;; --reproducible -f macho32
extern e
mov eax,[e wrt ..tlvp]
dd e wrt ..tlvp
x: dd x wrt ..tlvp
dd x+1 wrt ..tlvp
;;;; --reproducible -f macho32
[pragma macho subsections_via_symbols]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho subsections_via_symbols]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho subsections_via_symbols x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho subsections_via_symbols x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho bogus]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho bogus]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho bogus x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho bogus x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho BUILD_VERSION macos,1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho BUILD_VERSION macos,1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip x,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip x,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip x longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip x longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip x , longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip x , longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip x ,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip x ,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip x  longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip x  longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip external]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip external]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip external ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip external ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip undefined1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip undefined1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname+]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname+]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname ,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname ,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip absolutely]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip absolutely]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_stripx]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_stripx]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip  ,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip  ,longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho no_dead_strip longname 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho no_dead_strip longname 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho NO_DEAD_STRIP longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho NO_DEAD_STRIP longname]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version ios,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version ios,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version tvos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version tvos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version watchos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version watchos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version bridgeos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version bridgeos,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macCatalyst,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macCatalyst,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version iossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version iossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version tvossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version tvossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version watchossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version watchossimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version driverkit,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version driverkit,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version xros,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version xros,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version xrsimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version xrsimulator,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version unknown,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version unknown,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version foo,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version foo,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version MACOS,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version MACOS,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version maccatalyst,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version maccatalyst,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macosx,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macosx,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version io,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version io,10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,3]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,3]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,3,4]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,3,4]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos , 10 , 5 , 3 ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos , 10 , 5 , 3 ]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,65535,255,255]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,65535,255,255]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,65536,0]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,65536,0]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,256]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,256]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,2,256]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,2,256]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,-1,0]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,-1,0]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,0x10,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,0x10,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10h,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10h,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,10h]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,10h]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,0b1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,0b1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,1_0,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,1_0,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,08,09]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,08,09]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 sdk_version 11,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 sdk_version 11,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 sdk_version 11,2,3]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 sdk_version 11,2,3]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,1 sdk_version 11,2,3 x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,1 sdk_version 11,2,3 x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 sdk_version]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 sdk_version]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 sdk_version 11]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 sdk_version 11]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 sdk_versionx 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 sdk_versionx 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 foo]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 foo]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5 , sdk_version 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5 , sdk_version 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5sdk_version 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5sdk_version 1,2]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10 5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,99999999999999999999,1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,99999999999999999999,1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,18446744073709551617,1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,18446744073709551617,1]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos 10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos 10,5]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,3d]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,3d]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
[pragma macho build_version macos,10,5,3d x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
[pragma macho build_version macos,10,5,3d x]
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho32 subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho32 subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho64 subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho64 subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma output subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma output subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma MACHO subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma MACHO subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma coff subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma coff subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma elf subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma elf subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho subsections_via_symbols
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho32 no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho32 no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho64 no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho64 no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma output no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma output no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma MACHO no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma MACHO no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma coff no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma coff no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma elf no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma elf no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho no_dead_strip longname
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho32 build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho32 build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho64 build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho64 build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma output build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma output build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma MACHO build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma MACHO build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma coff build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma coff build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma elf build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma elf build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho build_version macos,1,2
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho32 foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho32 foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho64 foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho64 foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma output foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma output foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma MACHO foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma MACHO foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma coff foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma coff foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma elf foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma elf foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
%pragma macho foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho64
%pragma macho foo
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
;;;; --reproducible -f macho32
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
[pragma macho no_dead_strip longname]
[pragma macho no_dead_strip external]
;;;; --reproducible -f macho64
extern e
absq equ 5
global x
extern external
longname: nop
absolutely equ 5
x: nop
y: nop
call y
jmp x
[section .data]
dq x,y,e
[pragma macho no_dead_strip longname]
[pragma macho no_dead_strip external]
;;;; --reproducible -f macho32
[pragma macho build_version macos,1,2]
[pragma macho build_version ios,3,4]
;;;; --reproducible -f macho64
[pragma macho build_version macos,1,2]
[pragma macho build_version ios,3,4]
;;;; --reproducible -f macho32
%pragma macho subsections_via_symbols
global a,b
nop
a: nop
jmp a
jmp b
l: nop
call l
call a
.x: jmp .x
b: nop
jz a
jz b
jmp l
dq a,b,l,a.x
[section .data]
d: dq a
[section .text]
nop
static s
s: jmp b
jmp s
;;;; --reproducible -f macho64
%pragma macho subsections_via_symbols
global a,b
nop
a: nop
jmp a
jmp b
l: nop
call l
call a
.x: jmp .x
b: nop
jz a
jz b
jmp l
dq a,b,l,a.x
[section .data]
d: dq a
[section .text]
nop
static s
s: jmp b
jmp s
;;;; --reproducible -f macho32
%pragma macho subsections_via_symbols
global a,b
a: nop
dd b-a
dd $-a
dd $$-$
b: times 10-(b-a) nop
c equ b-a
dd c
;;;; --reproducible -f macho64
%pragma macho subsections_via_symbols
global a,b
a: nop
dd b-a
dd $-a
dd $$-$
b: times 10-(b-a) nop
c equ b-a
dd c
;;;; --reproducible -f macho32
global a,b
a: jmp b
%pragma macho subsections_via_symbols
b: jmp a
nop
c: jmp c
;;;; --reproducible -f macho64
global a,b
a: jmp b
%pragma macho subsections_via_symbols
b: jmp a
nop
c: jmp c
;;;; --reproducible -f macho64
%pragma macho subsections_via_symbols
extern e
global f
f: jmp e
call [rel e wrt ..gotpcrel]
[section .data]
global g
g: dq g,f
dq g+1
;;;; --reproducible -f macho32
%pragma macho subsections_via_symbols
global a
[section .bss]
a: resb 4
[section __X,__y]
global b
b: db 1
[section .bss]
resb 3
[section __X,__y]
db 2
;;;; --reproducible -f macho64
%pragma macho subsections_via_symbols
global a
[section .bss]
a: resb 4
[section __X,__y]
global b
b: db 1
[section .bss]
resb 3
[section __X,__y]
db 2
;;;; --reproducible -f macho32
nop
align 16
nop
[section .bss]
resb 1
align 16
resb 1
;;;; --reproducible -f macho64
nop
align 16
nop
[section .bss]
resb 1
align 16
resb 1
;;;; --reproducible -f macho32
nop
alignb 16
nop
[section .bss]
resb 1
alignb 16
resb 1
;;;; --reproducible -f macho64
nop
alignb 16
nop
[section .bss]
resb 1
alignb 16
resb 1
;;;; --reproducible -f macho32
nop
align 3
nop
[section .bss]
resb 1
align 3
resb 1
;;;; --reproducible -f macho64
nop
align 3
nop
[section .bss]
resb 1
align 3
resb 1
;;;; --reproducible -f macho32
nop
sectalign 32
nop
[section .bss]
resb 1
sectalign 32
resb 1
;;;; --reproducible -f macho64
nop
sectalign 32
nop
[section .bss]
resb 1
sectalign 32
resb 1
;;;; --reproducible -f macho32
nop
sectalign 3
nop
[section .bss]
resb 1
sectalign 3
resb 1
;;;; --reproducible -f macho64
nop
sectalign 3
nop
[section .bss]
resb 1
sectalign 3
resb 1
;;;; --reproducible -f macho32
nop
sectalign off
align 64
nop
[section .bss]
resb 1
sectalign off
align 64
resb 1
;;;; --reproducible -f macho64
nop
sectalign off
align 64
nop
[section .bss]
resb 1
sectalign off
align 64
resb 1
;;;; --reproducible -f macho32
nop
sectalign 0
nop
[section .bss]
resb 1
sectalign 0
resb 1
;;;; --reproducible -f macho64
nop
sectalign 0
nop
[section .bss]
resb 1
sectalign 0
resb 1
;;;; --reproducible -f macho32
nop
align 4,int3
nop
[section .bss]
resb 1
align 4,int3
resb 1
;;;; --reproducible -f macho64
nop
align 4,int3
nop
[section .bss]
resb 1
align 4,int3
resb 1
;;;; --reproducible -f macho32
section .data
section .text
db __?SECTALIGN?__,0
db __?SECT?__
db __?OUTPUT_FORMAT?__
;;;; --reproducible -f macho64
section .data
section .text
db __?SECTALIGN?__,0
db __?SECT?__
db __?OUTPUT_FORMAT?__
;;;; --reproducible -f macho32
segment .data
db 1
segment .text align=16
nop
cpu 386
bits 32
nop
;;;; --reproducible -f macho64
segment .data
db 1
segment .text align=16
nop
cpu 386
bits 32
nop
;;;; --reproducible -f macho32 --gprefix _
nop
;;;; --reproducible -f macho64 --gprefix _
nop
;;;; --reproducible -f macho32 --gprefix _ --lpostfix x
extern e
global g
g: call e
;;;; --reproducible -f macho64 --gprefix _ --lpostfix x
extern e
global g
g: call e
;;;; --reproducible -f macho32
[org 5]
nop
;;;; --reproducible -f macho64
[org 5]
nop
;;;; --reproducible -f macho32
[group a b]
nop
;;;; --reproducible -f macho64
[group a b]
nop
;;;; --reproducible -f macho32
[uppercase]
nop
;;;; --reproducible -f macho64
[uppercase]
nop
;;;; --reproducible -f macho32
[export x]
nop
;;;; --reproducible -f macho64
[export x]
nop
;;;; --reproducible -f macho32
[osabi 3]
nop
;;;; --reproducible -f macho64
[osabi 3]
nop
;;;; --reproducible -f macho32
[import a b]
nop
;;;; --reproducible -f macho64
[import a b]
nop
;;;; --reproducible -f macho32
[safeseh x]
nop
;;;; --reproducible -f macho64
[safeseh x]
nop
;;;; --reproducible -f macho32
[module x]
nop
;;;; --reproducible -f macho64
[module x]
nop
;;;; --reproducible -f macho32
[library x]
nop
;;;; --reproducible -f macho64
[library x]
nop
;;;; --reproducible -f macho32
[map all]
nop
;;;; --reproducible -f macho64
[map all]
nop
;;;; --reproducible -f macho32
extern e
section .bss
dd e
call e
db 5
resd 4
times 2 dw 1
;;;; --reproducible -f macho64
extern e
section .bss
dd e
call e
db 5
resd 4
times 2 dw 1
;;;; --reproducible -f macho32
struc s
.a: resd 1
.b: resb 1
endstruc
[section .data]
istruc s
at s.a, dd 5
iend
dd s.b,s_size
;;;; --reproducible -f macho64
struc s
.a: resd 1
.b: resb 1
endstruc
[section .data]
istruc s
at s.a, dd 5
iend
dd s.b,s_size
;;;; --reproducible -f macho32
extern e
times 5 dq e
times 3 dq e+1
[section .data]
times 9 dq e
;;;; --reproducible -f macho64
extern e
times 5 dq e
times 3 dq e+1
[section .data]
times 9 dq e
;;;; --reproducible -f macho32
dt 1.5
do 1
dy 1
dz 1
;;;; --reproducible -f macho64
dt 1.5
do 1
dy 1
dz 1
;;;; --reproducible -f macho32
x: nop
[section .data]
y: dd x-y
z equ y-$$
dd z
dd $$
dq $$,x-$$
;;;; --reproducible -f macho64
x: nop
[section .data]
y: dd x-y
z equ y-$$
dd z
dd $$
dq $$,x-$$
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
[section __S,__s254]
x254: db 126
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
[section __S,__s254]
x254: db 126
;;;; --reproducible -f macho32
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
[section __S,__s254]
x254: db 126
[section __S,__s255]
x255: db 127
;;;; --reproducible -f macho64
[section __S,__s0]
x0: db 0
[section __S,__s1]
x1: db 1
[section __S,__s2]
x2: db 2
[section __S,__s3]
x3: db 3
[section __S,__s4]
x4: db 4
[section __S,__s5]
x5: db 5
[section __S,__s6]
x6: db 6
[section __S,__s7]
x7: db 7
[section __S,__s8]
x8: db 8
[section __S,__s9]
x9: db 9
[section __S,__s10]
x10: db 10
[section __S,__s11]
x11: db 11
[section __S,__s12]
x12: db 12
[section __S,__s13]
x13: db 13
[section __S,__s14]
x14: db 14
[section __S,__s15]
x15: db 15
[section __S,__s16]
x16: db 16
[section __S,__s17]
x17: db 17
[section __S,__s18]
x18: db 18
[section __S,__s19]
x19: db 19
[section __S,__s20]
x20: db 20
[section __S,__s21]
x21: db 21
[section __S,__s22]
x22: db 22
[section __S,__s23]
x23: db 23
[section __S,__s24]
x24: db 24
[section __S,__s25]
x25: db 25
[section __S,__s26]
x26: db 26
[section __S,__s27]
x27: db 27
[section __S,__s28]
x28: db 28
[section __S,__s29]
x29: db 29
[section __S,__s30]
x30: db 30
[section __S,__s31]
x31: db 31
[section __S,__s32]
x32: db 32
[section __S,__s33]
x33: db 33
[section __S,__s34]
x34: db 34
[section __S,__s35]
x35: db 35
[section __S,__s36]
x36: db 36
[section __S,__s37]
x37: db 37
[section __S,__s38]
x38: db 38
[section __S,__s39]
x39: db 39
[section __S,__s40]
x40: db 40
[section __S,__s41]
x41: db 41
[section __S,__s42]
x42: db 42
[section __S,__s43]
x43: db 43
[section __S,__s44]
x44: db 44
[section __S,__s45]
x45: db 45
[section __S,__s46]
x46: db 46
[section __S,__s47]
x47: db 47
[section __S,__s48]
x48: db 48
[section __S,__s49]
x49: db 49
[section __S,__s50]
x50: db 50
[section __S,__s51]
x51: db 51
[section __S,__s52]
x52: db 52
[section __S,__s53]
x53: db 53
[section __S,__s54]
x54: db 54
[section __S,__s55]
x55: db 55
[section __S,__s56]
x56: db 56
[section __S,__s57]
x57: db 57
[section __S,__s58]
x58: db 58
[section __S,__s59]
x59: db 59
[section __S,__s60]
x60: db 60
[section __S,__s61]
x61: db 61
[section __S,__s62]
x62: db 62
[section __S,__s63]
x63: db 63
[section __S,__s64]
x64: db 64
[section __S,__s65]
x65: db 65
[section __S,__s66]
x66: db 66
[section __S,__s67]
x67: db 67
[section __S,__s68]
x68: db 68
[section __S,__s69]
x69: db 69
[section __S,__s70]
x70: db 70
[section __S,__s71]
x71: db 71
[section __S,__s72]
x72: db 72
[section __S,__s73]
x73: db 73
[section __S,__s74]
x74: db 74
[section __S,__s75]
x75: db 75
[section __S,__s76]
x76: db 76
[section __S,__s77]
x77: db 77
[section __S,__s78]
x78: db 78
[section __S,__s79]
x79: db 79
[section __S,__s80]
x80: db 80
[section __S,__s81]
x81: db 81
[section __S,__s82]
x82: db 82
[section __S,__s83]
x83: db 83
[section __S,__s84]
x84: db 84
[section __S,__s85]
x85: db 85
[section __S,__s86]
x86: db 86
[section __S,__s87]
x87: db 87
[section __S,__s88]
x88: db 88
[section __S,__s89]
x89: db 89
[section __S,__s90]
x90: db 90
[section __S,__s91]
x91: db 91
[section __S,__s92]
x92: db 92
[section __S,__s93]
x93: db 93
[section __S,__s94]
x94: db 94
[section __S,__s95]
x95: db 95
[section __S,__s96]
x96: db 96
[section __S,__s97]
x97: db 97
[section __S,__s98]
x98: db 98
[section __S,__s99]
x99: db 99
[section __S,__s100]
x100: db 100
[section __S,__s101]
x101: db 101
[section __S,__s102]
x102: db 102
[section __S,__s103]
x103: db 103
[section __S,__s104]
x104: db 104
[section __S,__s105]
x105: db 105
[section __S,__s106]
x106: db 106
[section __S,__s107]
x107: db 107
[section __S,__s108]
x108: db 108
[section __S,__s109]
x109: db 109
[section __S,__s110]
x110: db 110
[section __S,__s111]
x111: db 111
[section __S,__s112]
x112: db 112
[section __S,__s113]
x113: db 113
[section __S,__s114]
x114: db 114
[section __S,__s115]
x115: db 115
[section __S,__s116]
x116: db 116
[section __S,__s117]
x117: db 117
[section __S,__s118]
x118: db 118
[section __S,__s119]
x119: db 119
[section __S,__s120]
x120: db 120
[section __S,__s121]
x121: db 121
[section __S,__s122]
x122: db 122
[section __S,__s123]
x123: db 123
[section __S,__s124]
x124: db 124
[section __S,__s125]
x125: db 125
[section __S,__s126]
x126: db 126
[section __S,__s127]
x127: db 127
[section __S,__s128]
x128: db 0
[section __S,__s129]
x129: db 1
[section __S,__s130]
x130: db 2
[section __S,__s131]
x131: db 3
[section __S,__s132]
x132: db 4
[section __S,__s133]
x133: db 5
[section __S,__s134]
x134: db 6
[section __S,__s135]
x135: db 7
[section __S,__s136]
x136: db 8
[section __S,__s137]
x137: db 9
[section __S,__s138]
x138: db 10
[section __S,__s139]
x139: db 11
[section __S,__s140]
x140: db 12
[section __S,__s141]
x141: db 13
[section __S,__s142]
x142: db 14
[section __S,__s143]
x143: db 15
[section __S,__s144]
x144: db 16
[section __S,__s145]
x145: db 17
[section __S,__s146]
x146: db 18
[section __S,__s147]
x147: db 19
[section __S,__s148]
x148: db 20
[section __S,__s149]
x149: db 21
[section __S,__s150]
x150: db 22
[section __S,__s151]
x151: db 23
[section __S,__s152]
x152: db 24
[section __S,__s153]
x153: db 25
[section __S,__s154]
x154: db 26
[section __S,__s155]
x155: db 27
[section __S,__s156]
x156: db 28
[section __S,__s157]
x157: db 29
[section __S,__s158]
x158: db 30
[section __S,__s159]
x159: db 31
[section __S,__s160]
x160: db 32
[section __S,__s161]
x161: db 33
[section __S,__s162]
x162: db 34
[section __S,__s163]
x163: db 35
[section __S,__s164]
x164: db 36
[section __S,__s165]
x165: db 37
[section __S,__s166]
x166: db 38
[section __S,__s167]
x167: db 39
[section __S,__s168]
x168: db 40
[section __S,__s169]
x169: db 41
[section __S,__s170]
x170: db 42
[section __S,__s171]
x171: db 43
[section __S,__s172]
x172: db 44
[section __S,__s173]
x173: db 45
[section __S,__s174]
x174: db 46
[section __S,__s175]
x175: db 47
[section __S,__s176]
x176: db 48
[section __S,__s177]
x177: db 49
[section __S,__s178]
x178: db 50
[section __S,__s179]
x179: db 51
[section __S,__s180]
x180: db 52
[section __S,__s181]
x181: db 53
[section __S,__s182]
x182: db 54
[section __S,__s183]
x183: db 55
[section __S,__s184]
x184: db 56
[section __S,__s185]
x185: db 57
[section __S,__s186]
x186: db 58
[section __S,__s187]
x187: db 59
[section __S,__s188]
x188: db 60
[section __S,__s189]
x189: db 61
[section __S,__s190]
x190: db 62
[section __S,__s191]
x191: db 63
[section __S,__s192]
x192: db 64
[section __S,__s193]
x193: db 65
[section __S,__s194]
x194: db 66
[section __S,__s195]
x195: db 67
[section __S,__s196]
x196: db 68
[section __S,__s197]
x197: db 69
[section __S,__s198]
x198: db 70
[section __S,__s199]
x199: db 71
[section __S,__s200]
x200: db 72
[section __S,__s201]
x201: db 73
[section __S,__s202]
x202: db 74
[section __S,__s203]
x203: db 75
[section __S,__s204]
x204: db 76
[section __S,__s205]
x205: db 77
[section __S,__s206]
x206: db 78
[section __S,__s207]
x207: db 79
[section __S,__s208]
x208: db 80
[section __S,__s209]
x209: db 81
[section __S,__s210]
x210: db 82
[section __S,__s211]
x211: db 83
[section __S,__s212]
x212: db 84
[section __S,__s213]
x213: db 85
[section __S,__s214]
x214: db 86
[section __S,__s215]
x215: db 87
[section __S,__s216]
x216: db 88
[section __S,__s217]
x217: db 89
[section __S,__s218]
x218: db 90
[section __S,__s219]
x219: db 91
[section __S,__s220]
x220: db 92
[section __S,__s221]
x221: db 93
[section __S,__s222]
x222: db 94
[section __S,__s223]
x223: db 95
[section __S,__s224]
x224: db 96
[section __S,__s225]
x225: db 97
[section __S,__s226]
x226: db 98
[section __S,__s227]
x227: db 99
[section __S,__s228]
x228: db 100
[section __S,__s229]
x229: db 101
[section __S,__s230]
x230: db 102
[section __S,__s231]
x231: db 103
[section __S,__s232]
x232: db 104
[section __S,__s233]
x233: db 105
[section __S,__s234]
x234: db 106
[section __S,__s235]
x235: db 107
[section __S,__s236]
x236: db 108
[section __S,__s237]
x237: db 109
[section __S,__s238]
x238: db 110
[section __S,__s239]
x239: db 111
[section __S,__s240]
x240: db 112
[section __S,__s241]
x241: db 113
[section __S,__s242]
x242: db 114
[section __S,__s243]
x243: db 115
[section __S,__s244]
x244: db 116
[section __S,__s245]
x245: db 117
[section __S,__s246]
x246: db 118
[section __S,__s247]
x247: db 119
[section __S,__s248]
x248: db 120
[section __S,__s249]
x249: db 121
[section __S,__s250]
x250: db 122
[section __S,__s251]
x251: db 123
[section __S,__s252]
x252: db 124
[section __S,__s253]
x253: db 125
[section __S,__s254]
x254: db 126
[section __S,__s255]
x255: db 127
;;;; --reproducible -f macho32
incbin "a.bin"
[section .bss]
incbin "a.bin"
;;;+ a.bin
hello
;;;; --reproducible -f macho64
incbin "a.bin"
[section .bss]
incbin "a.bin"
;;;+ a.bin
hello
;;;; --reproducible -f macho32
resb 5
[section .data]
resq 2
x: dq x
;;;; --reproducible -f macho64
resb 5
[section .data]
resq 2
x: dq x
;;;; --reproducible -f macho32
extern e
d: dq e-d
dd e-d+4
n: dd e-n
dd n-e
;;;; --reproducible -f macho64
extern e
d: dq e-d
dd e-d+4
n: dd e-n
dd n-e
;;;; --reproducible -f macho32
global x
x: nop
x: nop
;;;; --reproducible -f macho64
global x
x: nop
x: nop
;;;; --reproducible -f macho32
extern x
x: nop
;;;; --reproducible -f macho64
extern x
x: nop
;;;; --reproducible -f macho32
bits 16
extern e
call e
mov ax,[e]
jmp e
;;;; --reproducible -f macho32
[bits 64]
nop
;;;; --reproducible -f macho64
extern e
x:
db 0e8h
dd e-$-4
db 0fh,84h
dd e-$-4
db 1
dd e-$-4
[section .data]
db 0e8h
dd e-$-4
;;;; --reproducible -f macho64
extern e
dd e-$-4
