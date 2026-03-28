extern GetStdHandle
extern WriteFile
extern ReadFile
extern ExitProcess

section .data
    welcome db "Enter Admin Password "
    welcome_len equ $ - welcome
    special_name db "Adam"
    admin_msg db "Welcome, Master Adam!", 13, 10
    admin_msg_len equ $ - admin_msg
    denied db "Access Denied", 13, 10
    denied_len equ $ - denied
    attempts db "Too Many Attempts. Locked!"
    attempts_len equ $ - attempts


section .bss
    buffer resb 64
    read_bytes resq 1

section .text
    global main

main:
    sub rsp, 40
    mov rcx, -10
    call GetStdHandle
    mov r12, rax    ;gets the read handle
    mov rcx, -11
    call GetStdHandle
    mov r13, rax    ;gets Write Handle
    mov r14, 3  ;attemts

_start_logic:
    ;printing welcome prompt
    mov rcx, r13
    lea rdx, [rel welcome]
    mov r8, welcome_len
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile

    ;reads the input
    mov rcx, r12
    lea rdx, [rel buffer]
    mov r8, 64
    lea r9, [rel read_bytes]
    mov qword [rsp + 32], 0
    call ReadFile

    ;checking pass
    mov rcx, [rel read_bytes]
    lea rbx, [rel buffer]
    xor rax, rax

.clean_loop:
    cmp rax, rcx
    je .done_cleaning
    cmp byte [rbx + rax], 13
    je .done_cleaning
    cmp byte [rbx + rax], 10
    je .done_cleaning
    inc rax
    jmp .clean_loop

.done_cleaning:
    cmp rax, 4
    jne .wrong_password

    ;check letters
    mov al, byte [rbx]
    add al, 1
    cmp al, 'B'
    jne .wrong_password
    
    mov al, byte [rbx + 1]
    add al, 1
    cmp al, 'e'
    jne .wrong_password

    mov al, byte [rbx + 2]
    add al, 1
    cmp al, 'b'
    jne .wrong_password

    mov al, byte [rbx + 3]
    add al, 1
    cmp al, 'n'
    jne .wrong_password


    ;prints the admin welcome msg
    mov rcx, r13
    lea rdx, [rel admin_msg]
    mov r8, admin_msg_len
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile
    jmp .exit_program

.wrong_password:
    ; Checking the attempts
    dec r14
    cmp r14, 0
    je .lockout

    ;print denied message
    mov rcx, r13
    lea rdx, [rel denied]
    mov r8, denied_len
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile

    jmp _start_logic

.lockout:
    mov rcx, r13
    lea rdx, [rel attempts]
    mov r8, attempts_len
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile
    jmp .exit_program

.exit_program:
    xor rcx, rcx
    add rsp, 40
    call ExitProcess
