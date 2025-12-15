; scrabble.asm - Randomized word guessing game (repeatable) with safe buffers

scrabble:
    mov word [lives], 5
    call get_random_index
    mov [word_index], al
    call load_word
    jmp scrabble_loop

scrabble_loop:
    call cls
    mov si, msg_word
    call puts
    mov si, current_scrambled
    call puts
    call nl

    mov si, msg_lives
    call puts
    mov ax, [lives]
    call print_dec_ax
    call nl

    mov si, msg_guess
    call nl
    call puts
    call read_string        ; user input -> user_guess

    ; Compare with correct word
    mov si, current_correct
    mov di, user_guess
    call strcmp
    cmp ax, 0
    je .win

    ; Wrong guess => lives decrease
    dec word [lives]
    cmp word [lives], 0
    je .lose
    jmp scrabble_loop

.win:
    call nl
    mov si, msg_win
    call puts
    call nl
    jmp ask_continue

.lose:
    call nl
    mov si, msg_lose
    call puts
    call nl
    jmp ask_continue

; ---------------- CONTINUE PROMPT ----------------
ask_continue:
    call nl
    mov si, msg_continue
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'Y'
    je .next_game
    cmp al, 'y'
    je .next_game
    jmp menu

.next_game:
    mov word [lives], 5
    call get_random_index
    mov [word_index], al
    call load_word
    jmp scrabble_loop

; ---------------- LOAD WORD BY INDEX ----------------
load_word:
    mov al, [word_index]
    cmp al, 0
    je .w1
    cmp al, 1
    je .w2
    cmp al, 2
    je .w3
    cmp al, 3
    je .w4
    cmp al, 4
    je .w5
    cmp al, 5
    je .w6
    cmp al, 6
    je .w7
    cmp al, 7
    je .w8
    cmp al, 8
    je .w9
    cmp al, 9
    je .w10
    cmp al, 10
    je .w11
    cmp al, 11
    je .w12
    cmp al, 12
    je .w13
    cmp al, 13
    je .w14
    cmp al, 14
    je .w15
    ; fallback to first
.w1:
    mov si, scrambled1
    mov di, current_scrambled
    call copy_string
    mov si, correct1
    mov di, current_correct
    call copy_string
    ret
.w2:
    mov si, scrambled2
    mov di, current_scrambled
    call copy_string
    mov si, correct2
    mov di, current_correct
    call copy_string
    ret
.w3:
    mov si, scrambled3
    mov di, current_scrambled
    call copy_string
    mov si, correct3
    mov di, current_correct
    call copy_string
    ret
.w4:
    mov si, scrambled4
    mov di, current_scrambled
    call copy_string
    mov si, correct4
    mov di, current_correct
    call copy_string
    ret
.w5:
    mov si, scrambled5
    mov di, current_scrambled
    call copy_string
    mov si, correct5
    mov di, current_correct
    call copy_string
    ret
.w6:
    mov si, scrambled6
    mov di, current_scrambled
    call copy_string
    mov si, correct6
    mov di, current_correct
    call copy_string
    ret
.w7:
    mov si, scrambled7
    mov di, current_scrambled
    call copy_string
    mov si, correct7
    mov di, current_correct
    call copy_string
    ret
.w8:
    mov si, scrambled8
    mov di, current_scrambled
    call copy_string
    mov si, correct8
    mov di, current_correct
    call copy_string
    ret
.w9:
    mov si, scrambled9
    mov di, current_scrambled
    call copy_string
    mov si, correct9
    mov di, current_correct
    call copy_string
    ret
.w10:
    mov si, scrambled10
    mov di, current_scrambled
    call copy_string
    mov si, correct10
    mov di, current_correct
    call copy_string
    ret
.w11:
    mov si, scrambled11
    mov di, current_scrambled
    call copy_string
    mov si, correct11
    mov di, current_correct
    call copy_string
    ret
.w12:
    mov si, scrambled12
    mov di, current_scrambled
    call copy_string
    mov si, correct12
    mov di, current_correct
    call copy_string
    ret
.w13:
    mov si, scrambled13
    mov di, current_scrambled
    call copy_string
    mov si, correct13
    mov di, current_correct
    call copy_string
    ret
.w14:
    mov si, scrambled14
    mov di, current_scrambled
    call copy_string
    mov si, correct14
    mov di, current_correct
    call copy_string
    ret
.w15:
    mov si, scrambled15
    mov di, current_scrambled
    call copy_string
    mov si, correct15
    mov di, current_correct
    call copy_string
    ret
; ---------------- UTILITIES ----------------
copy_string:
    lodsb
    stosb
    cmp al, 0
    jne copy_string
    ret

; Reads input until ENTER, stores in user_guess, null-terminated, with backspace and length cap
read_string:
    mov di, user_guess
    mov cx, GUESS_MAX-1     ; space for NUL
.rs_wait:
    xor ah, ah
    int 0x16
    cmp al, 13              ; ENTER
    je .done
    cmp al, 8               ; BACKSPACE
    je .backspace
    ; accept printable ASCII incl. space
    cmp al, 32
    jb .rs_wait
    cmp al, 126
    ja .rs_wait
    ; if buffer full, ignore extra chars (still echo for UX or skip echo to be strict)
    cmp cx, 0
    je .rs_wait
    call putc
    stosb
    dec cx
    jmp .rs_wait
.backspace:
    ; only if something typed
    cmp di, user_guess
    je .rs_wait
    dec di
    inc cx
    ; echo backspace visually: BS, space, BS
    mov al, 8
    call putc
    mov al, ' '
    call putc
    mov al, 8
    call putc
    jmp .rs_wait
.done:
    mov al, 0
    stosb
    ret

; Compare string at SI with string at DI, AX=0 if equal
strcmp:
    push si
    push di
.sloop:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .notequal
    cmp al, 0
    je .equal
    inc si
    inc di
    jmp .sloop
.equal:
    xor ax, ax
    jmp .sdone
.notequal:
    mov ax, 1
.sdone:
    pop di
    pop si
    ret

; BIOS-based random index 0..total_words-1
get_random_index:
    mov ah, 0
    int 1Ah            ; CX:DX = ticks since midnight (~18.2 Hz)
    mov ax, dx         ; use low word of tick
    xor dx, dx
    mov bx, total_words
    div bx             ; AX/BX, remainder in DX
    mov al, dl         ; AL = remainder
    ret

; ---------------- DATA ----------------
msg_word      db "Scrambled Word: ",0
msg_lives     db "Lives: ",0
msg_guess     db "Enter your guess: ",0
msg_win       db "Correct! You won!",0
msg_lose      db "Game over!",0
msg_continue  db "Do you want to continue? (Y/N): ",0

; Word list (scrambled + correct)
scrambled1    db "OTCIPOL",0
correct1      db "COPILOT",0
scrambled2    db "SMTYSE",0
correct2      db "SYSTEM",0
scrambled3    db "LKENRE",0
correct3      db "KERNEL",0
scrambled4    db "ITAB AK GNOWAN",0
correct4      db "BATI KA NAWONG",0
scrambled5    db "MREPOUCT IECNSEC",0
correct5      db "COMPUTER SCIENCE",0
scrambled6    db "ISR YANDR",0
correct6      db "SIR RANDY",0
scrambled7    db "TOHMRGILA",0
correct7      db "ALGORITHM",0
scrambled8    db "GGINUBGED",0
correct8      db "DEBUGGING",0
scrambled9    db "GNRGAMMIPOR",0
correct9      db "PROGRAMMING",0
scrambled10   db "GWKORETNRI",0
correct10     db "NETWORKING",0
scrambled11   db "TLBROODAOE",0
correct11     db "BOOTLOADER",0
scrambled12   db "NITNRETE CORPLOOT",0
correct12     db "INTERNET PROTOCOL",0
scrambled13   db "NIDGHEULCS GOTRIMALH",0
correct13     db "SCHEDULING ALGORITHM",0
scrambled14   db "HOLCKAINBC",0
correct14     db "BLOCKCHAIN",0
scrambled15   db "REIPLOMC",0
correct15     db "COMPILER",0

; Buffers must be large enough for longest phrase ("COMPUTER SCIENCE" = 17 chars)
GUESS_MAX         equ 64
current_scrambled times GUESS_MAX db 0
current_correct   times GUESS_MAX db 0
user_guess        times GUESS_MAX db 0

lives             dw 5
word_index        db 0
total_words       equ 15
