# allocator.os - Dynamic Heap Memory Allocator for LeopardOS

# Helper functions to read/write block metadata
@unsafe
fn get_block_size(block: int) -> int:
    let p: ptr[int] = block as ptr[int]
    return *p

@unsafe
fn set_block_size(block: int, val: int):
    let p: ptr[int] = block as ptr[int]
    *p = val

@unsafe
fn get_block_free(block: int) -> u8:
    let addr: int = block + 8
    let p: ptr[u8] = addr as ptr[u8]
    return *p

@unsafe
fn set_block_free(block: int, val: u8):
    let addr: int = block + 8
    let p: ptr[u8] = addr as ptr[u8]
    *p = val

@unsafe
fn get_block_next(block: int) -> ptr:
    let addr: int = block + 16
    let p: ptr[int] = addr as ptr[int]
    let next_addr: int = *p
    return next_addr as ptr

@unsafe
fn set_block_next(block: int, val: ptr):
    let addr: int = block + 16
    let p: ptr[int] = addr as ptr[int]
    *p = val as int

# Initialize the dynamic heap allocator
@unsafe
fn init_allocator():
    # Store the heap start pointer in a fixed memory location (0x2FFF00)
    let heap_head_storage: int = 2093056 # 0x1FF000
    let heap_start: int = 2097152 # 0x200000 (2MB mark)
    
    let p_head: ptr[int] = heap_head_storage as ptr[int]
    *p_head = heap_start
    
    # Setup initial large block (8MB total space)
    # Size of data = 8MB - 24 bytes header = 8388584 bytes
    set_block_size(heap_start, 8388584)
    set_block_free(heap_start, 1 as u8)
    set_block_next(heap_start, 0 as ptr)

# Allocate a block on the heap
@unsafe
fn malloc(size: int) -> ptr:
    let temp_align: int = size + 7
    let temp_shift: int = temp_align >> 3
    let aligned_size: int = temp_shift << 3
    
    let heap_head_storage: int = 2093056 # 0x1FF000
    let p_head: ptr[int] = heap_head_storage as ptr[int]
    let mut current: int = *p_head
    
    # Declare loop variables outside
    let mut c_size: int = 0
    let mut c_free: u8 = 0 as u8
    let mut is_large_enough: u8 = 0 as u8
    let mut split_threshold: int = 0
    let mut can_split: u8 = 0 as u8
    let mut next_block_addr: int = 0
    let mut next_block_size: int = 0
    let mut current_next: ptr = 0 as ptr
    let mut data_addr: int = 0
    
    while current != 0:
        c_size = get_block_size(current)
        c_free = get_block_free(current)
        
        if c_free == 1 as u8:
            is_large_enough = 0 as u8
            if c_size > aligned_size:
                is_large_enough = 1 as u8
            if c_size == aligned_size:
                is_large_enough = 1 as u8
                
            if is_large_enough == 1 as u8:
                # Check if block can be split (needs size of header (24) + at least 8 bytes data)
                split_threshold = aligned_size + 32
                can_split = 0 as u8
                if c_size > split_threshold:
                    can_split = 1 as u8
                if c_size == split_threshold:
                    can_split = 1 as u8
                    
                if can_split == 1 as u8:
                    # Calculate address for split block
                    next_block_addr = current + 24 + aligned_size
                    next_block_size = c_size - aligned_size - 24
                    
                    set_block_size(next_block_addr, next_block_size)
                    set_block_free(next_block_addr, 1 as u8)
                    current_next = get_block_next(current)
                    set_block_next(next_block_addr, current_next)
                    
                    # Update current block
                    set_block_size(current, aligned_size)
                    set_block_free(current, 0 as u8)
                    set_block_next(current, next_block_addr as ptr)
                else:
                    # Use block as is
                    set_block_free(current, 0 as u8)
                    
                data_addr = current + 24
                return data_addr as ptr
                
        current = get_block_next(current) as int
        
    return 0 as ptr

# Free an allocated block
@unsafe
fn free(p_val: ptr):
    if p_val as int == 0:
        return
        
    let block_addr: int = p_val as int - 24
    set_block_free(block_addr, 1 as u8)
    
    # Coalesce contiguous free blocks
    let heap_head_storage: int = 2093056
    let p_head: ptr[int] = heap_head_storage as ptr[int]
    let mut current: int = *p_head
    
    # Declare loop variables outside
    let mut c_free: u8 = 0 as u8
    let mut next_ptr: ptr = 0 as ptr
    let mut next_addr: int = 0
    let mut advanced: u8 = 0 as u8
    let mut next_free: u8 = 0 as u8
    let mut c_size: int = 0
    let mut next_size: int = 0
    let mut merged_size: int = 0
    let mut next_next: ptr = 0 as ptr
    
    while current != 0:
        c_free = get_block_free(current)
        next_ptr = get_block_next(current)
        next_addr = next_ptr as int
        
        advanced = 0 as u8
        if c_free == 1 as u8:
            if next_addr != 0:
                next_free = get_block_free(next_addr)
                if next_free == 1 as u8:
                    # Merge current block and next block
                    c_size = get_block_size(current)
                    next_size = get_block_size(next_addr)
                    merged_size = c_size + 24 + next_size
                    
                    set_block_size(current, merged_size)
                    next_next = get_block_next(next_addr)
                    set_block_next(current, next_next)
                    
                    # We do NOT advance current block because we want to retry merging with the new next block!
                    advanced = 1 as u8
                    
        if advanced == 0 as u8:
            current = get_block_next(current) as int
