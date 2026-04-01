
nanosleep:
    push %rbp
    mov $35,%rax
    syscall
    pop %rbp
    ret
