menu:
    call cls
    mov si, msg_banner
    call print_with_delay

    mov si, msg_menu
    call nl
    call print_with_delay

.wait_key:
    xor ah, ah
    int 0x16
    cmp al, '1'
    je calculator
    cmp al, '2'
    je games_menu
    cmp al, '3'
    je quiz_menu
    cmp al, '4'
    je change_user
    cmp al, '5'
    je datetime_menu
    cmp al, 'd'          ; or whatever key you want
    je datetime_menu
    cmp al, '6'
    je file_system_main   ; or _file_system_main if you used underscore
    cmp al, '0'
    je exit_os
    jmp .wait_key

; ---------------- CHANGE USER ----------------
change_user:
    call cls
    mov si, msg_change_user
    call print_with_delay
    call auth_change_user
    ret

; ---------------- GAMES SUBMENU ----------------
games_menu:
    call cls
    mov si, msg_games_banner
    call print_with_delay
    mov si, msg_games
    call nl
    call print_with_delay

.wait_games:
    xor ah, ah
    int 0x16
    cmp al, '1'
    je scrabble
    cmp al, '2'
    je tic_tac_toe
    cmp al, '3'
    je reaction_main
    cmp al, '4'
    je guess_number
    cmp al, '5'
    je slot_machine_main
    cmp al, '0'
    je menu
    jmp .wait_games

; ---------------- QUIZ SUBMENU ----------------
quiz_menu:
    call cls
    mov si, msg_quiz_banner
    call print_with_delay
    mov si, msg_quiz
    call nl
    call print_with_delay

.wait_quiz:
    xor ah, ah
    int 0x16
    cmp al, '1'
    je quiz_networking
    cmp al, '2'
    je quiz_programming
    cmp al, '3'
    je quiz_architecture
    cmp al, '0'
    je menu
    jmp .wait_quiz

exit_os:
    mov dx, 0x604
    mov ax, 0x2000
    out dx, ax
    hlt
    jmp exit_os

; ---------------- DATA ----------------
msg_banner db "====================================",13,10,\
           "             MAIN FEATURE            ",13,10,\
           "====================================",13,10,0

msg_menu  db "1. Calculator",13,10,\
              "2. Games",13,10,\
              "3. Quizlett",13,10,\
              "4. Change User",13,10,\
              "5. Date & Time",13,10,\
              "6. File Manager",13,10,\
              "0. Shutdown",13,10,0

msg_change_user db "Returning to login...",13,10,0

msg_games_banner db "============================",13,10,\
                  "         GAMES MENU          ",13,10,\
                  "============================",13,10,0

msg_games db "1. Scrabble Game",13,10,\
              "2. Tic Tac Toe",13,10,\
              "3. Reaction Time",13,10,\
              "4. Guess The Number",13,10,\
              "5. Slot Machine",13,10,\
              "0. Back",13,10,0

msg_quiz_banner db "============================",13,10,\
                 "        QUIZ CATEGORIES      ",13,10,\
                 "============================",13,10,0

msg_quiz  db "1. Networking",13,10,\
              "2. Programming",13,10,\
              "3. Computer Architecture",13,10,\
              "0. Back",13,10,0

; ---------------- HELPERS ----------------
print_with_delay:
.next_char:
    lodsb
    cmp al, 0
    je .done
    mov ah, 0x0E
    mov bh, 0x00
    mov bl, 0x07
    int 0x10
    call short_delay
    jmp .next_char
.done:
    ret

short_delay:
    mov cx, 0x0FFF
.wait:
    loop .wait
    ret