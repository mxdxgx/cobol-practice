COBC ?= cobc
COBFLAGS ?= -g -ftraceall -O0
CFLAGS ?= -g -O0

SOURCE := src/main.cob
GENERATED_DIR := build/generated
BIN_DIR := build/bin
PROGRAM := $(BIN_DIR)/main
GENERATED := $(GENERATED_DIR)/main.c
HEADERS := $(GENERATED).h $(GENERATED).l.h
COPYBOOKS := $(shell find copybooks -type f ! -name .gitkeep)

.DEFAULT_GOAL := all
.PHONY: all run clean
.DELETE_ON_ERROR:

all: $(PROGRAM)

# Grouped outputs require GNU Make 4.3 or newer.
$(GENERATED) $(HEADERS) &: $(SOURCE) $(COPYBOOKS) Makefile | $(GENERATED_DIR)
	$(COBC) -C -x $(COBFLAGS) -I "$(abspath copybooks)" -o "$(GENERATED)" "$(abspath $(SOURCE))"

$(PROGRAM): $(GENERATED) $(HEADERS) Makefile | $(BIN_DIR)
	$(COBC) -x $(CFLAGS) -o "$@" "$(GENERATED)"

$(GENERATED_DIR) $(BIN_DIR):
	mkdir -p "$@"

run: $(PROGRAM)
	./$(PROGRAM)

clean:
	$(RM) -r build
