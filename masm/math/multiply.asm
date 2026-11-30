.MODEL SMALL
.STACK 100h

.DATA
    num1    DB 6
    num2    DB 7
    ten     DB 10
    msg     DB 'The result of 6 * 7 is: $'
    newline DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg
    INT 21h

    MOV AL, num1
    MUL num2

    DIV ten

    MOV BX, AX

    ADD BL, 48
    MOV DL, BL
    MOV AH, 02h
    INT 21h

    ADD BH, 48
    MOV DL, BH
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, newline
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
