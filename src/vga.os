# vga.os - VGA text mode driver in OS-Lang

@unsafe
fn print_char(col: int, row: int, c: u8, color: u8):
    let vga_base: int = 753664 # 0xB8000
    let row_offset: int = row * 80
    let total_offset: int = row_offset + col
    let offset: int = total_offset * 2
    
    let char_addr: int = vga_base + offset
    let color_addr: int = char_addr + 1
    
    let char_ptr: ptr[u8] = char_addr as ptr[u8]
    let color_ptr: ptr[u8] = color_addr as ptr[u8]
    
    *char_ptr = c
    *color_ptr = color

@unsafe
fn print_string(col: int, row: int, s: str, color: u8):
    let mut p: ptr[u8] = s as ptr[u8]
    let mut current_col: int = col
    let mut val: u8 = *p
    let mut next_addr: int = 0
    
    # Loop until null terminator
    while val != 0:
        print_char(current_col, row, val, color)
        next_addr = p as int + 1
        p = next_addr as ptr[u8]
        current_col = current_col + 1
        val = *p

@unsafe
fn clear_screen(color: u8):
    let vga_base: int = 753664
    let mut i: int = 0
    let mut offset: int = 0
    let mut char_addr: int = 0
    let mut color_addr: int = 0
    let mut char_ptr: ptr[u8] = 0 as ptr[u8]
    let mut color_ptr: ptr[u8] = 0 as ptr[u8]
    
    while i < 2000:
        offset = i * 2
        char_addr = vga_base + offset
        color_addr = char_addr + 1
        
        char_ptr = char_addr as ptr[u8]
        color_ptr = color_addr as ptr[u8]
        
        *char_ptr = 32 # space character
        *color_ptr = color
        i = i + 1
