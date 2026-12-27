NASM    ?= nasm
CC      ?= gcc
OBJDUMP ?= objdump

NASMFLAGS_WIN64 = -f win64
NASMFLAGS_ELF64 = -f elf64
BUILD_DIR       = build

# По умолчанию win64 (Windows x64, как в материалах пары 4)
# Для Linux/macOS можно переопределить: make FORMAT=elf64
FORMAT ?= win64

ifeq ($(FORMAT),win64)
	NASMFLAGS = $(NASMFLAGS_WIN64)
	EXT = .exe
else
	NASMFLAGS = $(NASMFLAGS_ELF64)
	EXT =
endif

.PHONY: all run disasm clean

all: $(BUILD_DIR)/prac04$(EXT) $(BUILD_DIR)/gorn04$(EXT)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/%.o: src/%.asm | $(BUILD_DIR)
	$(NASM) $(NASMFLAGS) $< -o $@

$(BUILD_DIR)/prac04$(EXT): $(BUILD_DIR)/prac04.o
	$(CC) $< -o $@

$(BUILD_DIR)/gorn04$(EXT): $(BUILD_DIR)/gorn04.o
	$(CC) $< -o $@

run: all
	@echo "=== prac04 ==="
	./$(BUILD_DIR)/prac04$(EXT)
	@echo "=== gorn04 ==="
	./$(BUILD_DIR)/gorn04$(EXT)

disasm: all
	@echo "=== objdump prac04.o ==="
	$(OBJDUMP) -d -M intel $(BUILD_DIR)/prac04.o
	@echo "=== objdump gorn04.o ==="
	$(OBJDUMP) -d -M intel $(BUILD_DIR)/gorn04.o

clean:
	rm -rf $(BUILD_DIR)
