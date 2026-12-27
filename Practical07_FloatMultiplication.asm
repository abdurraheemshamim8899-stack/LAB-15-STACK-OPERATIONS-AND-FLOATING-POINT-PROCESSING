; Floating-point multiplication: 5.5 * 2.0
INCLUDE Irvine32.inc
.data
num1 REAL8 5.5
num2 REAL8 2.0
result REAL8 ?
.code
main PROC
    finit
    fld num1
    fmul num2
    fstp result
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)

    exit
main ENDP
END main
