# boot.s - 32-bit Multiboot bootstrap stub
.set MAGIC,    0x1BADB002
.set FLAGS,    0x00000003  # Align modules, provide memory map
.set CHECKSUM, -(MAGIC + FLAGS)

.section .multiboot
.align 4
.long MAGIC
.long FLAGS
.long CHECKSUM

.section .bss
.align 16
stack_bottom:
    .skip 16384 # 16KB stack space
stack_top:

.section .text
.code32
.global _start
_start:
    cli

    # Setup stack pointer
    mov $stack_top, %esp

    # Call our OS-Lang main function
    call kernel_main

_hang:
    cli
    hlt
    jmp _hang
