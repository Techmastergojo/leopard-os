# dispatch.os - LEX Function Dispatcher

extern "C" fn print_string(cx: int, r: int, s: str, color: u8)

# Hook Pointers
@unsafe
fn get_ptr_draw_mouse_cursor() -> int:
    let p: ptr[int] = 4202496 as ptr[int] # 0x402000
    return *p
    
@unsafe
fn set_ptr_draw_mouse_cursor(val: int):
    let p: ptr[int] = 4202496 as ptr[int]
    *p = val

@unsafe
fn strcmp(s1: str, s2: str) -> int:
    let p1: ptr[u8] = s1 as ptr[u8]
    let p2: ptr[u8] = s2 as ptr[u8]
    let mut i: int = 0
    while i < 32:
        let c1_addr: int = p1 as int + i
        let p_c1: ptr[u8] = c1_addr as ptr[u8]
        let c2_addr: int = p2 as int + i
        let p_c2: ptr[u8] = c2_addr as ptr[u8]
        let c1: u8 = *p_c1
        let c2: u8 = *p_c2
        if c1 != c2:
            return 0
        if c1 == 0 as u8:
            return 1
        i = i + 1
    return 1

@unsafe
fn lex_register_override(target: str, fn_ptr: int):
    let draw_mouse_str: str = "draw_mouse_cursor"
    
    let is_mouse: int = strcmp(target, draw_mouse_str)
    
    if is_mouse == 1:
        set_ptr_draw_mouse_cursor(fn_ptr)
        print_string(2, 28, "LEX: Hooked draw_mouse_cursor", 13 as u8)
