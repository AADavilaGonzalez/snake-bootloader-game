; constant / mostly constant
align 2, db 0
old_timer_isr_off dw 0
old_timer_isr_seg dw 0
game_over_msg db 'GAME OVER', 0
game_completed_msg db 'CONGRATULATIONS!', 0

; dynamic, byte sized
align 2, db 0
game_state db 0
game_tick db 0
direction db DIRECTION_RIGHT

; dynamic, word sized
random_seed dw 4269
body_size dw 0


head:
    istruc point_t
    at point_t.x, db field_width/2
    at point_t.y, db field_height/2
    iend

tail:
    istruc point_t
    at point_t.x, db field_width/2
    at point_t.y, db field_height/2
    iend

; uninitalized memory
field equ $                             ; field_size byte array for storing cell state
move_history equ field + field_size     ; dynamic array of move direction history
