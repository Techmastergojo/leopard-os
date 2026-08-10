# scheduler.os - Preemptive/Cooperative Task Scheduler for LeopardOS

extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)

# Scheduler memory representation at physical 0x400F00:
# 4198144 (0x400F00): current_task_idx (8 bytes)
# 4198152 (0x400F08): task_count (8 bytes)
# 4198160 (0x400F10): TCB Table (16 entries * 48 bytes)
#   TCB offsets:
#   +0:  id (int)
#   +8:  state (int, 0=free, 1=ready, 2=running, 3=blocked)
#   +16: rsp (int)
#   +24: cr3 (int)
#   +32: cap_token (int)
#   +40: stack_base (int)

@unsafe
fn get_current_task_idx() -> int:
    let p: ptr[int] = 4198144 as ptr[int]
    return *p

@unsafe
fn set_current_task_idx(val: int):
    let p: ptr[int] = 4198144 as ptr[int]
    *p = val

@unsafe
fn get_task_count() -> int:
    let p: ptr[int] = 4198152 as ptr[int]
    return *p

@unsafe
fn set_task_count(val: int):
    let p: ptr[int] = 4198152 as ptr[int]
    *p = val

@unsafe
fn get_task_addr(idx: int) -> int:
    let base: int = 4198160 # 0x400F10
    let offset: int = idx * 48
    let res: int = base + offset
    return res

@unsafe
fn get_task_id(idx: int) -> int:
    let addr: int = get_task_addr(idx)
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_id(idx: int, val: int):
    let addr: int = get_task_addr(idx)
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_task_state(idx: int) -> int:
    let addr: int = get_task_addr(idx) + 8
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_state(idx: int, val: int):
    let addr: int = get_task_addr(idx) + 8
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_task_rsp(idx: int) -> int:
    let addr: int = get_task_addr(idx) + 16
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_rsp(idx: int, val: int):
    let addr: int = get_task_addr(idx) + 16
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_task_cr3(idx: int) -> int:
    let addr: int = get_task_addr(idx) + 24
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_cr3(idx: int, val: int):
    let addr: int = get_task_addr(idx) + 24
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_task_cap(idx: int) -> int:
    let addr: int = get_task_addr(idx) + 32
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_cap(idx: int, val: int):
    let addr: int = get_task_addr(idx) + 32
    let p: ptr[int] = addr as ptr[int]
    *p = val

@unsafe
fn get_task_stack(idx: int) -> int:
    let addr: int = get_task_addr(idx) + 40
    let p: ptr[int] = addr as ptr[int]
    return *p

@unsafe
fn set_task_stack(idx: int, val: int):
    let addr: int = get_task_addr(idx) + 40
    let p: ptr[int] = addr as ptr[int]
    *p = val

# Naked context switcher in assembly.
extern "C" fn switch_context(current_rsp_ptr: ptr, next_rsp: int, next_cr3: int)

extern "C" fn get_cr3() -> int

@unsafe
fn init_scheduler():
    set_current_task_idx(0)
    set_task_count(1)
    
    # Initialize all entries as free
    let mut i: int = 0
    while i < 16:
        set_task_state(i, 0)
        i = i + 1
        
    # Task 0 is the running kernel thread
    set_task_id(0, 0)
    set_task_state(0, 2) # Running
    set_task_cap(0, 15)  # Max capability
    
    # CR3 register base
    let cr3_val: int = get_cr3()
    set_task_cr3(0, cr3_val)

@unsafe
fn create_task(entry: ptr, cr3: int, cap: int) -> int:
    # Find free task slot
    let mut idx: int = 1
    let mut found_idx: int = 0 - 1
    
    while idx < 16:
        let task_st: int = get_task_state(idx)
        if task_st == 0:
            found_idx = idx
            idx = 16 # break
        idx = idx + 1
        
    if found_idx == 0 - 1:
        return 0 - 1
        
    # Allocate stack
    let stack_base: ptr = malloc(4096)
    if stack_base as int == 0:
        return 0 - 1
        
    let stack_base_int: int = stack_base as int
    let stack_top: int = stack_base_int + 4096
    
    # Pre-populate stack for System V ABI context switch
    let entry_addr: int = stack_top - 8
    let p_entry: ptr[int] = entry_addr as ptr[int]
    *p_entry = entry as int
    
    let mut r: int = 2
    while r < 17:
        let reg_addr: int = stack_top - r * 8
        let p_reg: ptr[int] = reg_addr as ptr[int]
        *p_reg = 0
        r = r + 1
        
    let task_rsp: int = stack_top - 128
    
    set_task_id(found_idx, found_idx)
    set_task_state(found_idx, 1) # Ready
    set_task_rsp(found_idx, task_rsp)
    set_task_cr3(found_idx, cr3)
    set_task_cap(found_idx, cap)
    set_task_stack(found_idx, stack_base_int)
    
    let current_count: int = get_task_count()
    set_task_count(current_count + 1)
    
    return found_idx

@unsafe
fn yield_task():
    let current_idx: int = get_current_task_idx()
    let mut next_idx: int = current_idx
    let mut found: int = 0
    let mut i: int = 0
    let mut temp_next: int = 0
    let mut task_st: int = 0
    let mut current_rsp_addr: int = 0
    let mut next_rsp_val: int = 0
    let mut next_cr3_val: int = 0
    let mut current_state: int = 0
    
    while i < 16:
        temp_next = next_idx + 1
        next_idx = temp_next & 15
        
        task_st = get_task_state(next_idx)
        if task_st == 1: # Ready
            found = 1
            i = 16 # break
            
        i = i + 1
        
    if found == 1:
        # Mark current running task as ready only if it was running
        current_state = get_task_state(current_idx)
        if current_state == 2:
            set_task_state(current_idx, 1)
            
        # Mark next task as running
        set_task_state(next_idx, 2)
        set_current_task_idx(next_idx)
        
        current_rsp_addr = get_task_addr(current_idx) + 16 # Address of rsp field
        next_rsp_val = get_task_rsp(next_idx)
        next_cr3_val = get_task_cr3(next_idx)
        
        switch_context(current_rsp_addr as ptr, next_rsp_val, next_cr3_val)
