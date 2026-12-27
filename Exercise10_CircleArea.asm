INCLUDE Irvine32.inc
.data
radius REAL8 ?
pi REAL8 3.14159
area REAL8 ?
prompt BYTE "Enter circle radius: ",0
msg BYTE "Area = ",0
.code
main PROC
    finit
    mov edx,OFFSET prompt
    call WriteString
    call ReadFloat
    fstp radius

    fld radius
    fmul radius
    fmul pi
    fstp area

    mov edx,OFFSET msg
    call WriteString
    fld area
    call WriteFloat
    call Crlf
    fstp st(0)
    exit
main ENDP
END main
