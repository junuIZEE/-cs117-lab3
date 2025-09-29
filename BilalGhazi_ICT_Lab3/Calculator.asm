section .data
    additionMessage db 'Addition: ', 0
    additionMessageLen equ $ - additionMessage
    
    multiplicationMessage db ', Multiplication: ', 0
    multiplicationMessageLen equ $ - multiplicationMessage

    resultAdd db 0
    resultMul db 0

section .text
    global _start

_start:
    ;al (6) + bl (1)
    mov al, 6        
    mov bl, 1        

    add al, bl

    ; Conv to ASCII
    add al, '0'        
    mov [resultAdd], al
    
    ;Addition output
    mov eax, 4         ; sys_write
    mov ebx, 1         ; stdout
    mov ecx, additionMessage
    mov edx, additionMessageLen
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, resultAdd
    mov edx, 1
    int 0x80


    ;al(2)*bl(4)
    mov al, 2
    mov bl, 4
    mul bl         

    ; Conv to ASCII
    add al, '0'    
    mov [resultMul], al
    
    ;Multiplication Output
    mov eax, 4
    mov ebx, 1
    mov ecx, multiplicationMessage
    mov edx, multiplicationMessageLen
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, resultMul
    mov edx, 1
    int 0x80

  ; Exit
    mov eax, 1
    mov ebx, 0
    int 0x80