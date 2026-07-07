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

# Phase 6 imports
extern "C" fn update_cursor(x: int, y: int)
extern "C" fn disable_cursor()
extern "C" fn init_keyboard()
extern "C" fn scancode_to_utf8(scancode: u8, dest: ptr) -> int
extern "C" fn poll_keyboard() -> u8
extern "C" fn cvfs_open(archive_ptr: ptr, filename: str) -> int
extern "C" fn cvfs_read(archive_ptr: ptr, fd: int, dest_buf: ptr) -> int
extern "C" fn cvfs_get_uncompressed_size(archive_ptr: ptr, fd: int) -> int

# Freestanding runtime panic handler called on exceptions
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        # Print a panic message in bright red (color 12)
        print_string(2, 17, "KERNEL PANIC!!! Exception Intercepted!", 12 as u8)
        print_string(2, 18, "System halted.", 12 as u8)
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
    print_hex(26, 11, char0 as int, 10 as u8)
    print_hex(45, 11, char1 as int, 10 as u8)
    print_string(64, 11, "Size: ", 10 as u8)
    print_hex(70, 11, comp_size, 10 as u8)
    
    free(z_page)
    
    # Phase 6 Verification: CVFS file reading
    # Construct a 64-byte mock CVFS archive at heap
    let archive: ptr = malloc(64)
    let arch_int: int = archive as int
    
    # Header: Magic 0x46535643, Count 1
    let p_arch: ptr[u32] = arch_int as ptr[u32]
    *p_arch = 1179866691 as u32
    
    let arch_off4: int = arch_int + 4
    let p_off4: ptr[u32] = arch_off4 as ptr[u32]
    *p_off4 = 1 as u32
    
    # Entry 0: filename "test.txt", offset 56, comp_size 8, uncomp_size 9
    let fn_addr: int = arch_int + 8
    let p_fn: ptr[u8] = fn_addr as ptr[u8]
    *p_fn = 116 as u8 # 't'
    
    let fn_off1: int = fn_addr + 1
    let p_fn1: ptr[u8] = fn_off1 as ptr[u8]
    *p_fn1 = 101 as u8 # 'e'
    
    let fn_off2: int = fn_addr + 2
    let p_fn2: ptr[u8] = fn_off2 as ptr[u8]
    *p_fn2 = 115 as u8 # 's'
    
    let fn_off3: int = fn_addr + 3
    let p_fn3: ptr[u8] = fn_off3 as ptr[u8]
    *p_fn3 = 116 as u8 # 't'
    
    let fn_off4: int = fn_addr + 4
    let p_fn4: ptr[u8] = fn_off4 as ptr[u8]
    *p_fn4 = 46 as u8 # '.'
    
    let fn_off5: int = fn_addr + 5
    let p_fn5: ptr[u8] = fn_off5 as ptr[u8]
    *p_fn5 = 116 as u8 # 't'
    
    let fn_off6: int = fn_addr + 6
    let p_fn6: ptr[u8] = fn_off6 as ptr[u8]
    *p_fn6 = 120 as u8 # 'x'
    
    let fn_off7: int = fn_addr + 7
    let p_fn7: ptr[u8] = fn_off7 as ptr[u8]
    *p_fn7 = 116 as u8 # 't'
    
    let mut fn_idx: int = 8
    while fn_idx < 32:
        let fn_off_z: int = fn_addr + fn_idx
        let p_fn_z: ptr[u8] = fn_off_z as ptr[u8]
        *p_fn_z = 0 as u8
        fn_idx = fn_idx + 1
        
    let ent_off: int = fn_addr + 32
    let p_ent_off: ptr[u32] = ent_off as ptr[u32]
    *p_ent_off = 56 as u32
    
    let ent_csz: int = fn_addr + 36
    let p_ent_csz: ptr[u32] = ent_csz as ptr[u32]
    *p_ent_csz = 8 as u32
    
    let ent_usz: int = fn_addr + 40
    let p_ent_usz: ptr[u32] = ent_usz as ptr[u32]
    *p_ent_usz = 9 as u32
    
    # Data section: [0x50, 0x41, 0x41, 0x41, 0x41, 0x20, 0x05, 0x00]
    let data_addr: int = arch_int + 56
    let p_data: ptr[u8] = data_addr as ptr[u8]
    *p_data = 80 as u8 # 0x50
    
    let d_off1: int = data_addr + 1
    let p_d1: ptr[u8] = d_off1 as ptr[u8]
    *p_d1 = 65 as u8 # 'A'
    
    let d_off2: int = data_addr + 2
    let p_d2: ptr[u8] = d_off2 as ptr[u8]
    *p_d2 = 65 as u8
    
    let d_off3: int = data_addr + 3
    let p_d3: ptr[u8] = d_off3 as ptr[u8]
    *p_d3 = 65 as u8
    
    let d_off4: int = data_addr + 4
    let p_d4: ptr[u8] = d_off4 as ptr[u8]
    *p_d4 = 65 as u8
    
    let d_off5: int = data_addr + 5
    let p_d5: ptr[u8] = d_off5 as ptr[u8]
    *p_d5 = 32 as u8
    
    let d_off6: int = data_addr + 6
    let p_d6: ptr[u8] = d_off6 as ptr[u8]
    *p_d6 = 5 as u8
    
    let d_off7: int = data_addr + 7
    let p_d7: ptr[u8] = d_off7 as ptr[u8]
    *p_d7 = 0 as u8
    
    let fd: int = cvfs_open(archive, "test.txt")
    let out_buf: ptr = malloc(32)
    let read_len: int = cvfs_read(archive, fd, out_buf)
    
    let out_buf_int: int = out_buf as int
    let null_off: int = out_buf_int + read_len
    let p_out_null: ptr[u8] = null_off as ptr[u8]
    *p_out_null = 0 as u8
    
    print_string(2, 12, "CVFS file read: ", 10 as u8)
    print_string(18, 12, out_buf as str, 11 as u8)
    
    free(archive)
    free(out_buf)
    
    # Phase 6 Verification: Keyboard Mapping to UTF-8
    init_keyboard()
    let kbd_buf: ptr = malloc(8)
    
    # Translate normal 'q' key (scancode 16)
    let len1: int = scancode_to_utf8(16 as u8, kbd_buf)
    let kbd_buf_int: int = kbd_buf as int
    let kbd_null_off1: int = kbd_buf_int + len1
    let p_kbd_null1: ptr[u8] = kbd_null_off1 as ptr[u8]
    *p_kbd_null1 = 0 as u8
    print_string(2, 13, "Kbd 'q': ", 10 as u8)
    print_string(11, 13, kbd_buf as str, 11 as u8)
    
    # Translate Unicode Cyrillic 'ф' key (scancode 26)
    let len2: int = scancode_to_utf8(26 as u8, kbd_buf)
    let kbd_null_off2: int = kbd_buf_int + len2
    let p_kbd_null2: ptr[u8] = kbd_null_off2 as ptr[u8]
    *p_kbd_null2 = 0 as u8
    
    # Print the raw UTF-8 bytes in hex to verify the mapping
    let p_kbd: ptr[u8] = kbd_buf as ptr[u8]
    let b0: u8 = *p_kbd
    
    let kbd_off1: int = kbd_buf_int + 1
    let p_kbd1: ptr[u8] = kbd_off1 as ptr[u8]
    let b1: u8 = *p_kbd1
    
    print_string(15, 13, "Unicode '[' (UTF8): ", 10 as u8)
    print_hex(35, 13, b0 as int, 11 as u8)
    print_hex(54, 13, b1 as int, 11 as u8)
    
    free(kbd_buf)
    
    # Phase 6 Verification: Update VGA hardware cursor position (Row 15, Col 2)
    update_cursor(2, 15)
    
    # Exception handling verification: trigger Divide-by-Zero
    print_string(2, 15, "Status: Testing exceptions, triggering division-by-zero...", 14 as u8)
    
    let a: u32 = 10 as u32
    let b: u32 = 0 as u32
    let c: u32 = a / b
    
    # We should never reach here if exception interception succeeds
    print_string(2, 16, "Error: Exception verification failed!", 12 as u8)
    
    while 1 == 1:
        halt()
