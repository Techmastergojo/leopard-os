# pmm.os - Physical Memory Manager for LeopardOS

# Helper to allocate a physical page frame
@unsafe
fn alloc_page() -> ptr:
    let bitmap_base: int = 5242880 # 0x500000 (5MB)
    let max_pages: int = 262144 # Supports up to 1GB RAM (262144 pages)
    
    let mut i: int = 0
    while i < max_pages:
        let byte_offset: int = i / 8
        let bit_offset: int = i % 8
        
        let addr: int = bitmap_base + byte_offset
        let p: ptr[u8] = addr as ptr[u8]
        let val: u8 = *p
        
        let temp_shift: int = 1 << bit_offset
        let mask: u8 = temp_shift as u8
        
        let val_int: int = val as int
        let mask_int: int = mask as int
        let res_int: int = val_int & mask_int
        let is_allocated: u8 = res_int as u8
        
        if is_allocated == 0:
            # Found a free page frame! Mark it as allocated (1)
            let val_or_mask: int = val_int | mask_int
            *p = val_or_mask as u8
            let page_addr: int = i * 4096
            return page_addr as ptr
            
        i = i + 1
        
    # Out of physical memory
    return 0 as ptr

# Helper to free a physical page frame
@unsafe
fn free_page(page_addr: ptr):
    let addr_val: int = page_addr as int
    let idx: int = addr_val / 4096
    
    let bitmap_base: int = 5242880 # 0x500000 (5MB)
    let byte_offset: int = idx / 8
    let bit_offset: int = idx % 8
    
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
    let bitmap_base: int = 5242880 # 0x500000 (5MB)
    let max_pages: int = 262144 # 1GB
    
    # 1. Mark all pages as allocated (1) by default
    let mut i: int = 0
    let bitmap_bytes: int = max_pages / 8
    while i < bitmap_bytes:
        let addr: int = bitmap_base + i
        let p: ptr[u8] = addr as ptr[u8]
        *p = 255 as u8 # 0xFF
        i = i + 1
        
    # 2. Parse Multiboot info flags to read memory map
    let flags_ptr: ptr[u32] = mbi_addr as ptr[u32]
    let flags: u32 = *flags_ptr
    
    # Check flags bit 6 (mmap details present)
    let flags_int: int = flags as int
    let flags_mmap_bit: int = flags_int & 64
    let mmap_valid: u32 = flags_mmap_bit as u32
    
    if mmap_valid != 0:
        # mmap_length is at offset 44 in MultibootInfo struct
        let offset44: int = mbi_addr as int + 44
        let mmap_len_ptr: ptr[u32] = offset44 as ptr[u32]
        let mmap_len: u32 = *mmap_len_ptr
        
        # mmap_addr is at offset 48
        let offset48: int = mbi_addr as int + 48
        let mmap_addr_ptr: ptr[u32] = offset48 as ptr[u32]
        let mmap_addr_val: u32 = *mmap_addr_ptr
        
        let mut current_entry: int = mmap_addr_val as int
        let end_entry: int = current_entry + mmap_len as int
        
        while current_entry < end_entry:
            # Multiboot Memory Map Entry structure:
            # Size: offset 0 (4 bytes)
            # Base Address: offset 4 (8 bytes, u64)
            # Length: offset 12 (8 bytes, u64)
            # Region Type: offset 20 (4 bytes, u32)
            let size_ptr: ptr[u32] = current_entry as ptr[u32]
            let size: u32 = *size_ptr
            
            let offset20: int = current_entry + 20
            let type_ptr: ptr[u32] = offset20 as ptr[u32]
            let entry_type: u32 = *type_ptr
            
            if entry_type == 1 as u32:
                # Usable RAM - parse addresses
                let offset4: int = current_entry + 4
                let start_addr_ptr: ptr[u64] = offset4 as ptr[u64]
                let start_addr: int = *start_addr_ptr as int
                
                let offset12: int = current_entry + 12
                let len_ptr: ptr[u64] = offset12 as ptr[u64]
                let region_len: int = *len_ptr as int
                
                let mut page_start: int = start_addr / 4096
                let end_addr: int = start_addr + region_len
                let page_end: int = end_addr / 4096
                
                # Mark these pages as free (0) in the bitmap
                while page_start < page_end:
                    if page_start < max_pages:
                        let byte_offset: int = page_start / 8
                        let bit_offset: int = page_start % 8
                        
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
                            *p = val - mask
                            
                    page_start = page_start + 1
            
            let next_offset: int = size as int + 4
            current_entry = current_entry + next_offset

    # 3. Secure BIOS & Bootloader region (first 1MB: pages 0 to 255)
    let mut page_idx: int = 0
    while page_idx < 256:
        let byte_offset: int = page_idx / 8
        let bit_offset: int = page_idx % 8
        
        let addr: int = bitmap_base + byte_offset
        let p: ptr[u8] = addr as ptr[u8]
        let val: u8 = *p
        
        let temp_shift: int = 1 << bit_offset
        let mask: u8 = temp_shift as u8
        
        let val_int: int = val as int
        let mask_int: int = mask as int
        let val_or_mask: int = val_int | mask_int
        *p = val_or_mask as u8
        
        page_idx = page_idx + 1

    # 4. Secure Kernel & Page Tables & PMM Bitmap region (from 1MB to 5.12MB)
    let mut k_page_end: int = 1312 # Maps up to 5.125MB
    let mut page_idx2: int = 256
    while page_idx2 < k_page_end:
        let byte_offset: int = page_idx2 / 8
        let bit_offset: int = page_idx2 % 8
        
        let addr: int = bitmap_base + byte_offset
        let p: ptr[u8] = addr as ptr[u8]
        let val: u8 = *p
        
        let temp_shift: int = 1 << bit_offset
        let mask: u8 = temp_shift as u8
        
        let val_int: int = val as int
        let mask_int: int = mask as int
        let val_or_mask: int = val_int | mask_int
        *p = val_or_mask as u8
        
        page_idx2 = page_idx2 + 1
