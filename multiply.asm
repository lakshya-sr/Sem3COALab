section .data
msg1 db "Enter the multiplicant", 10
msg1_len equ $-msg1

msg2 db "Enter the multiplier", 10
msg2_len equ $-msg2

msg3 db "Product : "
msg3_len equ $-msg3

msg_space db " ", 10
space_len equ $-msg_space


%macro WRITE 2
mov rax, 1
mov rdi, 1
mov rsi, %1
mov rdx, %2
syscall
%endmacro

%macro READ 2
mov rax, 0
mov rdi, 0
mov rsi, %1
mov rdx, %2
syscall 
%endmacro


section .bss
num resb 17
buff resb 16
ccnt resq 1
no1 resq 1
no2 resq 1


section .text
global _start

_start:
WRITE msg1, msg1_len
READ num, 17
dec rax
mov qword[ccnt], rax
call accept
mov qword[no1], rbx
WRITE msg2, msg2_len
READ num, 17
dec rax
mov qword[ccnt], rax
call accept
mov qword[no2], rbx
mov rbx, 00

l1:
add rbx, qword[no1]
dec qword[no2]
cmp qword[no2], 00
jne l1
WRITE msg3, msg3_len
call display
WRITE msg_space, space_len
jmp exit

accept:
mov rbx, 00
mov rsi, num
mov rdx, 00h
up1:
shl rbx, 04h
mov dl, byte[rsi]
cmp dl, 39h
jbe sub_30
sub dl, 07h
sub_30:
sub dl, 30h
add rbx, rdx
inc rsi
dec qword[ccnt]
jnz up1
ret

display:
mov rsi, buff
mov rcx, 16
mov rdx, 00
up2:
rol rbx, 04
mov dl, bl
and dl, 0fh
cmp dl, 09
jbe mc
add dl, 07h
mc:
add dl, 30h
mov [rsi], dl
inc rsi
dec rcx
jnz up2
WRITE buff, 16
ret


exit:
mov rax, 60
mov rdi, 0
syscall

