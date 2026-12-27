INCLUDE Irvine32.inc
.data
radius REAL8 2.0
pi REAL8 3.14159
area REAL8 ?
.code
main PROC
    finit
    fld radius
    fmul radius
    fmul pi
    fstp area

    fld area
    call WriteFloat
    call Crlf
    fstp st(0)
    exit
main ENDP
END main
