; Placeholder for bootloader code
; TODO: Implement x86_64 bootloader

[BITS 16]
[ORG 0x7c00]

boot:
    ; Bootloader stub
    mov ax, 0
    mov ds, ax
    mov es, ax
    
    ; Infinite loop
    jmp $

; Bootloader signature (required for BIOS)
times 510 - ($ - $$) db 0
dw 0xAA55
