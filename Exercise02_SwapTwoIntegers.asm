INCLUDE Irvine32.inc
.data
a SDWORD 0
b SDWORD 0
.code
main PROC
    mov edx,OFFSET msgA
    call WriteString
    call ReadInt
    mov a,eax
    mov edx,OFFSET msgB
    call WriteString
    call ReadInt
    mov b,eax

    mov eax,a
    mov ebx,b
    push eax
    push ebx
    pop eax
    pop ebx
    ; EAX now contains original b, EBX contains original a.
    mov edx,OFFSET outA
    call WriteString
    call WriteInt
    call Crlf
    mov eax,ebx
    mov edx,OFFSET outB
    call WriteString
    call WriteInt
    call Crlf
    exit
main ENDP
.data
msgA BYTE "Enter A: ",0
msgB BYTE "Enter B: ",0
outA BYTE "After swap, A = ",0
outB BYTE "After swap, B = ",0
END main
