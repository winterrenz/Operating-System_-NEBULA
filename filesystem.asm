BITS 16
global file_system_main ; Use underscore if needed, or match your calling convention

MAX_ENTRIES equ 4
FILENAME_LEN equ 8
CONTENT_SIZE equ 64

section .data
file_directory:
    times MAX_ENTRIES * (FILENAME_LEN + 1) db 0
file_contents:
    times MAX_ENTRIES * CONTENT_SIZE db 0

header_msg db 13,10,"[ FILE MANAGER ]",13,10,0
menu_prompt db "1 Create",13,10,\
             "2 Read",13,10,\
             "3 Delete",13,10,\
             "0 Back",13,10,0
confirm_msg db "OK",13,10,0
no_files_msg db "No files",13,10,0
no_space_msg db "No space for new file.",13,10,0
name_prompt db "Enter name (up to 8 chars): ",0
content_prompt db "Enter content (up to 64 chars): ",0
select_prompt db "Enter number: ",0
files_list_msg db "Files:",13,10,0
created_msg db "File created.",13,10,0
deleted_msg db "File deleted.",13,10,0

name_buffer times FILENAME_LEN + 1 db 0
content_buffer times CONTENT_SIZE + 1 db 0
read_buffer times CONTENT_SIZE + 1 db 0

file_system_main:     ; ← no underscore:
    call cls
    mov si, header_msg
    call puts
    mov si, menu_prompt
    call nl
    call puts

.wait:
    xor ah, ah
    int 0x16
    cmp al, '1'
    je create_file
    cmp al, '2'
    je read_file
    cmp al, '3'
    je delete_file
    cmp al, '0'
    je .exit
    jmp .wait

.exit:
    ret

create_file:
    push bx
    push cx
    push dx
    push si
    push di

    mov bx, file_directory
    mov cx, MAX_ENTRIES
.find:
    cmp byte [bx + FILENAME_LEN], 0
    je .found
    add bx, FILENAME_LEN + 1
    loop .find

    mov si, no_space_msg
    call puts
    jmp .done

.found:
    push cx
    mov si, name_prompt
    call puts
    mov di, name_buffer
    mov cx, FILENAME_LEN
    call input_string

    mov si, name_buffer
    mov di, bx
    mov cx, FILENAME_LEN
.copy_name:
    lodsb
    or al, al
    jz .pad
    stosb
    loop .copy_name
    jmp .name_done
.pad:
    mov al, ' '
    rep stosb
.name_done:
    mov byte [bx + FILENAME_LEN], 1

    mov si, content_prompt
    call puts
    mov di, content_buffer
    mov cx, CONTENT_SIZE
    call input_string

    pop cx
    mov ax, MAX_ENTRIES
    sub ax, cx
    mov dx, CONTENT_SIZE
    mul dx
    mov si, content_buffer
    mov di, file_contents
    add di, ax
    mov cx, CONTENT_SIZE
    rep movsb

    mov si, created_msg
    call puts

.done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    call wait_confirm
    jmp file_system_main

read_file:
    push bx
    push cx
    push si
    push di

    call display_files
    or ax, ax
    jz .no_files

    mov si, select_prompt
    call puts
    call input_digit
    or ax, ax
    jz .exit

    dec ax
    mov dx, CONTENT_SIZE
    mul dx
    mov si, file_contents
    add si, ax
    mov di, read_buffer
    mov cx, CONTENT_SIZE
    rep movsb

    mov si, read_buffer
    call puts
    call nl
    jmp .exit

.no_files:
    mov si, no_files_msg
    call puts

.exit:
    pop di
    pop si
    pop cx
    pop bx
    call wait_confirm
    jmp file_system_main

delete_file:
    push bx
    push cx
    push si
    push di

    call display_files
    or ax, ax
    jz .no_files

    mov si, select_prompt
    call puts
    call input_digit
    or ax, ax
    jz .exit

    dec ax
    push ax
    mov dx, FILENAME_LEN + 1
    mul dx
    mov bx, file_directory
    add bx, ax
    mov byte [bx + FILENAME_LEN], 0
    mov di, bx
    mov cx, FILENAME_LEN
    xor al, al
    rep stosb

    pop ax
    mov dx, CONTENT_SIZE
    mul dx
    mov di, file_contents
    add di, ax
    mov cx, CONTENT_SIZE
    xor al, al
    rep stosb

    mov si, deleted_msg
    call puts
    jmp .exit

.no_files:
    mov si, no_files_msg
    call puts

.exit:
    pop di
    pop si
    pop cx
    pop bx
    call wait_confirm
    jmp file_system_main

wait_confirm:
    mov si, confirm_msg
    call nl
    call puts
    xor ah, ah
    int 0x16
    ret

display_files:
    push bx
    push cx
    push si

    mov si, files_list_msg
    call puts

    mov bx, file_directory
    mov cx, MAX_ENTRIES
    xor ax, ax
.loop:
    cmp byte [bx + FILENAME_LEN], 0
    je .next
    inc ax
    push ax
    add al, '0'
    call putc
    mov al, '.'
    call putc
    mov al, ' '
    call putc

    mov si, bx
    push cx
    mov cx, FILENAME_LEN
.print_name:
    lodsb
    cmp al, ' '
    je .space_done
    call putc
    loop .print_name
    jmp .printed
.space_done:
    add si, cx  ; skip remaining spaces
.printed:
    pop cx
    pop ax
    call nl

.next:
    add bx, FILENAME_LEN + 1
    loop .loop

    pop si
    pop cx
    pop bx
    ret

input_string:
    push ax
    push bx
    xor bx, bx
.loop:
    xor ah, ah
    int 0x16
    cmp al, 13
    je .done
    cmp al, 8
    je .bs
    cmp bx, cx
    je .loop
    stosb
    call putc
    inc bx
    jmp .loop
.bs:
    test bx, bx
    jz .loop
    dec di
    dec bx
    mov al, 8
    call putc
    mov al, ' '
    call putc
    mov al, 8
    call putc
    jmp .loop
.done:
    mov byte [di], 0
    call nl
    pop bx
    pop ax
    ret

input_digit:
    xor ah, ah
    int 0x16
    call putc
    call nl
    sub al, '0'
    mov ah, 0
    cmp ax, 1
    jb .invalid
    cmp ax, MAX_ENTRIES
    ja .invalid
    ret
.invalid:
    xor ax, ax
    ret