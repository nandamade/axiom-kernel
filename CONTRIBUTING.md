# Contributing to Axiom Kernel

Terima kasih minat Anda untuk berkontribusi pada Axiom Kernel! Panduan ini akan membantu Anda memahami cara berkontribusi secara efektif.

## Code of Conduct

Proyek ini mematuhi [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md). Dengan berpartisipasi, Anda diharapkan mematuhi kode ini.

## Cara Berkontribusi

### 1. Laporkan Bug

Jika Anda menemukan bug, silakan buka issue dengan informasi berikut:

- **Deskripsi**: Jelaskan bug secara singkat
- **Langkah Reproduksi**: Cara langkah demi langkah untuk mereproduksi
- **Perilaku yang Diharapkan**: Apa yang seharusnya terjadi
- **Perilaku Aktual**: Apa yang benar-benar terjadi
- **Screenshot/Log**: Jika relevan
- **Lingkungan**: OS, CPU, tools yang digunakan

```bash
# Contoh format issue
Title: [BUG] String concatenation fails with NULL pointer

Description:
When calling strcat with a NULL destination buffer, the kernel panics.

Steps to Reproduce:
1. Call strcat(NULL, "test")
2. Expected: Safe handling or error code
3. Actual: Kernel panic

Environment: 
- macOS 14.8.3
- NASM 2.16
- QEMU 8.2.1
```

### 2. Usulkan Fitur

Untuk usulan fitur baru, buka issue dengan:

- **Deskripsi**: Deskripsi singkat dari fitur
- **Motivasi**: Mengapa fitur ini dibutuhkan
- **Implementasi yang Disarankan**: Bagaimana hal itu bisa diimplementasikan
- **Referensi**: Link atau konteks tambahan

```bash
# Contoh format feature request
Title: [FEATURE] Add matrix multiplication support

Description:
Numerical computations would benefit from matrix operations.

Motivation:
- Support for linear algebra operations
- Foundation for ML algorithms

Suggested Implementation:
- Add matmul.asm with optimized assembly
- Support square and rectangular matrices
- Handle 64-bit float values
```

### 3. Buat Pull Request

#### Setup Awal

```bash
# Fork repository
# Clone fork Anda
git clone https://github.com/YOUR_USERNAME/axiom-kernel.git
cd axiom-kernel

# Add upstream remote
git remote add upstream https://github.com/ORIGINAL_OWNER/axiom-kernel.git

# Create feature branch
git checkout -b feature/your-feature-name
```

#### Membuat Perubahan

```bash
# Commit dengan pesan yang jelas
git commit -m "Add: Feature description

- Detail about the change
- Additional context
- Related issue #123"

# Push ke fork Anda
git push origin feature/your-feature-name
```

#### Buka Pull Request

1. Buka GitHub dan navigasi ke repository
2. Klik "New Pull Request"
3. Pilih branch Anda
4. Isi template PR:

```markdown
## Description
Brief description of changes

## Related Issue
Closes #123

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation
- [ ] Performance improvement
- [ ] Refactoring

## Changes Made
- Change 1
- Change 2
- Change 3

## Testing
- [ ] Manual testing completed
- [ ] All tests passing
- [ ] New tests added

## Checklist
- [ ] Code follows style guidelines
- [ ] Comments added for complex logic
- [ ] Documentation updated
- [ ] No new warnings generated
```

## Development Guidelines

### Code Style

#### Assembly Code
```asm
; Use clear, descriptive labels
process_data:
    ; Functions should have documentation
    ; Input: RDI = pointer to data, RSI = length
    ; Output: RAX = result
    ; Clobbers: RCX, RDX
    
    push rbp
    mov rbp, rsp
    
    ; Implementation
    xor rax, rax        ; Initialize result
    xor rcx, rcx        ; Initialize counter
    
.loop:
    cmp rcx, rsi        ; Check if done
    jge .done
    
    ; Process element
    mov dl, [rdi + rcx] ; Load byte
    add al, dl          ; Accumulate
    inc rcx              ; Next element
    jmp .loop
    
.done:
    mov rsp, rbp
    pop rbp
    ret
```

#### Style Rules
- **Indentation**: 4 spaces or 1 tab (not mixed)
- **Comments**: Minimum 2 spaces from code, clear and concise
- **Labels**: Lowercase with underscores, end with colon
- **Mnemonics**: Uppercase preferred (mov, add, jmp)
- **Line Length**: Keep under 80 characters when possible
- **Function Documentation**: Always include for public functions

```asm
; GOOD: Clear and documented
; multiply_matrices: Multiply two square matrices
; Input:  RDI = matrix A, RSI = matrix B, RDX = size
; Output: RAX = result matrix
; Note: Matrices must be 64-bit aligned

; BAD: No documentation, unclear
mul_mats:
    ; Multiply stuff
```

### Commit Messages

Follow the format:

```
Type: Brief description (50 chars or less)

Detailed explanation of the change (if needed).
Wrap at 72 characters.

- Bullet points for multiple changes
- Can describe specific modifications
- Reference issues: "Fixes #123"

Related-To: #456
```

**Types:**
- `Add:` - New feature or code
- `Fix:` - Bug fix
- `Refactor:` - Code reorganization
- `Improve:` - Performance or clarity improvement
- `Docs:` - Documentation change
- `Test:` - Test addition/modification
- `Build:` - Build system change

### Testing Requirements

All new features must include tests:

```asm
; tests/test_feature.asm
section .data
    test_values dq 1, 2, 3, 4, 5
    expected_result dq 15
    test_str db "Hello", 0

section .text
    global test_sum
    
test_sum:
    ; Test the sum function
    mov rdi, test_values
    mov rsi, 5
    call sum_array
    
    cmp rax, [rel expected_result]
    je .pass
    
    ; Test failed
    mov rax, 1
    ret
    
.pass:
    xor rax, rax
    ret
```

### Documentation

- Update README.md if behavior changes
- Add inline comments for complex operations
- Document all public functions with:
  - Purpose
  - Input parameters
  - Output/return values
  - Clobbered registers
  - Example usage

```asm
; reverse_string: Reverse a null-terminated string in-place
;
; Input:
;   RDI = pointer to string
;
; Output:
;   None (modifies in-place)
;
; Clobbers: RAX, RCX, RDX, RSI
;
; Example:
;   mov rdi, my_string      ; "Hello"
;   call reverse_string     ; Now "olleH"
```

## Development Workflow

1. **Create branch** from `main`
2. **Make changes** with clear commits
3. **Write/update tests** for each change
4. **Update documentation** as needed
5. **Test locally** (make test)
6. **Push** to your fork
7. **Create PR** with description
8. **Address feedback** from reviewers
9. **Merge** when approved

## Build & Test Locally

```bash
# Install dependencies
make install-deps

# Build the project
make build

# Run tests
make test

# Run in QEMU
make run

# Debug with GDB
make debug
```

## PR Review Process

### For Reviewers

- Check code quality and style
- Verify tests are included and passing
- Ensure documentation is updated
- Test locally if significant changes

### For Contributors

- Address all feedback constructively
- Keep conversations respectful
- Update commits based on feedback
- Ping reviewers if stuck

## Getting Help

- **Questions**: Open a discussion or issue
- **Discord/Chat**: [Link to community chat if available]
- **Documentation**: Check docs/ folder first
- **Examples**: Look at existing code for patterns

## Recognition

Contributors will be recognized in:
- README.md acknowledgments section
- Git commit history
- GitHub contributors page

## Additional Resources

- [NASM Documentation](https://www.nasm.us/doc/)
- [x86-64 ISA Manual](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html)
- [OSDev Wiki](https://wiki.osdev.org/)
- [System V AMD64 ABI](https://refspecs.linuxbase.org/elf/x86_64-abi-0.99.pdf)

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

**Terima kasih telah berkontribusi pada Axiom Kernel!** 🎉
