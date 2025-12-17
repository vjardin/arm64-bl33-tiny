# Minimal BL33 Stub Makefile
#
# Cross-compilation: set CROSS_COMPILE environment variable
# Example: make CROSS_COMPILE=aarch64-linux-gnu-

CROSS_COMPILE ?= aarch64-linux-gnu-

AS      := $(CROSS_COMPILE)as
LD      := $(CROSS_COMPILE)ld
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE    := $(CROSS_COMPILE)size

TARGET  := bl33_stub
LDSCRIPT := bl33.ld

.PHONY: all clean test

all: $(TARGET).bin

$(TARGET).o: $(TARGET).S
	$(AS) -o $@ $<

$(TARGET).elf: $(TARGET).o $(LDSCRIPT)
	$(LD) -T $(LDSCRIPT) -o $@ $(TARGET).o

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@

test: $(TARGET).bin
	@echo "=== Build check ==="
	@ls -la $(TARGET).bin
	@echo "Expected: ~32 bytes"
	@size=$$(stat -c%s $(TARGET).bin); \
	if [ $$size -le 64 ]; then \
		echo "OK: Size is $$size bytes"; \
	else \
		echo "WARNING: Size is $$size bytes (larger than expected)"; \
	fi

clean:
	rm -f $(TARGET).o $(TARGET).elf $(TARGET).bin
