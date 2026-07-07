# zram.os - Compressed RAM (ZRAM) Swap Driver for LeopardOS

extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)
extern "C" fn lz4_compress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int
extern "C" fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int

# Helper functions to read/write ZRAM slot descriptors (each slot is 32 bytes)
@unsafe
fn get_slot_addr(idx: int) -> int:
    let slot_base: int = 4194304 # 0x400000 (4MB)
    let offset: int = idx * 32
    let res: int = slot_base + offset
    return res

@unsafe
fn get_slot_comp_addr(idx: int) -> ptr:
    let addr: int = get_slot_addr(idx)
    let p: ptr[int] = addr as ptr[int]
    let res: int = *p
    return res as ptr

@unsafe
fn set_slot_comp_addr(idx: int, val: ptr):
    let addr: int = get_slot_addr(idx)
    let p: ptr[int] = addr as ptr[int]
    *p = val as int

@unsafe
fn get_slot_comp_size(idx: int) -> int:
    let base_addr: int = get_slot_addr(idx)
    let addr: int = base_addr + 8
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_slot_comp_size(idx: int, val: int):
    let base_addr: int = get_slot_addr(idx)
    let addr: int = base_addr + 8
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_slot_active(idx: int) -> u8:
    let base_addr: int = get_slot_addr(idx)
    let addr: int = base_addr + 24
    let p: ptr[u8] = addr as ptr[u8]
    return *p

@unsafe
fn set_slot_active(idx: int, val: u8):
    let base_addr: int = get_slot_addr(idx)
    let addr: int = base_addr + 24
    let p: ptr[u8] = addr as ptr[u8]
    *p = val

# Initialize ZRAM Swap Table
@unsafe
fn init_zram():
    # ZRAM bump allocation pointer storage is located at physical 0x400FF0
    let zram_free_ptr_storage: int = 4198384 # 0x400FF0
    let p_free: ptr[int] = zram_free_ptr_storage as ptr[int]
    *p_free = 4198400 # 0x401000 (starts after slot descriptor table)
    
    let mut idx: int = 0
    while idx < 128:
        set_slot_active(idx, 0 as u8)
        idx = idx + 1

# Write page to ZRAM (compressing and storing it in ZRAM pool)
@unsafe
fn zram_write(idx: int, page_data: ptr) -> int:
    let err: int = 0 - 1
    
    # 1. Allocate temporary buffer to store compressed data
    let dest_buf: ptr = malloc(4096)
    if dest_buf as int == 0:
        return err
        
    let comp_size: int = lz4_compress(page_data, dest_buf, 4096, 4096)
    if comp_size == err:
        free(dest_buf)
        return err
        
    # 2. Get current free pointer in the ZRAM memory pool
    let zram_free_ptr_storage: int = 4198384 # 0x400FF0
    let p_free: ptr[int] = zram_free_ptr_storage as ptr[int]
    let current_free: int = *p_free
    
    # Verify pool bounds (limit is 0x600000 = 6291456 bytes)
    let next_free: int = current_free + comp_size
    if next_free > 6291456:
        free(dest_buf)
        return err
        
    # 3. Copy compressed stream to the ZRAM memory pool
    let mut i: int = 0
    let mut src_byte_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut dest_byte_addr: int = 0
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    
    while i < comp_size:
        src_byte_addr = dest_buf as int + i
        p_src = src_byte_addr as ptr[u8]
        
        dest_byte_addr = current_free + i
        p_dest = dest_byte_addr as ptr[u8]
        
        *p_dest = *p_src
        i = i + 1
        
    # 4. Save metadata in ZRAM slot descriptor
    set_slot_comp_addr(idx, current_free as ptr)
    set_slot_comp_size(idx, comp_size)
    set_slot_active(idx, 1 as u8)
    
    # 5. Advance pool free pointer
    *p_free = next_free
    
    free(dest_buf)
    return 1

# Read page from ZRAM (decompressing it back to buffer)
@unsafe
fn zram_read(idx: int, page_data_dest: ptr) -> int:
    let err: int = 0 - 1
    let active: u8 = get_slot_active(idx)
    if active == 0 as u8:
        return err
        
    let comp_addr: ptr = get_slot_comp_addr(idx)
    let comp_size: int = get_slot_comp_size(idx)
    
    let decomp_size: int = lz4_decompress(comp_addr, page_data_dest, comp_size, 4096)
    if decomp_size == err:
        return err
        
    return 1
