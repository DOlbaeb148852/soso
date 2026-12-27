; Домашнее задание (Пара 4): Схема Горнера
; Задача 1: Вычислить квадратный трёхчлен a*x^2 + b*x + c по схеме Горнера:
;           ((a * x + b) * x + c)
; Задача 2: Указать применённые команды и режимы адресации под каждый операнд.
;
; Проверка вручную для a=2, b=3, c=4, x=5:
;   ((2 * 5 + 3) * 5 + 4) = (13 * 5 + 4) = 65 + 4 = 69
;
; Сборка (Windows x64):
;   nasm -f win64 src/gorn04.asm -o build/gorn04.o
;   gcc build/gorn04.o -o build/gorn04.exe
;   ./build/gorn04.exe

global main
extern printf

section .data
    ; Коэффициенты и аргумент — QWORD (64 бита)
    a   dq 2
    b   dq 3
    c   dq 4
    x   dq 5
    res dq 0

    fmt_horner db "Horner: ((%lld*%lld + %lld)*%lld + %lld) = %lld", 0x0A, 0

section .text
main:
    push rbp
    mov rbp, rsp
    sub rsp, 64                 ; теневое пространство (32 байта) + стек под доп. аргументы printf (с выравниванием по 16 байт)

    ; --- Вычисление ((a * x + b) * x + c) ---
    mov rax, [rel a]            ; прямая адресация [rel a] -> регистр RAX: RAX = a (2)
    mov rbx, [rel x]            ; прямая адресация [rel x] -> регистр RBX: RBX = x (5)
    imul rax, rbx               ; регистровая адресация: RAX = a * x (2 * 5 = 10)
    add rax, [rel b]            ; прямая адресация [rel b]: RAX = a*x + b (10 + 3 = 13)
    imul rax, rbx               ; регистровая адресация: RAX = (a*x + b) * x (13 * 5 = 65)
    add rax, [rel c]            ; прямая адресация [rel c]: RAX = ((a*x + b)*x + c) (65 + 4 = 69)
    mov [rel res], rax          ; прямая адресация [rel res]: сохраняем 69 в память

    ; Вывод результата через printf
    lea rcx, [rel fmt_horner]   ; 1-й аргумент: указатель на форматную строку
    mov rdx, [rel a]            ; 2-й аргумент: a
    mov r8,  [rel x]            ; 3-й аргумент: x
    mov r9,  [rel b]            ; 4-й аргумент: b
    mov [rsp+32], rbx           ; 5-й аргумент (адресация со смещением [rsp+32]): x
    mov r10, [rel c]
    mov [rsp+40], r10           ; 6-й аргумент ([rsp+40]): c
    mov [rsp+48], rax           ; 7-й аргумент ([rsp+48]): res (69)
    xor eax, eax                ; непосредственное/регистровое обнуление (xor reg, reg)
    call printf

    xor eax, eax                ; код возврата 0
    add rsp, 64
    pop rbp
    ret
