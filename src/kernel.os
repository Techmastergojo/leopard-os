# kernel.os - LeopardOS Kernel Entry Point

extern "C" fn clear_screen(color: u8)
extern "C" fn print_char(c: int, r: int, ch: u8, color: u8)
extern "C" fn print_string(c: int, r: int, s: str, color: u8)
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

# Phase 7 scheduler/IPC imports
extern "C" fn init_scheduler()
extern "C" fn create_task(entry: ptr, cr3: int, cap: int) -> int
extern "C" fn yield_task()
extern "C" fn ipc_send_small(sender_id: int, receiver_id: int, src_buf: ptr, dest_buf: ptr, size: int) -> int
extern "C" fn ipc_transfer_page(sender_id: int, receiver_id: int, src_virt: int, dest_virt: int) -> int

extern "C" fn get_cr3() -> int
extern "C" fn get_task1_entry() -> int
extern "C" fn get_task2_entry() -> int

extern "C" fn get_mouse_b1() -> int

extern "C" fn extensions_init()

# Phase 8 imports
extern "C" fn init_ahci() -> int
extern "C" fn mount_fs() -> int
extern "C" fn write_file(filename: str, src_buf: ptr, size: int) -> int
extern "C" fn read_file(filename: str, dest_buf: ptr) -> int

# Phase 9 imports
extern "C" fn get_mock_elf_entry() -> int
extern "C" fn elf_load_and_spawn(elf_ptr: ptr, size: int, cap_token: int) -> int

# Phase 10 imports
extern "C" fn init_lapic()
extern "C" fn boot_ap_cores()

# Phase 11 imports
extern "C" fn init_usb() -> int
extern "C" fn poll_usb_mouse() -> int
extern "C" fn poll_usb_keyboard() -> u8
extern "C" fn get_usb_init_status() -> int

# Phase 12 imports
extern "C" fn init_graphics(mbi_addr: ptr) -> int
extern "C" fn compose_gui(typed_buf: str, usb_status: str, fs_status: str)

# Freestanding runtime panic handler called on exceptions
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        # Print a panic message in bright red (color 12)
        print_string(2, 23, "KERNEL PANIC!!! Exception Intercepted!", 12 as u8)
        print_string(2, 24, "System halted.", 12 as u8)
        cli()
        halt()

# Helper to print a 64-bit integer to the VGA text screen in hexadecimal
@unsafe
fn print_hex(cx: int, ry: int, val: int, color: u8):
    let mut temp_s: [u8; 19] = [0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8, 0 as u8]
    temp_s[0] = 48 as u8  # '0'
    temp_s[1] = 120 as u8 # 'x'
    
    let mut i: int = 0
    let mut temp_shift: int = 0
    let mut shift: int = 0
    let mut temp_val: int = 0
    let mut nibble: int = 0
    let mut char_code: u8 = 0 as u8
    let mut temp_code: int = 0
    let mut idx: int = 0
    
    while i < 16:
        # Extract 4-bit nibbles from high to low
        temp_shift = 15 - i
        shift = temp_shift * 4
        temp_val = val >> shift
        nibble = temp_val & 15
        
        char_code = 0 as u8
        if nibble < 10:
            temp_code = nibble + 48
            char_code = temp_code as u8
        else:
            temp_code = nibble + 55
            char_code = temp_code as u8
            
        idx = i + 2
        temp_s[idx] = char_code
        i = i + 1
        
    temp_s[18] = 0 as u8 # null-terminator
    
    # Blit string directly to VGA framebuffer (0xB8000)
    let row_offset: int = ry * 160
    let col_offset: int = cx * 2
    let mut vga_offset: int = row_offset + col_offset
    
    let mut j: int = 0
    let mut char_val: u8 = 0 as u8
    let mut vga_addr: int = 0
    let mut p_vga_char: ptr[u8] = 0 as ptr[u8]
    let mut offset1: int = 0
    let mut p_vga_attr: ptr[u8] = 0 as ptr[u8]
    
    while j < 18:
        char_val = temp_s[j]
        vga_addr = 753664 + vga_offset # 0xB8000
        
        p_vga_char = vga_addr as ptr[u8]
        *p_vga_char = char_val
        
        offset1 = vga_addr + 1
        p_vga_attr = offset1 as ptr[u8]
        *p_vga_attr = color
        
        vga_offset = vga_offset + 2
        j = j + 1

# Verification Task 1
@unsafe
fn task1_entry():
    print_string(2, 17, "Task 1: Running, executing yield...", 11 as u8)
    yield_task()
    
    # Resumed after yield! Test Copy IPC
    print_string(2, 19, "Task 1: Testing Copy IPC...", 11 as u8)
    let src_msg: ptr = malloc(32)
    let src_msg_int: int = src_msg as int
    let p_src: ptr[u8] = src_msg as ptr[u8]
    *p_src = 83 as u8 # 'S'
    let offset_s1: int = src_msg_int + 1
    let p_src1: ptr[u8] = offset_s1 as ptr[u8]
    *p_src1 = 69 as u8 # 'E'
    let offset_s2: int = src_msg_int + 2
    let p_src2: ptr[u8] = offset_s2 as ptr[u8]
    *p_src2 = 67 as u8 # 'C'
    let offset_s3: int = src_msg_int + 3
    let p_src3: ptr[u8] = offset_s3 as ptr[u8]
    *p_src3 = 0 as u8
    
    let dest_msg: ptr = malloc(32)
    let dest_msg_int: int = dest_msg as int
    let p_dest: ptr[u8] = dest_msg as ptr[u8]
    *p_dest = 0 as u8
    
    # Send from Task 1 to Task 2
    let status: int = ipc_send_small(1, 2, src_msg, dest_msg, 4)
    
    print_string(2, 20, "Task 1: IPC status: ", 11 as u8)
    print_hex(22, 20, status, 11 as u8)
    print_string(2, 21, "Task 1: Received buffer: ", 11 as u8)
    print_string(26, 21, dest_msg as str, 10 as u8)
    
    free(src_msg)
    free(dest_msg)
    
    # Final yield back to Task 2 to finalize tests
    yield_task()
    
    while 1 == 1:
        yield_task()

# Verification Task 2
@unsafe
fn task2_entry():
    print_string(2, 18, "Task 2: Running, yielding back to Task 1...", 13 as u8)
    yield_task()
    
    # Resumed after Task 1 completes IPC tests
    print_string(2, 22, "Task 2: Completed, yielding back to kernel...", 13 as u8)
    yield_task()
    
    while 1 == 1:
        yield_task()

@unsafe
fn kernel_main(magic: u32, addr: ptr):
    # Declare all variables at the beginning to avoid stack exhaustion in loops
    let mut delay: int = 0
    let mut p1: ptr = 0 as ptr
    let mut p2: ptr = 0 as ptr
    let mut src: ptr = 0 as ptr
    let mut src_int: int = 0
    let mut p_src0: ptr[u8] = 0 as ptr[u8]
    let mut offset1: int = 0
    let mut p_src1: ptr[u8] = 0 as ptr[u8]
    let mut offset2: int = 0
    let mut p_src2: ptr[u8] = 0 as ptr[u8]
    let mut offset3: int = 0
    let mut p_src3: ptr[u8] = 0 as ptr[u8]
    let mut offset4: int = 0
    let mut p_src4: ptr[u8] = 0 as ptr[u8]
    let mut offset5: int = 0
    let mut p_src5: ptr[u8] = 0 as ptr[u8]
    let mut offset6: int = 0
    let mut p_src6: ptr[u8] = 0 as ptr[u8]
    let mut offset7: int = 0
    let mut p_src7: ptr[u8] = 0 as ptr[u8]
    let mut dest: ptr = 0 as ptr
    let mut decomp_size: int = 0
    let mut dest_int: int = 0
    let mut offset_null: int = 0
    let mut p_null: ptr[u8] = 0 as ptr[u8]
    
    let mut z_page: ptr = 0 as ptr
    let mut p_z: ptr[u8] = 0 as ptr[u8]
    let mut k: int = 0
    let mut off: int = 0
    let mut p_byte: ptr[u8] = 0 as ptr[u8]
    let mut w_status: int = 0
    let mut z: int = 0
    let mut r_status: int = 0
    let mut char0: u8 = 0 as u8
    let mut offset_c1: int = 0
    let mut p_c1: ptr[u8] = 0 as ptr[u8]
    let mut char1: u8 = 0 as u8
    let mut zram_free_ptr_storage: int = 0
    let mut p_free: ptr[int] = 0 as ptr[int]
    let mut free_ptr: int = 0
    let mut comp_size: int = 0
    
    let mut archive: ptr = 0 as ptr
    let mut arch_int: int = 0
    let mut p_arch: ptr[u32] = 0 as ptr[u32]
    let mut arch_off4: int = 0
    let mut p_off4: ptr[u32] = 0 as ptr[u32]
    let mut fn_addr: int = 0
    let mut p_fn: ptr[u8] = 0 as ptr[u8]
    let mut fn_off1: int = 0
    let mut p_fn1: ptr[u8] = 0 as ptr[u8]
    let mut fn_off2: int = 0
    let mut p_fn2: ptr[u8] = 0 as ptr[u8]
    let mut fn_off3: int = 0
    let mut p_fn3: ptr[u8] = 0 as ptr[u8]
    let mut fn_off4: int = 0
    let mut p_fn4: ptr[u8] = 0 as ptr[u8]
    let mut fn_off5: int = 0
    let mut p_fn5: ptr[u8] = 0 as ptr[u8]
    let mut fn_off6: int = 0
    let mut p_fn6: ptr[u8] = 0 as ptr[u8]
    let mut fn_off7: int = 0
    let mut p_fn7: ptr[u8] = 0 as ptr[u8]
    let mut fn_idx: int = 0
    let mut fn_off_z: int = 0
    let mut p_fn_z: ptr[u8] = 0 as ptr[u8]
    let mut ent_off: int = 0
    let mut p_ent_off: ptr[u32] = 0 as ptr[u32]
    let mut ent_csz: int = 0
    let mut p_ent_csz: ptr[u32] = 0 as ptr[u32]
    let mut ent_usz: int = 0
    let mut p_ent_usz: ptr[u32] = 0 as ptr[u32]
    let mut data_addr: int = 0
    let mut p_data: ptr[u8] = 0 as ptr[u8]
    let mut d_off1: int = 0
    let mut p_d1: ptr[u8] = 0 as ptr[u8]
    let mut d_off2: int = 0
    let mut p_d2: ptr[u8] = 0 as ptr[u8]
    let mut d_off3: int = 0
    let mut p_d3: ptr[u8] = 0 as ptr[u8]
    let mut d_off4: int = 0
    let mut p_d4: ptr[u8] = 0 as ptr[u8]
    let mut d_off5: int = 0
    let mut p_d5: ptr[u8] = 0 as ptr[u8]
    let mut d_off6: int = 0
    let mut p_d6: ptr[u8] = 0 as ptr[u8]
    let mut d_off7: int = 0
    let mut p_d7: ptr[u8] = 0 as ptr[u8]
    
    let mut fd: int = 0
    let mut out_buf: ptr = 0 as ptr
    let mut read_len: int = 0
    let mut out_buf_int: int = 0
    let mut null_off: int = 0
    let mut p_out_null: ptr[u8] = 0 as ptr[u8]
    
    let mut kbd_buf: ptr = 0 as ptr
    let mut len1: int = 0
    let mut kbd_buf_int: int = 0
    let mut kbd_null_off1: int = 0
    let mut p_kbd_null1: ptr[u8] = 0 as ptr[u8]
    let mut len2: int = 0
    let mut kbd_null_off2: int = 0
    let mut p_kbd_null2: ptr[u8] = 0 as ptr[u8]
    let mut p_kbd: ptr[u8] = 0 as ptr[u8]
    let mut b0: u8 = 0 as u8
    let mut kbd_off1: int = 0
    let mut p_kbd1: ptr[u8] = 0 as ptr[u8]
    let mut b1: u8 = 0 as u8
    
    let mut a: u32 = 0 as u32
    let mut b: u32 = 0 as u32
    let mut c: u32 = 0 as u32
    
    let mut cur_col: int = 0
    let mut cur_row: int = 0
    let mut scancode: u8 = 0 as u8
    let mut char_len: int = 0
    
    let mut cr3_val: int = 0
    let mut t1: int = 0
    let mut t2: int = 0
    let mut ahci_res: int = 0
    let mut mount_res: int = 0
    let mut diag_str: str = ""
    let mut diag_len: int = 0
    let mut write_res: int = 0
    let mut read_buf: ptr = 0 as ptr
    let mut read_res: int = 0
    let mut term_addr: int = 0
    let mut p_term: ptr[u8] = 0 as ptr[u8]
    let mut elf_file: ptr = 0 as ptr
    let mut t3: int = 0
    let mut j: int = 0
    let mut k_copy: int = 0
    let mut code_src: int = 0
    let mut code_dest: int = 0
    let mut src_byte_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut dest_byte_addr: int = 0
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    let mut usb_res: int = 0
    let mut usb_status_str: str = ""
    let mut fs_status_str: str = ""
    let mut g_res: int = 0
    let mut typed_str_buf: ptr = 0 as ptr
    let mut typed_len: int = 0
    let mut needs_redraw: int = 0
    let mut mouse_moved: int = 0
    let mut usb_scancode: u8 = 0 as u8
    let mut usb_ok_val: int = 0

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
    delay = 0
    while delay < 500000:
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
    
    # Initialize Local APIC and Boot AP cores
    init_lapic()
    print_string(2, 18, "Status: Local APIC initialized on Boot Core!", 10 as u8)
    boot_ap_cores()
    usb_res = init_usb()
    
    # Allocation verification tests
    p1 = malloc(128)
    p2 = malloc(256)
    
    print_string(2, 7, "Heap Alloc p1: ", 11 as u8)
    print_hex(17, 7, p1 as int, 11 as u8)
    
    print_string(2, 8, "Heap Alloc p2: ", 11 as u8)
    print_hex(17, 8, p2 as int, 11 as u8)
    
    free(p1)
    free(p2)
    print_string(2, 9, "Status: Heap verification completed!", 10 as u8)
    
    # Decompression Engine Verification: Decompress "AAAA AAAA" (8 bytes compressed)
    src = malloc(8)
    src_int = src as int
    
    p_src0 = src_int as ptr[u8]
    *p_src0 = 80 as u8 # Token 0x50 (5 literals, 0 match len)
    
    offset1 = src_int + 1
    p_src1 = offset1 as ptr[u8]
    *p_src1 = 65 as u8 # 'A'
    
    offset2 = src_int + 2
    p_src2 = offset2 as ptr[u8]
    *p_src2 = 65 as u8 # 'A'
    
    offset3 = src_int + 3
    p_src3 = offset3 as ptr[u8]
    *p_src3 = 65 as u8 # 'A'
    
    offset4 = src_int + 4
    p_src4 = offset4 as ptr[u8]
    *p_src4 = 65 as u8 # 'A'
    
    offset5 = src_int + 5
    p_src5 = offset5 as ptr[u8]
    *p_src5 = 32 as u8 # ' '
    
    offset6 = src_int + 6
    p_src6 = offset6 as ptr[u8]
    *p_src6 = 5 as u8 # Offset = 5 (back to first 'A')
    
    offset7 = src_int + 7
    p_src7 = offset7 as ptr[u8]
    *p_src7 = 0 as u8
    
    dest = malloc(32)
    decomp_size = lz4_decompress(src, dest, 8, 32)
    
    dest_int = dest as int
    offset_null = dest_int + decomp_size
    p_null = offset_null as ptr[u8]
    *p_null = 0 as u8
    
    print_string(2, 10, "Decompressed output: ", 14 as u8)
    print_string(23, 10, dest as str, 11 as u8)
    
    free(src)
    free(dest)
    
    # Initialize ZRAM Dynamic Swap
    init_zram()
    
    z_page = malloc(4096)
    p_z = z_page as ptr[u8]
    
    # Populate z_page with 'C' (using outside loop variables to prevent stack leaks)
    k = 0
    while k < 4096:
        off = z_page as int + k
        p_byte = off as ptr[u8]
        *p_byte = 67 as u8 # 'C'
        k = k + 1
        
    w_status = zram_write(0, z_page)
    
    # Zero out page to ensure read back actually fetches from ZRAM
    z = 0
    while z < 4096:
        off = z_page as int + z
        p_byte = off as ptr[u8]
        *p_byte = 0 as u8
        z = z + 1
        
    r_status = zram_read(0, z_page)
    
    # Read first character of retrieved page (should be 'C' = 67)
    char0 = *p_z
    offset_c1 = z_page as int + 1
    p_c1 = offset_c1 as ptr[u8]
    char1 = *p_c1
    
    # Get compressed size
    zram_free_ptr_storage = 4198384 # 0x400FF0
    p_free = zram_free_ptr_storage as ptr[int]
    free_ptr = *p_free
    comp_size = free_ptr - 4198400 # free_ptr - 0x401000
    
    print_string(2, 11, "ZRAM recovered ch0/ch1: ", 10 as u8)
    print_hex(26, 11, char0 as int, 10 as u8)
    print_hex(45, 11, char1 as int, 10 as u8)
    print_string(64, 11, "Size: ", 10 as u8)
    print_hex(70, 11, comp_size, 10 as u8)
    
    free(z_page)
    
    # Phase 6 Verification: CVFS file reading
    # Construct a 64-byte mock CVFS archive at heap
    archive = malloc(64)
    arch_int = archive as int
    
    # Header: Magic 0x46535643, Count 1
    p_arch = arch_int as ptr[u32]
    *p_arch = 1179866691 as u32
    
    arch_off4 = arch_int + 4
    p_off4 = arch_off4 as ptr[u32]
    *p_off4 = 1 as u32
    
    # Entry 0: filename "test.txt", offset 56, comp_size 8, uncomp_size 9
    fn_addr = arch_int + 8
    p_fn = fn_addr as ptr[u8]
    *p_fn = 116 as u8 # 't'
    
    fn_off1 = fn_addr + 1
    p_fn1 = fn_off1 as ptr[u8]
    *p_fn1 = 101 as u8 # 'e'
    
    fn_off2 = fn_addr + 2
    p_fn2 = fn_off2 as ptr[u8]
    *p_fn2 = 115 as u8 # 's'
    
    fn_off3 = fn_addr + 3
    p_fn3 = fn_off3 as ptr[u8]
    *p_fn3 = 116 as u8 # 't'
    
    fn_off4 = fn_addr + 4
    p_fn4 = fn_off4 as ptr[u8]
    *p_fn4 = 46 as u8 # '.'
    
    fn_off5 = fn_addr + 5
    p_fn5 = fn_off5 as ptr[u8]
    *p_fn5 = 116 as u8 # 't'
    
    fn_off6 = fn_addr + 6
    p_fn6 = fn_off6 as ptr[u8]
    *p_fn6 = 120 as u8 # 'x'
    
    fn_off7 = fn_addr + 7
    p_fn7 = fn_off7 as ptr[u8]
    *p_fn7 = 116 as u8 # 't'
    
    fn_idx = 8
    while fn_idx < 32:
        fn_off_z = fn_addr + fn_idx
        p_fn_z = fn_off_z as ptr[u8]
        *p_fn_z = 0 as u8
        fn_idx = fn_idx + 1
        
    ent_off = fn_addr + 32
    p_ent_off = ent_off as ptr[u32]
    *p_ent_off = 56 as u32
    
    ent_csz = fn_addr + 36
    p_ent_csz = ent_csz as ptr[u32]
    *p_ent_csz = 8 as u32
    
    ent_usz = fn_addr + 40
    p_ent_usz = ent_usz as ptr[u32]
    *p_ent_usz = 9 as u32
    
    # Data section: [0x50, 0x41, 0x41, 0x41, 0x41, 0x20, 0x05, 0x00]
    data_addr = arch_int + 56
    p_data = data_addr as ptr[u8]
    *p_data = 80 as u8 # 0x50
    
    d_off1 = data_addr + 1
    p_d1 = d_off1 as ptr[u8]
    *p_d1 = 65 as u8 # 'A'
    
    d_off2 = data_addr + 2
    p_d2 = d_off2 as ptr[u8]
    *p_d2 = 65 as u8
    
    d_off3 = data_addr + 3
    p_d3 = d_off3 as ptr[u8]
    *p_d3 = 65 as u8
    
    d_off4 = data_addr + 4
    p_d4 = d_off4 as ptr[u8]
    *p_d4 = 65 as u8
    
    d_off5 = data_addr + 5
    p_d5 = d_off5 as ptr[u8]
    *p_d5 = 32 as u8
    
    d_off6 = data_addr + 6
    p_d6 = d_off6 as ptr[u8]
    *p_d6 = 5 as u8
    
    d_off7 = data_addr + 7
    p_d7 = d_off7 as ptr[u8]
    *p_d7 = 0 as u8
    
    fd = cvfs_open(archive, "test.txt")
    out_buf = malloc(32)
    read_len = cvfs_read(archive, fd, out_buf)
    
    out_buf_int = out_buf as int
    null_off = out_buf_int + read_len
    p_out_null = null_off as ptr[u8]
    *p_out_null = 0 as u8
    
    print_string(2, 12, "CVFS file read: ", 10 as u8)
    print_string(18, 12, out_buf as str, 11 as u8)
    
    free(archive)
    free(out_buf)
    
    # Phase 6 Verification: Keyboard Mapping to UTF-8
    init_keyboard()
    kbd_buf = malloc(8)
    
    # Translate normal 'q' key (scancode 16)
    len1 = scancode_to_utf8(16 as u8, kbd_buf)
    kbd_buf_int = kbd_buf as int
    kbd_null_off1 = kbd_buf_int + len1
    p_kbd_null1 = kbd_null_off1 as ptr[u8]
    *p_kbd_null1 = 0 as u8
    print_string(2, 13, "Kbd 'q': ", 10 as u8)
    print_string(11, 13, kbd_buf as str, 11 as u8)
    
    # Translate Unicode Cyrillic 'ф' key (scancode 26)
    len2 = scancode_to_utf8(26 as u8, kbd_buf)
    kbd_null_off2 = kbd_buf_int + len2
    p_kbd_null2 = kbd_null_off2 as ptr[u8]
    *p_kbd_null2 = 0 as u8
    
    # Print the raw UTF-8 bytes in hex to verify the mapping
    p_kbd = kbd_buf as ptr[u8]
    b0 = *p_kbd
    
    kbd_off1 = kbd_buf_int + 1
    p_kbd1 = kbd_off1 as ptr[u8]
    b1 = *p_kbd1
    
    print_string(15, 13, "Unicode '[' (UTF8): ", 10 as u8)
    print_hex(35, 13, b0 as int, 11 as u8)
    print_hex(54, 13, b1 as int, 11 as u8)
    
    free(kbd_buf)
    
    # Phase 6 Verification: Update VGA hardware cursor position (Row 15, Col 2)
    update_cursor(2, 15)
    
    # Phase 7 Verification: Task Scheduling & IPC
    init_scheduler()
    print_string(2, 14, "Status: Scheduler initialized!", 10 as u8)
    
    let t1_addr: int = get_task1_entry()
    cr3_val = get_cr3()
    
    t1 = create_task(t1_addr as ptr, cr3_val, 15)
    
    # Construct mock ELF64 program header in memory
    elf_file = malloc(256)
    j = 0
    while j < 256:
        let b_addr: int = elf_file as int + j
        let p_b: ptr[u8] = b_addr as ptr[u8]
        *p_b = 0 as u8
        j = j + 1
        
    # ELF64 Header fields
    let p_magic: ptr[u32] = elf_file as ptr[u32]
    *p_magic = 1179403647 # 0x464C457F (\x7F 'E' 'L' 'F')
    
    let off4: int = elf_file as int + 4
    let class_ptr: ptr[u8] = off4 as ptr[u8]
    *class_ptr = 2 as u8
    
    let off5: int = elf_file as int + 5
    let data_ptr: ptr[u8] = off5 as ptr[u8]
    *data_ptr = 1 as u8
    
    let off6: int = elf_file as int + 6
    let ver_ptr: ptr[u8] = off6 as ptr[u8]
    *ver_ptr = 1 as u8
    
    let off16: int = elf_file as int + 16
    let type_ptr: ptr[u16] = off16 as ptr[u16]
    *type_ptr = 2 as u16 # ET_EXEC
    
    let off18: int = elf_file as int + 18
    let mach_ptr: ptr[u16] = off18 as ptr[u16]
    *mach_ptr = 62 as u16 # EM_X86_64
    
    let vaddr_val: int = 536870912 # 0x20000000 (512MB)
    
    let off24: int = elf_file as int + 24
    let entry_ptr: ptr[int] = off24 as ptr[int]
    *entry_ptr = vaddr_val
    
    let off32: int = elf_file as int + 32
    let phoff_ptr: ptr[int] = off32 as ptr[int]
    *phoff_ptr = 64
    
    let off52: int = elf_file as int + 52
    let ehsz_ptr: ptr[u16] = off52 as ptr[u16]
    *ehsz_ptr = 64 as u16
    
    let off54: int = elf_file as int + 54
    let phent_ptr: ptr[u16] = off54 as ptr[u16]
    *phent_ptr = 56 as u16
    
    let off56: int = elf_file as int + 56
    let phnum_ptr: ptr[u16] = off56 as ptr[u16]
    *phnum_ptr = 1 as u16
    
    # PT_LOAD Program Header at offset 64
    let off64: int = elf_file as int + 64
    let ph_type_ptr: ptr[u32] = off64 as ptr[u32]
    *ph_type_ptr = 1 as u32 # PT_LOAD
    
    let off68: int = elf_file as int + 68
    let ph_flags_ptr: ptr[u32] = off68 as ptr[u32]
    *ph_flags_ptr = 7 as u32 # PF_X | PF_W | PF_R
    
    let off72: int = elf_file as int + 72
    let ph_offset_ptr: ptr[int] = off72 as ptr[int]
    *ph_offset_ptr = 120
    
    let off80: int = elf_file as int + 80
    let ph_vaddr_ptr: ptr[int] = off80 as ptr[int]
    *ph_vaddr_ptr = vaddr_val
    
    let off96: int = elf_file as int + 96
    let ph_filesz_ptr: ptr[int] = off96 as ptr[int]
    *ph_filesz_ptr = 25
    
    let off104: int = elf_file as int + 104
    let ph_memsz_ptr: ptr[int] = off104 as ptr[int]
    *ph_memsz_ptr = 25
    
    # Copy mock program code bytes into the ELF buffer at offset 120
    code_src = get_mock_elf_entry() + 8
    code_dest = elf_file as int + 120
    k_copy = 0
    while k_copy < 25:
        src_byte_addr = code_src + k_copy
        p_src = src_byte_addr as ptr[u8]
        dest_byte_addr = code_dest + k_copy
        p_dest = dest_byte_addr as ptr[u8]
        *p_dest = *p_src
        k_copy = k_copy + 1
        
    # Spawn Tasks using ELF loader
    t2 = elf_load_and_spawn(elf_file, 128, 15) # CAP_WRITE enabled
    t3 = elf_load_and_spawn(elf_file, 128, 14) # CAP_WRITE disabled!
    
    free(elf_file)
    
    print_string(2, 15, "Spawned T1: ", 10 as u8)
    print_hex(14, 15, t1, 10 as u8)
    print_string(25, 15, "T2 (ELF Authorized): ", 10 as u8)
    print_hex(46, 15, t2, 10 as u8)
    print_string(57, 15, "T3 (Unauthorized): ", 10 as u8)
    print_hex(76, 15, t3, 10 as u8)
    
    # Switch context to Task 1 first to start the diagnostic multitasking sequence!
    yield_task()
    
    # Returned back to Task 0 (kernel thread) after diagnostic flow completes!
    clear_screen(9 as u8) # Clear screen to dark blue for clean diagnostics layout
    print_string(2, 0, "LeopardOS Storage & Filesystem Diagnostic", 14 as u8)
    print_string(2, 1, "=========================================", 15 as u8)
    
    fs_status_str = "LeopardFS partition mount failed!"
    
    print_string(2, 3, "Status: Scanning PCI for AHCI SATA HBA...", 10 as u8)
    ahci_res = init_ahci()
    if ahci_res < 1:
        print_string(2, 4, "Status: AHCI/SATA initialization failed! Code: ", 12 as u8)
        print_hex(48, 4, ahci_res, 12 as u8)
    else:
        print_string(2, 4, "Status: AHCI SATA controller found & Port 0 active!", 10 as u8)
        mount_res = mount_fs()
        if mount_res < 1:
            print_string(2, 5, "Status: LeopardFS partition mount failed!", 12 as u8)
        else:
            print_string(2, 5, "Status: LeopardFS partition mounted successfully!", 10 as u8)
            fs_status_str = "LeopardFS partition mounted successfully!"
            
            diag_str = "LeopardFS block-compressed I/O test verified! Native AHCI driver works."
            diag_len = 72
            write_res = write_file("diag.txt", diag_str as ptr, diag_len)
            
            print_string(2, 6, "LeopardFS write bytes count: ", 10 as u8)
            print_hex(31, 6, write_res, 11 as u8)
            
            read_buf = malloc(128)
            read_res = read_file("diag.txt", read_buf)
            
            term_addr = read_buf as int + read_res
            p_term = term_addr as ptr[u8]
            *p_term = 0 as u8
            
            print_string(2, 7, "LeopardFS read bytes count: ", 10 as u8)
            print_hex(30, 7, read_res, 11 as u8)
            print_string(2, 8, read_buf as str, 14 as u8)
            
    # Load LEX extensions
    extensions_init()
            
    let usb_status_val: int = get_usb_init_status()
    if usb_status_val == 1:
        print_string(2, 9, "Status: USB 3.0 XHCI & HID driver stack loaded successfully!", 10 as u8)
        usb_status_str = "USB 3.0 XHCI & HID stack active!"
    else:
        print_string(2, 9, "Status: USB 3.0 XHCI controller initialization failed!", 12 as u8)
        usb_status_str = "USB 3.0 XHCI driver failed!"
            
    # Initialize graphics mode (GOP Linear Framebuffer 800x600x32bpp)
    g_res = init_graphics(addr)
    
    kbd_buf = malloc(8)
    kbd_buf_int = kbd_buf as int
    p_kbd = kbd_buf as ptr[u8]
    
    if g_res == 1:
        # Initialize GUI state registers in memory (0x400B00 onwards)
        let p_theme_init: ptr[int] = 4197120 as ptr[int] # 0x400B00
        *p_theme_init = 0 # Default theme: Dark
        let p_wall_init: ptr[int] = 4197128 as ptr[int] # 0x400B08
        *p_wall_init = 0 # Default wallpaper: Solid
        let p_exp_init: ptr[int] = 4197136 as ptr[int] # 0x400B10
        *p_exp_init = 0 # Explorer closed
        let p_set_init: ptr[int] = 4197144 as ptr[int] # 0x400B18
        *p_set_init = 0 # Settings closed
        let p_pick_init: ptr[int] = 4197152 as ptr[int] # 0x400B20
        *p_pick_init = 0 # Picker closed
        let p_view_init: ptr[int] = 4197160 as ptr[int] # 0x400B28
        *p_view_init = 0 # Viewer closed
        let p_click_init: ptr[int] = 4197168 as ptr[int] # 0x400B30
        *p_click_init = 0 # Prev click state
        
        typed_str_buf = malloc(100)
        let p_zero: ptr[u8] = typed_str_buf as ptr[u8]
        *p_zero = 0 as u8
        typed_len = 0
        needs_redraw = 1
        
        while 1 == 1:
            mouse_moved = 0
            scancode = 0 as u8
            
            usb_ok_val = get_usb_init_status()
            if usb_ok_val == 1:
                mouse_moved = poll_usb_mouse()
                usb_scancode = poll_usb_keyboard()
                if usb_scancode != 0 as u8:
                    scancode = usb_scancode
                else:
                    scancode = poll_keyboard()
            else:
                scancode = poll_keyboard()
                
            if mouse_moved == 1:
                needs_redraw = 1
                
            if scancode != 0 as u8:
                needs_redraw = 1
                if scancode == 1 as u8:
                    a = 10 as u32
                    b = 0 as u32
                    c = a / b
                else:
                    char_len = scancode_to_utf8(scancode, kbd_buf)
                    if char_len > 0:
                        b0 = *p_kbd
                        if b0 == 10 as u8:
                            *p_zero = 0 as u8
                            typed_len = 0
                        elif b0 == 8 as u8:
                            if typed_len > 0:
                                typed_len = typed_len - 1
                                let char_addr: int = typed_str_buf as int + typed_len
                                let p_char: ptr[u8] = char_addr as ptr[u8]
                                *p_char = 0 as u8
                        else:
                            if typed_len < 60:
                                let char_addr: int = typed_str_buf as int + typed_len
                                let p_char: ptr[u8] = char_addr as ptr[u8]
                                *p_char = b0
                                typed_len = typed_len + 1
                                let term_addr_val: int = typed_str_buf as int + typed_len
                                let p_term_byte: ptr[u8] = term_addr_val as ptr[u8]
                                *p_term_byte = 0 as u8
                                
            if needs_redraw == 1:
                compose_gui(typed_str_buf as str, usb_status_str, fs_status_str)
                needs_redraw = 0
                
    else:
        # Fallback to Text Mode typing shell
        print_string(2, 10, "=========================================", 15 as u8)
        print_string(2, 11, "Interactive typing shell. Press ESC to trigger Div-by-Zero exception.", 14 as u8)
        update_cursor(2, 12)
        
        cur_col = 2
        cur_row = 12
        scancode = 0 as u8
        char_len = 0
        
        while 1 == 1:
            scancode = 0 as u8
            usb_ok_val = get_usb_init_status()
            if usb_ok_val == 1:
                poll_usb_mouse()
                usb_scancode = poll_usb_keyboard()
                if usb_scancode != 0 as u8:
                    scancode = usb_scancode
                else:
                    scancode = poll_keyboard()
            else:
                scancode = poll_keyboard()
                
            if scancode != 0 as u8:
                if scancode == 1 as u8:
                    print_string(2, 16, "Status: Triggering division-by-zero exception...", 14 as u8)
                    a = 10 as u32
                    b = 0 as u32
                    c = a / b
                    print_hex(48, 16, c as int, 10 as u8)
                else:
                    char_len = scancode_to_utf8(scancode, kbd_buf)
                    if char_len > 0:
                        b0 = *p_kbd
                        if b0 == 10 as u8:
                            cur_row = cur_row + 1
                            cur_col = 2
                        elif b0 == 8 as u8:
                            if cur_col > 2:
                                cur_col = cur_col - 1
                                print_char(cur_col, cur_row, 32 as u8, 15 as u8)
                        else:
                            print_char(cur_col, cur_row, b0, 15 as u8)
                            cur_col = cur_col + 1
                            if cur_col > 78:
                                cur_row = cur_row + 1
                                cur_col = 2
                        
                        update_cursor(cur_col, cur_row)
