INCLUDE Irvine32.inc
.data
num1 REAL8 ?
num2 REAL8 ?
num3 REAL8 ?
result REAL8 ?
divisor REAL8 3.0
msg1 BYTE "Enter first number: ",0
msg2 BYTE "Enter second number: ",0
msg3 BYTE "Enter third number: ",0
msg4 BYTE "Average = ",0
.code
main PROC
    finit
    mov edx,OFFSET msg1
    call WriteString
    call ReadFloat
    fstp num1

    mov edx,OFFSET msg2
    call WriteString
    call ReadFloat
    fstp num2

    mov edx,OFFSET msg3
    call WriteString
    call ReadFloat
    fstp num3

    fld num1
    fadd num2
    fadd num3
    fdiv divisor
    fstp result

    mov edx,OFFSET msg4
    call WriteString
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)
    exit
main ENDP
END main
