# ipc.os - Capability IPC Router with Zero-Copy Page Remapping

extern "C" fn get_task_cr3(idx: int) -> int
extern "C" fn get_task_cap(idx: int) -> int
extern "C" fn get_task_state(idx: int) -> int

extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)
extern "C" fn unmap_page(pml4_addr: ptr, virt_addr: int)

# Helper to traverse page tables and retrieve physical address for a virtual address
@unsafe
fn get_phys_addr(pml4_addr: ptr, virt_addr: int) -> int:
    let temp_pml4: int = virt_addr >> 39
    let pml4_idx: int = temp_pml4 & 511
    
    let temp_pdpt: int = virt_addr >> 30
    let pdpt_idx: int = temp_pdpt & 511
    
    let temp_pd: int = virt_addr >> 21
    let pd_idx: int = temp_pd & 511
    
    let temp_pt: int = virt_addr >> 12
    let pt_idx: int = temp_pt & 511
    
    let pml4_entry_offset: int = pml4_idx * 8
    let pml4_entry_addr: int = pml4_addr as int + pml4_entry_offset
    let pml4_entry_ptr: ptr[int] = pml4_entry_addr as ptr[int]
    let pml4_entry: int = *pml4_entry_ptr
    
    let pml4_present: int = pml4_entry & 1
    if pml4_present == 0:
        return 0
        
    let temp_pdpt_phys: int = pml4_entry >> 12
    let pdpt_addr: int = temp_pdpt_phys << 12
    
    let pdpt_entry_offset: int = pdpt_idx * 8
    let pdpt_entry_addr: int = pdpt_addr + pdpt_entry_offset
    let pdpt_entry_ptr: ptr[int] = pdpt_entry_addr as ptr[int]
    let pdpt_entry: int = *pdpt_entry_ptr
    
    let pdpt_present: int = pdpt_entry & 1
    if pdpt_present == 0:
        return 0
        
    let temp_pd_phys: int = pdpt_entry >> 12
    let pd_addr: int = temp_pd_phys << 12
    
    let pd_entry_offset: int = pd_idx * 8
    let pd_entry_addr: int = pd_addr + pd_entry_offset
    let pd_entry_ptr: ptr[int] = pd_entry_addr as ptr[int]
    let pd_entry: int = *pd_entry_ptr
    
    let pd_present: int = pd_entry & 1
    if pd_present == 0:
        return 0
        
    # Check if 2MB huge page (bit 7 - PS)
    let pd_ps: int = pd_entry & 128
    if pd_ps != 0:
        let temp_phys: int = pd_entry >> 21
        let phys_base: int = temp_phys << 21
        let offset: int = virt_addr & 2097151
        return phys_base + offset
        
    let temp_pt_phys: int = pd_entry >> 12
    let pt_addr: int = temp_pt_phys << 12
    
    let pt_entry_offset: int = pt_idx * 8
    let pt_entry_addr: int = pt_addr + pt_entry_offset
    let pt_entry_ptr: ptr[int] = pt_entry_addr as ptr[int]
    let pt_entry: int = *pt_entry_ptr
    
    let pt_present: int = pt_entry & 1
    if pt_present == 0:
        return 0
        
    let temp_phys: int = pt_entry >> 12
    let phys_base: int = temp_phys << 12
    let offset: int = virt_addr & 4095
    return phys_base + offset

# Copy-based message passing for small messages
@unsafe
fn ipc_send_small(sender_id: int, receiver_id: int, src_buf: ptr, dest_buf: ptr, size: int) -> int:
    let cap: int = get_task_cap(sender_id)
    let has_ipc_cap: int = cap & 4
    if has_ipc_cap == 0:
        return 0 - 1 # Error: CAP_IPC permission denied
        
    let task_st: int = get_task_state(receiver_id)
    if task_st == 0:
        return 0 - 2 # Error: Receiver task not active
        
    let mut i: int = 0
    let mut src_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut b: u8 = 0 as u8
    let mut dest_addr: int = 0
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    
    while i < size:
        src_addr = src_buf as int + i
        p_src = src_addr as ptr[u8]
        b = *p_src
        
        dest_addr = dest_buf as int + i
        p_dest = dest_addr as ptr[u8]
        *p_dest = b
        
        i = i + 1
        
    return size

# Zero-Copy page remapping transfers 4KB ownership from sender to receiver
@unsafe
fn ipc_transfer_page(sender_id: int, receiver_id: int, src_virt: int, dest_virt: int) -> int:
    let cap: int = get_task_cap(sender_id)
    let has_ipc_cap: int = cap & 4
    if has_ipc_cap == 0:
        return 0 - 1 # Error: CAP_IPC permission denied
        
    let task_st: int = get_task_state(receiver_id)
    if task_st == 0:
        return 0 - 2 # Error: Receiver task not active
        
    # Virtual addresses must be page-aligned
    let src_align: int = src_virt & 4095
    let dest_align: int = dest_virt & 4095
    if src_align != 0:
        return 0 - 3
    if dest_align != 0:
        return 0 - 3
        
    let sender_cr3: int = get_task_cr3(sender_id)
    let receiver_cr3: int = get_task_cr3(receiver_id)
    
    # Retrieve physical page backing virtual address
    let phys_addr: int = get_phys_addr(sender_cr3 as ptr, src_virt)
    if phys_addr == 0:
        return 0 - 4 # Error: Source page not mapped or invalid
        
    # Map physical page to receiver's virtual directory
    map_page(receiver_cr3 as ptr, dest_virt, phys_addr, 3) # Present | Write
    
    # Unmap from sender's directory to complete ownership transfer
    unmap_page(sender_cr3 as ptr, src_virt)
    
    return 0 # Success
