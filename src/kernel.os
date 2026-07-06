# kernel.os - LeopardOS Kernel Entry Point

extern "C" fn clear_screen(color: u8)
extern "C" fn print_string(col: int, row: int, s: str, color: u8)
extern "C" fn init_idt()
extern "C" fn init_pmm(mbi_addr: ptr)
extern "C" fn init_allocator()
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)
extern "C" fn lz4_compress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int
extern "C" fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int
extern "C" fn init_zram()
extern "C" fn zram_write(idx: int, page_data: ptr) -> int
extern "C" fn zram_read(idx: int, page_data_dest: ptr) -> int

# Freestanding runtime panic handler called on exceptions
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        # Print a panic message in bright red (color 12)
        print_string(2, 15, "KERNEL PANIC!!! Exception Intercepted!", 12 as u8)
        print_string(2, 16, "System halted.", 12 as u8)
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
    # 1. Custom Boot Screen: Black background with glowing ASCII Leopard face (spots and snout)
    clear_screen(0 as u8) # 0 = Black
    
    # Print glowing golden spotted Leopard head (color 14)
    print_string(31, 6,  "   /\\       /\\   ", 14 as u8)
    print_string(31, 7,  "  /  \\__*__/  \\  ", 14 as u8)
    print_string(31, 8,  " (  * o   o *  ) ", 14 as u8)
    print_string(31, 9,  " (    .---.    ) ", 14 as u8)
    print_string(31, 10, "  \\  / * * \\  /  ", 14 as u8)
    print_string(31, 11, "   \\_________/   ", 14 as u8)
    
    # Print system name in bright white (color 15)
    print_string(30, 13, "L E O P A R D   O S", 15 as u8)
    print_string(27, 15, "Loading secure microkernel...", 8 as u8) # Dark grey
    
    # Delay for visual effect
    let mut delay: int = 0
    while delay < 50000000:
        delay = delay + 1
        
    # 2. Main System Screen Initialization
    clear_screen(1 as u8) # Clear to dark blue for main diagnostic console
    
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
    
    # Decompression Engine Verification: Decompress "AAAA AAAA" (8 bytes compressed)
    let src: ptr = malloc(8)
    let src_int: int = src as int
    
    let p_src0: ptr[u8] = src_int as ptr[u8]
    *p_src0 = 80 as u8 # Token 0x50 (5 literals, 0 match len)
    
    let offset1: int = src_int + 1
    let p_src1: ptr[u8] = offset1 as ptr[u8]
    *p_src1 = 65 as u8 # 'A'
    
    let offset2: int = src_int + 2
    let p_src2: ptr[u8] = offset2 as ptr[u8]
    *p_src2 = 65 as u8 # 'A'
    
    let offset3: int = src_int + 3
    let p_src3: ptr[u8] = offset3 as ptr[u8]
    *p_src3 = 65 as u8 # 'A'
    
    let offset4: int = src_int + 4
    let p_src4: ptr[u8] = offset4 as ptr[u8]
    *p_src4 = 65 as u8 # 'A'
    
    let offset5: int = src_int + 5
    let p_src5: ptr[u8] = offset5 as ptr[u8]
    *p_src5 = 32 as u8 # ' '
    
    let offset6: int = src_int + 6
    let p_src6: ptr[u8] = offset6 as ptr[u8]
    *p_src6 = 5 as u8 # Offset = 5 (back to first 'A')
    
    let offset7: int = src_int + 7
    let p_src7: ptr[u8] = offset7 as ptr[u8]
    *p_src7 = 0 as u8
    
    let dest: ptr = malloc(32)
    let decomp_size: int = lz4_decompress(src, dest, 8, 32)
    
    let dest_int: int = dest as int
    let offset_null: int = dest_int + decomp_size
    let p_null: ptr[u8] = offset_null as ptr[u8]
    *p_null = 0 as u8
    
    print_string(2, 10, "Decompressed output: ", 14 as u8)
    print_string(23, 10, dest as str, 11 as u8)
    
    free(src)
    free(dest)
    
    # Initialize ZRAM Dynamic Swap
    init_zram()
    
    let z_page: ptr = malloc(4096)
    let p_z: ptr[u8] = z_page as ptr[u8]
    let mut k: int = 0
    while k < 4096:
        let off: int = z_page as int + k
        let p_byte: ptr[u8] = off as ptr[u8]
        *p_byte = 67 as u8 # 'C'
        k = k + 1
        
    let w_status: int = zram_write(0, z_page)
    
    # Zero out page to ensure read back actually fetches from ZRAM
    let mut z: int = 0
    while z < 4096:
        let off: int = z_page as int + z
        let p_byte: ptr[u8] = off as ptr[u8]
        *p_byte = 0 as u8
        z = z + 1
        
    let r_status: int = zram_read(0, z_page)
    
    # Read first character of retrieved page (should be 'C' = 67)
    let char0: u8 = *p_z
    let offset_c1: int = z_page as int + 1
    let p_c1: ptr[u8] = offset_c1 as ptr[u8]
    let char1: u8 = *p_c1
    
    # Get compressed size
    let zram_free_ptr_storage: int = 4198384 # 0x400FF0
    let p_free: ptr[int] = zram_free_ptr_storage as ptr[int]
    let free_ptr: int = *p_free
    let comp_size: int = free_ptr - 4198400 # free_ptr - 0x401000
    
    print_string(2, 11, "ZRAM recovered ch0/ch1: ", 10 as u8)
    # Print the characters as bytes to confirm
    print_hex(26, 11, char0 as int, 10 as u8)
    print_hex(45, 11, char1 as int, 10 as u8)
    print_string(64, 11, "Size: ", 10 as u8)
    print_hex(70, 11, comp_size, 10 as u8)
    
    free(z_page)
    
    # Exception handling verification: trigger Divide-by-Zero
    print_string(2, 12, "Status: Testing exceptions, triggering division-by-zero...", 14 as u8)
    
    let a: u32 = 10 as u32
    let b: u32 = 0 as u32
    let c: u32 = a / b
    
    # We should never reach here if exception interception succeeds
    print_string(2, 13, "Error: Exception verification failed!", 12 as u8)
    
    while 1 == 1:
        halt()
