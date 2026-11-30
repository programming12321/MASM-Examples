.MODEL SMALL
.STACK 100h

.DATA
    num1    DB 17
    num2    DB 5
    msg     DB 'Integer division (17 / 5): $'
    newline DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg
    INT 21h

    MOV AH, 0
    MOV AL, num1
    DIV num2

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
