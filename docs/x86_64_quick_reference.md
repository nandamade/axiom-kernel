# x86_64 Assembly Quick Reference

## General Purpose Registers

| Register | Size | Purpose |
|----------|------|---------|
| RAX | 64-bit | Accumulator (return value) |
| RBX | 64-bit | Base (preserved) |
| RCX | 64-bit | Counter (4th argument) |
| RDX | 64-bit | Data (3rd argument) |
| RSI | 64-bit | Source Index (2nd argument) |
| RDI | 64-bit | Dest Index (1st argument) |
| R8 | 64-bit | General (5th argument) |
| R9 | 64-bit | General (6th argument) |
| R10-R11 | 64-bit | General (caller-saved) |
| R12-R15 | 64-bit | General (preserved) |
| RSP | 64-bit | Stack Pointer |
| RBP | 64-bit | Base Pointer |

## Instruction Overview

### Data Movement
```asm
mov rax, rbx        ; Copy RBX to RAX
mov rax, 0x100      ; Copy immediate value
lea rax, [rbx+8]    ; Load effective address
```

### Arithmetic
```asm
add rax, rbx        ; RAX = RAX + RBX
sub rax, rbx        ; RAX = RAX - RBX
mul rbx             ; RAX = RAX * RBX (64-bit result in RDX:RAX)
div rbx             ; RAX = RAX / RBX, RDX = remainder
inc rax              ; RAX++
dec rax              ; RAX--
neg rax              ; RAX = -RAX
```

### Logical Operations
```asm
and rax, rbx        ; RAX = RAX & RBX (bitwise AND)
or rax, rbx         ; RAX = RAX | RBX (bitwise OR)
xor rax, rbx        ; RAX = RAX ^ RBX (bitwise XOR)
not rax              ; RAX = ~RAX (bitwise NOT)
shl rax, 1          ; Shift left (multiply by 2)
shr rax, 1          ; Shift right (divide by 2)
```

### Comparison & Jumps
```asm
cmp rax, rbx        ; Compare RAX with RBX (sets flags)
test rax, rbx       ; Bitwise AND, sets flags

je label            ; Jump if Equal (ZF=1)
jne label           ; Jump if Not Equal (ZF=0)
jl label            ; Jump if Less (SF≠OF)
jle label           ; Jump if Less or Equal
jg label            ; Jump if Greater
jge label           ; Jump if Greater or Equal
jo label            ; Jump if Overflow
jno label           ; Jump if No Overflow
jz label            ; Jump if Zero (same as je)
jnz label           ; Jump if Not Zero (same as jne)
```

### Stack Operations
```asm
push rax            ; Push RAX onto stack
pop rax             ; Pop from stack into RAX
call func           ; Call function (pushes return address)
ret                 ; Return from function (pops return address)
```

### Loop Operations
```asm
loop label          ; Jump to label if RCX != 0, then RCX--
loope label         ; Jump if RCX != 0 AND Zero flag set
loopne label        ; Jump if RCX != 0 AND Zero flag not set
```

### Memory Access
```asm
mov rax, [rbx]              ; Load from address in RBX
mov [rax], rbx              ; Store to address in RAX
mov [rax + 8], rbx          ; Offset addressing
mov [rax + rcx*8], rbx      ; Scaled indexing
```

## System V AMD64 ABI Calling Convention

### Function Arguments (in order)
1. **RDI** - First argument
2. **RSI** - Second argument  
3. **RDX** - Third argument
4. **RCX** - Fourth argument
5. **R8** - Fifth argument
6. **R9** - Sixth argument
7. **Stack** - Additional arguments (right to left)

### Return Values
- **RAX, RDX** - Integer/pointer returns
- **XMM0, XMM1** - Floating point returns

### Preserved Registers (Callee-saved)
- RBX, RBP, R12, R13, R14, R15, RSP

### Clobbered Registers (Caller-saved)
- RAX, RCX, RDX, RSI, RDI, R8, R9, R10, R11

## Useful Code Patterns

### Function Prologue (Save stack frame)
```asm
func:
    push rbp                ; Save old base pointer
    mov rbp, rsp            ; Set up new base pointer
    sub rsp, 32             ; Allocate local variables (align to 16)
```

### Function Epilogue (Restore stack frame)
```asm
    mov rsp, rbp            ; Restore stack pointer
    pop rbp                 ; Restore old base pointer
    ret                     ; Return to caller
```

### Loop Through Array
```asm
    xor rcx, rcx            ; RCX = 0 (counter)
    mov rax, array_addr     ; RAX = array address
.loop:
    mov rdx, [rax + rcx*8]  ; Load element (64-bit)
    ; Process element in RDX
    inc rcx                 ; RCX++
    cmp rcx, array_size     ; Compare with size
    jl .loop                ; Jump if less
```

### String Processing
```asm
    mov rdi, dest           ; RDI = destination
    mov rsi, src            ; RSI = source
    xor rcx, rcx            ; RCX = 0 (counter)
.copy_loop:
    mov al, [rsi + rcx]     ; Load byte from source
    test al, al             ; Check for null terminator
    jz .copy_done
    mov [rdi + rcx], al     ; Store byte to destination
    inc rcx
    jmp .copy_loop
.copy_done:
```

## NASM Syntax Highlights

### Basic Syntax
```asm
label:          ; Label definition
    instruction operand1, operand2  ; Instruction

; Comments start with semicolon
```

### Data Definitions
```asm
section .data
    const1 dq 0x100          ; Define 64-bit value
    str1 db "Hello", 0       ; Define bytes with null terminator
    arr1 dq 1, 2, 3, 4       ; Define array

section .bss
    buffer resb 1024         ; Reserve 1024 bytes

section .text
    global _start            ; Export symbol
```

### Addressing Modes
```asm
[rax]                   ; Direct
[rax + 8]               ; Base + offset
[rax + rbx]             ; Base + index
[rax + rbx*8]           ; Base + scaled index
[rax + rbx*8 + 16]      ; Full complex addressing
```

## Common Errors & Solutions

| Error | Cause | Solution |
|-------|-------|----------|
| "instruction requires a REX prefix" | 32-bit register with 64-bit operand | Use 64-bit register (RAX not EAX) |
| "invalid combination of opcode and operands" | Wrong operand size | Check register sizes match |
| Segmentation fault | Invalid memory access | Verify addresses and permissions |
| Stack misalignment | RSP not 16-byte aligned | Use correct prologue/epilogue |

## Performance Tips

1. **Register Usage**: Keep frequently used data in registers
2. **Alignment**: Align data to natural boundaries
3. **Instruction Ordering**: Separate dependent instructions
4. **Cache**: Sequential memory access is faster
5. **Pipelines**: Avoid branches when possible

## References

- [Intel x86-64 Manual](https://www.intel.com/content/dam/www/public/us/en/documents/manuals/64-ia-32-architectures-software-developer-manual-combined-volumes-1-2a-2b-2c-2d-3a-3b-3c-3d.pdf)
- [System V AMD64 ABI](https://refspecs.linuxbase.org/elf/x86_64-abi-0.99.pdf)
- [NASM Manual](https://www.nasm.us/doc/)
