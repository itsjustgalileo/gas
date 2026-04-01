    .equ STDIN_FILENO, 0
    .equ STDOUT_FILENO, 1
    .equ STDERR_FILENO, 2

read:
    push %rbp
    mov $0, %rax
    syscall
    pop %rbp
    ret
    
write:
    push %rbp
    mov $1, %rax
    syscall
    pop %rbp
    ret
