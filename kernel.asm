[bits 16] ; use 16 bit mode
[org 0x7e00] ; starting address of the bootloader

kernel_message:
    mov si, msg ; load the address of the message into si
    mov ah, 0x13 ; teletype output function - 0x08, 0x13 - write string

    mov bp, msg
    mov al, 0x00
    mov cx, 15 ; length of the message
    mov bx, 0x04 ; page number and attribute (white on black)
    mov dx, 0x0600 ; row and column (top-left corner)

    int 0x10 ; call BIOS video interrupt

halt:
    hlt ; halt the CPU

msg: db 'Loading kernel', 0

times 510-($-$$) db 0 ; fill the rest of the boot sector with zeros
dw 0xaa55 ; boot signature