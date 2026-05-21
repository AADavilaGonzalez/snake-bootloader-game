; reads direction specified in AL and updates the point accordingly
; al : direction
; bx : pointer to point to be updated
move_point:
    cmp al, DIRECTION_UP
    je .up
    cmp al, DIRECTION_DOWN
    je .down
    cmp al, DIRECTION_LEFT
    je .left
    cmp al, DIRECTION_RIGHT 
    je .right
    jmp .end                        ; unused jump
.up:
    inc byte [bx + point_t.y]
    jmp .end
.down:
    dec byte [bx + point_t.y]  
    jmp .end
.left:
    dec byte [bx + point_t.x]  
    jmp .end
.right:
    inc byte [bx + point_t.x]
    jmp .end
.end:
    ret


shift_history_left:
    mov si, move_history + 1
    mov di, move_history
    mov cx, [body_size]
    cld
    rep movsb
    ret


update:
    ; move snake 
    mov al, [direction]
    mov bx, head
    call move_point

    ; check bounds
    mov dx, [head]                  ; dl: x, dh: y
    cmp dl, field_width - 1
    ja .game_over                   ; check relies on underflow of x when decrementing
    cmp dh, field_height - 1
    ja .game_over                   ; check relies on underflow of y when decrementing

    ; load al with head value
    call load_field_offset
    mov al, [field + bx] 

    ; check for self collision
    cmp al, snake_cell_val
    je .game_over

    ; override head with snake cell
    mov [field + bx], snake_cell_val

    ; check for fruit
    cmp al, fruit_cell_val
    je .fruit_eaten

    ; no fruit was eaten
    mov dx, [tail]
    call load_field_offset
    mov [field + bx], empty_cell_val ; override tail with empty cell
    call shift_history_left
    mov al, [direction]             ; store direction in history
    mov bx, [body_size]
    mov [move_history + bx], al
    mov al, [move_history]          ; grab next move from history
    mov bx, tail                    ; move tail based on move
    call move_point
    jmp .game_continue
        
.fruit_eaten:
    inc byte [body_size]
    mov al, [direction]             ; store direction in history
    mov bx, [body_size]
    mov [move_history + bx], al
    call init_fruit
    jc .game_completed

.game_continue: 
    ret
.game_over:
    mov byte [game_state], GAMESTATE_OVER
    ret
.game_completed:
    mov byte [game_state], GAMESTATE_COMPLETED
    ret
