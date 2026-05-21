cpu 8086
bits 16

%include "defs.asm"             ; equ constants
%include "boot.asm"             ; first stage bootloader

section text vstart=text_offset
    boot_drive db 0
    db 0
    call set_up_interrupt_vectors
    call init

main_loop:

.input:
    mov ah, 0x1                 ; report if character is ready
    int 0x16                    ; invoke keyboard service
    jz .update                  ; if no char is ready skip input
    call input

.update:
    cmp byte [game_tick], slowdown_factor
    jb .end                     ; if not ready skip updating
    call update
    cmp byte [game_state], GAMESTATE_ONGOING
    jne game_ended
    call draw_game
    mov byte [game_tick], 0     ; clear

.end:
    hlt
    jmp main_loop

game_ended:
    call draw_end_screen
    cli
    hlt

%include "core/isr.asm"         ; interrupt service routine overrides
%include "core/init.asm"        ; init logic
%include "misc/random.asm"      ; random number generator
%include "misc/io.asm"
%include "misc/field.asm"
%include "core/input.asm"       ; input logic
%include "core/update.asm"      ; game logic
%include "core/draw.asm"        ; drawing logic
%include "data.asm"             ; data variables
