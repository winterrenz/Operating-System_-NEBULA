; tic_tac_toe.asm - REAL SQUARE GRID Tic Tac Toe (LEC OS)
[BITS 16]

%define P_EMPTY  0
%define P_X      1
%define P_O      2

; ---------------- ENTRY ----------------
tic_tac_toe_menu:
tic_tac_toe:
    call cls
    mov si, msg_ttt_title
    call puts
    call nl
    mov si, msg_ttt_keys
    call puts
    call nl
    call nl

    call ttt_init

.main_loop:
    call ttt_render_board
    call nl
    mov si, msg_ttt_turn
    call puts

    mov al, [ttt_current]
    cmp al, P_X
    jne .turn_o
    mov si, msg_ttt_px
    call puts
    jmp .input
.turn_o:
    mov si, msg_ttt_po
    call puts

.input:
.wait:
    call wait_key
    cmp al, 27
    je .exit

    cmp al, '1'
    jb .wait
    cmp al, '9'
    ja .wait

    sub al, '1'
    xor ah, ah
    mov bx, ax

    call ttt_try_move
    cmp al, 0
    je .wait

    call ttt_check_win
    cmp al, 1
    je .win

    call ttt_check_draw
    cmp al, 1
    je .draw

    call ttt_next_turn
    jmp .main_loop

.win:
    call cls
    mov si, msg_ttt_win
    call puts
    mov al, [ttt_current]
    cmp al, P_X
    jne .win_o
    mov si, msg_ttt_px
    call puts
    jmp .end
.win_o:
    mov si, msg_ttt_po
    call puts
.end:
    call nl
    mov si, msg_ttt_back
    call puts
.wait_esc:
    call wait_key
    cmp al, 27
    jne .wait_esc
    jmp .exit

.draw:
    call cls
    mov si, msg_ttt_draw
    call puts
    call nl
    mov si, msg_ttt_back
    call puts
.wait_esc2:
    call wait_key
    cmp al, 27
    jne .wait_esc2

.exit:
    jmp games_menu

; ---------------- DATA ----------------
msg_ttt_title  db "Tic Tac Toe",0
msg_ttt_keys   db "Controls: 1-9 to place",0
msg_ttt_turn   db "Turn: ",0
msg_ttt_px     db "Player X",0
msg_ttt_po     db "Player O",0
msg_ttt_win    db "Winner: ",0
msg_ttt_draw   db "It's a draw!",0
msg_ttt_back   db "Press ESC to return",0

ttt_board   times 9 db P_EMPTY
ttt_current db P_X

; ---------------- INIT ----------------
ttt_init:
    mov cx, 9
    mov di, ttt_board
.clr:
    mov byte [di], P_EMPTY
    inc di
    loop .clr
    mov byte [ttt_current], P_X
    ret

; ---------------- MOVE ----------------
ttt_try_move:
    mov al, [ttt_board + bx]
    cmp al, P_EMPTY
    jne .bad
    mov al, [ttt_current]
    mov [ttt_board + bx], al
    mov al, 1
    ret
.bad:
    xor al, al
    ret

ttt_next_turn:
    mov al, [ttt_current]
    cmp al, P_X
    jne .to_x
    mov byte [ttt_current], P_O
    ret
.to_x:
    mov byte [ttt_current], P_X
    ret

; ---------------- CHECK WIN ----------------
ttt_check_win:
    mov si, ttt_wins
.next:
    mov bl, [si]
    cmp bl, 0FFh
    je .no

    mov al, [ttt_board + bx]
    cmp al, P_EMPTY
    je .skip

    mov bl, [si+1]
    cmp al, [ttt_board + bx]
    jne .skip

    mov bl, [si+2]
    cmp al, [ttt_board + bx]
    jne .skip

    mov al, 1
    ret

.skip:
    add si, 3
    jmp .next
.no:
    xor al, al
    ret

ttt_wins db 0,1,2, 3,4,5, 6,7,8
         db 0,3,6, 1,4,7, 2,5,8
         db 0,4,8, 2,4,6
         db 0FFh

; ---------------- CHECK DRAW ----------------
ttt_check_draw:
    mov cx, 9
    mov si, ttt_board
.scan:
    mov al, [si]
    cmp al, P_EMPTY
    je .no
    inc si
    loop .scan
    mov al, 1
    ret
.no:
    xor al, al
    ret

; ---------------- TRUE SQUARE BOARD RENDER ----------------
ttt_render_board:
    call cls

    mov si, ttt_board

    ; Row 1
    call ttt_draw_row
    mov si, ttt_board+3
    call ttt_separator
    call ttt_draw_row
    mov si, ttt_board+6
    call ttt_separator
    call ttt_draw_row
    ret

ttt_draw_row:
    call ttt_draw_cell
    mov al,'|'
    call putc
    call ttt_draw_cell
    mov al,'|'
    call putc
    call ttt_draw_cell
    call nl
    ret

ttt_separator:
    mov al,'-'
    call putc
    mov al,'+'
    call putc
    mov al,'-'
    call putc
    call nl
    ret

ttt_draw_cell:
    mov al, [si]
    inc si
    cmp al, P_EMPTY
    jne .not_empty
    mov al, '.'
    jmp .print
.not_empty:
    cmp al, P_X
    jne .draw_o
    mov al, 'X'
    jmp .print
.draw_o:
    mov al, 'O'
.print:
    call putc
    ret
