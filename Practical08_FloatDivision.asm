; Floating-point division: 20.0 / 4.0
INCLUDE Irvine32.inc
.data
num1 REAL8 20.0
num2 REAL8 4.0
result REAL8 ?
.code
main PROC
    finit
    fld num1
    fdiv num2
    fstp result
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)

    exit
main ENDP
END main
