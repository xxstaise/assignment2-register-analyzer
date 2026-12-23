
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
    ; Register experiments will be added here
    pop rbx
    xor rax, rax
    ret

