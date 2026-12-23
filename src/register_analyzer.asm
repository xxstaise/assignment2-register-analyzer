%include "io64.inc"
default rel
section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
section .bss
section .text
global CMAIN
CMAIN:
    mov rbp, rsp
    push rbx
    ; Task 1: Register Assignment
    xor rdx, rdx
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]
    nop
    ; Task 2: Register Relationships
    mov rax, 0x123456789ABCDEF0
    nop
    mov al, 0x55
    nop
    mov ax, 0x1122
    nop
    mov eax, 0xAABBCCDD
    nop
    ; RBX register relationship
    mov rbx, 0x1122334455667788
    mov bl, 0xAA
    mov bh, 0xBB
    mov bx, 0xCCDD
    mov ebx, 0x12345678
    ; RCX register relationship
    mov rcx, 0x2233445566778899
    mov cl, 0x11
    mov ch, 0x22
    mov cx, 0x3344
    mov ecx, 0x55667788
    ; RDX register relationship
    mov rdx, 0x33445566778899AA
    mov dl, 0xEE
    mov dh, 0xFF
    mov dx, 0x7788
    mov edx, 0x99AABBCC
    nop
    pop rbx
    xor rax, rax
    ret

