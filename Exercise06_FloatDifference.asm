INCLUDE Irvine32.inc
.data
a REAL8 ?
b REAL8 ?
result REAL8 ?
msgA BYTE "Enter first floating-point number: ",0
msgB BYTE "Enter second floating-point number: ",0
msgR BYTE "Difference = ",0
.code
main PROC
    finit
    mov edx,OFFSET msgA
    call WriteString
    call ReadFloat
    fstp a

    mov edx,OFFSET msgB
    call WriteString
    call ReadFloat
    fstp b

    fld a
    fsub b
    fstp result

    mov edx,OFFSET msgR
    call WriteString
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)
    exit
main ENDP
END main
