# boot.s - 64-bit Multiboot bootstrap stub (AOUT kludge version)

.set MAGIC,    0x1BADB002
.set FLAGS,    0x00010003  # Align modules, provide memory map, use AOUT kludge
.set CHECKSUM, -(MAGIC + FLAGS)

.section .multiboot
.align 4
multiboot_header:
    .long MAGIC
    .long FLAGS
    .long CHECKSUM
    # AOUT kludge fields:
    .long multiboot_header   # header_addr
    .long kernel_start       # load_addr
    .long code_and_data_end  # load_end_addr
    .long kernel_end         # bss_end_addr
    .long _start             # entry_addr

.section .bss
.align 4096
pml4:
    .skip 4096
pdpt:
    .skip 4096
pdt:
    .skip 4096

.align 16
stack_bottom:
    .skip 16384 # 16KB stack space
stack_top:

.global idt_entries
.align 16
idt_entries:
    .skip 2048 # 256 entries * 8 bytes each

.section .text
.code32
.global _start
_start:
    cli

    # Save Multiboot registers in EDX and EBP before we overwrite other registers
    mov %eax, %edx # magic
    mov %ebx, %ebp # pointer to multiboot_info

    # Setup stack pointer
    mov $stack_top, %esp

    # Zero out page tables
    mov $pml4, %edi
    xor %eax, %eax
    mov $3072, %ecx # 3 tables * 1024 dwords each
    rep stosl

    # PML4[0] = PDPT | 3
    mov $pml4, %edi
    mov $pdpt, %eax
    or $3, %eax
    mov %eax, (%edi)

    # PDPT[0] = PDT | 3
    mov $pdpt, %edi
    mov $pdt, %eax
    or $3, %eax
    mov %eax, (%edi)

    # PDT[0..7] = Map first 16MB (8 entries * 2MB each) using Huge Pages
    mov $pdt, %edi
    mov $0x83, %eax
    mov %eax, (%edi)
    
    mov $0x200083, %eax
    mov %eax, 8(%edi)
    
    mov $0x400083, %eax
    mov %eax, 16(%edi)
    
    mov $0x600083, %eax
    mov %eax, 24(%edi)

    mov $0x800083, %eax
    mov %eax, 32(%edi)

    mov $0xA00083, %eax
    mov %eax, 40(%edi)

    mov $0xC00083, %eax
    mov %eax, 48(%edi)

    mov $0xE00083, %eax
    mov %eax, 56(%edi)


    # Enable PAE
    mov %cr4, %eax
    or $0x20, %eax
    mov %eax, %cr4

    # Load PML4 address into CR3
    mov $pml4, %eax
    mov %eax, %cr3

    # Enable Long Mode in EFER MSR
    mov $0xC0000080, %ecx
    rdmsr
    or $0x100, %eax
    wrmsr

    # Enable paging
    mov %cr0, %eax
    or $0x80000000, %eax
    mov %eax, %cr0

    # Load GDT
    lgdt gdt64_desc

    # Jump to 64-bit Long Mode!
    ljmp $0x08, $start64

.code64
start64:
    # Set up 64-bit segment registers
    mov $0x10, %ax
    mov %ax, %ds
    mov %ax, %es
    mov %ax, %fs
    mov %ax, %gs
    mov %ax, %ss

    # Call our OS-Lang 64-bit kernel main
    mov $stack_top, %rsp

    # Pass magic and pointer as the first two arguments to kernel_main in RDI and RSI
    mov %edx, %edi # Argument 1 (magic)
    mov %ebp, %esi # Argument 2 (multiboot_info addr)

    call kernel_main

.global get_idt_addr
get_idt_addr:
    mov $idt_entries, %rax
    ret

_hang:
    cli
    hlt
    jmp _hang

.section .rodata
.align 16
gdt64:
    .quad 0x0000000000000000 # Null descriptor
    .quad 0x00209a0000000000 # 64-bit Code descriptor (selector 0x08)
    .quad 0x0000920000000000 # 64-bit Data descriptor (selector 0x10)
gdt64_desc:
    .word . - gdt64 - 1
    .long gdt64

.global outb
outb:
    mov %rdi, %rdx
    mov %rsi, %rax
    out %al, (%dx)
    ret

.global inb
inb:
    mov %rdi, %rdx
    xor %rax, %rax
    in (%dx), %al
    ret

.global outw
outw:
    mov %rdi, %rdx
    mov %rsi, %rax
    out %ax, (%dx)
    ret

.global inw
inw:
    mov %rdi, %rdx
    xor %rax, %rax
    in (%dx), %ax
    ret

.global outl
outl:
    mov %rdi, %rdx
    mov %rsi, %rax
    out %eax, (%dx)
    ret

.global inl
inl:
    mov %rdi, %rdx
    xor %rax, %rax
    in (%dx), %eax
    ret

.global switch_context
switch_context:
    # Save current task's register state
    push %rax
    push %rbx
    push %rcx
    push %rdx
    push %rsi
    push %rdi
    push %rbp
    push %r8
    push %r9
    push %r10
    push %r11
    push %r12
    push %r13
    push %r14
    push %r15
    
    # Save stack pointer in current TCB rsp field
    mov %rsp, (%rdi)
    
    # Reload CR3 register if target task uses a different page directory
    mov %cr3, %rax
    cmp %rdx, %rax
    je 1f
    mov %rdx, %cr3
1:
    # Switch to target task's stack
    mov %rsi, %rsp
    
    # Restore target task's registers
    pop %r15
    pop %r14
    pop %r13
    pop %r12
    pop %r11
    pop %r10
    pop %r9
    pop %r8
    pop %rbp
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    pop %rbx
    pop %rax
    ret

.global get_cr3
get_cr3:
    mov %cr3, %rax
    ret

.global get_divide_by_zero_isr
get_divide_by_zero_isr:
    mov $divide_by_zero_isr, %rax
    ret

.global get_task1_entry
get_task1_entry:
    mov $task1_entry, %rax
    ret

.global get_task2_entry
get_task2_entry:
    mov $task2_entry, %rax
    ret

.global get_syscall_isr
get_syscall_isr:
    mov $syscall_isr, %rax
    ret

.global syscall_isr
.extern syscall_handler
syscall_isr:
    # Save register context
    push %rax
    push %rbx
    push %rcx
    push %rdx
    push %rsi
    push %rdi
    push %rbp
    push %r8
    push %r9
    push %r10
    push %r11
    push %r12
    push %r13
    push %r14
    push %r15

    # Align parameters for System V ABI:
    # rdi: syscall number (from rax)
    # rsi: param 1 (from rdi)
    # rdx: param 2 (from rsi)
    mov %rsi, %rdx
    mov %rdi, %rsi
    mov %rax, %rdi
    call syscall_handler

    # Store return value (in rax) to the pushed rax slot (offset 112 bytes)
    mov %rax, 112(%rsp)

    # Restore register context
    pop %r15
    pop %r14
    pop %r13
    pop %r12
    pop %r11
    pop %r10
    pop %r9
    pop %r8
    pop %rbp
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    pop %rbx
    pop %rax
    iretq

.global get_mock_elf_entry
get_mock_elf_entry:
    mov $mock_elf_program, %rax
    ret

.global mock_elf_program
mock_elf_program:
    mov $1, %rax           # Syscall 1: sys_print
    mov $diag_msg, %rdi    # Parameter 1: string address
    int $0x80
    
    mov $3, %rax           # Syscall 3: sys_exit
    int $0x80

diag_msg:
    .string "Syscall: Hello from loaded ELF program using int 0x80!"

.global ap_stack_ptr
ap_stack_ptr:
    .quad 0

.global get_ap_trampoline_addr
get_ap_trampoline_addr:
    mov $ap_trampoline_start, %rax
    ret

.global get_ap_trampoline_size
get_ap_trampoline_size:
    mov $(ap_trampoline_end - ap_trampoline_start), %rax
    ret

.global set_ap_stack_ptr
set_ap_stack_ptr:
    mov %rdi, ap_stack_ptr(%rip)
    ret


.align 4096
.code16
.global ap_trampoline_start
ap_trampoline_start:
    cli
    xor %ax, %ax
    mov %ax, %ds
    mov %ax, %es
    mov %ax, %ss
    
    # Load 32-bit temporary GDT using relative offset at 0x8000
    lgdtl (ap_gdt_desc - ap_trampoline_start + 0x8000)
    
    # Enable Protected Mode (CR0 Bit 0 = 1)
    mov %cr0, %eax
    or $1, %eax
    mov %eax, %cr0
    
    # Far jump to Protected Mode
    ljmp $0x08, $(ap_start32 - ap_trampoline_start + 0x8000)

ap_gdt:
    .quad 0x0000000000000000 # Null descriptor
    .quad 0x00cf9a000000ffff # 32-bit Code descriptor (0x08)
    .quad 0x00cf92000000ffff # 32-bit Data descriptor (0x10)
ap_gdt_desc:
    .word 23 # limit (3 entries * 8 bytes - 1 = 23)
    .long (ap_gdt - ap_trampoline_start + 0x8000)

.code32
ap_start32:
    mov $0x10, %ax
    mov %ax, %ds
    mov %ax, %es
    mov %ax, %ss
    
    # Load CR3 with PML4 address
    mov $pml4, %eax
    mov %eax, %cr3
    
    # Enable PAE in CR4
    mov %cr4, %eax
    or $0x20, %eax
    mov %eax, %cr4
    
    # Enable Long Mode in EFER MSR
    mov $0xC0000080, %ecx
    rdmsr
    or $0x100, %eax
    wrmsr
    
    # Enable Paging
    mov %cr0, %eax
    or $0x80000000, %eax
    mov %eax, %cr0
    
    # Load 64-bit GDT
    lgdt gdt64_desc
    
    # Jump into 64-bit Long Mode
    ljmp $0x08, $ap_start64

.code64
.extern ap_kernel_main
ap_start64:
    mov $0x10, %ax
    mov %ax, %ds
    mov %ax, %es
    mov %ax, %fs
    mov %ax, %gs
    mov %ax, %ss
    
    # Load AP stack pointer
    mov ap_stack_ptr, %rsp
    
    # Call core entry point
    call ap_kernel_main
    
1:
    cli
    hlt
    jmp 1b

ap_trampoline_end:


.global lex_call_hook_2
.type lex_call_hook_2, @function
lex_call_hook_2:
    mov %rdi, %rax
    mov %rsi, %rdi
    mov %rdx, %rsi
    call *%rax
    ret

.global get_osext_meta_start
.type get_osext_meta_start, @function
get_osext_meta_start:
    lea __osext_meta_start(%rip), %rax
    ret

.global get_osext_meta_end
.type get_osext_meta_end, @function
get_osext_meta_end:
    lea __osext_meta_end(%rip), %rax
    ret
