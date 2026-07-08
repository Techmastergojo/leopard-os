# syscall.os - Cap-Validating System Call Dispatcher in OS-Lang

extern "C" fn get_current_task_idx() -> int
extern "C" fn get_task_cap(idx: int) -> int
extern "C" fn set_task_state(idx: int, val: int)
extern "C" fn yield_task()
extern "C" fn print_string(col: int, row: int, s: str, color: u8)

@unsafe
fn syscall_handler(num: int, arg1: int, arg2: int) -> int:
    let idx: int = get_current_task_idx()
    let cap: int = get_task_cap(idx)
    
    if num == 1: # Syscall 1: sys_print
        let cap_write: int = cap & 1
        if cap_write != 1:
            # Capability violation! Print alert and terminate the task.
            print_string(2, 15, "Security Violation: Task attempted sys_print without CAP_WRITE!", 12 as u8)
            set_task_state(idx, 0) # Terminate task
            yield_task()
            return 0 - 1
            
        # Privilege check passed! Print target string
        let s_ptr: str = arg1 as str
        print_string(2, 14, s_ptr, 10 as u8) # Green text on Row 14
        return 1
        
    if num == 2: # Syscall 2: sys_yield
        yield_task()
        return 0
        
    if num == 3: # Syscall 3: sys_exit
        set_task_state(idx, 0) # Terminate task
        yield_task()
        return 0
        
    return 0 - 2 # Invalid syscall number
