; intialized the fruit on a random unocupied position on
; the field. If all positions are occupied it sets the
; carry flag to indicate failure, else the carry flag is cleared
init_fruit: 
    call gen_random_coord
    mov dx, ax
    call load_field_offset

    mov cx, field_size
    sub cx, bx
    mov dx, cx
.loop_right:
    cmp [field + bx], empty_cell_val
    je .fill_cell
    inc bx
    loop .loop_right

    mov cx, field_size
    sub cx, dx
    xor bx, bx
.loop_left:
    cmp [field + bx], empty_cell_val
    je .fill_cell
    inc bx
    loop .loop_left

.failure:
    stc
    ret

.fill_cell:
    mov [field + bx], fruit_cell_val
    clc
    ret


init:

    ; hide the cursor
    mov ah, 0x1
    mov ch, 0x20,
    mov cl, 0x7,
    int 0x10

    ; init random seed
    mov ax, [system_counter]
    mov [random_seed], ax

    ; initialize field to be empty
    mov di, field
    mov cx, field_size
    mov al, empty_cell_val
    cld
    rep stosb

    ; place head on field
    mov dx, [head]
    call load_field_offset
    mov [field + bx], snake_cell_val

    ; place fruit on field
    call init_fruit

    ret
