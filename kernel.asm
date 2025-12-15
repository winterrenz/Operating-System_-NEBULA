[BITS 16]
[ORG 0x0000]

start:
    mov ax, cs
    mov ds, ax
    mov ss, ax
    mov sp, 0xFFFE
    cld

    call auth_start     ; ✅ SPLASH + LOGIN + MENU ALL IN ONE
    jmp $

; ---------------- INCLUDE MODULES ----------------
%include "menu.asm"
%include "calculator.asm"
%include "scrabble.asm"
%include "quiz.asm"
%include "tic_tac_toe.asm"
%include "guess_number.asm"
%include "reaction_time.asm"
%include "auth.asm"
%include "slot_machine.asm"
%include "datetime.asm"
%include "filesystem.asm"

cls:
    mov ax, 3
    int 0x10
    ret

nl:
    push ax
    mov al, 13
    call putc
    mov al, 10
    call putc
    pop ax
    ret

putc:
    push ax
    mov ah, 0x0E
    int 0x10
    pop ax
    ret

puts:
    push ax
    push si
.next:
    lodsb
    or al, al
    jz .done
    call putc
    jmp .next
.done:
    pop si
    pop ax
    ret

wait_key:
    xor ah, ah
    int 0x16
    ret

; ----------- PRINT DEC AX -----------
print_dec_ax:
    push ax
    push bx
    push cx
    push dx
    mov bx, ax
    cmp bx, 0
    jne .go
    mov al, '0'
    call putc
    jmp .done
.go:
    xor cx, cx
.p1:
    xor dx, dx
    mov ax, bx
    mov bx, 10
    div bx
    mov bx, ax
    push dx
    inc cx
    cmp bx, 0
    jne .p1
.p2:
    pop dx
    mov al, dl
    add al, '0'
    call putc
    loop .p2
.done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret

    