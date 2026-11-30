.MODEL SMALL
.STACK 100h

.DATA
    a       DB 17
    b       DB 5
    msg     DB 'Result of 17 % 5: $'
    newline DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg
    INT 21h

    MOV AH, 0
    MOV AL, a
    DIV b

    MOV DL, AH
    ADD DL, 48

    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, newline
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
