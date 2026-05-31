format elf64 executable 3
entry _entry

segment readable executable

_entry:
    mov rax, 60
    xor rdi, rdi
    syscall

segment readable writable    