CC           = arm-none-eabi-gcc
GDB          = arm-none-eabi-gdb
QEMU         = qemu-system-arm
DUMP		 = arm-none-eabi-objdump
QEMU_MACH    = mps2-an385
LED_ADDR     = 0x40028000

BUILD_DIR    = build
TARGET       = $(BUILD_DIR)/rtos.elf
DUMP_FILE    = $(BUILD_DIR)/rtos.dump

CFLAGS       = -mcpu=cortex-m3 -mthumb -ffreestanding -O0 -g -Wall -I. -Isrc
LDFLAGS      = -T linker.ld -nostartfiles -nostdlib
SRC_FILES    = $(shell find src -type f -name '*.c' 2>/dev/null)
SRCS         = startup.c $(SRC_FILES)
OBJS         = $(patsubst %.c,$(BUILD_DIR)/%.o,$(SRCS))
DEPS         = $(OBJS:.o=.d)

all: $(TARGET) $(DUMP_FILE) cat

$(TARGET): $(OBJS) linker.ld
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(LDFLAGS) $(OBJS) -o $@

$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

-include $(DEPS)

disas: $(DUMP_FILE)

$(DUMP_FILE): $(TARGET)
	@mkdir -p $(dir $@)
	$(DUMP) -d -S -l -M force-thumb $(TARGET) > $(DUMP_FILE)

run: $(TARGET)
	$(QEMU) -M $(QEMU_MACH) -nographic -kernel $(TARGET)

cat:
	@mkdir -p $(BUILD_DIR)
	@find . \( -path './$(BUILD_DIR)' -o -path './.git' \) -prune -o -type f \( -name '*.c' -o -name '*.h' \) -print | sort | while IFS= read -r f; do \
		printf '// === %s ===\n' "$$f"; \
		cat "$$f"; \
		printf '\n'; \
	done > $(BUILD_DIR)/all_sources.c

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all disas run cat clean