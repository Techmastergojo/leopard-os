# pmm.os - Physical Memory Manager for LeopardOS

# Helper to allocate a physical page frame
@unsafe
fn alloc_page() -> ptr:
    let bitmap_base: int = 11534336 # 0xB00000 (11MB)
    let max_pages: int = 262144 # Supports up to 1GB RAM (262144 pages)
    let mut i: int = 0
    
    # Declare loop variables outside
    let mut byte_offset: int = 0
    let mut bit_offset: int = 0
    let mut addr: int = 0
    let mut p: ptr[u8] = 0 as ptr[u8]
    let mut val: u8 = 0 as u8
    let mut temp_shift: int = 0
    let mut mask: u8 = 0 as u8
    let mut val_int: int = 0
    let mut mask_int: int = 0
    let mut res_int: int = 0
    let mut is_allocated: u8 = 0 as u8
    let mut val_or_mask: int = 0
    let mut page_addr: int = 0
    
    while i < max_pages:
        byte_offset = i / 8
        bit_offset = i & 7
        
        addr = bitmap_base + byte_offset
        p = addr as ptr[u8]
        val = *p
        
        temp_shift = 1 << bit_offset
        mask = temp_shift as u8
        
        val_int = val as int
        mask_int = mask as int
        res_int = val_int & mask_int
        is_allocated = res_int as u8
        
        if is_allocated == 0:
            # Found a free page frame! Mark it as allocated (1)
            val_or_mask = val_int | mask_int
            *p = val_or_mask as u8
            page_addr = i * 4096
            return page_addr as ptr
            
        i = i + 1
        
    # Out of physical memory
    return 0 as ptr

# Helper to free a physical page frame
@unsafe
fn free_page(page_addr: ptr):
    let addr_val: int = page_addr as int
    let idx: int = addr_val / 4096
    
    let bitmap_base: int = 11534336 # 0xB00000 (11MB)
    let byte_offset: int = idx / 8
    let bit_offset: int = idx & 7
    
    let addr: int = bitmap_base + byte_offset
    let p: ptr[u8] = addr as ptr[u8]
    let val: u8 = *p
    
    let temp_shift: int = 1 << bit_offset
    let mask: u8 = temp_shift as u8
    
    let val_int: int = val as int
    let mask_int: int = mask as int
    let res_int: int = val_int & mask_int
    let is_allocated: u8 = res_int as u8
    
    if is_allocated != 0:
        # Clear the bit by subtracting the mask
        *p = val - mask

# Initialize the PMM using the Multiboot memory map
@unsafe
fn init_pmm(mbi_addr: ptr):
    let bitmap_base: int = 11534336 # 0xB00000 (11MB)
    let max_pages: int = 262144 # 1GB
    
    # 1. Mark all pages as allocated (1) by default
    let mut i: int = 0
    let bitmap_bytes: int = max_pages / 8
    let mut addr: int = 0
    let mut p: ptr[u8] = 0 as ptr[u8]
    
    while i < bitmap_bytes:
        addr = bitmap_base + i
        p = addr as ptr[u8]
        *p = 255 as u8 # 0xFF
        i = i + 1
        
    # 2. Parse Multiboot info flags to read memory map
    let flags_ptr: ptr[u32] = mbi_addr as ptr[u32]
    let flags: u32 = *flags_ptr
    
    let flags_int: int = flags as int
    let flags_mmap_bit: int = flags_int & 64
    let mmap_valid: u32 = flags_mmap_bit as u32
    
    # Declarations for Multiboot Parsing loop
    let mut offset44: int = 0
    let mut mmap_len_ptr: ptr[u32] = 0 as ptr[u32]
    let mut mmap_len: u32 = 0 as u32
    let mut offset48: int = 0
    let mut mmap_addr_ptr: ptr[u32] = 0 as ptr[u32]
    let mut mmap_addr_val: u32 = 0 as u32
    let mut current_entry: int = 0
    let mut end_entry: int = 0
    
    let mut size_ptr: ptr[u32] = 0 as ptr[u32]
    let mut size: u32 = 0 as u32
    let mut offset20: int = 0
    let mut type_ptr: ptr[u32] = 0 as ptr[u32]
    let mut entry_type: u32 = 0 as u32
    
    let mut offset4: int = 0
    let mut start_addr_ptr: ptr[u64] = 0 as ptr[u64]
    let mut start_addr: int = 0
    let mut offset12: int = 0
    let mut len_ptr: ptr[u64] = 0 as ptr[u64]
    let mut region_len: int = 0
    
    let mut page_start: int = 0
    let mut end_addr: int = 0
    let mut page_end: int = 0
    
    let mut byte_offset: int = 0
    let mut bit_offset: int = 0
    let mut val: u8 = 0 as u8
    let mut temp_shift: int = 0
    let mut mask: u8 = 0 as u8
    let mut val_int: int = 0
    let mut mask_int: int = 0
    let mut res_int: int = 0
    let mut is_allocated: u8 = 0 as u8
    let mut next_offset: int = 0
    
    if mmap_valid != 0:
        offset44 = mbi_addr as int + 44
        mmap_len_ptr = offset44 as ptr[u32]
        mmap_len = *mmap_len_ptr
        
        offset48 = mbi_addr as int + 48
        mmap_addr_ptr = offset48 as ptr[u32]
        mmap_addr_val = *mmap_addr_ptr
        
        current_entry = mmap_addr_val as int
        end_entry = current_entry + mmap_len as int
        
        while current_entry < end_entry:
            size_ptr = current_entry as ptr[u32]
            size = *size_ptr
            
            offset20 = current_entry + 20
            type_ptr = offset20 as ptr[u32]
            entry_type = *type_ptr
            
            if entry_type == 1 as u32:
                offset4 = current_entry + 4
                start_addr_ptr = offset4 as ptr[u64]
                start_addr = *start_addr_ptr as int
                
                offset12 = current_entry + 12
                len_ptr = offset12 as ptr[u64]
                region_len = *len_ptr as int
                
                page_start = start_addr / 4096
                end_addr = start_addr + region_len
                page_end = end_addr / 4096
                
                while page_start < page_end:
                    if page_start < max_pages:
                        byte_offset = page_start / 8
                        bit_offset = page_start & 7
                        
                        addr = bitmap_base + byte_offset
                        p = addr as ptr[u8]
                        val = *p
                        
                        temp_shift = 1 << bit_offset
                        mask = temp_shift as u8
                        
                        val_int = val as int
                        mask_int = mask as int
                        res_int = val_int & mask_int
                        is_allocated = res_int as u8
                        
                        if is_allocated != 0:
                            *p = val - mask
                            
                    page_start = page_start + 1
            
            next_offset = size as int + 4
            current_entry = current_entry + next_offset

    # 3. Secure BIOS & Bootloader region (first 1MB: pages 0 to 255)
    let mut page_idx: int = 0
    let mut val_or_mask: int = 0
    
    while page_idx < 256:
        byte_offset = page_idx / 8
        bit_offset = page_idx & 7
        
        addr = bitmap_base + byte_offset
        p = addr as ptr[u8]
        val = *p
        
        temp_shift = 1 << bit_offset
        mask = temp_shift as u8
        
        val_int = val as int
        mask_int = mask as int
        val_or_mask = val_int | mask_int
        *p = val_or_mask as u8
        
        page_idx = page_idx + 1

    # 4. Secure Kernel & Page Tables & PMM Bitmap region (from 1MB to 5.12MB)
    let mut k_page_end: int = 1312 # Maps up to 5.125MB
    let mut page_idx2: int = 256
    
    while page_idx2 < k_page_end:
        byte_offset = page_idx2 / 8
        bit_offset = page_idx2 & 7
        
        addr = bitmap_base + byte_offset
        p = addr as ptr[u8]
        val = *p
        
        temp_shift = 1 << bit_offset
        mask = temp_shift as u8
        
        val_int = val as int
        mask_int = mask as int
        val_or_mask = val_int | mask_int
        *p = val_or_mask as u8
        
        page_idx2 = page_idx2 + 1
