section .data
    prompt_n     db "Введите количество чисел: ", 0
    prompt_nums  db "Введите числа: ", 0
    res_msg      db "Результат: ", 0
    fmt_int      db " %d", 0           ; Пробел перед %d критически важен
    fmt_out      db "%d ", 0
    fmt_nl       db 10, 0
 
section .bss
    n           resd 1
    current     resd 1
    results     resd 100    ; Храним до 100 найденных чисел
    res_count   resd 1
 
section .text
    global main
    extern printf, scanf, fflush
 
main:
    push rbp
    mov rbp, rsp
    sub rsp, 16
 
    ; 1. Ввод количества N
    lea rdi, [rel prompt_n]
    xor eax, eax
    call printf
    call flush_stdout
 
    lea rdi, [rel fmt_int]
    lea rsi, [rel n]
    xor eax, eax
    call scanf
 
    ; 2. Ввод самих чисел
    lea rdi, [rel prompt_nums]
    xor eax, eax
    call printf
    call flush_stdout
 
    mov dword [rel res_count], 0
    mov r12d, [rel n]
 
.input_loop:
    cmp r12d, 0
    jle .print_all
 
    lea rdi, [rel fmt_int]
    lea rsi, [rel current]
    xor eax, eax
    call scanf
 
    mov eax, [rel current]
    call check_one_type
    
    test al, al
    jz .next_iter
 
    ; Сохраняем в массив
    mov eax, [rel current]
    mov edx, [rel res_count]
    lea rdi, [rel results]
    mov [rdi + rdx*4], eax
    inc dword [rel res_count]
 
.next_iter:
    dec r12d
    jmp .input_loop
 
.print_all:
    ; 3. Вывод результата строго в конце
    lea rdi, [rel res_msg]
    xor eax, eax
    call printf
 
    mov r12d, 0
.output_loop:
    mov edx, [rel res_count]
    cmp r12d, edx
    je .exit_final
 
    lea rdi, [rel fmt_out]
    lea rsi, [rel results]
    mov esi, [rsi + r12*4]
    xor eax, eax
    call printf
    
    inc r12d
    jmp .output_loop
 
.exit_final:
    lea rdi, [rel fmt_nl]
    xor eax, eax
    call printf
 
    add rsp, 16
    pop rbp
    ret
 
; --- Очистка буфера stdout ---
flush_stdout:
    xor rdi, rdi
    call fflush
    ret
 
; --- Логика проверки (oneType) ---
check_one_type:
    ; abs(eax)
    cdq
    xor eax, edx
    sub eax, edx
    
    cmp eax, 10
    jl .ret_false
 
    mov r8d, eax
    mov ebx, 10
    xor rdx, rdx
    div ebx                 ; eax = n/10, edx = цифра
    
    mov r9d, edx            ; r9d = эталон
    mov r8d, eax            ; r8d = остаток
 
.check_digits:
    test r8d, r8d
    jz .ret_true
    mov eax, r8d
    xor rdx, rdx
    div ebx
    mov r8d, eax
    cmp edx, r9d
    jne .ret_false
    jmp .check_digits
 
.ret_true:
    mov al, 1
    ret
.ret_false:
    xor al, al
    ret
 
section .note.GNU-stack noalloc noexec nowrite progbits