# idt.os - 64-bit IDT Setup for LeopardOS

extern "C" fn get_idt_addr() -> ptr
extern "C" fn on_panic(file: ptr, line: u32, reason: ptr)

@packed
struct IDTEntry:
    offset_low: u16
    selector: u16
    ist: u8
    type_attr: u8
    offset_mid: u16
    offset_high: u32
    zero: u32

@packed
struct IDTPointer:
    limit: u16
    base: ptr

# High-level Divide-by-Zero exception handler
fn divide_by_zero_handler():
    on_panic("idt.os" as ptr, 42 as u32, "Divide by Zero Exception Caught!" as ptr)

# Low-level naked 64-bit Divide-by-Zero ISR wrapper
@naked
fn divide_by_zero_isr():
    unsafe:
        asm("push %rax", in: 0)
        asm("push %rcx", in: 0)
        asm("push %rdx", in: 0)
        asm("push %rsi", in: 0)
        asm("push %rdi", in: 0)
        asm("push %r8", in: 0)
        asm("push %r9", in: 0)
        asm("push %r10", in: 0)
        asm("push %r11", in: 0)
        
        asm("call divide_by_zero_handler", in: 0)
        
        asm("pop %r11", in: 0)
        asm("pop %r10", in: 0)
        asm("pop %r9", in: 0)
        asm("pop %r8", in: 0)
        asm("pop %rdi", in: 0)
        asm("pop %rsi", in: 0)
        asm("pop %rdx", in: 0)
        asm("pop %rcx", in: 0)
        asm("pop %rax", in: 0)
        asm("iretq", in: 0)

# Helper to configure a gate in the 64-bit IDT
@unsafe
fn set_idt_gate(num: int, handler_addr: int, selector: u16, flags: u8):
    let idt_base: int = get_idt_addr() as int
    let entry_offset: int = num * 16
    let entry_addr: int = idt_base + entry_offset
    
    let temp1: int = handler_addr & 65535
    let offset_low: u16 = temp1 as u16
    
    let temp2: int = handler_addr >> 16
    let temp3: int = temp2 & 65535
    let offset_mid: u16 = temp3 as u16
    
    let temp4: int = handler_addr >> 32
    let temp5: int = temp4 & 4294967295
    let offset_high: u32 = temp5 as u32
    
    let addr2: int = entry_addr + 2
    let addr4: int = entry_addr + 4
    let addr5: int = entry_addr + 5
    let addr6: int = entry_addr + 6
    let addr8: int = entry_addr + 8
    let addr12: int = entry_addr + 12
    
    let offset_low_ptr: ptr[u16] = entry_addr as ptr[u16]
    let selector_ptr: ptr[u16] = addr2 as ptr[u16]
    let ist_ptr: ptr[u8] = addr4 as ptr[u8]
    let type_attr_ptr: ptr[u8] = addr5 as ptr[u8]
    let offset_mid_ptr: ptr[u16] = addr6 as ptr[u16]
    let offset_high_ptr: ptr[u32] = addr8 as ptr[u32]
    let zero_ptr: ptr[u32] = addr12 as ptr[u32]
    
    *offset_low_ptr = offset_low
    *selector_ptr = selector
    *ist_ptr = 0 as u8
    *type_attr_ptr = flags
    *offset_mid_ptr = offset_mid
    *offset_high_ptr = offset_high
    *zero_ptr = 0 as u32

extern "C" fn get_divide_by_zero_isr() -> int
extern "C" fn get_syscall_isr() -> int

# Initialize and load the IDT
@unsafe
fn init_idt():
    let limit: u16 = 4095 as u16
    let base: ptr = get_idt_addr()
    
    let mut idtp: IDTPointer = IDTPointer { limit: limit, base: base }
    
    let isr_addr: int = get_divide_by_zero_isr()
    set_idt_gate(0, isr_addr, 8 as u16, 142 as u8) # Code segment 0x08, flags 0x8E
    
    let syscall_isr_addr: int = get_syscall_isr()
    set_idt_gate(128, syscall_isr_addr, 8 as u16, 238 as u8) # Code segment 0x08, flags 0xEE (DPL=3)
    
    let idtp_ptr: ptr = &idtp as ptr
    asm("lidt ($0)", in: idtp_ptr)
