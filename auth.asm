[BITS 16]

global auth_start
global auth_change_user

; ==========================================================
; AUTH ENTRY
; ==========================================================

auth_start:
    pusha
    call cls
    call auth_draw_splash
    call auth_wait_enter
    call auth_login
    popa
    ret

; ==========================================================
; SPLASH
; ==========================================================

auth_draw_splash:
    pusha
    call cls
    mov si, nebula_line1
    call puts
    mov si, nebula_line2
    call nl
    call nl
    call nl
    call puts
    call nl
    mov si, auth_press_enter
    call nl
    call nl
    call puts
    call nl
    popa
    ret

auth_wait_enter:
    pusha
.wait:
    xor ah, ah
    int 0x16
    cmp al, 13
    jne .wait
    popa
    ret

; ==========================================================
; LOGIN
; ==========================================================

auth_login:
    pusha
    call cls
    mov si, auth_banner_small
    call puts
    call nl

.login_loop:
    mov si, auth_prompt_user
    call puts
    call auth_read_line
    cmp al, 0xFE
    je .login_loop
    cmp al, 0xFF
    je .login_loop

    mov si, auth_username
    mov di, auth_inbuf
    call auth_strcmp
    cmp al, 0
    jne .fail

    mov si, auth_prompt_pass
    call nl
    call puts
    call auth_read_password
    cmp al, 0xFE
    je .login_loop
    cmp al, 0xFF
    je .login_loop

    mov si, auth_password
    mov di, auth_inbuf
    call auth_strcmp
    cmp al, 0
    jne .fail

    call nl
    mov si, auth_msg_ok
    call puts
    call nl
    call auth_welcome_animation
    call menu
    popa
    ret

.fail:
    call nl
    mov si, auth_msg_fail
    call puts
    call nl
    jmp .login_loop

; ==========================================================
; RE-AUTHENTICATION
; ==========================================================

auth_reauthenticate:
    pusha
    call cls
    mov si, reauth_banner
    call puts
    call nl

    mov si, auth_prompt_user
    call puts
    call auth_read_line
    cmp al, 0xFE
    je .deny
    cmp al, 0xFF
    je .deny

    mov si, auth_username
    mov di, auth_inbuf
    call auth_strcmp
    cmp al, 0
    jne .deny

    mov si, auth_prompt_pass
    call nl
    call puts
    call auth_read_password
    cmp al, 0xFE
    je .deny
    cmp al, 0xFF
    je .deny

    mov si, auth_password
    mov di, auth_inbuf
    call auth_strcmp
    cmp al, 0
    jne .deny

    popa
    xor al, al
    ret

.deny:
    mov si, reauth_fail
    call nl
    call puts
    popa
    mov al, 1
    ret

; ==========================================================
; CHANGE USER (PROTECTED)
; ==========================================================

; ==========================================================
; FAST DELAY (~0.3s)
; Uses BIOS timer ticks (INT 1Ah)
; ==========================================================

auth_delay_ticks_fast:
    pusha
    mov ah, 00h
    int 1Ah            ; get BIOS tick count
    mov bx, dx
.wait:
    mov ah, 00h
    int 1Ah
    mov cx, dx
    sub cx, bx
    cmp cx, 6          ; ~6 ticks ≈ 0.33 seconds
    jb .wait
    popa
    ret

auth_change_user:
    pusha
    call auth_reauthenticate
    cmp al, 0
    jne .denied

    call cls
    mov si, change_user_banner
    call puts
    call nl

    mov si, change_user_prompt_user
    call puts
    call auth_read_line
    cmp al, 0xFF
    je .retry
    cmp al, 0xFE
    je .retry

    mov si, auth_inbuf
    mov di, auth_username
.copy_user:
    lodsb
    stosb
    cmp al, 0
    jne .copy_user

    mov si, change_user_prompt_pass
    call nl
    call puts
    call auth_read_password
    cmp al, 0xFF
    je .retry
    cmp al, 0xFE
    je .retry

    mov si, auth_inbuf
    mov di, auth_password
.copy_pass:
    lodsb
    stosb
    cmp al, 0
    jne .copy_pass

    mov si, change_user_success
    call nl
    call puts
    call nl
    call auth_start
    popa
    ret

.denied:
    mov si, reauth_denied
    call nl
    call puts
    call nl
    call system_shutdown
    
.retry:
    mov si, change_user_invalid
    call nl
    call puts
    jmp auth_change_user

; ==========================================================
; STRING COMPARE
; ==========================================================

auth_strcmp:
.next:
    lodsb
    mov bl, al
    mov al, [di]
    inc di
    cmp bl, al
    jne .diff
    test bl, bl
    jz .eq
    jmp .next
.diff:
    mov al, 1
    ret
.eq:
    xor al, al
    ret

; ==========================================================
; INPUT ROUTINES (FIXED)
; ==========================================================

auth_read_line:
    mov di, auth_inbuf
    mov cx, 32
    xor al, al
.clr:
    stosb
    loop .clr
    mov di, auth_inbuf
    xor cx, cx
.loop:
    xor ah, ah
    int 0x16
    cmp al, 27
    je .esc
    cmp al, 13
    je .enter
    cmp al, 8
    jne .char
    cmp cx, 0
    je .loop
    dec cx
    dec di
    mov al, 8
    call putc
    mov al, ' '
    call putc
    mov al, 8
    call putc
    jmp .loop
.char:
    cmp al, 32
    jb .loop
    cmp al, 126
    ja .loop
    cmp cx, 31
    jae .loop
    stosb
    inc cx
    call putc
    jmp .loop
.enter:
    xor al, al
    stosb
    cmp cx, 0
    je .empty
    ret
.empty:
    mov al, 0xFF
    ret
.esc:
    mov al, 0xFE
    ret

auth_read_password:
    mov di, auth_inbuf
    mov cx, 32
    xor al, al
.clr2:
    stosb
    loop .clr2
    mov di, auth_inbuf
    xor cx, cx
.loop2:
    xor ah, ah
    int 0x16
    cmp al, 27
    je .esc2
    cmp al, 13
    je .enter2
    cmp al, 8
    jne .char2
    cmp cx, 0
    je .loop2
    dec cx
    dec di
    mov al, 8
    call putc
    mov al, ' '
    call putc
    mov al, 8
    call putc
    jmp .loop2
.char2:
    cmp al, 32
    jb .loop2
    cmp al, 126
    ja .loop2
    cmp cx, 31
    jae .loop2
    stosb
    inc cx
    mov al, '*'
    call putc
    jmp .loop2
.enter2:
    xor al, al
    stosb
    cmp cx, 0
    je .empty2
    ret
.empty2:
    mov al, 0xFF
    ret
.esc2:
    mov al, 0xFE
    ret

; ==========================================================
; WELCOME ANIMATION
; ==========================================================

auth_welcome_animation:
    pusha
    mov si, welcome_text
    call nl
    call nl
    call puts
    mov cx, 5
.dot:
    mov al, '.'
    call putc
    call auth_delay_ticks_fast
    loop .dot
    call nl
    popa
    ret

    ; ==========================================================
; SYSTEM SHUTDOWN (APM)
; ==========================================================

system_shutdown:
    cli

    mov ax, 5301h        ; APM installation check
    xor bx, bx
    int 15h

    mov ax, 530Eh        ; APM version
    xor bx, bx
    int 15h

    mov ax, 5307h        ; Set power state
    mov bx, 0001h        ; All devices
    mov cx, 0003h        ; Power off
    int 15h

.hang:
    hlt
    jmp .hang

; ==========================================================
; DATA
; ==========================================================

nebula_line1 db '            D U S K  drifting through  T I L L  into  D A W N',13,10,0
nebula_line2 db '                              N E B U L A ',13,10,0
auth_press_enter db '                       Press [Enter] to Sign In',13,10,0

auth_banner_small db 'NEBULA - Login',13,10,0
auth_prompt_user  db 'Username: ',0
auth_prompt_pass  db 'Password: ',0
auth_msg_ok       db 'Login successful!',13,10,0
auth_msg_fail     db 'Invalid username or password.',13,10,0

welcome_text db '                       WELCOME!!',0

auth_username db 'admin',0
auth_password db '1234',0

auth_inbuf times 32 db 0

change_user_banner db '=== Change User Credentials ===',13,10,0
change_user_prompt_user db 'New Username: ',0
change_user_prompt_pass db 'New Password: ',0
change_user_success db 'Credentials updated! Returning to login...',0
change_user_invalid db 'Invalid input. Try again.',0

reauth_banner db '=== Re-authentication Required ===',13,10,0
reauth_fail   db 'Authentication failed. Access denied.',13,10,0
reauth_denied db 'Change user cancelled.',13,10,0
