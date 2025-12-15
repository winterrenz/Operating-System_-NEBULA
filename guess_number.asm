; =================================================
; guess_number.asm – STANDALONE + RETURNS TO MAIN MENU
; =================================================

guess_number:
    call gn_cls
    call gn_draw_ui
    call gn_new_round

.main_loop:
    call gn_clear_buffer
    call gn_prompt_guess          ; AL = 1-100, FF=invalid, FE=ESC

    cmp al, 0xFE                  ; ESC pressed during input
    je .exit_to_menu

    cmp al, 0xFF
    je .main_loop                 ; invalid → ask again

    mov [gn_guess], al

    call gn_nl                    ; ← clean new line after guess
    mov al, [gn_guess]
    mov bl, [gn_secret]

    cmp al, bl
    je .win
    jb .too_low
    ja .too_high

.too_low:
    mov si, gn_msg_higher
    call gn_puts
    call gn_nl
    jmp .main_loop

.too_high:
    mov si, gn_msg_lower
    call gn_puts
    call gn_nl
    jmp .main_loop

.win:
    mov si, gn_msg_correct
    call gn_puts
    call gn_nl
    call gn_nl
    mov si, gn_msg_play_again
    call gn_puts

.wait_choice:
    mov ah, 0
    int 0x16                      ; wait for key

    cmp al, '1'
    je guess_number               ; play again

    cmp al, '0'
    je .exit_to_menu              ; ← THIS IS THE FIX

    jmp .wait_choice

.exit_to_menu:
    jmp menu                      ; ← GO BACK TO MAIN MENU (exact same as your other games)

; ================================================
; ALL ROUTINES BELOW (unchanged, fully included)
; ================================================

gn_cls:
    mov ax, 0x0003
    int 0x10
    ret

gn_putc:
    push bx
    mov ah, 0x0E
    mov bh, 0
    mov bl, 7
    int 0x10
    pop bx
    ret

gn_puts:
    lodsb
    test al, al
    jz .done
    call gn_putc
    jmp gn_puts
.done:
    ret

gn_nl:
    push ax
    mov al, 13
    call gn_putc
    mov al, 10
    call gn_putc
    pop ax
    ret

gn_draw_ui:
    mov si, gn_msg_title
    call gn_puts
    call gn_nl
    mov si, gn_msg_instr
    call gn_puts
    call gn_nl
    call gn_nl
    ret

gn_new_round:
    mov ah, 0
    int 0x1A
    mov ax, dx
    xor dx, dx
    mov cx, 100
    div cx
    mov al, dl
    inc al
    mov [gn_secret], al
    ret

gn_clear_buffer:
    mov di, gn_buffer
    mov cx, 8
    xor al, al
    rep stosb
    ret

gn_prompt_guess:
    mov si, gn_msg_prompt
    call nl
    call gn_puts
    mov di, gn_buffer
    xor cx, cx

.read_loop:
    mov ah, 0
    int 0x16
    cmp al, 0x1B
    je .esc
    cmp al, 13
    je .enter
    cmp al, '0'
    jb .read_loop
    cmp al, '9'
    ja .read_loop
    cmp cx, 3
    jae .read_loop

    stosb
    inc cx
    call gn_putc
    jmp .read_loop

.enter:
    test cx, cx
    jz .invalid
    mov byte [di], 0
    mov si, gn_buffer
    call gn_parse_u8
    ret

.esc:
    mov al, 0xFE
    ret

.invalid:
    mov al, 0xFF
    ret

gn_parse_u8:
    xor bx, bx
.next:
    lodsb
    test al, al
    jz .done
    sub al, '0'
    jc .bad
    cmp al, 9
    ja .bad
    mov dx, bx
    shl bx, 1
    shl dx, 3
    add bx, dx
    add bx, ax
    jc .bad
    jmp .next
.done:
    mov al, bl
    ret
.bad:
    mov al, 0xFF
    ret

; ================================================
; DATA
; ================================================
gn_msg_title      db "===== Guess the Number (1-100) =====",13,10,0
gn_msg_instr      db "Enter a number from 1 to 100. ESC = back",13,10,0
gn_msg_prompt     db "Your guess: ",0
gn_msg_higher     db "Higher!",0
gn_msg_lower      db "Lower!",0
gn_msg_correct    db "Correct! You got it!",0
gn_msg_play_again db "Play again?  1 = Yes  0 = No",0

gn_buffer times 8 db 0
gn_secret db 0
gn_guess  db 0