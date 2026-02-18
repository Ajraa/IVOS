all:
	make build
	make run

build:
	nasm boot.asm -o boot.bin
	nasm kernel.asm -o kernel.bin
	gcc kernel.c -m32 -ffreestanding -fno-stack-protector -nostdlib -nodefaultlibs -nostartfiles -DB -C -o ckernel.bin
	cat boot.bin kernel.bin > disk.img

run:
	qemu-system-x86_64 disk.img