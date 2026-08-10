# extensions.os - LeopardOS Extension Manager (LEX)

extern "C" fn print_string(cx: int, r: int, s: str, color: u8)
extern "C" fn print_hex(cx: int, r: int, val: int, color: u8)

# These symbols are defined in linker.ld and exposed via boot.s
extern "C" fn get_osext_meta_start() -> int
extern "C" fn get_osext_meta_end() -> int

# The dispatch register function defined in dispatch.os
extern "C" fn lex_register_override(target: str, fn_ptr: int)

@unsafe
fn extensions_init():
    let start_addr: int = get_osext_meta_start()
    let end_addr: int = get_osext_meta_end()
    let mut curr: int = start_addr
    
    let mut ext_count: int = 0
    let mut hook_count: int = 0
    
    while curr < end_addr:
        let p_magic: ptr[u32] = curr as ptr[u32]
        let magic: u32 = *p_magic
        
        if magic == 1279612928 as u32: # 0x4C455800
            let type_addr: int = curr + 4
            let p_type: ptr[u32] = type_addr as ptr[u32]
            let ext_type: u32 = *p_type
            let type_int: int = ext_type as int
            
            # Print Extension Meta
            if type_int == 10:
                let name_addr: int = curr + 48
                let p_name: ptr[u8] = name_addr as ptr[u8]
                ext_count = ext_count + 1
            elif type_int == 6:
                # Override Hook
                let target_addr: int = curr + 8
                let p_target: ptr[u8] = target_addr as ptr[u8]
                let fn_ptr_addr: int = curr + 40
                let p_fn_ptr: ptr[int] = fn_ptr_addr as ptr[int]
                let fn_addr: int = *p_fn_ptr
                hook_count = hook_count + 1
                
                # Register the override with the dispatcher
                lex_register_override(p_target as str, fn_addr)
                
        curr = curr + 128
        
    print_string(2, 27, "LEX: Initialized Extensions successfully", 10 as u8)
