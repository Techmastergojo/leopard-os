# graphics.os - UEFI GOP Graphics Driver and Pixel Font Renderer for LeopardOS

extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)
extern "C" fn get_cr3() -> int
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)
extern "C" fn outw(port: u16, val: u16)
extern "C" fn pci_config_read(bus: int, slot: int, func: int, offset: int) -> int

@unsafe
fn copy_qword(src_addr: int, dest_addr: int):
    let p_src: ptr[u64] = src_addr as ptr[u64]
    let p_dest: ptr[u64] = dest_addr as ptr[u64]
    *p_dest = *p_src

@unsafe
fn get_fb_phys() -> int:
    let p: ptr[int] = 4197632 as ptr[int] # 0x400D00
    return *p

@unsafe
fn set_fb_phys(val: int):
    let p: ptr[int] = 4197632 as ptr[int]
    *p = val

@unsafe
fn get_fb_pitch() -> int:
    let p: ptr[int] = 4197640 as ptr[int] # 0x400D08
    return *p

@unsafe
fn set_fb_pitch(val: int):
    let p: ptr[int] = 4197640 as ptr[int]
    *p = val

@unsafe
fn get_fb_width() -> int:
    let p: ptr[int] = 4197648 as ptr[int] # 0x400D10
    return *p

@unsafe
fn set_fb_width(val: int):
    let p: ptr[int] = 4197648 as ptr[int]
    *p = val

@unsafe
fn get_fb_height() -> int:
    let p: ptr[int] = 4197656 as ptr[int] # 0x400D18
    return *p

@unsafe
fn set_fb_height(val: int):
    let p: ptr[int] = 4197656 as ptr[int]
    *p = val

@unsafe
fn get_fb_bpp() -> int:
    let p: ptr[int] = 4197664 as ptr[int] # 0x400D20
    return *p

@unsafe
fn set_fb_bpp(val: int):
    let p: ptr[int] = 4197664 as ptr[int]
    *p = val

@unsafe
fn get_back_buffer() -> int:
    let p: ptr[int] = 4197672 as ptr[int] # 0x400D28
    return *p

@unsafe
fn set_back_buffer(val: int):
    let p: ptr[int] = 4197672 as ptr[int]
    *p = val

# Draw a single pixel to the back buffer
@unsafe
fn draw_pixel_g(x: int, y: int, color: u32):
    let w_ptr: ptr[int] = 4197648 as ptr[int] # 0x400D10
    let w: int = *w_ptr
    let h_ptr: ptr[int] = 4197656 as ptr[int] # 0x400D18
    let h: int = *h_ptr
    if x < 0: return
    let limit_x: int = w - 1
    if x > limit_x: return
    if y < 0: return
    let limit_y: int = h - 1
    if y > limit_y: return
    
    let buf_ptr: ptr[int] = 4197672 as ptr[int] # 0x400D28
    let buf: int = *buf_ptr
    let offset: int = y * w
    let pixel_offset: int = offset + x
    let pixel_offset_bytes: int = pixel_offset * 4
    let pixel_addr: int = buf + pixel_offset_bytes
    let p: ptr[u32] = pixel_addr as ptr[u32]
    *p = color

# Initialize Graphics Driver from Multiboot Info structure
@unsafe
fn init_graphics(mbi_addr: ptr) -> int:
    let mut fb_phys: int = 0
    let mut bus: int = 0
    let mut slot: int = 0
    let mut func: int = 0
    let mut id_reg: int = 0
    let mut vendor: int = 0
    let mut device: int = 0
    let mut bar0: int = 0
    let mut cr3_val: int = 0
    let mut offset: int = 0
    let mut page_phys: int = 0
    let mut buf: ptr = 0 as ptr
    let mut i: int = 0
    let mut buf_addr: int = 0
    let mut offset_val: int = 0
    let mut pixel_addr: int = 0
    let mut x_pos: int = 0
    let mut y_pos: int = 0

    # 1. Disable BGA VBE
    outw(462 as u16, 4 as u16)
    outw(463 as u16, 0 as u16)
    
    # 2. Set dimensions
    outw(462 as u16, 1 as u16)
    outw(463 as u16, 800 as u16)
    outw(462 as u16, 2 as u16)
    outw(463 as u16, 600 as u16)
    outw(462 as u16, 3 as u16)
    outw(463 as u16, 32 as u16)
    
    # 3. Enable BGA VBE with LFB (0x41)
    outw(462 as u16, 4 as u16)
    outw(463 as u16, 65 as u16)
    
    # 4. Find Framebuffer Physical Base Address via PCI scan
    bus = 0
    while bus < 8:
        slot = 0
        while slot < 32:
            func = 0
            while func < 8:
                id_reg = pci_config_read(bus, slot, func, 0)
                if id_reg != 0 - 1:
                    vendor = id_reg & 65535
                    device = id_reg >> 16 & 65535
                    if vendor == 4660: # 0x1234 (QEMU/Bochs VGA vendor ID)
                        if device == 4369: # 0x1111 (Device ID)
                            bar0 = pci_config_read(bus, slot, func, 16)
                            fb_phys = bar0 & 4294967280 # 0xFFFFFFF0
                            bus = 8
                            slot = 32
                            func = 8
                func = func + 1
            slot = slot + 1
        bus = bus + 1
        
    if fb_phys == 0:
        fb_phys = 3758096384 # 0xE0000000 (Default QEMU LFB physical address)
        
    set_fb_phys(fb_phys)
    set_fb_pitch(3200) # 800 * 4 bytes per pixel
    set_fb_width(800)
    set_fb_height(600)
    set_fb_bpp(32)
    
    # Map linear framebuffer page-by-page (480 pages of 4KB for 800*600*4 bytes)
    cr3_val = get_cr3()
    offset = 0
    while offset < 1920000:
        page_phys = fb_phys + offset
        map_page(cr3_val as ptr, page_phys, page_phys, 7)
        offset = offset + 4096
        
    # Allocate double buffer
    buf = malloc(1920000)
    set_back_buffer(buf as int)
    
    # Clear buffer to slate gray (0x1A233A)
    y_pos = 0
    while y_pos < 600:
        x_pos = 0
        while x_pos < 800:
            draw_pixel_g(x_pos, y_pos, 1712954 as u32)
            x_pos = x_pos + 1
        y_pos = y_pos + 1
        
    return 1



# Draw a rectangle to the back buffer
@unsafe
fn draw_rect_g(x: int, y: int, w: int, h: int, color: u32):
    let mut i: int = 0
    let mut j: int = 0
    while i < h:
        j = 0
        while j < w:
            draw_pixel_g(x + j, y + i, color)
            j = j + 1
        i = i + 1

# Clear back buffer
@unsafe
fn clear_screen_g(color: u32):
    let w: int = get_fb_width()
    let h: int = get_fb_height()
    draw_rect_g(0, 0, w, h, color)

# Copy back buffer to active display
@unsafe
fn swap_buffers():
    let src: int = get_back_buffer()
    let dest: int = get_fb_phys()
    let mut i: int = 0
    let mut offset_val: int = 0
    let mut src_addr: int = 0
    let mut dest_addr: int = 0
    
    while i < 240000:
        offset_val = i * 8
        src_addr = src + offset_val
        dest_addr = dest + offset_val
        copy_qword(src_addr, dest_addr)
        i = i + 1

# Renders a stylized pixel character procedurally
@unsafe
fn draw_char_g(x: int, y: int, c: int, color: u32):
    let mut ascii: int = c
    if ascii > 96:
        if ascii < 123:
            ascii = ascii - 32
            
    if ascii == 65: # A
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x, y + 2, 2, 6, color)
        draw_rect_g(x + 6, y + 2, 2, 6, color)
        draw_rect_g(x + 2, y + 4, 4, 2, color)
    elif ascii == 66: # B
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
        draw_rect_g(x + 6, y + 1, 2, 2, color)
        draw_rect_g(x + 6, y + 4, 2, 2, color)
    elif ascii == 67: # C
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 6, 6, 2, color)
    elif ascii == 68: # D
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
        draw_rect_g(x + 6, y + 1, 2, 5, color)
    elif ascii == 69: # E
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 6, 2, color)
    elif ascii == 70: # F
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
    elif ascii == 71: # G
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 6, 6, 2, color)
        draw_rect_g(x + 6, y + 4, 2, 3, color)
        draw_rect_g(x + 4, y + 4, 2, 2, color)
    elif ascii == 72: # H
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
    elif ascii == 73: # I
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x + 3, y + 2, 2, 4, color)
        draw_rect_g(x, y + 6, 8, 2, color)
    elif ascii == 74: # J
        draw_rect_g(x + 4, y, 2, 6, color)
        draw_rect_g(x + 1, y+6, 4, 2, color)
        draw_rect_g(x, y + 4, 2, 2, color)
    elif ascii == 75: # K
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y + 3, 2, 2, color)
        draw_rect_g(x + 4, y + 1, 3, 2, color)
        draw_rect_g(x + 2, y + 4, 2, 2, color)
        draw_rect_g(x + 4, y + 5, 3, 3, color)
    elif ascii == 76: # L
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y + 6, 6, 2, color)
    elif ascii == 77: # M
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 1, 2, 2, color)
        draw_rect_g(x + 4, y + 1, 2, 2, color)
    elif ascii == 78: # N
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 2, 2, 2, color)
        draw_rect_g(x + 4, y + 4, 2, 2, color)
    elif ascii == 79: # O
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
    elif ascii == 80: # P
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 4, 4, 2, color)
        draw_rect_g(x + 6, y + 1, 2, 3, color)
    elif ascii == 81: # Q
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
        draw_rect_g(x + 5, y + 5, 3, 3, color)
    elif ascii == 82: # R
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 4, 4, 2, color)
        draw_rect_g(x + 6, y + 1, 2, 3, color)
        draw_rect_g(x + 4, y + 5, 2, 1, color)
        draw_rect_g(x + 6, y + 6, 2, 2, color)
    elif ascii == 83: # S
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x, y + 6, 6, 2, color)
        draw_rect_g(x, y + 1, 2, 2, color)
        draw_rect_g(x + 6, y + 4, 2, 2, color)
    elif ascii == 84: # T
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x + 3, y + 2, 2, 6, color)
    elif ascii == 85: # U
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
    elif ascii == 86: # V
        draw_rect_g(x, y, 2, 6, color)
        draw_rect_g(x + 6, y, 2, 6, color)
        draw_rect_g(x + 2, y + 6, 2, 2, color)
        draw_rect_g(x + 4, y + 6, 2, 2, color)
    elif ascii == 87: # W
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 6, 2, 2, color)
        draw_rect_g(x + 4, y + 6, 2, 2, color)
        draw_rect_g(x + 3, y + 3, 2, 3, color)
    elif ascii == 88: # X
        draw_rect_g(x, y, 2, 2, color)
        draw_rect_g(x + 2, y + 2, 2, 2, color)
        draw_rect_g(x + 4, y + 4, 2, 2, color)
        draw_rect_g(x + 6, y + 6, 2, 2, color)
        draw_rect_g(x + 6, y, 2, 2, color)
        draw_rect_g(x + 4, y + 2, 2, 2, color)
        draw_rect_g(x + 2, y + 4, 2, 2, color)
        draw_rect_g(x, y + 6, 2, 2, color)
    elif ascii == 89: # Y
        draw_rect_g(x, y, 2, 2, color)
        draw_rect_g(x + 2, y + 2, 2, 2, color)
        draw_rect_g(x + 6, y, 2, 2, color)
        draw_rect_g(x + 4, y + 2, 2, 2, color)
        draw_rect_g(x + 3, y + 4, 2, 4, color)
    elif ascii == 90: # Z
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x, y + 6, 8, 2, color)
        draw_rect_g(x + 6, y + 2, 2, 1, color)
        draw_rect_g(x + 4, y + 3, 2, 1, color)
        draw_rect_g(x + 2, y + 4, 2, 1, color)
        draw_rect_g(x, y + 5, 2, 1, color)
    elif ascii == 48: # 0
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
    elif ascii == 49: # 1
        draw_rect_g(x + 3, y, 2, 8, color)
        draw_rect_g(x + 1, y + 1, 2, 1, color)
        draw_rect_g(x, y + 7, 8, 1, color)
    elif ascii == 50: # 2
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x, y + 6, 8, 2, color)
        draw_rect_g(x + 6, y + 2, 2, 2, color)
        draw_rect_g(x, y + 4, 2, 2, color)
    elif ascii == 51: # 3
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x, y + 6, 8, 2, color)
        draw_rect_g(x + 6, y + 1, 2, 2, color)
        draw_rect_g(x + 6, y + 5, 2, 2, color)
    elif ascii == 52: # 4
        draw_rect_g(x, y, 2, 4, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y + 4, 4, 2, color)
    elif ascii == 53: # 5
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x, y + 2, 2, 2, color)
        draw_rect_g(x + 2, y + 3, 6, 2, color)
        draw_rect_g(x + 6, y + 5, 2, 2, color)
        draw_rect_g(x, y + 6, 6, 2, color)
    elif ascii == 54: # 6
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 2, y, 6, 2, color)
        draw_rect_g(x + 2, y + 3, 6, 2, color)
        draw_rect_g(x + 2, y + 6, 6, 2, color)
        draw_rect_g(x + 6, y + 4, 2, 2, color)
    elif ascii == 55: # 7
        draw_rect_g(x, y, 8, 2, color)
        draw_rect_g(x + 6, y + 2, 2, 2, color)
        draw_rect_g(x + 4, y + 4, 2, 4, color)
    elif ascii == 56: # 8
        draw_rect_g(x, y, 2, 8, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
    elif ascii == 57: # 9
        draw_rect_g(x, y, 2, 4, color)
        draw_rect_g(x + 6, y, 2, 8, color)
        draw_rect_g(x + 2, y, 4, 2, color)
        draw_rect_g(x + 2, y + 3, 4, 2, color)
        draw_rect_g(x + 2, y + 6, 4, 2, color)
    elif ascii == 58: # :
        draw_rect_g(x + 3, y + 2, 2, 2, color)
        draw_rect_g(x + 3, y + 5, 2, 2, color)
    elif ascii == 46: # .
        draw_rect_g(x + 3, y + 6, 2, 2, color)
    elif ascii == 44: # ,
        draw_rect_g(x + 3, y + 6, 2, 2, color)
        draw_rect_g(x + 2, y + 7, 1, 1, color)
    elif ascii == 61: # =
        draw_rect_g(x, y + 2, 8, 2, color)
        draw_rect_g(x, y + 5, 8, 2, color)
    elif ascii == 33: # !
        draw_rect_g(x + 3, y, 2, 5, color)
        draw_rect_g(x + 3, y + 6, 2, 2, color)
    elif ascii == 45: # -
        draw_rect_g(x, y + 3, 8, 2, color)
    elif ascii == 43: # +
        draw_rect_g(x + 3, y + 1, 2, 5, color)
        draw_rect_g(x + 1, y + 3, 5, 2, color)
    elif ascii == 47: # /
        draw_rect_g(x + 6, y, 2, 1, color)
        draw_rect_g(x + 5, y + 1, 2, 1, color)
        draw_rect_g(x + 4, y + 2, 2, 1, color)
        draw_rect_g(x + 3, y + 3, 2, 1, color)
        draw_rect_g(x + 2, y + 4, 2, 1, color)
        draw_rect_g(x + 1, y + 5, 2, 1, color)
        draw_rect_g(x, y + 6, 2, 1, color)
    elif ascii == 62: # >
        draw_rect_g(x, y, 2, 2, color)
        draw_rect_g(x + 2, y + 1, 2, 2, color)
        draw_rect_g(x + 4, y + 3, 2, 2, color)
        draw_rect_g(x + 2, y + 5, 2, 2, color)
        draw_rect_g(x, y + 6, 2, 2, color)
    elif ascii == 60: # <
        draw_rect_g(x + 4, y, 2, 2, color)
        draw_rect_g(x + 2, y + 1, 2, 2, color)
        draw_rect_g(x, y + 3, 2, 2, color)
        draw_rect_g(x + 2, y + 5, 2, 2, color)
        draw_rect_g(x + 4, y + 6, 2, 2, color)

# Renders a string on the back buffer
@unsafe
fn draw_string_g(x: int, y: int, s: str, color: u32):
    let p_char: ptr[u8] = s as ptr[u8]
    let mut i: int = 0
    let mut curr_x: int = x
    
    while 1 == 1:
        let c_addr: int = p_char as int + i
        let p_c: ptr[u8] = c_addr as ptr[u8]
        let c: u8 = *p_c
        if c == 0 as u8:
            return
            
        draw_char_g(curr_x, y, c as int, color)
        curr_x = curr_x + 9
        i = i + 1
