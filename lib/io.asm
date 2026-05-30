; I/O library - Input/Output operations
; Includes: character and string output, input handling

[BITS 64]

section .text

; putchar: Output a single character to console
; Input:  AL = character to output
; Output: None
; Clobbers: None
global putchar
putchar:
    ; TODO: Implement console output
    ; This would normally write to the console port/memory
    ret

; puts: Output a null-terminated string to console
; Input:  RDI = pointer to string
; Output: None
; Clobbers: RCX, RSI
global puts
puts:
    xor rcx, rcx        ; RCX = counter
    
.loop:
    mov al, [rdi + rcx] ; Load character
    test al, al         ; Check for null terminator
    jz .done
    
    ; TODO: Call putchar or write directly
    inc rcx              ; Next character
    jmp .loop
    
.done:
    ret

; TODO: Add more I/O functions
; - getchar (read single character)
; - gets (read string, with length limit)
; - printf (formatted output)
; - scanf (formatted input)
