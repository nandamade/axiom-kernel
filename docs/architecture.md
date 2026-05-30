# Architecture Documentation

## System Architecture

### Overview

Axiom Kernel is designed as a layered x86_64 system with clear separation of concerns:

```
┌─────────────────────────────┐
│   Application Layer         │
│   (User Programs)           │
├─────────────────────────────┤
│   Kernel Layer              │
│   (Core Services)           │
├─────────────────────────────┤
│   Library Layer             │
│   (Math, String, I/O)       │
├─────────────────────────────┤
│   Driver Layer              │
│   (Hardware Abstraction)    │
├─────────────────────────────┤
│   Bootloader                │
│   (Hardware Initialization) │
└─────────────────────────────┘
```

## Boot Sequence

1. **BIOS/UEFI** - Powers on CPU, loads bootloader from disk sector 0
2. **Bootloader** - Initializes CPU mode, loads kernel into memory
3. **Kernel Entry** - Sets up minimal environment, initializes subsystems
4. **Kernel Main** - Starts kernel main loop, enables interrupts
5. **User Programs** - Applications can be loaded and executed

## Memory Organization

### Physical Memory Layout

```
0x000000 - 0x0003FF: IVT (Interrupt Vector Table) / Reserved
0x000400 - 0x0004FF: BIOS Data Area
0x000500 - 0x7FBFF: Available (usually for bootloader and kernel)
0x7FC00 - 0x7FFFF: Bootloader (1KB)
0x80000 - 0xFFFFF: Extended memory (conventional)
0x100000+: Extended memory (above 1MB)
```

### Virtual Memory (Long Mode)

```
Canonical Address Space (sign-extended 48-bit):

0xFFFF_8000_0000_0000+: Kernel space (higher half)
    - Kernel code
    - Kernel data
    - Kernel heap/stack

0x0000_7FFF_FFFF_FFFF-: User space
    - User program code
    - User program data
    - User stack
```

## Execution Modes

### Real Mode (16-bit)
- Used by bootloader
- 20-bit addressing (64KB segments)
- No protection mechanisms

### Protected Mode (32-bit)
- Legacy mode, not used in this kernel
- Segmentation-based protection
- 32-bit addressing

### Long Mode (64-bit)
- Full 64-bit addressing
- Primary execution mode for kernel
- Support for paging and protection

## CPU Registers and Usage

### General Purpose Registers (64-bit)

| Register | Role | Preserved |
|----------|------|-----------|
| RAX | Accumulator, function return | No |
| RBX | Base register | Yes |
| RCX | Counter, 4th argument | No |
| RDX | Data, 3rd argument | No |
| RSI | Source index, 2nd argument | No |
| RDI | Destination index, 1st argument | No |
| RBP | Base pointer (frame pointer) | Yes |
| RSP | Stack pointer | Yes |
| R8-R11 | General purpose (arguments, returns) | No |
| R12-R15 | General purpose | Yes |

### Special Purpose Registers

- **RIP**: Instruction pointer
- **RFLAGS**: Status flags register
- **CR0-CR4**: Control registers
- **MSR**: Model-specific registers

## Interrupt Handling

### Interrupt Descriptor Table (IDT)

The IDT contains up to 256 interrupt descriptors:

```
0-31:   CPU exceptions
32-47:  Hardware interrupts (IRQs 0-15)
48-255: Software interrupts / user-defined
```

### Exception Codes

- **0 (#DE)**: Division by Zero
- **1 (#DB)**: Debug
- **3 (#BP)**: Breakpoint
- **4 (#OF)**: Overflow
- **5 (#BR)**: Bound Range Exceeded
- **6 (#UD)**: Invalid Opcode
- **7 (#NM)**: Device Not Available
- **8 (#DF)**: Double Fault
- **11 (#NP)**: Segment Not Present
- **12 (#SS)**: Stack Segment Fault
- **13 (#GP)**: General Protection Fault
- **14 (#PF)**: Page Fault

## Paging

### Page Structure (4KB pages)

```
Virtual Address (48-bit canonical):
┌─────────┬──────────┬──────────┬──────────┬────────────┐
│ PML4    │ PDPT     │ PD       │ PT       │ Offset     │
│ (9 bits)│ (9 bits) │ (9 bits) │ (9 bits) │ (12 bits)  │
└─────────┴──────────┴──────────┴──────────┴────────────┘

Translation Walk:
1. PML4[PML4 index] → PDPT table
2. PDPT[PDPT index] → PD table  
3. PD[PD index] → PT table
4. PT[PT index] → Physical page
5. Page + offset → Final address
```

## Device Integration

### Console (VGA Text Mode)

- Memory-mapped at 0xB8000
- 80x25 text display
- Character + attribute byte pairs

### Programmable Interrupt Controller (PIC)

- Primary (master) at I/O ports 0x20-0x21
- Secondary (slave) at I/O ports 0xA0-0xA1
- Handles hardware interrupts

## Performance Considerations

### CPU Cache

- L1: 32KB per core (8-way)
- L2: 256KB per core (8-way)  
- L3: Shared (8-20MB)

### Memory Access Patterns

- Sequential access: ~3x faster than random
- Aligned access: Essential for performance
- Cache-line size: 64 bytes (important for alignment)

## Limitations & Future Improvements

### Current Limitations

- Single CPU (no SMP support)
- No virtual memory beyond paging
- Limited driver support
- Basic console only

### Future Improvements

- Multi-processor support
- Memory management (malloc/free)
- Filesystem support
- Network stack
- Advanced driver model

## Reference

- [Intel x86-64 Manual](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html)
- [AMD x86-64 Manual](https://www.amd.com/system/files/TechDocs/24592.pdf)
- [OSDev: x86-64 Architecture](https://wiki.osdev.org/)
