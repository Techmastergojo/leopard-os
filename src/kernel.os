# kernel.os - LeopardOS Kernel Entry Point

extern "C" fn clear_screen(color: u8)
extern "C" fn print_string(col: int, row: int, s: str, color: u8)
extern "C" fn init_idt()
extern "C" fn init_pmm(mbi_addr: ptr)
extern "C" fn init_allocator()
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)

# Freestanding runtime panic handler called on exceptions
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        # Print a panic message in bright red (color 12)
        print_string(2, 11, "KERNEL PANIC!!! Exception Intercepted!", 12 as u8)
        print_string(2, 12, "System halted.", 12 as u8)
        cli()
        halt()

# Helper to print a 64-bit integer to the VGA text screen in hexadecimal
@unsafe
fn print_hex(col: int, row: int, val: int, color: u8):
    let mut temp_s: [u8; 19] = [0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8]
    temp_s[0] = 48 as u8  # '0'
    temp_s[1] = 120 as u8 # 'x'
    
    let mut i: int = 0
    while i < 16:
        # Extract 4-bit nibbles from high to low
        let temp_shift: int = 15 - i
        let shift: int = temp_shift * 4
        let temp_val: int = val >> shift
        let nibble: int = temp_val & 15
        
        let mut char_code: u8 = 0 as u8
        if nibble < 10:
            let temp_code: int = nibble + 48
            char_code = temp_code as u8
        else:
            let temp_code: int = nibble + 55
            char_code = temp_code as u8
            
        let idx: int = i + 2
        temp_s[idx] = char_code
        i = i + 1
        
    temp_s[18] = 0 as u8 # null-terminator
    
    # Blit string directly to VGA framebuffer (0xB8000)
    let row_offset: int = row * 160
    let col_offset: int = col * 2
    let mut vga_offset: int = row_offset + col_offset
    
    let mut j: int = 0
    while j < 18:
        let char_val: u8 = temp_s[j]
        let vga_addr: int = 753664 + vga_offset # 0xB8000
        
        let p_vga_char: ptr[u8] = vga_addr as ptr[u8]
        *p_vga_char = char_val
        
        let offset1: int = vga_addr + 1
        let p_vga_attr: ptr[u8] = offset1 as ptr[u8]
        *p_vga_attr = color
        
        vga_offset = vga_offset + 2
        j = j + 1

@unsafe
fn kernel_main(magic: u32, addr: ptr):
    # Clear screen with dark blue attribute (0x01) for premium feel
    clear_screen(1 as u8)
    
    # Boot banner (Gold/Yellow attribute 14)
    print_string(2, 1, "LeopardOS 64-bit Kernel v1.0.0", 14 as u8)
    print_string(2, 2, "==================================", 14 as u8)
    
    # Print welcome messages with green attribute (0x0A)
    print_string(2, 3, "Status: Booted successfully in 64-bit Long Mode!", 10 as u8)
    
    # Initialize the Interrupt Descriptor Table (IDT)
    init_idt()
    print_string(2, 4, "Status: 64-bit Interrupt Descriptor Table loaded!", 10 as u8)
    
    # Initialize the Physical Memory Manager
    init_pmm(addr)
    print_string(2, 5, "Status: Physical Memory Manager (PMM) loaded!", 10 as u8)
    
    # Initialize the Heap Allocator
    init_allocator()
    print_string(2, 6, "Status: Heap Allocator (Slab/First-Fit) active!", 10 as u8)
    
    # Allocation verification tests
    let p1: ptr = malloc(128)
    let p2: ptr = malloc(256)
    
    print_string(2, 7, "Heap Alloc p1: ", 11 as u8)
    print_hex(17, 7, p1 as int, 11 as u8)
    
    print_string(2, 8, "Heap Alloc p2: ", 11 as u8)
    print_hex(17, 8, p2 as int, 11 as u8)
    
    free(p1)
    free(p2)
    print_string(2, 9, "Status: Heap verification completed!", 10 as u8)
    
    # Exception handling verification: trigger Divide-by-Zero
    print_string(2, 10, "Status: Testing exceptions, triggering division-by-zero...", 14 as u8)
    
    let a: u32 = 10 as u32
    let b: u32 = 0 as u32
    let c: u32 = a / b
    
    # We should never reach here if exception interception succeeds
    print_string(2, 11, "Error: Exception verification failed!", 12 as u8)
    
    while 1 == 1:
        halt()
