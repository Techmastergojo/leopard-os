# elf.os - ELF64 Program Parser and Task Loader in OS-Lang

extern "C" fn get_cr3() -> int
extern "C" fn alloc_page() -> ptr
extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)
extern "C" fn create_task(entry: ptr, cr3: int, cap: int) -> int
extern "C" fn print_string(col: int, row: int, s: str, color: u8)

@unsafe
fn elf_load_and_spawn(elf_ptr: ptr, size: int, cap_token: int) -> int:
    # Hoist all local variables to prevent stack exhaustion from loop iterations
    let mut magic: int = 0
    let mut class_addr: int = 0
    let mut p_class: ptr[u8] = 0 as ptr[u8]
    let mut class_val: u8 = 0 as u8
    let mut entry_addr: int = 0
    let mut p_entry: ptr[int] = 0 as ptr[int]
    let mut entry_point: int = 0
    let mut ph_off_addr: int = 0
    let mut p_phoff: ptr[int] = 0 as ptr[int]
    let mut ph_offset: int = 0
    let mut ph_num_addr: int = 0
    let mut p_phnum: ptr[u16] = 0 as ptr[u16]
    let mut ph_num: int = 0
    
    let mut i: int = 0
    let mut cr3_val: int = 0
    let mut ph_addr: int = 0
    let mut next_ph: int = 0
    let mut p_type: ptr[u32] = 0 as ptr[u32]
    let mut type_field: int = 0
    
    let mut offset_addr: int = 0
    let mut p_offset: ptr[int] = 0 as ptr[int]
    let mut offset: int = 0
    let mut vaddr_addr: int = 0
    let mut p_vaddr: ptr[int] = 0 as ptr[int]
    let mut vaddr: int = 0
    let mut filesz_addr: int = 0
    let mut p_filesz: ptr[int] = 0 as ptr[int]
    let mut filesz: int = 0
    let mut memsz_addr: int = 0
    let mut p_memsz: ptr[int] = 0 as ptr[int]
    let mut memsz: int = 0
    let mut mem_align: int = 0
    let mut num_pages: int = 0
    
    let mut page_idx: int = 0
    let mut phys_page: ptr = 0 as ptr
    let mut phys_addr: int = 0
    let mut cur_vaddr: int = 0
    let mut cur_file_offset: int = 0
    let mut copy_len: int = 0
    
    let mut k: int = 0
    let mut src_byte_addr: int = 0
    let mut src_page_addr: int = 0
    let mut final_src: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut dest_page_addr: int = 0
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    
    let mut z: int = 0
    let mut dest_page_addr2: int = 0
    let mut p_dest2: ptr[u8] = 0 as ptr[u8]
    let mut task_id: int = 0

    # 1. Parse ELF64 Header
    let p_magic: ptr[u32] = elf_ptr as ptr[u32]
    magic = *p_magic as int
    if magic != 1179403647:
        print_string(2, 13, "ELF Error: Invalid magic number!", 12 as u8)
        return 0 - 1
        
    class_addr = elf_ptr as int + 4
    p_class = class_addr as ptr[u8]
    class_val = *p_class
    if class_val != 2 as u8:
        print_string(2, 13, "ELF Error: Not a 64-bit binary!", 12 as u8)
        return 0 - 2
        
    entry_addr = elf_ptr as int + 24
    p_entry = entry_addr as ptr[int]
    entry_point = *p_entry
    
    ph_off_addr = elf_ptr as int + 32
    p_phoff = ph_off_addr as ptr[int]
    ph_offset = *p_phoff
    
    ph_num_addr = elf_ptr as int + 56
    p_phnum = ph_num_addr as ptr[u16]
    ph_num = *p_phnum as int
    
    # 2. Map and copy segments (PT_LOAD)
    cr3_val = get_cr3()
    i = 0
    while i < ph_num:
        ph_addr = elf_ptr as int + ph_offset
        next_ph = ph_addr + i * 56
        p_type = next_ph as ptr[u32]
        type_field = *p_type as int
        
        if type_field == 1: # PT_LOAD
            offset_addr = next_ph + 8
            p_offset = offset_addr as ptr[int]
            offset = *p_offset
            
            vaddr_addr = next_ph + 16
            p_vaddr = vaddr_addr as ptr[int]
            vaddr = *p_vaddr
            
            filesz_addr = next_ph + 32
            p_filesz = filesz_addr as ptr[int]
            filesz = *p_filesz
            
            memsz_addr = next_ph + 40
            p_memsz = memsz_addr as ptr[int]
            memsz = *p_memsz
            
            # Map page structures and copy segment data
            mem_align = memsz + 4095
            num_pages = mem_align / 4096
            
            page_idx = 0
            while page_idx < num_pages:
                phys_page = alloc_page()
                phys_addr = phys_page as int
                
                cur_vaddr = vaddr + page_idx * 4096
                
                # Map page: flags = 7 (Present | W | U)
                map_page(cr3_val as ptr, cur_vaddr, phys_addr, 7)
                
                # Copy from file offset
                cur_file_offset = page_idx * 4096
                copy_len = 0
                
                if cur_file_offset < filesz:
                    copy_len = filesz - cur_file_offset
                    if copy_len > 4096:
                        copy_len = 4096
                        
                # Copy data bytes
                k = 0
                while k < copy_len:
                    src_byte_addr = elf_ptr as int + offset
                    src_page_addr = src_byte_addr + cur_file_offset
                    final_src = src_page_addr + k
                    p_src = final_src as ptr[u8]
                    
                    dest_page_addr = phys_addr + k
                    p_dest = dest_page_addr as ptr[u8]
                    *p_dest = *p_src
                    k = k + 1
                    
                # Zero out BSS area
                z = copy_len
                while z < 4096:
                    dest_page_addr2 = phys_addr + z
                    p_dest2 = dest_page_addr2 as ptr[u8]
                    *p_dest2 = 0 as u8
                    z = z + 1
                    
                page_idx = page_idx + 1
                
        i = i + 1
        
    task_id = create_task(entry_point as ptr, cr3_val, cap_token)
    return task_id
