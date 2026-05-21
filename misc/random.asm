; returns random number via ax
gen_random_number:
    mov ax, [random_seed]
    mov bx, 25173               ; A (Common LCG Multiplier)
    mul bx                      ; DX:AX = AX * 25173
    add ax, 13849               ; C (Increment)
    mov [random_seed], ax       ; Save the new state back into memory
    ret

; retuns a set of random coordinates (x,y) such that:
; x element of [0, field_width]
; y element of [0, field_height]
; al: x,
; ah: y
gen_random_coord:
    call gen_random_number
    xor dx, dx
    mov bx, field_width
    div bx
    xor ax, ax
    mov al, dl
    push ax                     ; save result for later

    call gen_random_number
    xor dx, dx
    mov bx, field_height
    div bx

    mov ah, dl                  ; y value
    pop bx
    mov al, bl                  ; x value
    
    ret
