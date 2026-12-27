; Floating-point addition: 10.5 + 20.5
INCLUDE Irvine32.inc
.data
num1 REAL8 10.5
num2 REAL8 20.5
result REAL8 ?
.code
main PROC
    finit
    fld num1
    fadd num2
    fstp result
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)

    exit
main ENDP
END main
