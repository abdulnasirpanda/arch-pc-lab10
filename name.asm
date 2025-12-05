%include 'in_out.asm'

SECTION .data
fname db 'name.txt', 0
ask db 'What is your name? ', 0
msg db 'My name is ', 0

SECTION .bss
name resb 255

SECTION .text
global _start
_start:
    mov eax, ask
    call sprint
    mov ecx, name
    mov edx, 255
    call sread
    mov ecx, 0777o
    mov ebx, fname
    mov eax, 8
    int 80h
    mov ebx, eax
    mov eax, msg
    call slen
    mov edx, eax
    mov ecx, msg
    mov eax, 4
    int 80h
    mov eax, name
    call slen
    mov edx, eax
    mov ecx, name
    mov eax, 4
    int 80h
    mov eax, 6
    int 80h
    call quit
