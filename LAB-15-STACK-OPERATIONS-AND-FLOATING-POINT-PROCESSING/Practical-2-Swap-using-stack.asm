INCLUDE Irvine32.inc
.code
main PROC
    mov eax,100
    mov ebx,200
    push eax
    push ebx
    pop eax                 ; EAX = 200
    pop ebx                 ; EBX = 100
    call WriteInt
    call Crlf
    mov eax,ebx
    call WriteInt
    call Crlf
    exit
main ENDP
END main
