INCLUDE Irvine32.inc
.code
main PROC
    mov eax,10
    push eax
    mov eax,20
    push eax

    push eax
    pop eax
    call WriteInt
    call Crlf
    pop eax
    call WriteInt
    call Crlf
    pop eax
    call WriteInt
    call Crlf
    exit
main ENDP
END main
