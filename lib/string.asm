; String library - String manipulation routines
; Includes: length, copy, compare, concatenate, and search

[BITS 64]

section .text

; strlen: Get length of null-terminated string
; Input:  RDI = pointer to string
; Output: RAX = string length (not including null terminator)
; Clobbers: RCX
global strlen
strlen:
    xor rax, rax        ; RAX = 0 (counter)
    xor rcx, rcx        ; RCX = 0
    
.loop:
    mov cl, [rdi + rax] ; Load character
    test cl, cl         ; Check for null terminator
    jz .done
    inc rax              ; Increment counter
    jmp .loop
    
.done:
    ret

; strcpy: Copy null-terminated string
; Input:  RDI = destination, RSI = source
; Output: RAX = destination pointer
; Clobbers: RCX, RDX
global strcpy
strcpy:
    mov rax, rdi        ; RAX = destination (return value)
    xor rcx, rcx        ; RCX = counter
    
.loop:
    mov dl, [rsi + rcx] ; Load byte from source
    mov [rdi + rcx], dl ; Store byte to destination
    test dl, dl         ; Check for null terminator
    jz .done
    inc rcx              ; Next byte
    jmp .loop
    
.done:
    ret

; strcmp: Compare two strings
; Input:  RDI = string1, RSI = string2
; Output: RAX = 0 if equal, -1 if less, 1 if greater
; Clobbers: RCX, RDX
global strcmp
strcmp:
    xor rcx, rcx        ; RCX = counter
    
.loop:
    mov al, [rdi + rcx] ; Load byte from string1
    mov dl, [rsi + rcx] ; Load byte from string2
    
    cmp al, dl          ; Compare bytes
    jl .less            ; Jump if less
    jg .greater         ; Jump if greater
    
    test al, al         ; Check for null terminator
    jz .equal           ; Both ended, strings are equal
    
    inc rcx              ; Next byte
    jmp .loop
    
.equal:
    xor rax, rax        ; Return 0
    ret
    
.less:
    mov rax, -1         ; Return -1
    ret
    
.greater:
    mov rax, 1          ; Return 1
    ret

; TODO: Add more string functions
; - strcat (concatenate)
; - strchr (find character)
; - strstr (find substring)
; - strrev (reverse string)
; - strtoupper (convert to uppercase)
; - strtolower (convert to lowercase)
