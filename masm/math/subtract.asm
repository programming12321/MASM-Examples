.MODEL SMALL
.STACK 100h

.DATA
    num1    DB 3
    num2    DB 8
    msg     DB 'The result of 3 - 8 is: $'
    newline DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg
    INT 21h

    MOV AL, num1
    SUB AL, num2

    JNS print_digit

    PUSH AX
    MOV DL, '-'
    MOV AH, 02h
    INT 21h
    POP AX

    NEG AL

print_digit:
    ADD AL, 48
    MOV DL, AL
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, newline
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
