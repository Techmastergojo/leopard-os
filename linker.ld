ENTRY(_start)

SECTIONS
{
    /* GRUB loads the kernel at the 1MB physical address boundary */
    . = 1M;

    kernel_start = .;

    .text : ALIGN(4K)
    {
        *(.multiboot)
        *(.text)
    }

    .rodata : ALIGN(4K)
    {
        *(.rodata)
        *(.eh_frame)
    }

    .data : ALIGN(4K)
    {
        *(.data)
    }

    code_and_data_end = .;

    .bss : ALIGN(4K)
    {
        *(COMMON)
        *(.bss)
    }

    kernel_end = .;
}

