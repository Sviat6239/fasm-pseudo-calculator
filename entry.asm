format elf64 executable 3
entry _entry

segment readable executable

_entry:
    mov rax, 60
    xor rdi, rdi
    syscall

segment readable writable    
    msg1 db "3 + 19 = ", 0
    msg1_len = $ - msg1

    msg2 db "11 - 12 = ", 0
    msg2_len = $ - msg2

    msg3 db "13 * 3 = ", 0
    msg3_len = $ - msg3

    msg4 db "12 / 4 = ", 0
    msg4_len = $ - msg4

    newLine db " ", 10, 0
    newLine_len = $ - newLine