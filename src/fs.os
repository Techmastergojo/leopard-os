# fs.os - Block-Compressed LeopardFS Filesystem in OS-Lang

extern "C" fn ahci_read(sector: int, count: int, dest_buf: ptr) -> int
extern "C" fn ahci_write(sector: int, count: int, src_buf: ptr) -> int
extern "C" fn lz4_compress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int
extern "C" fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)

@unsafe
fn get_fs_mounted() -> int:
    let p: ptr[int] = 4198272 as ptr[int] # 0x400F80
    return *p

@unsafe
fn set_fs_mounted(val: int):
    let p: ptr[int] = 4198272 as ptr[int]
    *p = val

@unsafe
fn get_fs_next_free() -> int:
    let p: ptr[int] = 4198280 as ptr[int] # 0x400F88
    return *p

@unsafe
fn set_fs_next_free(val: int):
    let p: ptr[int] = 4198280 as ptr[int]
    *p = val

@unsafe
fn get_fs_dir_count() -> int:
    let p: ptr[int] = 4198288 as ptr[int] # 0x400F90
    return *p

@unsafe
fn set_fs_dir_count(val: int):
    let p: ptr[int] = 4198288 as ptr[int]
    *p = val

@unsafe
fn strcmp_pci(s1: str, s2: ptr, len: int) -> int:
    let mut i: int = 0
    let mut matched: int = 1
    
    while i < len:
        let next_s1: int = s1 as int + i
        let next_s2: int = s2 as int + i
        let p_s1: ptr[u8] = next_s1 as ptr[u8]
        let p_s2: ptr[u8] = next_s2 as ptr[u8]
        let b1: u8 = *p_s1
        let b2: u8 = *p_s2
        
        if b1 != b2:
            matched = 0
            i = len # break
            
        if b1 == 0 as u8:
            i = len # break
            
        i = i + 1
        
    return matched

@unsafe
fn strcpy_pci(dest: ptr, src: str, max_len: int):
    let mut i: int = 0
    while i < max_len:
        let next_src: int = src as int + i
        let next_dest: int = dest as int + i
        let p_s: ptr[u8] = next_src as ptr[u8]
        let p_d: ptr[u8] = next_dest as ptr[u8]
        let b: u8 = *p_s
        *p_d = b
        if b == 0 as u8:
            i = max_len # break
        i = i + 1

@unsafe
fn format_fs() -> int:
    let temp_buf: ptr = malloc(512)
    if temp_buf as int == 0:
        return 0
        
    # Zero out temp_buf
    let mut i: int = 0
    let p_b: ptr[u8] = temp_buf as ptr[u8]
    while i < 512:
        let next_b: int = temp_buf as int + i
        let p_t: ptr[u8] = next_b as ptr[u8]
        *p_t = 0 as u8
        i = i + 1
        
    # Write Magic "LPSF" (0x4653504C)
    let p_magic: ptr[int] = temp_buf as ptr[int]
    *p_magic = 1179927628
    
    # dir_count = 0 (offset 24)
    let dircnt_addr: int = temp_buf as int + 24
    let p_dircnt: ptr[int] = dircnt_addr as ptr[int]
    *p_dircnt = 0
    
    # next_free_sector = 20 (offset 32)
    let nxtsec_addr: int = temp_buf as int + 32
    let p_nxtsec: ptr[int] = nxtsec_addr as ptr[int]
    *p_nxtsec = 20
    
    # Write superblock
    ahci_write(1, 1, temp_buf)
    
    # Clear directory index (sectors 2 to 9)
    # Reuse temp_buf (which is zeroed out except first few bytes)
    # Let's zero out first few bytes again
    *p_magic = 0
    *p_dircnt = 0
    *p_nxtsec = 0
    
    let mut sector_num: int = 2
    while sector_num < 10:
        ahci_write(sector_num, 1, temp_buf)
        sector_num = sector_num + 1
        
    free(temp_buf)
    
    set_fs_mounted(1)
    set_fs_next_free(20)
    set_fs_dir_count(0)
    
    return 1

@unsafe
fn mount_fs() -> int:
    let temp_buf: ptr = malloc(512)
    if temp_buf as int == 0:
        return 0
        
    ahci_read(1, 1, temp_buf)
    
    let p_magic: ptr[int] = temp_buf as ptr[int]
    let magic_val: int = *p_magic
    
    if magic_val == 1179927628:
        # Valid filesystem found!
        let dircnt_addr: int = temp_buf as int + 24
        let p_dircnt: ptr[int] = dircnt_addr as ptr[int]
        let dir_count: int = *p_dircnt
        
        let nxtsec_addr: int = temp_buf as int + 32
        let p_nxtsec: ptr[int] = nxtsec_addr as ptr[int]
        let next_free_sec: int = *p_nxtsec
        
        set_fs_mounted(1)
        set_fs_next_free(next_free_sec)
        set_fs_dir_count(dir_count)
        
        free(temp_buf)
        return 1
        
    # Unformatted - format filesystem
    free(temp_buf)
    return format_fs()

@unsafe
fn write_file(filename: str, src_buf: ptr, size: int) -> int:
    if get_fs_mounted() == 0:
        return 0 - 10
        
    # 1. Compress file contents
    let dest_margin: int = size + 64
    let comp_buf: ptr = malloc(dest_margin)
    if comp_buf as int == 0:
        return 0 - 1
        
    let comp_size: int = lz4_compress(src_buf, comp_buf, size, dest_margin)
    if comp_size < 1:
        free(comp_buf)
        return 0 - 2
        
    # 2. Determine sectors needed
    let comp_align: int = comp_size + 511
    let sectors_needed: int = comp_align / 512
    
    # 3. Write sectors via AHCI
    let next_free: int = get_fs_next_free()
    let write_status: int = ahci_write(next_free, sectors_needed, comp_buf)
    free(comp_buf)
    
    if write_status < 1:
        return 0 - 3
        
    # 4. Update Directory Entry
    let index: int = get_fs_dir_count()
    let q: int = index / 10
    let rem: int = index - q * 10
    let entry_sec: int = 2 + q
    
    let temp_buf: ptr = malloc(512)
    if temp_buf as int == 0:
        return 0 - 4
        
    ahci_read(entry_sec, 1, temp_buf)
    
    # Offset in sector: rem * 48
    let entry_offset: int = rem * 48
    let entry_addr: int = temp_buf as int + entry_offset
    let p_entry_name: ptr = entry_addr as ptr
    
    strcpy_pci(p_entry_name, filename, 32)
    
    let sec_field_addr: int = entry_addr + 32
    let p_sec_field: ptr[int] = sec_field_addr as ptr[int]
    *p_sec_field = next_free
    
    let uncomp_sz_addr: int = entry_addr + 40
    let p_uncomp_sz: ptr[u32] = uncomp_sz_addr as ptr[u32]
    *p_uncomp_sz = size as u32
    
    let comp_sz_addr: int = entry_addr + 44
    let p_comp_sz: ptr[u32] = comp_sz_addr as ptr[u32]
    *p_comp_sz = comp_size as u32
    
    ahci_write(entry_sec, 1, temp_buf)
    
    # 5. Update Superblock
    ahci_read(1, 1, temp_buf)
    
    let dircnt_addr: int = temp_buf as int + 24
    let p_dircnt: ptr[int] = dircnt_addr as ptr[int]
    let new_dir_cnt: int = index + 1
    *p_dircnt = new_dir_cnt
    
    let nxtsec_addr: int = temp_buf as int + 32
    let p_nxtsec: ptr[int] = nxtsec_addr as ptr[int]
    let new_next_sec: int = next_free + sectors_needed
    *p_nxtsec = new_next_sec
    
    ahci_write(1, 1, temp_buf)
    free(temp_buf)
    
    # 6. Update globals
    set_fs_dir_count(new_dir_cnt)
    set_fs_next_free(new_next_sec)
    
    return comp_size

@unsafe
fn read_file(filename: str, dest_buf: ptr) -> int:
    if get_fs_mounted() == 0:
        return 0 - 10
        
    let dir_cnt: int = get_fs_dir_count()
    let temp_buf: ptr = malloc(512)
    if temp_buf as int == 0:
        return 0 - 1
        
    let mut i: int = 0
    let mut found: int = 0
    let mut start_sector: int = 0
    let mut size_uncompressed: int = 0
    let mut size_compressed: int = 0
    
    while i < dir_cnt:
        let q: int = i / 10
        let rem: int = i - q * 10
        let entry_sec: int = 2 + q
        
        ahci_read(entry_sec, 1, temp_buf)
        
        let entry_offset: int = rem * 48
        let entry_addr: int = temp_buf as int + entry_offset
        let p_entry_name: ptr = entry_addr as ptr
        
        let match_status: int = strcmp_pci(filename, p_entry_name, 32)
        if match_status == 1:
            let sec_field_addr: int = entry_addr + 32
            let p_sec_field: ptr[int] = sec_field_addr as ptr[int]
            start_sector = *p_sec_field
            
            let uncomp_sz_addr: int = entry_addr + 40
            let p_uncomp_sz: ptr[u32] = uncomp_sz_addr as ptr[u32]
            let size_u32: u32 = *p_uncomp_sz
            size_uncompressed = size_u32 as int
            
            let comp_sz_addr: int = entry_addr + 44
            let p_comp_sz: ptr[u32] = comp_sz_addr as ptr[u32]
            let comp_size_u32: u32 = *p_comp_sz
            size_compressed = comp_size_u32 as int
            
            found = 1
            i = dir_cnt # break
            
        i = i + 1
        
    free(temp_buf)
    
    if found == 0:
        return 0 - 2 # File not found
        
    # Read compressed sectors from disk
    let comp_align: int = size_compressed + 511
    let sectors_to_read: int = comp_align / 512
    let comp_alloc_size: int = sectors_to_read * 512
    
    let comp_buf: ptr = malloc(comp_alloc_size)
    if comp_buf as int == 0:
        return 0 - 3
        
    ahci_read(start_sector, sectors_to_read, comp_buf)
    
    # Decompress into dest_buf
    let decomp_size: int = lz4_decompress(comp_buf, dest_buf, size_compressed, size_uncompressed)
    free(comp_buf)
    
    return decomp_size

@unsafe
fn get_file_by_index(index: int, out_name: ptr) -> int:
    if get_fs_mounted() == 0:
        return 0 - 10
        
    let q: int = index / 10
    let rem: int = index - q * 10
    let entry_sec: int = 2 + q
    
    let temp_buf: ptr = malloc(512)
    if temp_buf as int == 0:
        return 0 - 1
        
    ahci_read(entry_sec, 1, temp_buf)
    
    let entry_offset: int = rem * 48
    let entry_addr: int = temp_buf as int + entry_offset
    
    let mut i: int = 0
    while i < 32:
        let src_c_addr: int = entry_addr + i
        let p_src_c: ptr[u8] = src_c_addr as ptr[u8]
        let dest_c_addr: int = out_name as int + i
        let p_dest_c: ptr[u8] = dest_c_addr as ptr[u8]
        *p_dest_c = *p_src_c
        i = i + 1
        
    let size_addr: int = entry_addr + 40
    let p_size: ptr[u32] = size_addr as ptr[u32]
    let size_val: int = *p_size as int
    
    free(temp_buf)
    return size_val
