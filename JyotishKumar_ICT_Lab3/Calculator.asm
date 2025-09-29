; This program shows the addition and multiplication of two numbers
; i.e is a demonstration of basic arithmatic in assembly

section .data
;   Keeping the data relevant to Addition separate
    msgAdd db 'Addition Result: ', 0
    msgAddLen equ $ - msgAdd

;   Keeping the data relevant to Multiplication separate    
    msgMul db ', Multiplication Result: ', 0
    msgMulLen equ $ - msgMul

;   For storing the results
    resultAdd db 0
    resultMul db 0

section .text
    global _start

_start:
    ; First we add two numbers: al (2) and bl (3)
    mov al, 4        ; first number
    mov bl, 3        ; second number

    add al, bl

    ; Convert to ASCII
    add al, '0'        ; 5 → '5'
    mov [resultAdd], al

    ; Print Addition Result
    mov eax, 4         ; sys_write
    mov ebx, 1         ; stdout
    mov ecx, msgAdd
    mov edx, msgAddLen
    int 0x80

    ; Print result digit
    mov eax, 4
    mov ebx, 1
    mov ecx, resultAdd
    mov edx, 1
    int 0x80


    ; Now for Multiplication
    mov al, 2
    mov bl, 4
    mul bl         ; AL * BL = AX = 6

    ; Convert to ASCII+
    add al, '0'    ; 6 → '6'
    mov [resultMul], al

    ; Print Multiplication result
    mov eax, 4
    mov ebx, 1
    mov ecx, msgMul
    mov edx, msgMulLen
    int 0x80

    ; Print result digit
    mov eax, 4
    mov ebx, 1
    mov ecx, resultMul
    mov edx, 1
    int 0x80


    ; Exit
    mov eax, 1
    mov ebx, 0
    int 0x80
    ; Convert to ASCII+

