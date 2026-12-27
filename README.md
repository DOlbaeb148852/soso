# Пара 4 — Команды и адресация x86/x64 (NASM)

Практика и домашнее задание по теме: команды пересылки (`mov`), арифметики (`add`, `sub`, `imul`), логики/сдвигов, размеры операндов (`BYTE`–`QWORD`) и шесть режимов адресации.

## Структура репозитория

```text
arch-lab-04/
├── README.md
├── Makefile
├── .gitignore
├── docs/
│   └── addressing_breakdown.md  # Подробный разбор команд и режимов адресации
└── src/
    ├── prac04.asm               # Практика: (a+b)*(c-d) и сумма массива dword
    └── gorn04.asm               # ДЗ: схема Горнера ((a*x+b)*x+c)
```

## Сборка и запуск

По умолчанию `Makefile` настроен под `win64`:

```bash
make all       # сборка prac04.exe и gorn04.exe
make run       # запуск обеих программ
make disasm    # дизассемблирование объектных файлов (Intel-синтаксис)
```

Ожидаемый вывод:
- `prac04.exe`:
  - `(a+b)*(c-d) = (3+5)*(9-2) = 56`
  - `sum[2,4,6,8] = 20`
- `gorn04.exe`:
  - `Horner: ((2*5 + 3)*5 + 4) = 69`

## Публикация в GitHub

```bash
git init
git add .
git commit -m "feat: add lab 04 instructions, addressing modes, and Horner scheme"
git branch -M main
git remote add origin <URL_ВАШЕГО_РЕПОЗИТОРИЯ>
git push -u origin main
```
