; ======================================================
; 16-bit Reaction Time Mini-Game (Final Working Version)
; Uses BIOS tick timer for millisecond measurement
; ======================================================

[BITS 16]
global reaction_main

section .data

rt_title        db "=== REACTION TIME ===",0
rt_start_msg    db "Press any key to start...",0
rt_wait_msg     db "Get ready...",0
rt_go_msg       db "GO!",0

rt_msg_result   db "Reaction time: ",0
rt_msg_ms       db " ms",0
rt_press_msg    db "Press any key to continue...",0

section .bss
rt_seed         resw 1
rt_ms_counter   resw 1      ; measured ms

section .text

; ======================================================
; Entry point
; ======================================================
reaction_main:

    call rt_cls

    mov si, rt_title
    call rt_print_str
    call rt_newline

    mov si, rt_start_msg
    call rt_print_str
    call rt_newline

    call rt_wait_key   ; wait for user to start

    mov si, rt_wait_msg
    call rt_print_str
    call rt_newline

    ; --------------------------------------------
    ; Random delay (60–180 ms)
    ; --------------------------------------------
    call rt_rand8
    xor ah, ah
    mov bl, 120
    div bl            ; AL = 0–119
    add al, 60        ; AL = 60–179
    movzx cx, al      ; CX = delay in ms

    call rt_delay_ms

    ; --------------------------------------------
    ; Print GO!
    ; --------------------------------------------
    mov si, rt_go_msg
    call rt_print_str
    call rt_newline

    ; Reset ms counter
    mov word [rt_ms_counter], 0

; --------------------------------------------
; Reaction measurement loop
; --------------------------------------------
.rt_measure:
    call rt_tick_ms
    add word [rt_ms_counter], ax

    ; check key
    mov ah, 1
    int 16h
    jz .rt_measure

    ; consume key
    mov ah, 0
    int 16h

    ; show result
    mov si, rt_msg_result
    call rt_print_str

    mov ax, [rt_ms_counter]
    call rt_print_num16

    mov si, rt_msg_ms
    call rt_print_str
    call rt_newline

    mov si, rt_press_msg
    call rt_print_str
    call rt_newline

    call rt_wait_key
    ret


; ======================================================
; Convert 1 BIOS tick → 55 ms
; Return AX = ms passed since last call
; ======================================================
rt_tick_ms:
    ; read BIOS tick (18.2 Hz)
    mov ah, 0
    int 1Ah     ; DX = tick count

    ; store previous tick
    cmp word [rt_seed], 0
    jne .calc
    mov [rt_seed], dx
    xor ax, ax
    ret

.calc:
    mov ax, dx
    sub ax, [rt_seed]
    mov [rt_seed], dx

    cmp ax, 0
    je .zero
    mov bx, 55
    mul bx          ; AX = ticks * 55
    ret

.zero:
    xor ax, ax
    ret


; ======================================================
; Millisecond delay CX ms
; ======================================================
rt_delay_ms:
    mov ax, cx        ; AX = desired ms
    call rt_read_ticks
    mov bx, ax        ; BX = start time

.delay_loop:
    call rt_read_ticks
    sub ax, bx        ; elapsed ms
    cmp ax, cx
    jb .delay_loop
    ret


; Get current ms from BIOS ticks (tick*55)
rt_read_ticks:
    mov ah, 0
    int 1Ah       ; DX = ticks (18.2 Hz)
    mov ax, dx
    mov bx, 55
    mul bx        ; AX = ticks * 55 ms
    ret


; ======================================================
; Random number generator (8-bit)
; ======================================================
rt_rand8:
    mov ax, [rt_seed]
    add ax, 137
    xor ax, 0A35Fh
    rol ax, 1
    mov [rt_seed], ax
    mov al, ah
    ret


; ======================================================
; Print 16-bit unsigned integer in AX
; ======================================================
rt_print_num16:
    push ax
    push bx
    push cx
    push dx

    mov cx, 0
    mov bx, 10

    cmp ax, 0
    jne .convert
    mov dl, '0'
    mov ah, 0x0E
    int 10h
    jmp .done

.convert:
    xor dx, dx
.div_loop:
    div bx
    push dx
    inc cx
    xor dx, dx
    cmp ax, 0
    jne .div_loop

.print_loop:
    pop dx
    add dl, '0'
    mov ah, 0x0E
    int 10h
    loop .print_loop

.done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret



; ======================================================
; Print null-terminated string
; ======================================================
rt_print_str:
.next:
    lodsb
    cmp al, 0
    je .done
    call rt_putc
    jmp .next
.done:
    ret

; Print character in AL
rt_putc:
    mov ah, 0x0E
    mov bh, 0
    mov bl, 7
    int 10h
    ret


; ======================================================
; Utility functions
; ======================================================
rt_newline:
    mov al, 13
    call rt_putc
    mov al, 10
    call rt_putc
    ret

rt_wait_key:
    mov ah, 0
    int 16h
    ret

rt_cls:
    mov ax, 3
    int 10h
    ret
