; load field offset for speficied (x, y) coordinate
; dl : x
; dh : y
; returns
; bx : offset to data at (x, y)
load_field_offset:
    mov al, field_width
    mul dh
    mov bx, ax
    xor dh, dh
    add bx, dx
    ret
