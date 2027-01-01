CC      ?= gcc
CFLAGS  ?= -Wall -Wextra -O2
BUILD   := build
TARGETS := $(BUILD)/binary_search $(BUILD)/capslock_control

all: $(TARGETS)

$(BUILD)/%: src/%.c | $(BUILD)
	$(CC) $(CFLAGS) -o $@ $<

$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)

.PHONY: all clean
