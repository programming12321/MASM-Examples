.MODEL SMALL
.STACK 100h

.DATA
    num      DB 7
    two      DB 2
    msg_even DB 'The number is EVEN.$'
    msg_odd  DB 'The number is ODD.$'
    newline  DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 0 
    MOV AL, num
    DIV two

    CMP AH, 0
    JE is_even

    MOV AH, 09h
    LEA DX, msg_odd
    INT 21h
    JMP exit_prog

is_even:
    MOV AH, 09h
    LEA DX, msg_even
    INT 21h

exit_prog:
    MOV AH, 09h
    LEA DX, newline
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
