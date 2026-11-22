#Compile C sources for Cortex-M4 (just objects). Linking requires startup code and a linker script.
CC = arm-none-eabi-gcc
SRC_DIR = src
INC_DIR = inc
OBJ_DIR = obj
CFLAGS = -mcpu=cortex-m4 -mthumb -ffreestanding -O0 -g -Wall -Wextra -I$(INC_DIR)

SOURCES = $(wildcard $(SRC_DIR)/*.c)
OBJECTS = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SOURCES))

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

all: $(OBJECTS)

clean:
	rm -f $(OBJECTS) firmware.elf

.PHONY: all clean