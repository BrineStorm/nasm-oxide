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

; The addresses of these vectors are not multiples of 16.
function misaligned_vector
    sub rsp, 32
    movdqu [rsp], xmm6
    pxor xmm6, xmm6
    movdqu xmm6, [rsp]
    add rsp, 32
    ret

function misaligned_vector_far
    sub rsp, 40
    movdqu [rsp+8], xmm6
    pxor xmm6, xmm6
    movdqu xmm6, [rsp+8]
    add rsp, 40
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

function table_of_jumps_after_a_helper
    push rsi
    push r12
    sub rsp, 40
    lea rax, [.table]
    movsxd r12, dword [rax]
    add rax, r12
    clobber rsi
    call .helper
    jmp rax
.table:
    dd .first - .table
.helper:
    clobber r12
    ret
.first:
    clobber rsi, r12
    call rdx
    add rsp, 40
    pop r12
    pop rsi
    ret

function through_a_shared_body
    push rsi
    push r12
    sub rsp, 40
    push r13
    push r14
    clobber r13, r14
    lea r13, [.after]
    jmp shared
.after:
    clobber rsi, r12, r13
    pop r14
    pop r13
    add rsp, 40
    pop r12
    pop rsi
    ret

function through_a_shared_body_again
    push rsi
    push r12
    sub rsp, 40
    push r13
    push r14
    clobber r12, r14
    lea r13, [.after]
    jmp shared
.after:
    clobber rsi, r13
    pop r14
    pop r13
    add rsp, 40
    pop r12
    pop rsi
    ret
align 16
shared:
    clobber rsi, r12
    sub rsp, 8
    nop
    add rsp, 8
    jmp r13

function call_of_a_label
    push rbx
    push rdi
    sub rsp, 40
    lea rax, [.one]
    cmp byte [rcx], 200
    ja .go
    lea rax, [.two]
.go:
    clobber rbx, rdi
    call rax
    clobber rbx, rdi
    add rsp, 40
    pop rdi
    pop rbx
    ret
.one:
    push rsi
    clobber rsi
    pop rsi
    ret
.two:
    push r14
    push r15
    clobber r14, r15
    pop r15
    pop r14
    ret

function global_label_inside
    push rbx
    sub rsp, 32
    clobber rbx
global a_label_in_the_middle
a_label_in_the_middle:
    call rdx
    clobber rbx
    add rsp, 32
    pop rbx
    ret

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

function an_address_for_a_helper
    push rbx
    sub rsp, 32
    clobber rbx
    lea r10, [.after]
    call .helper
    add rsp, 32
    pop rbx
    ret
.helper:
    push rsi
    push rdi
    clobber rsi, rdi
    call .leaf
    pop rdi
    pop rsi
    jmp r10
.leaf:
    xor eax, eax
    ret
.after:
    push r12
    sub rsp, 32
    clobber r12
    call rdx
    add rsp, 32
    pop r12
    ret

function a_frame_during_a_call
    mov r11, rsp
    push rbx
    sub rsp, 200
    and rsp, -64
    clobber rbx
    call .leaf
    lea rsp, [r11-8]
    pop rbx
    ret
.leaf:
    push rsi
    clobber rsi
    pop rsi
    ret

function bytes_without_an_effect
    db 0xF3, 0x0F, 0x1E, 0xFA
    push rbx
    db 0x66, 0x90
    sub rsp, 32
    clobber rbx
    db 0x0F, 0x1F, 0x44, 0, 0
    call rdx
    add rsp, 32
    pop rbx
    db 0xF3
    ret

function a_register_through_xchg
    push rbp
    push rbx
    mov rbp, rsp
    mov rbx, rcx
    sub rsp, 40
    xchg [rbx], rbp
    call rdx
    xchg [rbx], rbp
    add rsp, 40
    pop rbx
    pop rbp
    ret

function a_pop_into_a_saved_slot
    sub rsp, 56
    mov [rsp+48], rsi
    mov [rsp+40], rsi
    clobber rsi
    push rcx
    pop qword [rsp+48]
    call rdx
    mov rsi, [rsp+40]
    add rsp, 56
    ret

; The call in it never returns, so the next function starts with a stack of its own.
align 16
global never_called
never_called:
    sub rsp, 40
    call rdx
    int3

function after_a_call_without_a_return
    push rbx
    sub rsp, 32
    clobber rbx
    call rdx
    add rsp, 32
    pop rbx
    ret

function a_helper_that_takes_arguments
    push rbp
    mov rbp, rsp
    push rbx
    sub rsp, 32
    clobber rbx
    push rcx
    push rdx
    call .take
    call rdx
    lea rsp, [rbp-8]
    pop rbx
    pop rbp
    ret
.take:
    push rsi
    clobber rsi
    pop rsi
    ret 16

function a_helper_with_the_same_register
    push rbp
    mov rbp, rsp
    mov eax, 64
    sub rsp, rax
    call .helper
    call rdx
    leave
    ret
.helper:
    push rbp
    clobber rbp
    pop rbp
    ret

; The first helper goes on in the second one after a call, and both write to r8.
function a_helper_that_goes_on
    push rbx
    sub rsp, 32
    clobber rbx
    call rdx
    add rsp, 32
    mov r11, rsp
    lea r8, [rsp+8]
    sub rsp, 32
    and rsp, -64
    call .first
    call .second
    mov rsp, r11
    pop rbx
    ret
.first:
    call .nothing
.second:
    add r8, 16
    ret
.nothing:
    ret

extern a_jump_to_a_part
section .rdata
    dq a_jump_to_a_part
    dq 0
