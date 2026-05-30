# Axiom Kernel

A bare-metal x86_64 kernel written in assembly language for numerical computation and string manipulation. This project demonstrates low-level x86_64 programming, kernel development, and efficient implementation of computational operations at the hardware level.

## 🎯 Project Overview

**Axiom Kernel** is an educational x86_64 kernel that serves as a foundation for:

- **Numerical Computation**: Efficient arithmetic operations (addition, subtraction, multiplication, division) implemented directly in x86_64 assembly
- **String Manipulation**: Fast string processing operations (concatenation, comparison, reversal, searching)
- **Low-level Programming**: Direct CPU instruction usage without higher-level language abstractions
- **Kernel Development**: Understanding bootloader, memory management, and hardware interaction

## ✨ Features

- [x] x86_64 Architecture Support
- [x] Assembly-based Implementation
- [ ] Bootloader Integration (GRUB)
- [ ] Memory Management
- [ ] Numerical Computation Library
- [ ] String Manipulation Library
- [ ] Console I/O
- [ ] Interrupt Handling
- [ ] Multitasking Support

## 🛠️ Prerequisites

### System Requirements
- **CPU**: x86_64 compatible processor
- **RAM**: Minimum 256MB
- **Disk**: Minimum 1GB

### Development Environment
- **Assembler**: NASM (Netwide Assembler) or GNU as
- **Linker**: GNU ld
- **Build Tools**: make
- **Emulator** (optional): QEMU for testing
- **Debugger** (optional): GDB

### Installation on macOS
```bash
# Install NASM
brew install nasm

# Install QEMU (optional, for testing)
brew install qemu

# Install GNU toolchain
brew install binutils
```

### Installation on Linux (Ubuntu/Debian)
```bash
sudo apt-get update
sudo apt-get install -y nasm qemu qemu-system-x86 gdb binutils
```

## 📁 Project Structure

```
axiom-kernel/
├── README.md                 # This file
├── Makefile                  # Build configuration
├── boot/                     # Bootloader code
│   └── bootloader.asm        # x86_64 bootloader
├── kernel/                   # Kernel core
│   ├── kernel.asm            # Kernel entry point
│   ├── interrupt.asm         # Interrupt handlers
│   └── memory.asm            # Memory management
├── lib/                      # Library functions
│   ├── math.asm              # Numerical computation
│   ├── string.asm            # String manipulation
│   └── io.asm                # Input/Output operations
├── drivers/                  # Hardware drivers
│   └── console.asm           # Console driver
├── tests/                    # Test files
│   ├── test_math.asm         # Math operation tests
│   └── test_string.asm       # String operation tests
├── docs/                     # Documentation
│   ├── architecture.md       # System architecture
│   ├── instruction_set.md    # Available operations
│   └── api_reference.md      # API documentation
└── tools/                    # Utility scripts
    ├── build.sh              # Build script
    └── run.sh                # Run script
```

## 🏗️ Architecture

### Memory Layout
```
0xFFFF_FFFF_FFFF_FFFF ┌─────────────────────┐
                      │   Higher Half Kernel│  (Canonical)
                      ├─────────────────────┤
                      │   User Space        │
                      │   (Unmapped)        │
                      ├─────────────────────┤
0x0000_0000_0000_0000 │   User Program      │
                      └─────────────────────┘
```

### Register Usage Convention
- **RAX**: Return value / Accumulator
- **RBX**: Base register (preserved across calls)
- **RCX**: Counter / 4th argument
- **RDX**: Data / 3rd argument
- **RSI**: Source Index / 2nd argument
- **RDI**: Destination Index / 1st argument
- **RBP**: Base Pointer (stack frame)
- **RSP**: Stack Pointer
- **R8-R15**: Additional general purpose registers

## 📚 Numerical Computation Library

### Available Operations

```asm
; Integer arithmetic
add_int64:          ; RAX + RBX → RAX
sub_int64:          ; RAX - RBX → RAX
mul_int64:          ; RAX * RBX → RAX:RDX
div_int64:          ; RAX / RBX → RAX, remainder in RDX

; Floating point (if supported)
fadd_double:        ; Floating point addition
fsub_double:        ; Floating point subtraction
fmul_double:        ; Floating point multiplication
fdiv_double:        ; Floating point division

; Advanced operations
power:              ; Base^Exponent
sqrt:               ; Square root
gcd:                ; Greatest Common Divisor
```

### Example Usage
```asm
; Compute: result = (42 + 8) * 3
mov rax, 42
mov rbx, 8
call add_int64         ; RAX = 50

mov rbx, 3
call mul_int64         ; RAX = 150
```

## 📝 String Manipulation Library

### Available Operations

```asm
strlen:             ; Get string length
strcpy:             ; Copy string
strcmp:             ; Compare strings
strcat:             ; Concatenate strings
strchr:             ; Find character in string
strstr:             ; Find substring
strrev:             ; Reverse string
strtoupper:         ; Convert to uppercase
strtolower:         ; Convert to lowercase
```

### Example Usage
```asm
; Copy string from RSI to RDI
mov rsi, source_string
mov rdi, dest_string
call strcpy

; Find length of string in RDI
mov rdi, my_string
call strlen         ; RAX = string length
```

## 🔨 Building

### Quick Build
```bash
# Clone and navigate
git clone https://github.com/yourusername/axiom-kernel.git
cd axiom-kernel

# Build the kernel
make

# Build and run with QEMU (optional)
make run

# Clean build artifacts
make clean
```

### Manual Build Process
```bash
# Assemble bootloader
nasm -f bin boot/bootloader.asm -o build/bootloader.bin

# Assemble kernel
nasm -f elf64 kernel/kernel.asm -o build/kernel.o

# Link
ld -T linker.ld build/bootloader.o build/kernel.o -o build/kernel.elf

# Create bootable image
dd if=build/bootloader.bin of=build/kernel.img bs=512 count=1
```

## 🚀 Running

### Using QEMU
```bash
# Run the kernel
qemu-system-x86_64 -drive format=raw,file=build/kernel.img

# Run with debug support
qemu-system-x86_64 -drive format=raw,file=build/kernel.img -s -S

# In another terminal, attach GDB
gdb build/kernel.elf
(gdb) target remote localhost:1234
(gdb) break main
(gdb) continue
```

### Using VirtualBox
1. Create a new virtual machine with 64-bit OS
2. Set RAM to at least 256MB
3. Attach the kernel image as primary disk
4. Boot the VM

## 📖 Documentation

| File | Description |
|------|-------------|
| [Architecture](docs/architecture.md) | System architecture and design |
| [Instruction Set](docs/instruction_set.md) | Available operations and instructions |
| [API Reference](docs/api_reference.md) | Function signatures and calling conventions |
| [x86_64 Guide](docs/x86_64_guide.md) | x86_64 assembly basics and reference |

## 🧪 Testing

### Run Tests
```bash
# Run all tests
make test

# Run specific test suite
./tests/test_math.sh
./tests/test_string.sh

# Run with verbose output
make test VERBOSE=1
```

### Test Examples
```asm
; Test numerical computation
test_add_int64:
    mov rax, 10
    mov rbx, 20
    call add_int64
    cmp rax, 30
    jne .test_failed
    ; ... pass case
```

## 🔧 Configuration

### Makefile Options
```makefile
# Set target architecture (x86_64, x86_32)
TARGET_ARCH = x86_64

# Assembler flags
ASFLAGS = -f elf64

# Enable optimizations
OPTIMIZE = -O2

# Enable debugging symbols
DEBUG = 1
```

## 📋 Calling Conventions

### System V AMD64 ABI (used in this project)

**Function Arguments (in order):**
1. RDI - First argument
2. RSI - Second argument
3. RDX - Third argument
4. RCX - Fourth argument
5. R8  - Fifth argument
6. R9  - Sixth argument
7. Stack - Additional arguments

**Return Values:**
- RAX, RDX - Integer/pointer returns
- XMM0, XMM1 - Floating point returns

**Preserved Registers (Callee-saved):**
- RBX, RBP, R12-R15, RSP

**Clobbered Registers (Caller-saved):**
- RAX, RCX, RDX, RSI, RDI, R8-R11

## 🐛 Debugging

### Using GDB
```bash
# Start kernel with debug support
qemu-system-x86_64 -kernel build/kernel.elf -s -S

# In another terminal
gdb build/kernel.elf
(gdb) target remote localhost:1234
(gdb) break _entry
(gdb) continue
(gdb) stepi          # Step one instruction
(gdb) info registers # View all registers
(gdb) x/10i $pc      # View instructions at PC
```

### Common Debug Commands
```gdb
(gdb) info registers        # View all registers
(gdb) x/16x $rsp            # View memory at stack pointer
(gdb) disassemble /m func   # Disassemble function
(gdb) print/x $rax          # Print register in hex
(gdb) break *0x7c00         # Set breakpoint at address
```

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Code Style
- Use consistent indentation (4 spaces)
- Comment complex operations
- Follow x86_64 assembly conventions
- Include function documentation

### Testing
- All new features must include tests
- Tests should pass before submitting PR
- Update documentation as needed

## 📚 Learning Resources

### x86_64 Assembly
- [Intel x86-64 ISA Manual](https://www.intel.com/content/dam/www/public/us/en/documents/manuals/64-ia-32-architectures-software-developer-manual-combined-volumes-1-2a-2b-2c-2d-3a-3b-3c-3d.pdf)
- [AMD x86-64 Architecture Manual](https://www.amd.com/system/files/TechDocs/24592.pdf)
- [System V AMD64 ABI](https://refspecs.linuxbase.org/elf/x86_64-abi-0.99.pdf)

### Kernel Development
- [OSDev Wiki](https://wiki.osdev.org/)
- [Bare Metal Tutorials](https://www.lowlevel.eu/)
- [x86-64 Long Mode](https://wiki.osdev.org/Setting_Up_Long_Mode)

### Tools & Emulation
- [NASM Documentation](https://www.nasm.us/doc/)
- [QEMU Documentation](https://www.qemu.org/documentation/)
- [GDB User Manual](https://sourceware.org/gdb/current/onlinedocs/gdb/)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🎓 Acknowledgments

- Inspired by educational OS projects and kernel development communities
- Thanks to OSDev Wiki for comprehensive resources
- Community feedback and contributions

## 👤 Author

**Nandamade** - Initial creator and maintainer

## 📞 Support

For issues, questions, or suggestions:
- Open an [Issue](https://github.com/yourusername/axiom-kernel/issues)
- Start a [Discussion](https://github.com/yourusername/axiom-kernel/discussions)
- Contact: [hello.akiekano@gmail.com]

---

**Happy Kernel Hacking! 🚀**

*Last Updated: May 30, 2026*
