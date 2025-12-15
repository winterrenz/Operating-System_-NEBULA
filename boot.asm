; boot.asm - Fixed for larger kernel (up to ~50KB safe)
[BITS 16]
[ORG 0x7C00]

start:
    ; Preserve boot drive
    mov [bootdrv], dl

    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7000         ; stack below bootloader
    sti
    cld

    ; Banner
    mov si, msg_boot
    call puts

    ; Load kernel to 0x1000:0x0000 (physical 0x10000)
    mov ax, 0x1000
    mov es, ax
    xor bx, bx             ; ES:BX = 0x1000:0x0000

    mov ah, 0x02           ; BIOS read sectors
    mov al, 100            ; <<< INCREASED: Load up to 100 sectors (~51 KB) - safe for your current + future growth
    mov ch, 0              ; cylinder 0
    mov cl, 2              ; sector 2 (sector 1 = boot sector)
    mov dh, 0              ; head 0
    mov dl, [bootdrv]      ; drive
    int 0x13
    jc disk_error          ; if error, go straight to error (retry removed for simplicity - you can add back if wanted)

    ; Success - jump to kernel
    jmp 0x1000:0x0000

disk_error:
    mov si, msg_disk
    call puts
    hlt
    jmp $

; ---------------- TEXT OUTPUT ----------------
puts:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    mov bh, 0
    mov bl, 0x07
    int 0x10
    jmp puts
.done:
    ret


bootdrv db 0
msg_boot db "NEBULA boot...",13,10,0
msg_disk db "Disk read error!",13,10,0

times 510-($-$$) db 0
dw 0xAA55