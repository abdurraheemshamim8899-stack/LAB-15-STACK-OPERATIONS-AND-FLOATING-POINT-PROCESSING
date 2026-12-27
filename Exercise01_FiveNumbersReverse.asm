INCLUDE Irvine32.inc
.data
prompt BYTE "Enter an integer: ",0
.code
main PROC
    mov ecx,5
ReadPush:
    mov edx,OFFSET prompt
    call WriteString
    call ReadInt
    push eax
    loop ReadPush

    call Crlf
    mov ecx,5
DisplayPop:
    pop eax
    call WriteInt
    call Crlf
    loop DisplayPop
    exit
main ENDP
END main
