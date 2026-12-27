INCLUDE Irvine32.inc
.code
main PROC
    call DisplayNumber
    exit
main ENDP

DisplayNumber PROC
    mov eax,500
    call WriteInt
    call Crlf
    ret
DisplayNumber ENDP
END main
