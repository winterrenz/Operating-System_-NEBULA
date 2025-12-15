[BITS 16]
global slot_machine_main

section .data
symbols db "7","@","#","$","%","*","&"
sym_count equ 7

sm_msg_title    db "=== SLOT MACHINE ===",0
sm_msg_press    db "Press ENTER to roll, ESC to exit",0
sm_msg_result   db "Result: ",0
sm_msg_good     db "JACKPOT!!! 777",0
sm_msg_bad      db "Try again!",0

section .bss
rand_seed resw 1

section .text

slot_machine_main:
    call sm_cls
    call sm_print_title

sm_mainloop:
    call sm_print_press
    call sm_wait_key

    cmp al, 1Bh
    je sm_exit

    cmp al, 0Dh
    jne sm_mainloop

    call sm_do_roll
    jmp sm_mainloop

sm_exit:
    ret

sm_do_roll:
    call sm_cls

    call sm_rand8
    cmp al, 13
    jb .jackpot

    call sm_rand8
    mov bl, al
    xor dx, dx
    mov ax, bx
    mov cl, sym_count
    div cl
    mov bl, ah
    mov dl, [symbols + bx]

    call sm_rand8
    mov bl, al
    xor dx, dx
    mov ax, bx
    mov cl, sym_count
    div cl
    mov bl, ah
    mov dh, [symbols + bx]

    call sm_rand8
    mov bl, al
    xor dx, dx
    mov ax, bx
    mov cl, sym_count
    div cl
    mov bl, ah
    mov cl, [symbols + bx]

    jmp .print_result

.jackpot:
    mov dl, '7'
    mov dh, '7'
    mov cl, '7'

.print_result:
    mov si, sm_msg_result
    call nl
    call sm_print_str

    mov al, dl
    call sm_putc
    mov al, dh
    call sm_putc
    mov al, cl
    call sm_putc
    call sm_newline

    cmp dl, '7'
    jne sm_no
    cmp dh, '7'
    jne sm_no
    cmp cl, '7'
    jne sm_no

    mov si, sm_msg_good
    call nl
    call sm_print_str
    call sm_newline
    ret

sm_no:
    mov si, sm_msg_bad
    call nl
    call sm_print_str
    call sm_newline
    ret

sm_rand8:
    mov ax, [rand_seed]
    add ax, 37
    xor ax, 0A5A5h
    rol ax, 1
    mov [rand_seed], ax
    mov al, ah
    ret

sm_print_title:
    mov si, sm_msg_title
    call sm_print_str
    call sm_newline
    call sm_newline
    ret

sm_print_press:
    mov si, sm_msg_press
    call nl
    call sm_print_str
    call sm_newline
    ret

sm_print_str:
.sm_next:
    lodsb
    cmp al, 0
    je .sm_done
    call sm_putc
    jmp .sm_next
.sm_done:
    ret

sm_putc:
    mov ah, 0x0E
    mov bh, 0
    mov bl, 7
    int 10h
    ret

sm_newline:
    mov al, 13
    call sm_putc
    mov al, 10
    call sm_putc
    ret

sm_wait_key:
    mov ah, 0
    int 16h
    ret

sm_cls:
    mov ax, 3
    int 10h
    ret
