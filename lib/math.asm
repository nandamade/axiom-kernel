; Math library - Numerical computation routines
; Includes: add, subtract, multiply, divide, and advanced operations

[BITS 64]

section .text

; add_int64: Add two 64-bit integers
; Input:  RAX = first operand, RBX = second operand
; Output: RAX = RAX + RBX
; Clobbers: None (only modifies RAX)
global add_int64
add_int64:
    add rax, rbx
    ret

; sub_int64: Subtract two 64-bit integers
; Input:  RAX = minuend, RBX = subtrahend
; Output: RAX = RAX - RBX
; Clobbers: None
global sub_int64
sub_int64:
    sub rax, rbx
    ret

; mul_int64: Multiply two 64-bit integers
; Input:  RAX = first operand, RBX = second operand
; Output: RAX:RDX = RAX * RBX (128-bit result)
; Clobbers: RDX
global mul_int64
mul_int64:
    mul rbx              ; RAX * RBX, result in RDX:RAX
    ret

; div_int64: Divide two 64-bit integers
; Input:  RAX = dividend, RBX = divisor
; Output: RAX = quotient, RDX = remainder
; Clobbers: None (RDX contains remainder)
global div_int64
div_int64:
    xor rdx, rdx        ; Clear RDX (required for div)
    div rbx             ; RAX / RBX
    ret

; TODO: Add more math functions
; - power (base^exponent)
; - sqrt (square root)
; - gcd (greatest common divisor)
; - factorial
; - fibonacci
