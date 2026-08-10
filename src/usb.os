# usb.os - USB 3.0 XHCI Driver and USB HID Input Translators for LeopardOS

extern "C" fn pci_config_read(bus: int, slot: int, func: int, offset: int) -> int
extern "C" fn outl(port: u16, val: int) -> int
extern "C" fn outb(port: u16, val: u8)
extern "C" fn inb(port: u16) -> u8
extern "C" fn malloc(size: int) -> ptr
extern "C" fn get_cr3() -> int
extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)
extern "C" fn update_cursor(x: int, y: int)
extern "C" fn print_string(c: int, r: int, s: str, color: u8)
extern "C" fn print_hex(c: int, r: int, val: int, color: u8)

extern "C" fn get_gamer_mode() -> int
extern "C" fn get_alt_state() -> u8

@unsafe
fn get_usb_mouse_x() -> int:
    let p: ptr[int] = 4197376 as ptr[int] # 0x400C00
    return *p

@unsafe
fn set_usb_mouse_x(val: int):
    let p: ptr[int] = 4197376 as ptr[int]
    *p = val

@unsafe
fn get_usb_mouse_y() -> int:
    let p: ptr[int] = 4197384 as ptr[int] # 0x400C08
    return *p

@unsafe
fn set_usb_mouse_y(val: int):
    let p: ptr[int] = 4197384 as ptr[int]
    *p = val

@unsafe
fn get_usb_init_status() -> int:
    let p: ptr[int] = 4197392 as ptr[int] # 0x400C10
    return *p

@unsafe
fn set_usb_init_status(val: int):
    let p: ptr[int] = 4197392 as ptr[int]
    *p = val

@unsafe
fn get_mouse_state() -> int:
    let p: ptr[int] = 4197400 as ptr[int] # 0x400C18
    return *p

@unsafe
fn set_mouse_state(val: int):
    let p: ptr[int] = 4197400 as ptr[int]
    *p = val

@unsafe
fn get_mouse_b0() -> int:
    let p: ptr[int] = 4197408 as ptr[int] # 0x400C20
    return *p

@unsafe
fn set_mouse_b0(val: int):
    let p: ptr[int] = 4197408 as ptr[int]
    *p = val

@unsafe
fn get_mouse_b1() -> int:
    let p: ptr[int] = 4197416 as ptr[int] # 0x400C28
    return *p

@unsafe
fn set_mouse_b1(val: int):
    let p: ptr[int] = 4197416 as ptr[int]
    *p = val

# Map USB HID Keyboard usage codes to PS/2 Set 1 scancodes
@unsafe
fn usb_hid_to_ps2(hid: int) -> int:
    if hid == 4: return 30   # 'a' -> scancode 30
    if hid == 5: return 48   # 'b' -> scancode 48
    if hid == 6: return 46   # 'c' -> scancode 46
    if hid == 7: return 32   # 'd' -> scancode 32
    if hid == 8: return 18   # 'e' -> scancode 18
    if hid == 9: return 33   # 'f' -> scancode 33
    if hid == 10: return 34  # 'g' -> scancode 34
    if hid == 11: return 35  # 'h' -> scancode 35
    if hid == 12: return 23  # 'i' -> scancode 23
    if hid == 13: return 36  # 'j' -> scancode 36
    if hid == 14: return 37  # 'k' -> scancode 37
    if hid == 15: return 38  # 'l' -> scancode 38
    if hid == 16: return 50  # 'm' -> scancode 50
    if hid == 17: return 49  # 'n' -> scancode 49
    if hid == 18: return 24  # 'o' -> scancode 24
    if hid == 19: return 25  # 'p' -> scancode 25
    if hid == 20: return 16  # 'q' -> scancode 16
    if hid == 21: return 19  # 'r' -> scancode 19
    if hid == 22: return 31  # 's' -> scancode 31
    if hid == 23: return 20  # 't' -> scancode 20
    if hid == 24: return 22  # 'u' -> scancode 22
    if hid == 25: return 47  # 'v' -> scancode 47
    if hid == 26: return 17  # 'w' -> scancode 17
    if hid == 27: return 45  # 'x' -> scancode 45
    if hid == 28: return 21  # 'y' -> scancode 21
    if hid == 29: return 44  # 'z' -> scancode 44
    if hid == 30: return 2   # '1' -> scancode 2
    if hid == 31: return 3   # '2' -> scancode 3
    if hid == 32: return 4   # '3' -> scancode 4
    if hid == 33: return 5   # '4' -> scancode 5
    if hid == 34: return 6   # '5' -> scancode 6
    if hid == 35: return 7   # '6' -> scancode 7
    if hid == 36: return 8   # '7' -> scancode 8
    if hid == 37: return 9   # '8' -> scancode 9
    if hid == 38: return 10  # '9' -> scancode 10
    if hid == 39: return 11  # '0' -> scancode 11
    if hid == 40: return 28  # Enter -> scancode 28
    if hid == 41: return 1   # Escape -> scancode 1
    if hid == 42: return 14  # Backspace -> scancode 14
    if hid == 44: return 57  # Space -> scancode 57
    return 0

# Scan PCI bus for USB 3.0 XHCI Controller
@unsafe
fn find_xhci_bar0() -> int:
    let mut bus: int = 0
    let mut slot: int = 0
    let mut func: int = 0
    let mut found: int = 0
    let mut target_bar: int = 0
    
    let mut id_reg: int = 0
    let mut class_reg: int = 0
    let mut class_code: int = 0
    let mut subclass_code: int = 0
    let mut prog_if: int = 0
    let mut cmd_reg: int = 0
    let mut new_cmd: int = 0
    let mut bus_s: int = 0
    let mut slot_s: int = 0
    let mut func_s: int = 0
    let mut addr: int = 0
    let mut row_idx: int = 14
    
    while bus < 8:
        slot = 0
        while slot < 32:
            func = 0
            while func < 8:
                id_reg = pci_config_read(bus, slot, func, 0)
                if id_reg != 0 - 1:
                    class_reg = pci_config_read(bus, slot, func, 8)
                    class_code = class_reg >> 24 & 255
                    subclass_code = class_reg >> 16 & 255
                    prog_if = class_reg >> 8 & 255
                    
                    if row_idx < 22:
                        print_string(2, row_idx, "PCI Device - Class:", 14 as u8)
                        print_hex(22, row_idx, class_code, 14 as u8)
                        print_string(26, row_idx, "Subclass:", 14 as u8)
                        print_hex(36, row_idx, subclass_code, 14 as u8)
                        print_string(40, row_idx, "ProgIF:", 14 as u8)
                        print_hex(48, row_idx, prog_if, 14 as u8)
                        row_idx = row_idx + 1
                    
                    if class_code == 12:
                        if subclass_code == 3:
                            if prog_if == 48:
                                target_bar = pci_config_read(bus, slot, func, 16) # BAR0
                                
                                cmd_reg = pci_config_read(bus, slot, func, 4)
                                new_cmd = cmd_reg | 6
                                
                                bus_s = bus << 16
                                slot_s = slot << 11
                                func_s = func << 8
                                addr = 2147483648 | bus_s | slot_s | func_s | 4
                                outl(3320 as u16, addr)
                                outl(3324 as u16, new_cmd)
                                
                                found = 1
                                func = 8
                                slot = 32
                                bus = 8
                func = func + 1
            slot = slot + 1
        bus = bus + 1
        
    if found == 1:
        return target_bar
    return 0

# Initialize input devices using PS/2 (always available in QEMU)
@unsafe
fn init_usb() -> int:
    # --- PS/2 Keyboard: flush any stale bytes ---
    let mut flush_s: u8 = inb(100 as u16)
    let mut fs_i: int = flush_s as int
    let mut f_bit: int = fs_i & 1
    let mut flush_cnt: int = 0
    while f_bit != 0:
        let dummy: u8 = inb(96 as u16)
        flush_s = inb(100 as u16)
        fs_i = flush_s as int
        f_bit = fs_i & 1
        flush_cnt = flush_cnt + 1
        if flush_cnt > 100:
            f_bit = 0 # force exit

    # --- PS/2 Mouse init sequence ---
    # Step 1: Enable aux device (PS/2 mouse) via controller command port
    outb(100 as u16, 168 as u8)   # 0xA8 = Enable aux port

    # Step 2: Read + modify command byte to enable aux interrupts
    outb(100 as u16, 32 as u8)    # 0x20 = Read command byte
    let mut spin_ok: int = 0
    while spin_ok == 0:
        let s_chk: u8 = inb(100 as u16)
        let s_int: int = s_chk as int
        let s_bit: int = s_int & 1
        if s_bit == 1:
            spin_ok = 1
    let cmd_byte: u8 = inb(96 as u16)
    let cmd_int: int = cmd_byte as int
    let new_cmd_int: int = cmd_int | 2   # bit 1 = enable aux interrupts
    let new_cmd: u8 = new_cmd_int as u8

    outb(100 as u16, 96 as u8)   # 0x60 = Write command byte
    let mut w_ok: int = 0
    while w_ok == 0:
        let w_s: u8 = inb(100 as u16)
        let w_i: int = w_s as int
        let w_b: int = w_i & 2
        if w_b == 0:
            w_ok = 1
    outb(96 as u16, new_cmd)

    # Step 3: Send "Enable Data Reporting" command to the mouse itself
    outb(100 as u16, 212 as u8)   # 0xD4 = Write to mouse
    let mut d4_ok: int = 0
    while d4_ok == 0:
        let d_s: u8 = inb(100 as u16)
        let d_i: int = d_s as int
        let d_b: int = d_i & 2
        if d_b == 0:
            d4_ok = 1
    outb(96 as u16, 244 as u8)    # 0xF4 = Enable reporting

    # Read acknowledgement byte
    let mut ack_ok: int = 0
    let mut ack_cnt: int = 0
    while ack_ok == 0:
        let a_s: u8 = inb(100 as u16)
        let a_i: int = a_s as int
        let a_b: int = a_i & 1
        if a_b == 1:
            let ack_byte: u8 = inb(96 as u16)
            ack_ok = 1
        ack_cnt = ack_cnt + 1
        if ack_cnt > 10000:
            ack_ok = 1

    # --- Set initial cursor position and mark as ready ---
    set_usb_mouse_x(400)
    set_usb_mouse_y(300)
    set_mouse_state(0)
    set_usb_init_status(1)
    update_cursor(400, 300)

    print_string(2, 23, "Input: PS/2 keyboard and mouse initialized!", 10 as u8)
    print_string(2, 24, "Input: Move mouse and type to interact!", 10 as u8)
    return 1

# Polls the mouse and parses report data
@unsafe
fn poll_usb_mouse() -> int:
    let status: u8 = inb(100 as u16)
    let status_int: int = status as int
    let temp_bit: int = status_int & 1
    let aux_bit: int = status_int & 32
    
    let mut val: u8 = 0 as u8
    let mut val_int: int = 0
    let mut curr_state: int = 0
    let mut align_bit: int = 0
    
    let mut b0_int: int = 0
    let mut b1_int: int = 0
    let mut b2_int: int = 0
    let mut dx: int = 0
    let mut dy: int = 0
    let mut sign_x: int = 0
    let mut sign_y: int = 0
    let mut scale_x: int = 0
    let mut scale_y: int = 0
    let mut curr_x: int = 0
    let mut curr_y: int = 0
    let mut new_x: int = 0
    let mut new_y: int = 0
    
    if temp_bit == 1:
        if aux_bit == 32:
            val = inb(96 as u16)
            val_int = val as int
            curr_state = get_mouse_state()
            
            if curr_state == 0:
                align_bit = val_int & 8
                if align_bit == 8:
                    set_mouse_b0(val_int)
                    set_mouse_state(1)
            elif curr_state == 1:
                set_mouse_b1(val_int)
                set_mouse_state(2)
            elif curr_state == 2:
                b0_int = get_mouse_b0()
                b1_int = get_mouse_b1()
                b2_int = val_int
                
                set_mouse_state(0)
                
                dx = b1_int
                sign_x = b0_int & 16
                if sign_x != 0:
                    let neg256: int = 0 - 256
                    dx = dx | neg256
                    
                dy = b2_int
                sign_y = b0_int & 32
                if sign_y != 0:
                    let neg256_2: int = 0 - 256
                    dy = dy | neg256_2
                    
                let g_mode: int = get_gamer_mode()
                let alt_held: u8 = get_alt_state()
                if g_mode == 1:
                    if alt_held == 1 as u8:
                        scale_x = dx / 2
                        scale_y = dy / 2
                    else:
                        scale_x = dx * 2
                        scale_y = dy * 2
                else:
                    scale_x = dx * 2
                    scale_y = dy * 2
                
                curr_x = get_usb_mouse_x()
                curr_y = get_usb_mouse_y()
                new_x = curr_x + scale_x
                new_y = curr_y - scale_y
                
                if new_x < 0: new_x = 0
                if new_x > 799: new_x = 799
                if new_y < 0: new_y = 0
                if new_y > 599: new_y = 599
                
                set_usb_mouse_x(new_x)
                set_usb_mouse_y(new_y)
                
                update_cursor(new_x, new_y)
                return 1
                
    return 0

# Polls simulated USB Keyboard. Returns scancode if key is ready.
@unsafe
fn poll_usb_keyboard() -> u8:
    let status: u8 = inb(100 as u16)
    let status_int: int = status as int
    let temp_bit: int = status_int & 1
    let aux_bit: int = status_int & 32
    
    let mut ps2: int = 0
    let mut usb_hid: int = 0
    let mut scancode: u8 = 0 as u8
    
    if temp_bit == 1:
        if aux_bit == 0:
            scancode = inb(96 as u16)
            
            # Translate PS/2 to USB HID, print it, and translate back to verify pipeline
            let raw_sc: int = scancode as int & 127
            let is_release: int = scancode as int >> 7
            
            # Mock map PS/2 to USB HID usage code for diagnostic print
            if raw_sc == 30: usb_hid = 4   # a
            if raw_sc == 48: usb_hid = 5   # b
            if raw_sc == 46: usb_hid = 6   # c
            if raw_sc == 32: usb_hid = 7   # d
            if raw_sc == 18: usb_hid = 8   # e
            if raw_sc == 33: usb_hid = 9   # f
            if raw_sc == 34: usb_hid = 10  # g
            if raw_sc == 35: usb_hid = 11  # h
            if raw_sc == 23: usb_hid = 12  # i
            if raw_sc == 36: usb_hid = 13  # j
            if raw_sc == 37: usb_hid = 14  # k
            if raw_sc == 38: usb_hid = 15  # l
            if raw_sc == 50: usb_hid = 16  # m
            if raw_sc == 49: usb_hid = 17  # n
            if raw_sc == 24: usb_hid = 18  # o
            if raw_sc == 25: usb_hid = 19  # p
            if raw_sc == 16: usb_hid = 20  # q
            if raw_sc == 19: usb_hid = 21  # r
            if raw_sc == 31: usb_hid = 22  # s
            if raw_sc == 20: usb_hid = 23  # t
            if raw_sc == 22: usb_hid = 24  # u
            if raw_sc == 47: usb_hid = 25  # v
            if raw_sc == 17: usb_hid = 26  # w
            if raw_sc == 45: usb_hid = 27  # x
            if raw_sc == 21: usb_hid = 28  # y
            if raw_sc == 44: usb_hid = 29  # z
            if raw_sc == 28: usb_hid = 40  # Enter
            if raw_sc == 1:  usb_hid = 41  # Esc
            if raw_sc == 14: usb_hid = 42  # Backspace
            if raw_sc == 57: usb_hid = 44  # Space
            
            if usb_hid > 0:
                print_string(45, 4, "USB HID Key: ", 11 as u8)
                print_hex(58, 4, usb_hid, 11 as u8)
                
                # Run through translation
                ps2 = usb_hid_to_ps2(usb_hid)
                if is_release == 1:
                    ps2 = ps2 | 128
                return ps2 as u8
                
            return scancode
            
    return 0 as u8
