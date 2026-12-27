; Every function takes the address of a buffer of 4096 bytes in rcx and a function to call in rdx.
; Each one changes the registers that it saves, so that wrong tables show at once.

default rel
bits 64

section .rdata rdata align=16
global functions
functions:

%macro function 1
section .rdata
    dq %1
section .text
align 16
global %1
%1:
%endmacro

%macro clobber 1-*
  %rep %0
    mov %1, 0x5A5A5A5A
    %rotate 1
  %endrep
%endmacro

function push_and_sub
    push rbx
    push rsi
    push r12
    sub rsp, 32
    clobber rbx, rsi, r12
    call rdx
    clobber rbx, rsi, r12
    add rsp, 32
    pop r12
    pop rsi
    pop rbx
    ret

function only_sub
    sub rsp, 40
    call rdx
    nop
    add rsp, 40
    ret

function frame_pointer
    push rbp
    mov rbp, rsp
    push rdi
    push r15
    sub rsp, 48
    clobber rdi, r15
    call rdx
    mov eax, 256
    sub rsp, rax
    mov [rsp], rax
    clobber rdi, r15
    lea rsp, [rbp-16]
    pop r15
    pop rdi
    pop rbp
    ret

function frame_in_the_middle
    push rbx
    push rbp
    sub rsp, 104
    lea rbp, [rsp+32]
    movaps [rbp+16], xmm6
    movaps [rbp+32], xmm15
    xorps xmm6, xmm6
    xorps xmm15, xmm15
    clobber rbx
    mov eax, 64
    sub rsp, rax
    call rdx
    movaps xmm6, [rbp+16]
    movaps xmm15, [rbp+32]
    lea rsp, [rbp+72]
    pop rbp
    pop rbx
    ret

function aligned_with_the_top_in_memory
    push rdi
    push rbx
    push r13
    mov r13, rsp
    and rsp, -64
    sub rsp, 256
    mov [rsp+200], r13
    movaps [rsp+32], xmm8
    movaps [r13+40-8], xmm6
    xorps xmm8, xmm8
    xorps xmm6, xmm6
    clobber rdi, rbx, r13
    call rdx
    clobber rdi, rbx, r13
    movaps xmm8, [rsp+32]
    mov r13, [rsp+200]
    movaps xmm6, [r13+40-8]
    mov rsp, r13
    pop r13
    pop rbx
    pop rdi
    ret

function aligned_with_a_frame_pointer
    push rbp
    mov rbp, rsp
    push rsi
    and rsp, -32
    sub rsp, 64
    clobber rsi
    call rdx
    mov rsi, [rbp-8]
    mov rsp, rbp
    pop rbp
    ret

function aligned_in_a_loop
    push rbx
    push rbp
    push rdi
    mov rbp, rsp
    mov ebx, 3
    mov rdi, rdx
.next:
    and rsp, -64
    sub rsp, 64
    call rdi
    dec ebx
    jg .next
    mov rsp, rbp
    pop rdi
    pop rbp
    pop rbx
    ret

function registers_in_the_shadow_space
    mov [rsp+8], rbx
    mov [rsp+16], rsi
    push rdi
    sub rsp, 32
    clobber rbx, rsi, rdi
    call rdx
    mov rbx, [rsp+48]
    mov rsi, [rsp+56]
    add rsp, 32
    pop rdi
    ret

function vectors_after_a_large_stack
    push r14
    xor eax, eax
.touch:
    sub rax, 4096
    test [rsp+rax], al
    cmp rax, -0x21000
    jg .touch
    sub rsp, 0x21000
    movups [rsp+0x20FE8], xmm7
    movaps [rsp+0x100], xmm9
    xorps xmm7, xmm7
    xorps xmm9, xmm9
    clobber r14
    movups xmm7, [rsp+0x20FE8]
    movaps xmm9, [rsp+0x100]
    add rsp, 0x21000
    pop r14
    ret

function huge_stack
    push r14
    xor eax, eax
.touch:
    sub rax, 4096
    test [rsp+rax], al
    cmp rax, -0x110000
    jg .touch
    sub rsp, 0x110010
    mov [rsp+0x100000], r15
    movaps [rsp+0x108000], xmm10
    xorps xmm10, xmm10
    clobber r14, r15
    call rdx
    movaps xmm10, [rsp+0x108000]
    mov r15, [rsp+0x100000]
    add rsp, 0x110010
    pop r14
    ret

function two_ways_out
    push rbx
    push rdi
    sub rsp, 40
    clobber rbx, rdi
    cmp byte [rcx], 200
    ja .other
    add rsp, 40
    pop rdi
    pop rbx
    ret
.other:
    clobber rbx, rdi
    call rdx
    add rsp, 40
    pop rdi
    pop rbx
    ret

function table_of_jumps
    push rsi
    push r12
    sub rsp, 40
    lea rax, [.table]
    movsxd r12, dword [rax]
    add rax, r12
    clobber rsi
    jmp rax
.table:
    dd .first - .table
    dd .second - .table
.second:
    clobber rsi, r12
    add rsp, 40
    pop r12
    pop rsi
    ret
.first:
    clobber rsi, r12
    call rdx
    jmp .second

function a_way_out_of_another_function
    push rsi
    push r12
    sub rsp, 40
    clobber rsi, r12
    jmp table_of_jumps.second

function push_in_the_middle
    push rbx
    sub rsp, 32
    clobber rbx
    push rdx
    push rcx
    pushfq
    popfq
    pop rcx
    pop rdx
    call rdx
    add rsp, 32
    pop rbx
    ret

function a_helper_without_a_name
    push rbx
    push rsi
    sub rsp, 40
    clobber rbx, rsi
    call helper
    clobber rbx, rsi
    add rsp, 40
    pop rsi
    pop rbx
    ret
align 16
helper:
    mov [rsp+8], r15
    sub rsp, 8
    push r13
    clobber r13, r15
    sub rsp, 40
    call rdx
    add rsp, 40
    pop r13
    add rsp, 8
    mov r15, [rsp+8]
    ret

function a_jump_to_another_function
    push rbp
    sub rsp, 32
    clobber rbp
    add rsp, 32
    pop rbp
    jmp push_and_sub

function many_registers
    push rbx
    push rbp
    push rsi
    push rdi
    push r12
    push r13
    push r14
    push r15
    sub rsp, 200
  %assign i 6
  %rep 10
    movaps [rsp+(i-6)*16+32], xmm %+ i
    pxor xmm %+ i, xmm %+ i
    %assign i i+1
  %endrep
    clobber rbx, rbp, rsi, rdi, r12, r13, r14, r15
    call rdx
  %assign i 6
  %rep 10
    movaps xmm %+ i, [rsp+(i-6)*16+32]
    %assign i i+1
  %endrep
    add rsp, 200
    pop r15
    pop r14
    pop r13
    pop r12
    pop rdi
    pop rsi
    pop rbp
    pop rbx
    ret

function enter_and_leave
    enter 48, 0
    mov [rbp-8], r14
    clobber r14
    call rdx
    mov r14, [rbp-8]
    leave
    ret

function a_register_in_another_one
    mov rax, rsp
    push rbx
    sub rsp, 32
    mov [rax+8], rdi
    clobber rbx, rdi
    call rdx
    mov rdi, [rsp+48]
    add rsp, 32
    pop rbx
    ret

section .rdata
    dq 0
