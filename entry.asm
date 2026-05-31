format elf64 executable 3
entry _entry

segment readable executable

_entry:

    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    mov rax, 3
    mov rbx, 19
    add rax, rbx
    mov [buf1], rax

    xor rax, rax

    mov rax, 1
    mov rdi, 1
    mov rsi, [rel buf1]
    mov rdx, 64
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, newLine
    mov rdx, newLine_len
    syscall


    mov rax, 60
    xor rdi, rdi
    syscall

segment readable writable    
    msg1 db "3 + 19 = "
    msg1_len = $ - msg1

    buf1 dq 1

    msg2 db "11 - 12 = "
    msg2_len = $ - msg2

    buf2 dq 1

    msg3 db "13 * 3 = "
    msg3_len = $ - msg3

    buf3 dq 1

    msg4 db "12 / 4 = "
    msg4_len = $ - msg4

    buf4 dq 1

    newLine db " ", 10
    newLine_len = $ - newLine