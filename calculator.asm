; calculator.asm - Calculator feature
calculator:
    call cls
calc_loop:
    mov si, msg_calc
    call nl
    call puts
    call nl

    ; Read first number (first key '0' quits with AX=-1)
    call nl
    mov si, msg_n1
    call puts
    call read_num
    cmp ax, -1
    je menu
    mov [n1], ax

    ; Read operator (press '0' to quit)
    mov si, msg_op
    call puts
    call read_op
    cmp al, '0'
    je menu
    mov [op], al
    call nl

    ; Read second number (first key '0' quits with AX=-1)
    mov si, msg_n2
    call puts
    call read_num
    cmp ax, -1
    je menu
    mov [n2], ax

    ; --- Calculate ---
    mov ax, [n1]
    mov bx, [n2]
    mov cl, [op]

    cmp cl, '+'
    je do_add
    cmp cl, '-'
    je do_sub
    cmp cl, '*'
    je do_mul
    cmp cl, '/'
    je do_div
    jmp invalid

do_add: add ax, bx
        jmp show
do_sub: sub ax, bx
        jmp show
do_mul: imul bx
        jmp show
do_div: xor dx, dx
        cmp bx, 0
        je zero
        div bx
        jmp show
zero:   xor ax, ax

show:
    mov si, msg_res
    call puts
    call print_dec_ax
    call nl
    jmp ask_continue_calc

invalid:
    mov si, msg_invalid
    call puts
    call nl
    jmp ask_continue_calc

; ---------------- CONTINUE PROMPT ----------------
ask_continue_calc:
    call nl
    mov si, msg_continue_calc
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'Y'
    je calc_loop
    cmp al, 'y'
    je calc_loop
    jmp menu

; ----------- READ NUMBER (first key '0' => AX=-1) -----------
read_num:
    xor bx, bx
    mov bp, 0
.next:
    xor ah, ah
    int 0x16
    cmp al, 13
    je .done
    cmp al, '0'
    jb .invalid
    cmp al, '9'
    ja .invalid
    cmp bp, 0
    jne .echo_digit
    cmp al, '0'
    jne .echo_digit
    mov ax, -1
    ret
.echo_digit:
    push ax
    call putc
    pop ax
    sub al, '0'
    mov dl, al
    inc bp
    mov ax, bx
    shl bx, 1
    shl ax, 3
    add bx, ax
    xor ax, ax
    mov al, dl
    add bx, ax
    jmp .next
.invalid:
    call nl
    mov si, msg_invalid
    call puts
    call nl
    jmp .next
.done:
    mov ax, bx
    call nl
    ret

; ----------- READ OP ('0' quits) -----------
read_op:
    xor ah, ah
    int 0x16
    cmp al, '0'
    je .quit
    cmp al, '+'
    je .ok
    cmp al, '-'
    je .ok
    cmp al, '*'
    je .ok
    cmp al, '/'
    je .ok
    mov si, msg_invalid
    call puts
    call nl
    jmp read_op
.ok:
    call putc
    ret
.quit:
    mov al, '0'
    ret

; ---------------- DATA ----------------
msg_calc     db "Calculator Mode (press 0 to quit)",0
msg_n1       db "Enter number 1: ",0
msg_op       db "Enter operator (+ - * /): ",0
msg_n2       db "Enter number 2: ",0
msg_res      db "Result: ",0
msg_invalid  db "Invalid input!",0
msg_continue_calc db "Do you want to continue? (Y/N): ",0

n1 dw 0
n2 dw 0
op db 0
