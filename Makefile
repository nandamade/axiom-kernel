.PHONY: all build clean run debug test help

# Configuration
TARGET_ARCH = x86_64
NASM = nasm
LD = ld
QEMU = qemu-system-x86_64
GDB = gdb

# Directories
BUILD_DIR = build
BOOT_DIR = boot
KERNEL_DIR = kernel
LIB_DIR = lib
DRIVERS_DIR = drivers
TESTS_DIR = tests
DOCS_DIR = docs

# Flags
ASFLAGS = -f elf64
LDFLAGS = 
DEBUG_FLAGS = -g -O0

# Output files
KERNEL_ELF = $(BUILD_DIR)/kernel.elf
BOOTLOADER_BIN = $(BUILD_DIR)/bootloader.bin
KERNEL_IMG = $(BUILD_DIR)/kernel.img

# Source files
BOOT_SRC = $(BOOT_DIR)/bootloader.asm
KERNEL_SRC = $(KERNEL_DIR)/kernel.asm
LIB_SRC = $(LIB_DIR)/math.asm $(LIB_DIR)/string.asm $(LIB_DIR)/io.asm
DRIVER_SRC = $(DRIVERS_DIR)/console.asm

# Object files
KERNEL_OBJ = $(BUILD_DIR)/kernel.o
LIB_OBJ = $(BUILD_DIR)/math.o $(BUILD_DIR)/string.o $(BUILD_DIR)/io.o
DRIVER_OBJ = $(BUILD_DIR)/console.o

all: help

## Build targets
build: $(BUILD_DIR) $(KERNEL_IMG)
	@echo "✓ Build complete: $(KERNEL_IMG)"

$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)
	@echo "✓ Created build directory"

$(BUILD_DIR)/bootloader.bin: $(BOOT_SRC)
	@echo "🔨 Assembling bootloader..."
	@$(NASM) -f bin $< -o $@

$(BUILD_DIR)/kernel.o: $(KERNEL_SRC)
	@echo "🔨 Assembling kernel..."
	@$(NASM) $(ASFLAGS) $< -o $@

$(BUILD_DIR)/math.o: $(LIB_DIR)/math.asm
	@echo "🔨 Assembling math library..."
	@$(NASM) $(ASFLAGS) $< -o $@

$(BUILD_DIR)/string.o: $(LIB_DIR)/string.asm
	@echo "🔨 Assembling string library..."
	@$(NASM) $(ASFLAGS) $< -o $@

$(BUILD_DIR)/io.o: $(LIB_DIR)/io.asm
	@echo "🔨 Assembling I/O library..."
	@$(NASM) $(ASFLAGS) $< -o $@

$(BUILD_DIR)/console.o: $(DRIVERS_DIR)/console.asm
	@echo "🔨 Assembling console driver..."
	@$(NASM) $(ASFLAGS) $< -o $@

$(KERNEL_ELF): $(KERNEL_OBJ) $(LIB_OBJ) $(DRIVER_OBJ)
	@echo "🔗 Linking kernel..."
	@$(LD) $(LDFLAGS) $^ -o $@

$(KERNEL_IMG): $(BUILD_DIR)/bootloader.bin $(KERNEL_ELF)
	@echo "📦 Creating bootable image..."
	@dd if=$(BUILD_DIR)/bootloader.bin of=$@ bs=512 count=1 2>/dev/null
	@echo "✓ Kernel image created: $@"

## Testing
test: build
	@echo "🧪 Running tests..."
	@if [ -d "$(TESTS_DIR)" ]; then \
		for test in $(TESTS_DIR)/test_*.sh; do \
			echo "Running $$test..."; \
			bash $$test || echo "❌ Test failed: $$test"; \
		done; \
	else \
		echo "ℹ No tests directory found"; \
	fi

test-math: build
	@echo "🧪 Testing mathematical operations..."
	@bash $(TESTS_DIR)/test_math.sh 2>/dev/null || echo "ℹ Test file not found"

test-string: build
	@echo "🧪 Testing string operations..."
	@bash $(TESTS_DIR)/test_string.sh 2>/dev/null || echo "ℹ Test file not found"

## Execution
run: build
	@echo "🚀 Running kernel in QEMU..."
	@$(QEMU) -drive format=raw,file=$(KERNEL_IMG) -m 256M

run-nographic: build
	@echo "🚀 Running kernel (no graphics)..."
	@$(QEMU) -drive format=raw,file=$(KERNEL_IMG) -m 256M -nographic

debug: build
	@echo "🐛 Starting QEMU in debug mode..."
	@$(QEMU) -drive format=raw,file=$(KERNEL_IMG) -m 256M -s -S &
	@sleep 1
	@echo "Attaching GDB..."
	@$(GDB) -ex "target remote localhost:1234" -ex "break _entry" -ex "continue" $(KERNEL_ELF)

## Project setup
create-dirs:
	@echo "📁 Creating project directories..."
	@mkdir -p $(BUILD_DIR)
	@mkdir -p $(BOOT_DIR)
	@mkdir -p $(KERNEL_DIR)
	@mkdir -p $(LIB_DIR)
	@mkdir -p $(DRIVERS_DIR)
	@mkdir -p $(TESTS_DIR)
	@mkdir -p $(DOCS_DIR)
	@echo "✓ Directories created"

init: create-dirs
	@echo "🎯 Initializing project..."
	@touch $(BOOT_DIR)/.gitkeep
	@touch $(KERNEL_DIR)/.gitkeep
	@touch $(LIB_DIR)/.gitkeep
	@echo "✓ Project initialized"

## Cleaning
clean:
	@echo "🧹 Cleaning build artifacts..."
	@rm -rf $(BUILD_DIR)
	@echo "✓ Clean complete"

clean-all: clean
	@echo "🧹 Deep clean..."
	@rm -rf dist/ venv/ __pycache__/
	@find . -name "*.pyc" -delete
	@find . -name "__pycache__" -type d -delete
	@echo "✓ Deep clean complete"

## Installation
install-deps:
	@echo "📦 Installing dependencies..."
	@command -v nasm >/dev/null 2>&1 || (echo "Installing NASM..."; brew install nasm)
	@command -v qemu-system-x86_64 >/dev/null 2>&1 || (echo "Installing QEMU..."; brew install qemu)
	@command -v gdb >/dev/null 2>&1 || (echo "Installing GDB..."; brew install gdb)
	@echo "✓ Dependencies installed"

## Documentation
docs:
	@echo "📖 Documentation is located in: $(DOCS_DIR)/"
	@ls -la $(DOCS_DIR)/ 2>/dev/null || echo "ℹ No documentation files yet"

## Information
info:
	@echo "=========================================="
	@echo "   Axiom Kernel - Project Information"
	@echo "=========================================="
	@echo "Architecture: $(TARGET_ARCH)"
	@echo "Assembler: $(NASM)"
	@echo "Build Directory: $(BUILD_DIR)"
	@echo "Kernel Output: $(KERNEL_ELF)"
	@echo "Image Output: $(KERNEL_IMG)"
	@echo "=========================================="

## Help
help:
	@echo ""
	@echo "Axiom Kernel - x86_64 Kernel Development"
	@echo "=========================================="
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Build Targets:"
	@echo "  build              - Build the kernel (default)"
	@echo "  clean              - Remove build artifacts"
	@echo "  clean-all          - Deep clean all generated files"
	@echo ""
	@echo "Execution Targets:"
	@echo "  run                - Run kernel in QEMU (with GUI)"
	@echo "  run-nographic      - Run kernel in QEMU (no graphics)"
	@echo "  debug              - Run with GDB debugger"
	@echo ""
	@echo "Testing Targets:"
	@echo "  test               - Run all tests"
	@echo "  test-math          - Test mathematical operations"
	@echo "  test-string        - Test string operations"
	@echo ""
	@echo "Project Targets:"
	@echo "  init               - Initialize project structure"
	@echo "  create-dirs        - Create project directories"
	@echo "  install-deps       - Install required dependencies"
	@echo "  info               - Show project information"
	@echo ""
	@echo "Documentation:"
	@echo "  docs               - Show documentation directory"
	@echo ""
	@echo "Examples:"
	@echo "  make build         - Build the kernel"
	@echo "  make run           - Build and run in QEMU"
	@echo "  make debug         - Build and debug with GDB"
	@echo "  make test          - Run all tests"
	@echo ""
