INCLUDE Irvine32.inc
.code
main PROC
    mov eax,25
    push eax
    mov eax,35
    push eax
    pop ebx                 ; EBX = 35
    pop eax                 ; EAX = 25
    add eax,ebx
    call WriteInt
    call Crlf
    exit
main ENDP
END main
