INCLUDE Irvine32.inc
.data
msg1 BYTE "Enter first integer: ",0
msg2 BYTE "Enter second integer: ",0
msg3 BYTE "Sum = ",0
.code
main PROC
    mov edx,OFFSET msg1
    call WriteString
    call ReadInt
    push eax
    mov edx,OFFSET msg2
    call WriteString
    call ReadInt
    push eax

    pop ebx
    pop eax
    add eax,ebx
    mov edx,OFFSET msg3
    call WriteString
    call WriteInt
    call Crlf
    exit
main ENDP
END main
