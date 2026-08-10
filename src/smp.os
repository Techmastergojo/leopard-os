# smp.os - Multi-Core Symmetric Multiprocessing (SMP) Bootloader

extern "C" fn get_ap_trampoline_addr() -> int
extern "C" fn get_ap_trampoline_size() -> int
extern "C" fn set_ap_stack_ptr(addr: int)
extern "C" fn alloc_page() -> ptr
extern "C" fn print_string(c: int, r: int, s: str, color: u8)
extern "C" fn get_cr3() -> int
extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)

@unsafe
fn lapic_read(reg: int) -> int:
    let addr: int = 4276092928 + reg # 0xFEE00000 + reg
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn lapic_write(reg: int, value: int):
    let addr: int = 4276092928 + reg
    let p: ptr[int] = addr as ptr[int]
    *p = value

@unsafe
fn smp_delay(count: int):
    let mut i: int = 0
    while i < count:
        i = i + 1

# Initialize Local APIC on the current CPU core
@unsafe
fn init_lapic():
    # Map the LAPIC register page: 4276092928 (0xFEE00000)
    let lapic_phys: int = 4276092928
    let cr3_val: int = get_cr3()
    map_page(cr3_val as ptr, lapic_phys, lapic_phys, 7)
    
    # Enable LAPIC: write Spurious Vector = 0xFF (255) | APIC Enable (256) = 511 to register 0xF0 (240)
    lapic_write(240, 511)

@unsafe
fn get_ap_booted_flag() -> int:
    let p: ptr[int] = 4197872 as ptr[int] # 0x400DF0
    return *p

@unsafe
fn set_ap_booted_flag(val: int):
    let p: ptr[int] = 4197872 as ptr[int] # 0x400DF0
    *p = val

# Entry point for Application Processor (AP) cores
@unsafe
fn ap_kernel_main():
    # 1. Initialize Local APIC on this core
    init_lapic()
    
    # 2. Set the synchronization flag to notify the BSP core
    set_ap_booted_flag(1)
    
    # 3. Print verification from the booted core
    print_string(2, 17, "SMP: Application Processor Core 1 booted successfully!", 10 as u8)
    
    while 1 == 1:
        asm("hlt", in: 0)

@unsafe
fn boot_ap_cores():
    let mut i: int = 0
    let mut booted: int = 0
    let mut src_addr: int = 0
    let mut size: int = 0
    let mut dest_addr: int = 0
    let mut src_byte_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut dest_byte_addr: int = 0
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    let mut ap_stack: ptr = 0 as ptr
    let mut ap_stack_int: int = 0
    let mut ap_stack_top: int = 0

    # 1. Copy the 16-bit real-mode trampoline code to physical page 0x8000
    src_addr = get_ap_trampoline_addr()
    size = get_ap_trampoline_size()
    dest_addr = 32768 # physical address 0x8000
    
    i = 0
    while i < size:
        src_byte_addr = src_addr + i
        p_src = src_byte_addr as ptr[u8]
        
        dest_byte_addr = dest_addr + i
        p_dest = dest_byte_addr as ptr[u8]
        *p_dest = *p_src
        i = i + 1
        
    print_string(2, 16, "SMP: Trampoline copied to physical 0x8000.", 10 as u8)
    
    # 2. Allocate stack page for Core 1 (AP)
    ap_stack = alloc_page()
    ap_stack_int = ap_stack as int
    ap_stack_top = ap_stack_int + 4096 # Stack grows down
    set_ap_stack_ptr(ap_stack_top)
    
    # 3. Reset AP booted flag
    set_ap_booted_flag(0)
    
    # 4. Trigger AP Core 1 via LAPIC IPIs
    # Destination APIC ID 1
    lapic_write(784, 1 << 24)
    
    # Send INIT IPI (reg 768, value 0xC500 = 50432)
    lapic_write(768, 50432)
    smp_delay(5000000)
    
    # Send STARTUP IPI (reg 768, value 0x608 = 1544, triggers vector 0x08 -> 0x8000)
    lapic_write(768, 1544)
    smp_delay(500000)
    
    # If not booted, send second SIPI
    booted = get_ap_booted_flag()
    if booted == 0:
        lapic_write(768, 1544)
        smp_delay(1000000)
