timer_isr:
    inc byte [game_tick]
    jmp far [old_timer_isr_off]
   
set_up_interrupt_vectors:
    cli
    mov ax, [0x20]
    mov [old_timer_isr_off], ax
    mov ax, [0x22]
    mov [old_timer_isr_seg], ax
    mov word [0x20], timer_isr 
    mov word [0x22], 0x0
    sti
    ret
