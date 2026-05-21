section boot vstart=boot_offset
boot:
    ; normalize segment and stack registers
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov bp, boot_offset
    mov sp, bp
    sti

    ; save boot drive number, also used in next interrupt
    mov [boot_drive], dl

    mov ah, 0x2                 ; read from disk
    mov dh, 0                   ; side 0 (top)
    mov ch, 0                   ; track 0
    mov cl, 2                   ; sector 2
    mov al, 7                   ; read 7 sectors (3584 bytes)
    mov bx, text_offset         ; copy into this address
    int 0x13                    ; invoke disk services

    jc .disk_error              ; carry flag means error while reading the disk
    cmp al, 7                   ; are the number of sectors read the same as expected?
    jne .disk_error

    mov ah, 0x0                 ; set video mode
    mov al, 0x0                 ; video mode 0 (text 40x25)
    int 0x10                    ; invoke video services

    mov bp, stack_base
    mov sp, bp

    jmp text_offset             ; jump to stage two

.disk_error:
    mov ah, 0x0e                ; teletype output service
    mov si, disk_error_msg
.loop:
    lodsb
    cmp al, 0
    je .halt
    int 0x10                    ; invoke screen services
    jmp .loop
.halt:
    cli
    hlt

disk_error_msg db 'Error reading disk', 0

times 510-($-$$) db 0           ; pad bootsector with 0's
dw 0xaa55                       ; bootable disk magic number
