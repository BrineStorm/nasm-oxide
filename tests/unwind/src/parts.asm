; Functions with a part that has no tables. The tables of the other parts have to be right.

default rel
bits 64

section .text
align 16
global starts_with_bytes
starts_with_bytes:
    db 0x48, 0x89, 0xC8 ; mov rax, rcx
    ret
.part:
    mov ebx, 0x5A5A5A5A
    add rsp, 32
    nop
    pop rbx
    ret

align 16
global a_jump_to_a_part
a_jump_to_a_part:
    push rbx
    sub rsp, 32
    mov ebx, 0x5A5A5A5A
    call rdx
    jmp starts_with_bytes.part
