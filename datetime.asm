; datetime.asm - 12-HOUR FORMAT VERSION
; Date: MM-DD-YY
; Time: HH:MM:SS (12-hour with leading zero, no AM/PM)

datetime_menu:
    call cls
    mov si, dt_header
    call puts
    call show_datetime

.keyloop:
    call wait_key
    cmp al, '0'
    je .back
    cmp al, 'r'
    je .refresh
    cmp al, 'R'
    je .refresh
    jmp .keyloop

.refresh:
    call cls
    mov si, dt_header
    call puts
    call show_datetime
    jmp .keyloop

.back:
    ret

show_datetime:
    call read_rtc

    mov si, dt_date_label
    call puts

    ; Month MM
    mov al, [month]
    call print_two_digits_bcd

    mov al, '-'
    call putc

    ; Day DD
    mov al, [day]
    call print_two_digits_bcd

    mov al, '-'
    call putc

    ; Year YY
    mov al, [year]
    call print_two_digits_bcd

    call nl

    mov si, dt_time_label
    call puts

    ; === 12-HOUR FORMAT CONVERSION ===
    mov al, [hour]              ; BCD hour from RTC (0x00 - 0x23)
    call bcd_to_bin             ; Convert to binary: AL = 0-23
    mov bl, al                  ; Save binary hour in BL

    cmp bl, 0
    jne .not_midnight
    mov bl, 12                  ; 00:xx → 12:xx (midnight)
.not_midnight:
    cmp bl, 12
    jbe .print_12hour
    sub bl, 12                  ; 13-23 → 1-11
.print_12hour:
    mov al, bl                  ; AL now holds 1-12 in binary
    call print_two_digits_decimal  ; Print with leading zero (01-12)

    mov al, ':'
    call putc

    ; Minutes
    mov al, [minute]
    call print_two_digits_bcd

    mov al, ':'
    call putc

    ; Seconds
    mov al, [second]
    call print_two_digits_bcd

    call nl
    call nl
    ret

read_rtc:
    ; Wait for update-in-progress
.wait_uip:
    mov al, 0x0A
    out 0x70, al
    in al, 0x71
    test al, 0x80
    jnz .wait_uip

    mov al, 0x00        ; seconds
    out 0x70, al
    in al, 0x71
    mov [second], al

    mov al, 0x02        ; minutes
    out 0x70, al
    in al, 0x71
    mov [minute], al

    mov al, 0x04        ; hours (24h)
    out 0x70, al
    in al, 0x71
    mov [hour], al

    mov al, 0x07        ; day
    out 0x70, al
    in al, 0x71
    mov [day], al

    mov al, 0x08        ; month
    out 0x70, al
    in al, 0x71
    mov [month], al

    mov al, 0x09        ; year (00-99)
    out 0x70, al
    in al, 0x71
    mov [year], al

    ret

; BCD → Binary (AL in = BCD, AL out = binary)
bcd_to_bin:
    push ax
    mov ah, al
    shr ah, 4
    and al, 0x0F
    mov bl, 10
    mul bl
    add al, ah
    pop ax
    ret

; Print BCD byte as two digits (e.g. 0x29 → "29")
print_two_digits_bcd:
    push ax
    mov ah, al
    shr al, 4
    add al, '0'
    call putc
    mov al, ah
    and al, 0x0F
    add al, '0'
    call putc
    pop ax
    ret

; Print binary value in AL (0-12) as two digits with leading zero
print_two_digits_decimal:
    push ax
    mov ah, 0
    mov bl, 10
    div bl              ; AL = tens, AH = units
    add al, '0'
    add ah, '0'

    ; Force leading zero if tens digit is 0
    cmp al, '0'
    jne .print_tens
    mov al, '0'
.print_tens:
    call putc
    mov al, ah
    call putc
    pop ax
    ret

; Strings
dt_header:
    db 13,10,"============================",13,10
    db "     CURRENT DATE & TIME     ",13,10
    db "============================",13,10
    db "(Press 'r' to refresh, '0' to go back)",13,10,10,0

dt_date_label: db "Date: ",0
dt_time_label: db "Time: ",0

; RTC storage (BCD values)
second  db 0
minute  db 0
hour    db 0    ; 24-hour BCD
day     db 0
month   db 0
year    db 0    ; 00-99 BCD