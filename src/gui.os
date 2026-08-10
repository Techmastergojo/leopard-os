# gui.os - Double-Buffered GUI Window Manager for LeopardOS

extern "C" fn draw_pixel_g(x: int, y: int, color: u32)
extern "C" fn draw_rect_g(x: int, y: int, w: int, h: int, color: u32)
extern "C" fn draw_string_g(x: int, y: int, s: str, color: u32)
extern "C" fn swap_buffers()
extern "C" fn get_fb_width() -> int
extern "C" fn get_fb_height() -> int
extern "C" fn get_usb_mouse_x() -> int
extern "C" fn get_usb_mouse_y() -> int
extern "C" fn get_mouse_b0() -> int
extern "C" fn get_fs_dir_count() -> int
extern "C" fn get_file_by_index(index: int, out_name: ptr) -> int
extern "C" fn read_file(filename: str, dest_buf: ptr) -> int
extern "C" fn write_file(filename: str, src_buf: ptr, size: int) -> int
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)

@unsafe
fn get_gui_theme() -> int:
    let p: ptr[int] = 4197120 as ptr[int] # 0x400B00
    return *p

@unsafe
fn set_gui_theme(val: int):
    let p: ptr[int] = 4197120 as ptr[int]
    *p = val

@unsafe
fn get_gui_wallpaper() -> int:
    let p: ptr[int] = 4197128 as ptr[int] # 0x400B08
    return *p

@unsafe
fn set_gui_wallpaper(val: int):
    let p: ptr[int] = 4197128 as ptr[int]
    *p = val

@unsafe
fn get_explorer_open() -> int:
    let p: ptr[int] = 4197136 as ptr[int] # 0x400B10
    return *p

@unsafe
fn set_explorer_open(val: int):
    let p: ptr[int] = 4197136 as ptr[int]
    *p = val

@unsafe
fn get_settings_open() -> int:
    let p: ptr[int] = 4197144 as ptr[int] # 0x400B18
    return *p

@unsafe
fn set_settings_open(val: int):
    let p: ptr[int] = 4197144 as ptr[int]
    *p = val

@unsafe
fn get_picker_open() -> int:
    let p: ptr[int] = 4197152 as ptr[int] # 0x400B20
    return *p

@unsafe
fn set_picker_open(val: int):
    let p: ptr[int] = 4197152 as ptr[int]
    *p = val

@unsafe
fn get_viewer_open() -> int:
    let p: ptr[int] = 4197160 as ptr[int] # 0x400B28
    return *p

@unsafe
fn set_viewer_open(val: int):
    let p: ptr[int] = 4197160 as ptr[int]
    *p = val

@unsafe
fn get_prev_click() -> int:
    let p: ptr[int] = 4197168 as ptr[int] # 0x400B30
    return *p

@unsafe
fn set_prev_click(val: int):
    let p: ptr[int] = 4197168 as ptr[int]
    *p = val

@unsafe
fn get_viewer_filename() -> ptr:
    return 4197176 as ptr # 0x400B38 (stores up to 32 bytes)

@unsafe
fn get_gamer_mode() -> int:
    let p: ptr[int] = 4197208 as ptr[int] # 0x400B58
    return *p

@unsafe
fn set_gamer_mode(val: int):
    let p: ptr[int] = 4197208 as ptr[int]
    *p = val

@unsafe
fn get_hacker_space() -> int:
    let p: ptr[int] = 4197216 as ptr[int] # 0x400B60
    return *p

@unsafe
fn set_hacker_space(val: int):
    let p: ptr[int] = 4197216 as ptr[int]
    *p = val

@unsafe
fn get_studio_mode() -> int:
    let p: ptr[int] = 4197224 as ptr[int] # 0x400B68
    return *p

@unsafe
fn set_studio_mode(val: int):
    let p: ptr[int] = 4197224 as ptr[int]
    *p = val

@unsafe
fn get_focus_mode() -> int:
    let p: ptr[int] = 4197232 as ptr[int] # 0x400B70
    return *p

@unsafe
fn set_focus_mode(val: int):
    let p: ptr[int] = 4197232 as ptr[int]
    *p = val

# Draw a standard yellow folder shape
@unsafe
fn draw_folder_icon(x: int, y: int):
    draw_rect_g(x, y + 4, 30, 20, 16096779 as u32) # yellow
    draw_rect_g(x + 2, y, 10, 4, 16096779 as u32)

# Grey gear symbol
@unsafe
fn draw_gear_icon(x: int, y: int):
    draw_rect_g(x + 8, y + 8, 16, 16, 6583435 as u32) # grey outer body
    draw_rect_g(x + 14, y + 14, 4, 4, 988970 as u32) # center punch
    draw_rect_g(x + 14, y + 4, 4, 4, 6583435 as u32)
    draw_rect_g(x + 14, y + 24, 4, 4, 6583435 as u32)
    draw_rect_g(x + 4, y + 14, 4, 4, 6583435 as u32)
    draw_rect_g(x + 24, y + 14, 4, 4, 6583435 as u32)

# Blue/green canvas/picture icon
@unsafe
fn draw_canvas_icon(x: int, y: int):
    draw_rect_g(x, y, 32, 24, 3899638 as u32) # blue border
    draw_rect_g(x + 4, y + 4, 24, 16, 1096065 as u32) # green center
    draw_rect_g(x + 20, y + 6, 4, 4, 16096779 as u32) # sun accent

# White document sheet
@unsafe
fn draw_doc_icon(x: int, y: int):
    draw_rect_g(x, y, 24, 32, 16777215 as u32) # white sheet
    draw_rect_g(x + 16, y, 8, 8, 9741240 as u32) # folded corner
    draw_rect_g(x + 4, y + 12, 16, 2, 9741240 as u32) # lines
    draw_rect_g(x + 4, y + 18, 16, 2, 9741240 as u32)
    draw_rect_g(x + 4, y + 24, 12, 2, 9741240 as u32)

# Neon Grid Wallpaper
@unsafe
fn draw_grid_wallpaper(color: u32):
    let mut gx: int = 0
    let mut gy: int = 0
    while gy < 600:
        draw_rect_g(0, gy, 800, 1, color)
        gy = gy + 40
    while gx < 800:
        draw_rect_g(gx, 0, 1, 600, color)
        gx = gx + 40

# Diagonal/Vertical Blue-Purple Gradient Wallpaper
@unsafe
fn draw_gradient_wallpaper():
    let mut k: int = 0
    while k < 30:
        let r: int = 30 + k * 2
        let g: int = 58 - k
        let b: int = 138
        let r_shift: int = r * 65536
        let g_shift: int = g * 256
        let rgb: int = r_shift + g_shift + b
        draw_rect_g(0, k * 20, 800, 20, rgb as u32)
        k = k + 1

@unsafe
fn get_theme_colors(thm: int, out_colors: ptr):
    let out_colors_int: int = out_colors as int
    let p_border: ptr[u32] = out_colors as ptr[u32]
    
    let bg_addr: int = out_colors_int + 4
    let p_bg: ptr[u32] = bg_addr as ptr[u32]
    
    let title_addr: int = out_colors_int + 8
    let p_title: ptr[u32] = title_addr as ptr[u32]
    
    let text_addr: int = out_colors_int + 12
    let p_text: ptr[u32] = text_addr as ptr[u32]
    
    if thm == 1:
        *p_border = 10066329 as u32
        *p_bg = 16316664 as u32
        *p_title = 12566463 as u32
        *p_text = 1973790 as u32
    elif thm == 2:
        *p_border = 424319 as u32
        *p_bg = 591124 as u32
        *p_title = 15728893 as u32
        *p_text = 65280 as u32
    else:
        *p_border = 4674921 as u32
        *p_bg = 988970 as u32
        *p_title = 2450411 as u32
        *p_text = 16777215 as u32

@unsafe
fn draw_window_t(x: int, y: int, w: int, h: int, title: str, border_c: u32, bg_c: u32, title_c: u32, text_c: u32):
    draw_rect_g(x, y, w, h, border_c)
    let bg_x: int = x + 2
    let bg_y: int = y + 22
    let bg_w: int = w - 4
    let bg_h: int = h - 24
    draw_rect_g(bg_x, bg_y, bg_w, bg_h, bg_c)
    
    let title_w: int = w - 4
    draw_rect_g(bg_x, y + 2, title_w, 20, title_c)
    
    let text_x: int = x + 8
    let text_y: int = y + 6
    draw_string_g(text_x, text_y, title, text_c)
    
    let close_x: int = x + w - 16
    let close_y: int = y + 6
    draw_rect_g(close_x, close_y, 10, 10, 15680580 as u32)

# Draws a sleek Amber Panther mouse cursor at coordinates
extern "C" fn get_ptr_draw_mouse_cursor() -> int
extern "C" fn lex_call_hook_2(fn_ptr_addr: int, arg1: int, arg2: int)

@unsafe
fn default_draw_mouse_cursor(x: int, y: int):
    let outline_c: u32 = 0 as u32           # Black
    let amber_c: u32 = 16096779 as u32      # Amber / Gold

    # Left edge (outline)
    draw_rect_g(x, y, 1, 16, outline_c)
    
    # Inner Amber body
    draw_rect_g(x + 1, y + 1, 1, 14, amber_c)
    draw_rect_g(x + 2, y + 2, 1, 12, amber_c)
    draw_rect_g(x + 3, y + 3, 1, 10, amber_c)
    draw_rect_g(x + 4, y + 4, 1, 8, amber_c)
    draw_rect_g(x + 5, y + 5, 1, 6, amber_c)
    draw_rect_g(x + 6, y + 6, 1, 4, amber_c)
    draw_rect_g(x + 7, y + 7, 1, 2, amber_c)
    
    # Right edge (outline)
    draw_rect_g(x + 2, y + 1, 1, 1, outline_c)
    draw_rect_g(x + 3, y + 2, 1, 1, outline_c)
    draw_rect_g(x + 4, y + 3, 1, 1, outline_c)
    draw_rect_g(x + 5, y + 4, 1, 1, outline_c)
    draw_rect_g(x + 6, y + 5, 1, 1, outline_c)
    draw_rect_g(x + 7, y + 6, 1, 1, outline_c)
    draw_rect_g(x + 8, y + 7, 1, 1, outline_c)
    
    # Bottom edge (outline)
    draw_rect_g(x + 1, y + 15, 1, 1, outline_c)
    draw_rect_g(x + 2, y + 14, 1, 1, outline_c)
    draw_rect_g(x + 3, y + 13, 1, 1, outline_c)
    draw_rect_g(x + 4, y + 12, 1, 1, outline_c)
    draw_rect_g(x + 5, y + 11, 1, 1, outline_c)
    draw_rect_g(x + 6, y + 10, 1, 1, outline_c)
    draw_rect_g(x + 7, y + 9, 1, 1, outline_c)
    draw_rect_g(x + 8, y + 8, 1, 1, outline_c)

@unsafe
fn draw_mouse_cursor(x: int, y: int):
    let ptr_val: int = get_ptr_draw_mouse_cursor()
    if ptr_val != 0:
        lex_call_hook_2(ptr_val, x, y)
    else:
        default_draw_mouse_cursor(x, y)

@unsafe
fn compose_gui(typed_buf: str, usb_status: str, fs_status: str):
    let mut thm: int = get_gui_theme()
    let mut wall: int = get_gui_wallpaper()
    
    let mut colors: ptr = malloc(16)
    get_theme_colors(thm, colors)
    
    let colors_int: int = colors as int
    let p_border: ptr[u32] = colors as ptr[u32]
    
    let bg_addr: int = colors_int + 4
    let p_bg: ptr[u32] = bg_addr as ptr[u32]
    
    let title_addr: int = colors_int + 8
    let p_title: ptr[u32] = title_addr as ptr[u32]
    
    let text_addr: int = colors_int + 12
    let p_text: ptr[u32] = text_addr as ptr[u32]
    
    let border_c: u32 = *p_border
    let bg_c: u32 = *p_bg
    let title_c: u32 = *p_title
    let text_c: u32 = *p_text
    
    # 1. Clear desktop workspace with active wallpaper
    if wall == 1:
        if thm == 1:
            draw_rect_g(0, 0, 800, 600, 16316664 as u32)
            draw_grid_wallpaper(13421772 as u32)
        elif thm == 2:
            draw_rect_g(0, 0, 800, 600, 591124 as u32)
            draw_grid_wallpaper(424319 as u32)
        else:
            draw_rect_g(0, 0, 800, 600, 988970 as u32)
            draw_grid_wallpaper(2450411 as u32)
    elif wall == 2:
        draw_gradient_wallpaper()
    else:
        if thm == 1:
            draw_rect_g(0, 0, 800, 600, 14870768 as u32)
        elif thm == 2:
            draw_rect_g(0, 0, 800, 600, 424319 as u32)
        else:
            draw_rect_g(0, 0, 800, 600, 3167104 as u32)
            
    # 2. Draw Taskbar
    draw_rect_g(0, 0, 800, 24, 1053988 as u32)
    draw_string_g(10, 6, "LeopardOS Desktop Workspace v1.1", 16777215 as u32)
    draw_string_g(520, 6, "Theme Mode: Active", 5635840 as u32)
    
    # 3. Mouse interactions and click transition logic
    let click: int = get_mouse_b0() & 1
    let prev: int = get_prev_click()
    let mut click_event: int = 0
    if click == 1:
        if prev == 0:
            click_event = 1
            set_prev_click(1)
    else:
        set_prev_click(0)
        
    let mx: int = get_usb_mouse_x()
    let my: int = get_usb_mouse_y()
    let px: int = mx * 10
    let py: int = my * 24
    
    # 4. Draw Desktop Icons
    draw_folder_icon(20, 50)
    draw_string_g(15, 85, "Explorer", 16777215 as u32)
    if click_event == 1:
        if px > 10:
            if px < 90:
                if py > 40:
                    if py < 100:
                        set_explorer_open(1)
                        
    draw_gear_icon(20, 150)
    draw_string_g(15, 185, "Settings", 16777215 as u32)
    if click_event == 1:
        if px > 10:
            if px < 90:
                if py > 140:
                    if py < 200:
                        set_settings_open(1)
                        
    let exp_open: int = get_explorer_open()
    let set_open: int = get_settings_open()
    let view_open: int = get_viewer_open()
    
    # 5. Settings Panel Window
    if set_open == 1:
        draw_window_t(150, 80, 360, 240, "System Settings Panel", border_c, bg_c, title_c, text_c)
        draw_string_g(170, 115, "Choose Themes:", text_c)
        draw_rect_g(180, 140, 60, 24, 6583435 as u32)
        draw_string_g(195, 146, "Dark", 16777215 as u32)
        draw_rect_g(260, 140, 60, 24, 6583435 as u32)
        draw_string_g(275, 146, "Lite", 16777215 as u32)
        draw_rect_g(340, 140, 60, 24, 6583435 as u32)
        draw_string_g(355, 146, "Neon", 16777215 as u32)
        
        draw_string_g(170, 185, "Choose Wallpapers:", text_c)
        draw_rect_g(180, 210, 60, 24, 6583435 as u32)
        draw_string_g(195, 216, "Solid", 16777215 as u32)
        draw_rect_g(260, 210, 60, 24, 6583435 as u32)
        draw_string_g(275, 216, "Grid", 16777215 as u32)
        draw_rect_g(340, 210, 60, 24, 6583435 as u32)
        draw_string_g(355, 216, "Grad", 16777215 as u32)
        
        if click_event == 1:
            if px > 494:
                if px < 506:
                    if py > 84:
                        if py < 98:
                            set_settings_open(0)
            if py > 140:
                if py < 164:
                    if px > 180:
                        if px < 240: set_gui_theme(0)
                    if px > 260:
                        if px < 320: set_gui_theme(1)
                    if px > 340:
                        if px < 400: set_gui_theme(2)
            if py > 210:
                if py < 234:
                    if px > 180:
                        if px < 240: set_gui_wallpaper(0)
                    if px > 260:
                        if px < 320: set_gui_wallpaper(1)
                    if px > 340:
                        if px < 400: set_gui_wallpaper(2)
                        
    # 6. File Explorer Panel Window
    if exp_open == 1:
        draw_window_t(120, 120, 480, 280, "LeopardFS Explorer", border_c, bg_c, title_c, text_c)
        draw_string_g(140, 155, "Files on virtual disk:", text_c)
        
        let f_count: int = get_fs_dir_count()
        let name_buf: ptr = malloc(64)
        
        let mut f_idx: int = 0
        while f_idx < f_count:
            let f_sz: int = get_file_by_index(f_idx, name_buf)
            let icon_x: int = 150 + f_idx * 90
            let icon_y: int = 180
            
            draw_doc_icon(icon_x, icon_y)
            draw_string_g(icon_x - 10, icon_y + 36, name_buf as str, text_c)
            
            if click_event == 1:
                if px > icon_x:
                    let limit_icon_x: int = icon_x + 35
                    if px < limit_icon_x:
                        if py > icon_y:
                            let limit_icon_y: int = icon_y + 45
                            if py < limit_icon_y:
                                set_viewer_open(1)
                                let mut cp: int = 0
                                while cp < 32:
                                    let src_cp_addr: int = name_buf as int + cp
                                    let p_src_cp: ptr[u8] = src_cp_addr as ptr[u8]
                                    let dest_cp_addr: int = get_viewer_filename() as int + cp
                                    let p_dest_cp: ptr[u8] = dest_cp_addr as ptr[u8]
                                    *p_dest_cp = *p_src_cp
                                    cp = cp + 1
                                    
            f_idx = f_idx + 1
            
        free(name_buf)
        
        draw_rect_g(140, 340, 120, 26, 6583435 as u32)
        draw_string_g(155, 346, "Save Input", 16777215 as u32)
        
        if click_event == 1:
            if px > 584:
                if px < 596:
                    if py > 124:
                        if py < 138:
                            set_explorer_open(0)
            if px > 140:
                if px < 260:
                    if py > 340:
                        if py < 366:
                            let mut t_len: int = 0
                            let p_t: ptr[u8] = typed_buf as ptr[u8]
                            let mut loop_run: int = 1
                            while loop_run == 1:
                                let char_addr: int = typed_buf as int + t_len
                                let p_char: ptr[u8] = char_addr as ptr[u8]
                                if *p_char == 0 as u8:
                                    loop_run = 0
                                else:
                                    t_len = t_len + 1
                            if t_len > 0:
                                write_file("user.txt", typed_buf as ptr, t_len)
                                *p_t = 0 as u8
                                
    # 7. File Viewer Window
    if view_open == 1:
        draw_window_t(420, 200, 320, 220, "File Content Viewer", border_c, bg_c, title_c, text_c)
        let active_name: str = get_viewer_filename() as str
        draw_string_g(440, 235, "File: ", text_c)
        draw_string_g(490, 235, active_name, 5635840 as u32)
        
        let view_content_buf: ptr = malloc(512)
        let p_vzero: ptr[u8] = view_content_buf as ptr[u8]
        *p_vzero = 0 as u8
        
        let r_size: int = read_file(active_name, view_content_buf)
        if r_size > 0:
            let term_addr: int = view_content_buf as int + r_size
            let p_term: ptr[u8] = term_addr as ptr[u8]
            *p_term = 0 as u8
            draw_string_g(440, 270, view_content_buf as str, text_c)
        else:
            draw_string_g(440, 270, "(Empty file or error)", text_c)
            
        free(view_content_buf)
        
        if click_event == 1:
            if px > 724:
                if px < 736:
                    if py > 204:
                        if py < 218:
                            set_viewer_open(0)

    # 8. Interactive GUI Shell Window (Always visible background console)
    draw_window_t(50, 430, 700, 130, "System Desktop Input Panel", border_c, bg_c, title_c, text_c)
    draw_string_g(70, 460, "Type text below, click 'Save Input' inside File Explorer to save as file:", text_c)
    draw_rect_g(70, 490, 660, 40, 789516 as u32)
    draw_string_g(80, 502, typed_buf, 16777215 as u32)
    
    # 9. Draw glowing mouse cursor
    draw_mouse_cursor(px, py)
    
    free(colors)
    
    swap_buffers()
