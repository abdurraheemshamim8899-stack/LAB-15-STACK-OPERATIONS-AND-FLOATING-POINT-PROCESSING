; Floating-point subtraction: 50.5 - 20.5
INCLUDE Irvine32.inc
.data
num1 REAL8 50.5
num2 REAL8 20.5
result REAL8 ?
.code
main PROC
    finit
    fld num1
    fsub num2
    fstp result
    fld result
    call WriteFloat
    call Crlf
    fstp st(0)

    exit
main ENDP
END main
