score           dw 0
questions_left  dw 0
current_q       dw 0

; ---------------- QUIZ ENTRY ----------------
quiz_networking:
    mov word [score], 0
    mov word [questions_left], 10
    mov word [current_q], 0
    jmp quiz_loop_networking

quiz_programming:
    mov word [score], 0
    mov word [questions_left], 10
    mov word [current_q], 0
    jmp quiz_loop_programming

quiz_architecture:
    mov word [score], 0
    mov word [questions_left], 10
    mov word [current_q], 0
    jmp quiz_loop_architecture

; ---------------- QUIZ RESULTS ----------------
quiz_results:
    call cls
    mov si, msg_result
    call puts
    mov ax, [score]
    call print_dec_ax
    mov si, msg_outof
    call puts
    mov ax, 10
    call print_dec_ax
    call nl

    mov ax, [score]
    cmp ax, 10
    je .perfect
    cmp ax, 9
    je .pass
    jmp .fail

.perfect:
    mov si, msg_perfect
    call nl
    call puts
    jmp .ask
.pass:
    mov si, msg_pass
    call nl
    call puts
    jmp .ask
.fail:
    mov si, msg_fail
    call nl
    call puts

.ask:
    call nl
    mov si, msg_continue_quiz
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'Y'
    je quiz_menu
    cmp al, 'y'
    je quiz_menu
    jmp menu

; ---------------- NETWORKING QUIZ LOOP ----------------
quiz_loop_networking:
    mov ax, [current_q]
    cmp ax, 0
    je net_q1
    cmp ax, 1
    je net_q2
    cmp ax, 2
    je net_q3
    cmp ax, 3
    je net_q4
    cmp ax, 4
    je net_q5
    cmp ax, 5
    je net_q6
    cmp ax, 6
    je net_q7
    cmp ax, 7
    je net_q8
    cmp ax, 8
    je net_q9
    cmp ax, 9
    je net_q10
    jmp quiz_results

; ---------------- NETWORKING QUESTIONS ----------------
net_q1:
    call cls
    mov si, q_net1
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net1_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q2:
    call cls
    mov si, q_net2
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net2_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q3:
    call cls
    mov si, q_net3
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'E'
    je .correct
    cmp al, 'e'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net3_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q4:
    call cls
    mov si, q_net4
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net4_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q5:
    call cls
    mov si, q_net5
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net5_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q6:
    call cls
    mov si, q_net6
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net6_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q7:
    call cls
    mov si, q_net7
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net7_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q8:
    call cls
    mov si, q_net8
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net8_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q9:
    call cls
    mov si, q_net9
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net9_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

net_q10:
    call cls
    mov si, q_net10
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    call nl
    jmp .next_net
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_net10_answer
    call nl
    call puts
.next_net:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_networking
    jmp quiz_results

; ---------------- PROGRAMMING QUIZ LOOP ----------------
quiz_loop_programming:
    mov ax, [current_q]
    cmp ax, 0
    je prog_q1
    cmp ax, 1
    je prog_q2
    cmp ax, 2
    je prog_q3
    cmp ax, 3
    je prog_q4
    cmp ax, 4
    je prog_q5
    cmp ax, 5
    je prog_q6
    cmp ax, 6
    je prog_q7
    cmp ax, 7
    je prog_q8
    cmp ax, 8
    je prog_q9
    cmp ax, 9
    je prog_q10
    jmp quiz_results

prog_q1:
    call cls
    mov si, q_prog1
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog1_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q2:
    call cls
    mov si, q_prog2
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog2_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q3:
    call cls
    mov si, q_prog3
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog3_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q4:
    call cls
    mov si, q_prog4
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog4_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q5:
    call cls
    mov si, q_prog5
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog5_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q6:
    call cls
    mov si, q_prog6
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog6_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q7:
    call cls
    mov si, q_prog7
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog7_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q8:
    call cls
    mov si, q_prog8
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog8_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q9:
    call cls
    mov si, q_prog9
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog9_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

prog_q10:
    call cls
    mov si, q_prog10
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_prog
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_prog10_answer
    call nl
    call puts
.next_prog:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_programming
    jmp quiz_results

; ---------------- ARCHITECTURE QUIZ LOOP ----------------
quiz_loop_architecture:
    mov ax, [current_q]
    cmp ax, 0
    je arch_q1
    cmp ax, 1
    je arch_q2
    cmp ax, 2
    je arch_q3
    cmp ax, 3
    je arch_q4
    cmp ax, 4
    je arch_q5
    cmp ax, 5
    je arch_q6
    cmp ax, 6
    je arch_q7
    cmp ax, 7
    je arch_q8
    cmp ax, 8
    je arch_q9
    cmp ax, 9
    je arch_q10
    jmp quiz_results

arch_q1:
    call cls
    mov si, q_arch1
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch1_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q2:
    call cls
    mov si, q_arch2
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch2_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q3:
    call cls
    mov si, q_arch3
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'D'
    je .correct
    cmp al, 'd'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch3_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q4:
    call cls
    mov si, q_arch4
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch4_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q5:
    call cls
    mov si, q_arch5
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch5_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q6:
    call cls
    mov si, q_arch6
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'B'
    je .correct
    cmp al, 'b'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch6_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q7:
    call cls
    mov si, q_arch7
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch7_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q8:
    call cls
    mov si, q_arch8
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch8_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q9:
    call cls
    mov si, q_arch9
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'A'
    je .correct
    cmp al, 'a'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch9_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

arch_q10:
    call cls
    mov si, q_arch10
    call puts
    call nl
    mov si, msg_answer
    call nl
    call puts
    xor ah, ah
    int 0x16
    cmp al, 'C'
    je .correct
    cmp al, 'c'
    je .correct
    jmp .wrong
.correct:
    inc word [score]
    call nl
    mov si, msg_correct
    call puts
    jmp .next_arch
.wrong:
    call nl
    mov si, msg_wrong
    call puts
    call nl
    mov si, msg_arch10_answer
    call nl
    call puts
.next_arch:
    call nl
    mov si, msg_presskey
    call puts
    xor ah, ah
    int 0x16
    inc word [current_q]
    dec word [questions_left]
    cmp word [questions_left], 0
    jne quiz_loop_architecture
    jmp quiz_results

; ---------------- DATA ----------------
msg_result        db "Your score: ",0
msg_outof         db " out of ",0
msg_perfect       db "Perfect!",0
msg_pass          db "You passed lang!",0
msg_fail          db "Si Thomas Fuller (1732) ga ingon!!. 'Seeing Is Believing', kung unsa gani ang nakit-an nimo kalisud sa imong kinabuhi......... dawata nlang na kay imoha mana, lisod pod imong katapad mo aswat ana! ",0
msg_continue_quiz db "Do you want another quiz? (Y/N): ",0
msg_answer        db "Enter your answer (A/B/C/D): ",0
msg_correct       db "Correct!",0
msg_wrong         db "Wrong!",0
msg_presskey      db 13,10,"Press any key to continue...",0

; --- Networking Questions ---
q_net1          db "Networking Q1: What does IP stand for?",13,10,"A. Internet Protocol",13,10,"B. Internal Process",13,10,"C. Input Port",13,10,"D. Instant Program",0
msg_net1_answer db "Correct answer: A. Internet Protocol",0

q_net2          db "Networking Q2: Which OSI layer handles routing?",13,10,"A. Application",13,10,"B. Transport",13,10,"C. Network",13,10,"D. Physical",0
msg_net2_answer db "Correct answer: C. Network",0

q_net3          db "Networking Q3: Ano pa ang mas masakit sa BACKPAIN?",13,10,"A. Heartbreak",13,10,"B. Pina-asa",13,10,"C. Pinagpalit",13,10,"D. Hangaang Friends lang",13,10,"E. All of the above",0
msg_net3_answer db "Correct answer: E. All of the above",0

q_net4          db "Networking Q4: Which layer of the OSI model is responsible for routing packets?",13,10,"A. Data Link",13,10,"B. Network",13,10,"C. Transport",13,10,"D. Presentation",0
msg_net4_answer db "Correct answer: B. Network",0

q_net5          db "Networking Q5: What do you call to the tool used for crimping cables?",13,10,"A. Cable Stripper",13,10,"B. Hammer",13,10,"C. Crimping Tool",13,10,"D. Stapler",0
msg_net5_answer db "Correct answer: C. Crimping Tool",0

q_net6          db "Networking Q6: Which layer of the OSI model is responsible for routing packets?",13,10,"A. Data Link",13,10,"B. Network",13,10,"C. Transport",13,10,"D. Presentation",0
msg_net6_answer db "Correct answer: B. Network",0

q_net7          db "Networking Q7: What does HTTPS stands for?",13,10,"A. HyperText Transfer Protocol Secure",13,10,"B. HyperText Transfer Protocol Speed",13,10,"C. HyperText Transmission Protocol Secure",13,10,"D. HyperText Transmission Protocol Speed",0
msg_net7_answer db "Correct answer: A. HyperText Transfer Protocol Secure",0

q_net8          db "Networking Q8: What is the purpose of a cable tester?",13,10,"A. To test the speed of the network",13,10,"B. To test the connectivity of the network",13,10,"C. To test the security of the network",13,10,"D. To identify the type of cable used in a network",0
msg_net8_answer db "Correct answer: B. To test the connectivity of the network",0

q_net9          db "Networking Q9: Which Tool usd to strip the insulation from ethernet cables?",13,10,"A. Cable crimper",13,10,"B. Cable Stripper",13,10,"C. Punch down tool",13,10,"D. Wire cutter",0
msg_net9_answer db "Correct answer: B. Cable Stripper",0

q_net10          db "Networking Q10: What is the common type of cable used for ethernet connections ?",13,10,"A. Coaxial Cable",13,10,"B. Twisted Pair cable",13,10,"C. Fiber optic cable",13,10,"D. USB cable",0
msg_net10_answer db "Correct answer: B. Twisted Pair cable",0

; --- Programming Questions ---
q_prog1          db "Programming Q1: In JavaScript, which keyword is used to declare a variable that cannot be changed?",13,10,"A. var",13,10,"B. let",13,10,"C. const",13,10,"D. fixed",0
msg_prog1_answer db "Correct answer: C. const",0

q_prog2          db "Programming Q2: Python keyword for function?",13,10,"A. def",13,10,"B. func",13,10,"C. function",13,10,"D. lambda",0
msg_prog2_answer db "Correct answer: A. def",0

q_prog3          db "Programming Q3: What does HTML stands for?",13,10,"A. HyperText Markup Language",13,10,"B. HighText Machine Language",13,10,"C. Hyperlinking Textual Method Language",13,10,"D. Home Tool Markup Language",0
msg_prog3_answer db "Correct answer: A. HyperText Markup Language",0

q_prog4          db "Programming Q4: What is the term for a variable taht is defined within a function and can only a be accessed within that function?",13,10,"A. Global Variable",13,10,"B. Local Variable ",13,10,"C. Static Variable ",13,10,"D. Constant Variable",0
msg_prog4_answer db "Correct answer: B. Local Variable",0

q_prog5          db "Programming Q5: What is the purpose of 'if-else' statement?",13,10,"A. To loop through a block of code",13,10,"B. To declare a new variable",13,10,"C. To make a new decision based on a condition",13,10,"D. To define a function",0
msg_prog5_answer db "Correct answer: C. To make a decision based on a condition",0

q_prog6          db "Programming Q6: What is the term of a function that calls itself repeatedly until it reaches a base case?",13,10,"A. Iteration",13,10,"B. Recursion",13,10,"C. Encapsulation",13,10,"D. Polymorphism",0
msg_prog6_answer db "Correct answer: B. Recursion",0

q_prog7          db "Programming Q7: What is the purpose of the 'for' loop in programming?",13,10,"A. To make a decision based on a condition",13,10,"B. To declare a new variable",13,10,"C. To repeat a block of code for a specified number of iterations",13,10,"D. To define a function",0
msg_prog7_answer db "Correct answer: C. To repeat a block of code for a specified number of iterations",0

q_prog8          db "Programming Q8: What is the term for a data structure taht follows the Last-In-First-Out(LIFO) principle?",13,10,"A. Queque",13,10,"B. Stack",13,10,"C. Array",13,10,"D. Linked List",0
msg_prog8_answer db "Correct answer: B. Stack",0

q_prog9          db "Programming Q9: What is the purpose of the 'return' statement in a funtion?",13,10,"A. To exit the function without returning a value",13,10,"B. To return a value from the function",13,10,"C. To call anonther function",13,10,"D.  To declare a new variable",0
msg_prog9_answer db "Correct answer: B. To return a value from the function",0

q_prog10          db "Programming Q10: What is the term for a data structure that stores a collection of unique elements?",13,10,"A. Array",13,10,"B. Linked List",13,10,"C. Set",13,10,"D. Dictionary",0
msg_prog10_answer db "Correct answer: C. Set",0

; --- Architecture Questions ---
q_arch1          db "Architecture Q1: What is the CPU's main unit?",13,10,\
                  "A. GPU",13,10,\
                  "B. RAM",13,10,\
                  "C. ALU",13,10,\
                  "D. SSD",0
msg_arch1_answer db "Correct answer: C. ALU",0

q_arch2          db "Architecture Q2: Cache memory is...",13,10,\
                  "A. Faster than RAM",13,10,\
                  "B. Slower than disk",13,10,\
                  "C. Same as ROM",13,10,\
                  "D. External storage",0
msg_arch2_answer db "Correct answer: A. Faster than RAM",0

q_arch3          db "Architecture Q3: Which of the following is a non volatile memory",13,10,\
                  "A. RAM",13,10,\
                  "B. Cache",13,10,\
                  "C. Register",13,10,\
                  "D. ROM",0
msg_arch3_answer db "Correct answer: D. ROM",0

q_arch4          db "Architecture Q4: What type of memory that losses its data when the power is turned off?",13,10,\
                  "A. ROM(Read-only memory)",13,10,\
                  "B. RAM(Random-access memory)",13,10,\
                  "C. EPROM(Erasable Programmable Read only memory)",13,10,\
                  "D. Flash memory",0
msg_arch4_answer db "Correct answer: B.RAM(Random-access memory)",0

q_arch5          db "Architecture Q5: What is the purpose of the control unit in a CPU?",13,10,\
                  "A. To execute arithmetic and logical operations",13,10,\
                  "B. To manage data transfer between components",13,10,\
                  "C. To control the flow of instructions",13,10,\
                  "D. To provide power to components",0
msg_arch5_answer db "Correct answer: C. To control the flow of instructions",0

q_arch6          db "Architecture Q6: What type of bus that traansfer data between components",13,10,\
                  "A. Address bus",13,10,\
                  "B. Data bus",13,10,\
                  "C. Control bus",13,10,\
                  "D. Power bus",0
msg_arch6_answer db "Correct answer: B. Data bus",0

q_arch7          db "Architecture Q7: What is the term for the process of retrieving instructions and data from memory?",13,10,\
                  "A. Fetch",13,10,\
                  "B. Decode",13,10,\
                  "C. Execute",13,10,\
                  "D. Store",0
msg_arch7_answer db "Correct answer: A. Fetch",0

q_arch8          db "Architecture Q8: What is the purpoe of th Arithmetic Logic Unit(ALU)?",13,10,\
                  "A. To mange data transfer between components",13,10,\
                  "B. To control the flow of instructions",13,10,\
                  "C. To execute arithmetic and logical operations",13,10,\
                  "D. To provode power to components",0
msg_arch8_answer db "Correct answer: C. To execute arithmetic and logical operations",0

q_arch9          db "Architecture Q9: What is the type of cache memory that is built into a CPU?",13,10,\
                  "A. L1 Cache ",13,10,\
                  "B. L2 Cache",13,10,\
                  "C. L3 Cache",13,10,\
                  "D. Main memory",0
msg_arch9_answer db "Correct answer: A. L1 Cache",0

q_arch10          db "Architecture Q10: What is the type of memory that is used to store frequently accessed data?",13,10,\
                  "A. RAM",13,10,\
                  "B. ROM",13,10,\
                  "C. Cache Memory",13,10,\
                  "D. Virtual Memory",0
msg_arch10_answer db "Correct answer: C. Cache Memory",0


