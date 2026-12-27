; Практика (Пара 4): Команды и адресация
; Задачи:
;   1) Вычислить (a + b) * (c - d) по данным dq из секции .data (ожидается 56)
;   2) Посчитать сумму массива dword [2, 4, 6, 8] через базово-индексную адресацию [rbx + rsi*4] (ожидается 20)
;
; Сборка (Windows x64):
;   nasm -f win64 src/prac04.asm -o build/prac04.o
;   gcc build/prac04.o -o build/prac04.exe
;   ./build/prac04.exe

global main
extern printf

section .data
    ; Операнды выражения — QWORD (64 бита)
    a   dq 3
    b   dq 5
    c   dq 9
    d   dq 2
    res dq 0

    ; Массив и его длина — DWORD (32 бита)
    arr dd 2, 4, 6, 8
    n   dd 4

    fmt_expr db "(a+b)*(c-d) = (%lld+%lld)*(%lld-%lld) = %lld", 0x0A, 0
    fmt_arr  db "sum[2,4,6,8] = %u", 0x0A, 0

section .text
main:
    push rbp
    mov rbp, rsp
    sub rsp, 48                 ; теневое пространство (32 байта) + выравнивание стека по 16 байт + место под 5-й аргумент printf

    ; --- Этап 2: Вычисление (a + b) * (c - d) ---
    mov rax, [rel a]            ; прямая (RIP-относительная) адресация: RAX = a (3)
    add rax, [rel b]            ; прямая адресация: RAX = a + b (8)
    mov rbx, [rel c]            ; прямая адресация: RBX = c (9)
    sub rbx, [rel d]            ; прямая адресация: RBX = c - d (7)
    imul rax, rbx               ; регистровая адресация: RAX = 8 * 7 = 56
    mov [rel res], rax          ; прямая адресация: сохраняем результат в память

    ; Вывод результата выражения (Win64 ABI: RCX, RDX, R8, R9, 5-й+ в стек)
    lea rcx, [rel fmt_expr]     ; 1-й аргумент: форматная строка
    mov rdx, [rel a]            ; 2-й аргумент: a
    mov r8,  [rel b]            ; 3-й аргумент: b
    mov r9,  [rel c]            ; 4-й аргумент: c
    mov r10, [rel d]
    mov [rsp+32], r10           ; 5-й аргумент (со смещением от RSP): d
    mov [rsp+40], rax           ; 6-й аргумент (со смещением от RSP): res
    xor eax, eax
    call printf

    ; --- Этап 3: Сумма массива dword через базово-индексную адресацию ---
    lea rbx, [rel arr]          ; база массива (RBX = &arr[0])
    xor esi, esi                ; индекс i = 0 (обнуляет и верхние 32 бита RSI)
    xor eax, eax                ; аккумулятор суммы sum = 0

.loop:
    add eax, [rbx + rsi*4]      ; базово-индексная адресация с масштабом 4 (sizeof(dword))
    inc esi                     ; i++
    cmp esi, [rel n]            ; сравниваем i с n (4)
    jb .loop                    ; переход, если i < n (беззнаковый)

    ; Вывод суммы массива
    lea rcx, [rel fmt_arr]      ; 1-й аргумент: форматная строка
    mov edx, eax                ; 2-й аргумент: sum (20)
    xor eax, eax
    call printf

    xor eax, eax                ; return 0
    add rsp, 48
    pop rbp
    ret
