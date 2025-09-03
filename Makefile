# Makefile for Simple C Application
# Compatible with GCC and Clang

# Compiler settings
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2
DEBUG_FLAGS = -g -DDEBUG
TARGET = hello-world
SOURCE = main.c

# Default target
all: $(TARGET)

# Build the application
$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

# Debug build
debug: CFLAGS += $(DEBUG_FLAGS)
debug: $(TARGET)

# Clean build artifacts
clean:
	rm -f $(TARGET) *.o

# Run the application
run: $(TARGET)
	./$(TARGET)

# Run with arguments
run-with-name: $(TARGET)
	./$(TARGET) "Konflux User"

# Install (copy to /usr/local/bin)
install: $(TARGET)
	sudo cp $(TARGET) /usr/local/bin/

# Uninstall
uninstall:
	sudo rm -f /usr/local/bin/$(TARGET)

# Static analysis with clang (if available)
analyze:
	clang --analyze $(SOURCE)

# Format code (if clang-format is available)
format:
	clang-format -i $(SOURCE)

# Build with different compilers
gcc: CC = gcc
gcc: $(TARGET)

clang: CC = clang  
clang: $(TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Build the application (default)"
	@echo "  debug     - Build with debug flags"
	@echo "  clean     - Remove build artifacts"
	@echo "  run       - Build and run the application"
	@echo "  run-with-name - Run with a sample argument"
	@echo "  install   - Install to /usr/local/bin"
	@echo "  uninstall - Remove from /usr/local/bin"
	@echo "  analyze   - Run static analysis with clang"
	@echo "  format    - Format code with clang-format"
	@echo "  gcc       - Build specifically with GCC"
	@echo "  clang     - Build specifically with Clang"
	@echo "  help      - Show this help"

# Declare phony targets
.PHONY: all debug clean run run-with-name install uninstall analyze format gcc clang help
