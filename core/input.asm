; STATE 100 / 100 DONE DO NOT TOUCH

input:
    mov ah, 0x0
    int 0x16
    cmp al, 'w'
    je .w
    cmp al, 's'
    je .s
    cmp al, 'a'
    je .a
    cmp al, 'd'
    je .d
    jmp .end

.w:
    cmp byte [direction], DIRECTION_DOWN
    je .end
    mov byte [direction], DIRECTION_UP
    jmp .end
.s:
    cmp byte [direction], DIRECTION_UP
    je .end
    mov byte [direction], DIRECTION_DOWN
    jmp .end
.a:
    cmp byte [direction], DIRECTION_RIGHT
    je .end
    mov byte [direction], DIRECTION_LEFT
    jmp .end
.d:
    cmp byte [direction], DIRECTION_LEFT
    je .end
    mov byte [direction], DIRECTION_RIGHT
    jmp .end
.end: 
    ret
