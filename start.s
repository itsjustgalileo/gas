    .include "stdio.inc"
    .include "stdlib.inc"
    .include "fcntl.inc"
    
    .global _start

    .section .text

_start:
    push %rbp
    push %rbx
    
    sub $1024, %rsp
    
    mov $AT_FDCWD, %rdi
    mov $input, %rsi
    mov $O_RDONLY, %rdx
    xor %r10, %r10
    call openat
    test %rax, %rax
    js .open_input_error
    mov %rax, %rbp # inputfd
    
    mov $AT_FDCWD, %rdi
    mov $copy, %rsi
    mov $(O_CREAT | O_WRONLY | O_TRUNC), %rdx
    mov $0644, %r10
    call openat
    mov %rax, %rbx # copyfd
    test %rax, %rax
    xor %r9, %r9 # offset = 0
    jns .read_loop
    jmp .open_copy_error

    mov %rbx, %rdi
    mov %rsp, %rsi
    mov %rax, %rdx
    call write
    test %rax, %rax
    js .exit
    
.write_loop:
    mov %rbx, %rdi
    mov %rsp, %rsi
    mov %r12, %rdx
    call write
    test %rax, %rax
    js .exit
.read_loop:
    mov %rbp, %rdi
    mov %rsp, %rsi
    mov $1024, %rdx
    call read
    mov %rax, %r12 # r12 = bytes_read
    test %rax, %rax
    jg .write_loop
    mov %rbx, %rdi
    call close
    test %rax, %rax
    jnz .close_copy_error
    mov %rbp, %rdi
    call close
    test %rax, %rax
    jnz .close_input_error
    
.exit:
    add $1024, %rsp
    pop %rbx
    pop %rbp
    call _Exit

.open_input_error:
    mov $STDERR_FILENO, %rdi
    mov $inputerror, %rsi
    mov $inputerrorlen, %rdx
    call write
    mov $1, %rdi
    jmp .exit
.open_copy_error:
    mov $STDERR_FILENO, %rdi
    mov $copyerror, %rsi
    mov $copyerrorlen, %rdx
    call write
    mov %rbp, %rdi
    call close
    test %rax, %rax
    js .close_input_error
    mov $2, %rdi
    jmp .exit

.close_input_error:
    mov $STDERR_FILENO, %rdi
    mov $close_inputerror, %rsi
    mov $close_inputerrorlen, %rdx
    call write
    jmp .exit
    
.close_copy_error:
    mov $STDERR_FILENO, %rdi
    mov $close_copyerror, %rsi
    mov $close_copyerrorlen, %rdx
    call write
    jmp .exit
    
input:
    .string "input.txt"

copy:
    .string "copy.txt"
    
inputerror:
    .string "Failed to open input.txt\n"
inputerrorlen=.-inputerror

copyerror: 
    .string "Failed to open copy.txt\n"
copyerrorlen=.-copyerror

close_inputerror:
    .string "Failed to close input.txt\n"
close_inputerrorlen=.-close_inputerror

close_copyerror:
    .string "Failed to close copy.txt\n"
close_copyerrorlen=.-close_copyerror
