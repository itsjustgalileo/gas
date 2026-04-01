    
    .equ AT_FDCWD, -100
    
    .equ O_RDONLY, 0
    .equ O_WRONLY, 1
    .equ O_RDWR, 2
    .equ O_TRUNC, 512
    .equ O_APPEND, 1024
    .equ O_ASYNC, 8192
    .equ O_CLOEXEC, 524288
    .equ O_SYNC, 1052672
    .equ O_CREAT, 64
    .equ O_DIRECTORY, 65536
    
    .equ S_IRWXU,  700
    .equ S_IRUSR,  400
    .equ S_IWUSR,  200
    .equ S_IXUSR,  100
    .equ S_IRWXG,  70
    .equ S_IRGRP,  40
    .equ S_IWGRP,  20
    .equ S_IXGRP,  10
    .equ S_IRWXO,  7
    .equ S_IROTH,  4
    .equ S_IWOTH,  2
    .equ S_IXOTH,  1
    .equ S_ISUID,  4000
    .equ S_ISGID,  2000
    .equ S_ISVTX,  1000
    
open:
    push %rbp
    mov $2, %rax
    syscall
    pop %rbp
    ret

close:
    push %rbp
    mov $3, %rax
    syscall
    pop %rbp
    ret

openat:
    push %rbp
    mov $257, %rax
    syscall
    pop %rbp
    ret
