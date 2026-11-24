#Compile C sources for Cortex-M4 (just objects). Linking requires startup code and a linker script.
CC = arm-none-eabi-gcc
TARGET = firmware.elf
SRC_DIR = src
INC_DIR = inc
OBJ_DIR = obj
CFLAGS = -mcpu=cortex-m4 -mthumb -ffreestanding -O0 -g -Wall -Wextra -I$(INC_DIR)
LDFLAGS = -Tlinker.ld --specs=nosys.specs -nostartfiles

SOURCES = $(wildcard $(SRC_DIR)/*.c)
ASM_SOURCES = startup.s
OBJECTS = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SOURCES)) \
          $(patsubst %.s,$(OBJ_DIR)/%.o,$(ASM_SOURCES))

all: $(TARGET)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)/%.o: %.s
	mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET): $(OBJECTS)
	$(CC) $(LDFLAGS) $(OBJECTS) -o $(TARGET)

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all clean