; Placeholder for kernel entry point
; TODO: Implement kernel initialization

[BITS 64]

extern _start

section .text
    global _entry
    align 16

_entry:
    ; Kernel entry point
    cli                 ; Clear interrupts
    
    ; Setup minimal stack
    mov rsp, 0x200000
    
    ; TODO: Initialize kernel components
    ; - Set up paging
    ; - Set up interrupt handlers
    ; - Initialize drivers
    
    ; Halt
    hlt

    jmp $
