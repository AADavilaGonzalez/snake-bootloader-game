; arguments
; char: al := ASCII character to print
; col: dl := column
; row: dh := row
print_char:
    mov ah, 0x2                 ; set cursor postion service
    mov bh, 0                   ; page number 0
    int 0x10                    ; invoke screen services
    mov ah, 0xa                 ; write character service
    mov bl, 0                   ; color attribute (unused)
    mov bh, 0                   ; page number
    mov cx, 1                   ; number of times to write the character
    int 0x10                    ; invoke screen services
    ret

; arguments
; str: si := pointer to the null terminated string to be printed
; col: dl := column
; row: dh := row
print_string:        
    mov ah, 0x2                 ; set cursor postion service
    mov bh, 0                   ; page number 0
    int 0x10                    ; invoke screen services
    mov ah, 0x0e                ; teletype output service
.loop:
    lodsb
    cmp al, 0
    je .stop
    int 0x10                    ; invoke screen services
    jmp .loop
.stop:
    ret
