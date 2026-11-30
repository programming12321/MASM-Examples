.MODEL SMALL
.STACK 100h

.DATA
    num1     DB 17
    num2     DB 5
    msg_quot DB 'Divmod (17 and 5) | Quotient: $'
    msg_rem  DB ' | Remainder: $'
    newline  DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 0
    MOV AL, num1
    DIV num2

    MOV BX, AX

    MOV AH, 09h
    LEA DX, msg_quot
    INT 21h

    ADD BL, 48
    MOV DL, BL
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, msg_rem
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
