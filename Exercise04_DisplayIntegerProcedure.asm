INCLUDE Irvine32.inc
.data
prompt BYTE "Enter an integer: ",0
.code
main PROC
    mov edx,OFFSET prompt
    call WriteString
    call ReadInt
    push eax
    call DisplayInteger
    exit
main ENDP

; Receives the integer as a stack argument.
DisplayInteger PROC
    push ebp
    mov ebp,esp
    mov eax,[ebp+8]
    call WriteInt
    call Crlf
    pop ebp
    ret 4
DisplayInteger ENDP
END main
