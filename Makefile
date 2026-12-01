CC ?= cc
AR ?= ar

CPPFLAGS += -Iinclude
CFLAGS ?= -std=c11 -Wall -Wextra -Wpedantic -g

BUILD_DIR := build
APUE_LIB := $(BUILD_DIR)/libapue.a
SOURCES := $(shell find exercises -type f -name '*.c' 2>/dev/null)
PROGRAMS := $(patsubst exercises/%.c,$(BUILD_DIR)/%,$(SOURCES))

.PHONY: all clean list run

all: $(PROGRAMS)

$(APUE_LIB): lib/libapue.c include/apue.h
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $(BUILD_DIR)/libapue.o
	$(AR) rcs $@ $(BUILD_DIR)/libapue.o

$(BUILD_DIR)/%: exercises/%.c $(APUE_LIB) include/apue.h
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) $< $(APUE_LIB) $(LDFLAGS) $(LDLIBS) -o $@

list:
	@printf '%s\n' $(PROGRAMS)

run:
	@test -n "$(PROGRAM)" || { echo "Usage: make run PROGRAM=chapter/program [ARGS='...']"; exit 2; }
	@$(MAKE) --no-print-directory $(BUILD_DIR)/$(PROGRAM)
	@$(BUILD_DIR)/$(PROGRAM) $(ARGS)

clean:
	rm -rf $(BUILD_DIR)
