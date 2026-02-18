[bits 16] ; use 16 bit mode
[org 0x7c00] ; starting address of the bootloader

boot:
    mov si, msg ; load the address of the message into si
    mov ah, 0x13 ; teletype output function - 0x08, 0x13 - write string

    mov bp, msg
    mov al, 0x00
    mov cx, 11 ; length of the message
    mov bx, 0x02 ; page number and attribute (white on black)
    mov dx, 0x0500 ; row and column (top-left corner)
    int 0x10 ; call BIOS video interrupt

load_sector:
    mov ax, 0x0000 ; AX used as temporary storage for ES
    mov es, ax ; ES cannot be directly assigned


    mov bx, 0x7e00 ; load the second stage at 0x7e00
    mov al, 10 ; number of sectors to read
    mov ch, 0x00 ;  cylinder 0
    mov cl, 2 ; sector 2
    mov dl, 0x80 ; drive 0
    mov dh, 0 ; head 0

    mov ah, 0x02 ; read desired sectors into memory function
    int 0x13 ; call BIOS disk interrupt

    jmp 0x0000:0x7e00

msg: db 'Booting SOS', 0

times 510-($-$$) db 0 ; fill the rest of the boot sector with zeros
dw 0xaa55 ; boot signature