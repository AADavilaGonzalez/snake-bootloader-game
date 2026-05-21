
empty_tile equ 0x0720
snake_tile equ 0x07db
fruit_tile equ 0x0740

empty_cell_val equ 0
snake_cell_val equ 1
fruit_cell_val equ 2

tile_table:
dw empty_tile
dw snake_tile
dw fruit_tile

draw_game:
    ; set extra segment to display memory
    push es
    mov ax, display_segment
    mov es, ax

    ; write field data to screen
    mov si, field + (field_size - field_width)
    xor di, di
    xor dx, dx
    cld
.loop_rows:
    cmp dx, 25
    jae .end
    mov cx, field_width
.loop_columns:
    xor ax, ax
    lodsb                       ; al = field[si], si+=1
    mov bx, ax
    shl bx, 1                   ; bx*=2, align offset to word size
    mov ax, [tile_table + bx]
    stosw                       ; es:di = tile_data, di+=2 
    loop .loop_columns
    inc dx
    sub si, 2*field_width
    jmp .loop_rows

    ; restore extra segment and return
.end:
    pop es
    ret


draw_end_screen: 
    ; set extra segment to display memory
    push es
    mov ax, display_segment
    mov es, ax

    ; clear screen
    xor di, di                          ; point to start of display memory es:0
    mov ax, empty_tile                  ; tile_type = empty
    mov cx, field_size                  ; fill all of the page
    cld                                 
    rep stosw
    
    mov al, [game_state]
    cmp al, GAMESTATE_OVER
    je .game_over
    cmp al, GAMESTATE_COMPLETED
    je .game_completed

.game_over:
    mov dl, 15
    mov dh, 12
    mov si, game_over_msg
    jmp .print

.game_completed:
    mov dl, 12
    mov dh, 12
    mov si, game_completed_msg
    jmp .print

.print:
    call print_string

    pop es
    ret
