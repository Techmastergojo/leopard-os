# cvfs.os - Compressed Virtual Filesystem (CVFS) for LeopardOS

extern "C" fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int

# Helper to compare a null-terminated string/buffer of 32 bytes with an OS-Lang string
@unsafe
fn compare_filename(p1: ptr, s2: str) -> int:
    let p2: ptr[u8] = s2 as ptr[u8]
    let mut k: int = 0
    let mut match_ok: int = 1
    
    let mut loop_ok: int = 1
    while loop_ok == 1:
        let p1_addr: int = p1 as int + k
        let p_c1: ptr[u8] = p1_addr as ptr[u8]
        let c1: u8 = *p_c1
        
        let p2_addr: int = p2 as int + k
        let p_c2: ptr[u8] = p2_addr as ptr[u8]
        let c2: u8 = *p_c2
        
        if c1 != c2:
            match_ok = 0
            loop_ok = 0
            
        if c1 == 0 as u8:
            loop_ok = 0
            
        if k > 30:
            loop_ok = 0
            
        k = k + 1
        
    return match_ok

# Opens a file by name inside the CVFS archive. Returns its file descriptor index, or -1 on error.
@unsafe
fn cvfs_open(archive_ptr: ptr, filename: str) -> int:
    let err: int = 0 - 1
    
    # 1. Read magic (must be 0x46535643 / "CVFS")
    let p_magic: ptr[u32] = archive_ptr as ptr[u32]
    let magic: u32 = *p_magic
    if magic != 1179866691 as u32: # 0x46535643
        return err
        
    # 2. Read file count
    let archive_int: int = archive_ptr as int
    let count_addr: int = archive_int + 4
    let p_count: ptr[u32] = count_addr as ptr[u32]
    let count: u32 = *p_count
    let file_count: int = count as int
    
    # 3. Scan file entries (each entry is 48 bytes)
    let mut i: int = 0
    while i < file_count:
        let entry_offset: int = i * 48
        let entry_addr: int = archive_int + 8 + entry_offset
        
        # Compare filename
        let match_res: int = compare_filename(entry_addr as ptr, filename)
        if match_res == 1:
            return i
            
        i = i + 1
        
    return err

# Reads the file index data, decompresses its contents, and writes them to dest_buf.
@unsafe
fn cvfs_read(archive_ptr: ptr, fd: int, dest_buf: ptr) -> int:
    let err: int = 0 - 1
    
    let archive_int: int = archive_ptr as int
    let entry_offset: int = fd * 48
    let entry_addr: int = archive_int + 8 + entry_offset
    
    # Read entry fields
    let offset_addr: int = entry_addr + 32
    let p_offset: ptr[u32] = offset_addr as ptr[u32]
    let offset_val: u32 = *p_offset
    let offset: int = offset_val as int
    
    let comp_size_addr: int = entry_addr + 36
    let p_comp_size: ptr[u32] = comp_size_addr as ptr[u32]
    let comp_size_val: u32 = *p_comp_size
    let comp_size: int = comp_size_val as int
    
    let uncomp_size_addr: int = entry_addr + 40
    let p_uncomp_size: ptr[u32] = uncomp_size_addr as ptr[u32]
    let uncomp_size_val: u32 = *p_uncomp_size
    let uncomp_size: int = uncomp_size_val as int
    
    # Compressed data starts at archive_ptr + offset
    let compressed_data_addr: int = archive_int + offset
    let compressed_data_ptr: ptr = compressed_data_addr as ptr
    
    # Decompress using LZ4
    let size: int = lz4_decompress(compressed_data_ptr, dest_buf, comp_size, uncomp_size)
    if size == err:
        return err
        
    return size

# Returns the uncompressed size of a file, useful for buffer allocation.
@unsafe
fn cvfs_get_uncompressed_size(archive_ptr: ptr, fd: int) -> int:
    let archive_int: int = archive_ptr as int
    let entry_offset: int = fd * 48
    let entry_addr: int = archive_int + 8 + entry_offset
    
    let uncomp_size_addr: int = entry_addr + 40
    let p_uncomp_size: ptr[u32] = uncomp_size_addr as ptr[u32]
    let uncomp_size_val: u32 = *p_uncomp_size
    let uncomp_size: int = uncomp_size_val as int
    return uncomp_size
