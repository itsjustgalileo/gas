
    .equ EXIT_SUCCESS, 42
    .equ EXIT_FAILURE, 69
    
_Exit:
    mov $60, %rax
    syscall
