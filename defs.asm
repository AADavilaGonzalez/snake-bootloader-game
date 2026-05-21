; memory layout
text_offset equ 0x0500
boot_offset equ 0x7c00
stack_base equ 0x8000

; memory addresses
system_counter equ 0x046c

; segments
display_segment equ 0xb800

; logical defintions
field_width equ 40
field_height equ 25
field_size equ field_width*field_height
slowdown_factor equ 2           ; 1-3 recomended values

; structs
struc point_t
    .x resb 1
    .y resb 1
endstruc

;enums
DIRECTION_UP equ 0
DIRECTION_DOWN equ 1
DIRECTION_LEFT equ 2
DIRECTION_RIGHT equ 3

GAMESTATE_ONGOING equ 0
GAMESTATE_OVER equ 1
GAMESTATE_COMPLETED equ 2
