.MODEL SMALL
.STACK 100h

.DATA
    num1      DB 3
    num2      DB 5
    print   DB 'The result of 3 + 5 is $'
    nl DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, print
    INT 21h

    MOV AL, num1
    ADD AL, num2

    ADD AL, 48

    MOV DL, AL
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, nl
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
