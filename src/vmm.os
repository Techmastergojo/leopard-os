# vmm.os - Virtual Memory Manager for LeopardOS

extern "C" fn alloc_page() -> ptr
extern "C" fn free_page(p: ptr)

# Helper to zero out a 4KB page table (512 entries * 8 bytes)
@unsafe
fn zero_page(page_ptr: ptr):
    let mut i: int = 0
    let mut offset: int = 0
    let mut addr: int = 0
    let mut p_entry: ptr[int] = 0 as ptr[int]
    
    while i < 512:
        offset = i * 8
        addr = page_ptr as int + offset
        p_entry = addr as ptr[int]
        *p_entry = 0
        i = i + 1

# Map a virtual page to a physical page inside the specified PML4 root table
@unsafe
fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int):
    # Extract index fields from the 64-bit virtual address
    let temp_pml4: int = virt_addr >> 39
    let pml4_idx: int = temp_pml4 & 511
    
    let temp_pdpt: int = virt_addr >> 30
    let pdpt_idx: int = temp_pdpt & 511
    
    let temp_pd: int = virt_addr >> 21
    let pd_idx: int = temp_pd & 511
    
    let temp_pt: int = virt_addr >> 12
    let pt_idx: int = temp_pt & 511
    
    # 1. PML4 Lookup
    let pml4_entry_offset: int = pml4_idx * 8
    let pml4_entry_addr: int = pml4_addr as int + pml4_entry_offset
    let pml4_entry_ptr: ptr[int] = pml4_entry_addr as ptr[int]
    let pml4_entry: int = *pml4_entry_ptr
    
    let mut pdpt_addr: int = 0
    let pml4_present: int = pml4_entry & 1
    if pml4_present == 0:
        let new_page: ptr = alloc_page()
        zero_page(new_page)
        let new_page_int: int = new_page as int
        let entry_val: int = new_page_int | 3 # Present | Write (Ring 0)
        *pml4_entry_ptr = entry_val
        pdpt_addr = new_page_int
    else:
        let temp_pdpt_phys: int = pml4_entry >> 12
        pdpt_addr = temp_pdpt_phys << 12
        
    # 2. PDPT Lookup
    let pdpt_entry_offset: int = pdpt_idx * 8
    let pdpt_entry_addr: int = pdpt_addr + pdpt_entry_offset
    let pdpt_entry_ptr: ptr[int] = pdpt_entry_addr as ptr[int]
    let pdpt_entry: int = *pdpt_entry_ptr
    
    let mut pd_addr: int = 0
    let pdpt_present: int = pdpt_entry & 1
    if pdpt_present == 0:
        let new_page: ptr = alloc_page()
        zero_page(new_page)
        let new_page_int: int = new_page as int
        let entry_val: int = new_page_int | 3
        *pdpt_entry_ptr = entry_val
        pd_addr = new_page_int
    else:
        let temp_pd_phys: int = pdpt_entry >> 12
        pd_addr = temp_pd_phys << 12
        
    # 3. PD Lookup
    let pd_entry_offset: int = pd_idx * 8
    let pd_entry_addr: int = pd_addr + pd_entry_offset
    let pd_entry_ptr: ptr[int] = pd_entry_addr as ptr[int]
    let pd_entry: int = *pd_entry_ptr
    
    let mut pt_addr: int = 0
    let pd_present: int = pd_entry & 1
    if pd_present == 0:
        let new_page: ptr = alloc_page()
        zero_page(new_page)
        let new_page_int: int = new_page as int
        let entry_val: int = new_page_int | 3
        *pd_entry_ptr = entry_val
        pt_addr = new_page_int
    else:
        let temp_pt_phys: int = pd_entry >> 12
        pt_addr = temp_pt_phys << 12
        
    # 4. Page Table Lookup & Write physical frame mapping
    let pt_entry_offset: int = pt_idx * 8
    let pt_entry_addr: int = pt_addr + pt_entry_offset
    let pt_entry_ptr: ptr[int] = pt_entry_addr as ptr[int]
    
    let entry_val: int = phys_addr | flags
    *pt_entry_ptr = entry_val
    
    # Invalidate TLB entry for this virtual address
    asm("invlpg ($0)", in: virt_addr)

# Unmap a virtual page
@unsafe
fn unmap_page(pml4_addr: ptr, virt_addr: int):
    # Extract index fields
    let temp_pml4: int = virt_addr >> 39
    let pml4_idx: int = temp_pml4 & 511
    
    let temp_pdpt: int = virt_addr >> 30
    let pdpt_idx: int = temp_pdpt & 511
    
    let temp_pd: int = virt_addr >> 21
    let pd_idx: int = temp_pd & 511
    
    let temp_pt: int = virt_addr >> 12
    let pt_idx: int = temp_pt & 511
    
    # Trace through structures to clear PT entry
    let pml4_entry_offset: int = pml4_idx * 8
    let pml4_entry_addr: int = pml4_addr as int + pml4_entry_offset
    let pml4_entry_ptr: ptr[int] = pml4_entry_addr as ptr[int]
    let pml4_entry: int = *pml4_entry_ptr
    let pml4_present: int = pml4_entry & 1
    if pml4_present == 0:
        return
        
    let temp_pdpt_phys: int = pml4_entry >> 12
    let pdpt_addr: int = temp_pdpt_phys << 12
    
    let pdpt_entry_offset: int = pdpt_idx * 8
    let pdpt_entry_addr: int = pdpt_addr + pdpt_entry_offset
    let pdpt_entry_ptr: ptr[int] = pdpt_entry_addr as ptr[int]
    let pdpt_entry: int = *pdpt_entry_ptr
    let pdpt_present: int = pdpt_entry & 1
    if pdpt_present == 0:
        return
        
    let temp_pd_phys: int = pdpt_entry >> 12
    let pd_addr: int = temp_pd_phys << 12
    
    let pd_entry_offset: int = pd_idx * 8
    let pd_entry_addr: int = pd_addr + pd_entry_offset
    let pd_entry_ptr: ptr[int] = pd_entry_addr as ptr[int]
    let pd_entry: int = *pd_entry_ptr
    let pd_present: int = pd_entry & 1
    if pd_present == 0:
        return
        
    let temp_pt_phys: int = pd_entry >> 12
    let pt_addr: int = temp_pt_phys << 12
    
    let pt_entry_offset: int = pt_idx * 8
    let pt_entry_addr: int = pt_addr + pt_entry_offset
    let pt_entry_ptr: ptr[int] = pt_entry_addr as ptr[int]
    
    # Zero out entry to mark not present
    *pt_entry_ptr = 0
    asm("invlpg ($0)", in: virt_addr)

# Load a new PML4 root into CR3 to activate virtual directory mappings
@unsafe
fn switch_pml4(pml4_addr: ptr):
    let addr_val: int = pml4_addr as int
    asm("mov $0, %cr3", in: addr_val)
