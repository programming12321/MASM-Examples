.MODEL SMALL
.STACK 100h

.DATA
    mensaje DB 'Hello, world from MASM!', 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, mensaje
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN
