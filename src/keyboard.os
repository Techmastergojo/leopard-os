# keyboard.os - Keyboard mapping driver with UTF-8 Unicode support

extern "C" fn inb(port: u16) -> u8
extern "C" fn get_hacker_space() -> int
extern "C" fn get_gamer_mode() -> int

@unsafe
fn get_kbd_state_addr() -> int:
    return 4198112 # 0x400EE0

@unsafe
fn get_shift_state() -> u8:
    let addr: int = get_kbd_state_addr()
    let p: ptr[u8] = addr as ptr[u8]
    return *p

@unsafe
fn set_shift_state(val: u8):
    let addr: int = get_kbd_state_addr()
    let p: ptr[u8] = addr as ptr[u8]
    *p = val

@unsafe
fn get_caps_state() -> u8:
    let addr: int = get_kbd_state_addr()
    let offset_addr: int = addr + 1
    let p: ptr[u8] = offset_addr as ptr[u8]
    return *p

@unsafe
fn set_caps_state(val: u8):
    let addr: int = get_kbd_state_addr()
    let offset_addr: int = addr + 1
    let p: ptr[u8] = offset_addr as ptr[u8]
    *p = val

@unsafe
fn get_alt_state() -> u8:
    let addr: int = get_kbd_state_addr()
    let offset_addr: int = addr + 2
    let p: ptr[u8] = offset_addr as ptr[u8]
    return *p

@unsafe
fn set_alt_state(val: u8):
    let addr: int = get_kbd_state_addr()
    let offset_addr: int = addr + 2
    let p: ptr[u8] = offset_addr as ptr[u8]
    *p = val

@unsafe
fn get_active_layout_addr() -> int:
    return 4197632 # 0x400D00 (1KB space for 128 scancode layout entries)

# Populates layout record for a key directly via UTF-8 bytes (up to 3 bytes per state)
@unsafe
fn define_key_bytes(scancode: u8, b0: u8, b1: u8, b2: u8, norm_len: u8, sb0: u8, sb1: u8, sb2: u8, shft_len: u8):
    let layout_base: int = get_active_layout_addr()
    let entry_offset: int = scancode as int * 8
    let entry_addr: int = layout_base + entry_offset
    
    let p_len: ptr[u8] = entry_addr as ptr[u8]
    *p_len = norm_len
    
    let offset1: int = entry_addr + 1
    let p_b0: ptr[u8] = offset1 as ptr[u8]
    *p_b0 = b0
    
    let offset2: int = entry_addr + 2
    let p_b1: ptr[u8] = offset2 as ptr[u8]
    *p_b1 = b1
    
    let offset3: int = entry_addr + 3
    let p_b2: ptr[u8] = offset3 as ptr[u8]
    *p_b2 = b2
    
    let offset4: int = entry_addr + 4
    let p_slen: ptr[u8] = offset4 as ptr[u8]
    *p_slen = shft_len
    
    let offset5: int = entry_addr + 5
    let p_sb0: ptr[u8] = offset5 as ptr[u8]
    *p_sb0 = sb0
    
    let offset6: int = entry_addr + 6
    let p_sb1: ptr[u8] = offset6 as ptr[u8]
    *p_sb1 = sb1
    
    let offset7: int = entry_addr + 7
    let p_sb2: ptr[u8] = offset7 as ptr[u8]
    *p_sb2 = sb2

@unsafe
fn init_keyboard():
    set_shift_state(0 as u8)
    set_caps_state(0 as u8)
    
    # 1. Clear layout table
    let layout_base: int = get_active_layout_addr()
    let mut i: int = 0
    let mut cell_addr: int = 0
    let mut p_cell: ptr[u8] = 0 as ptr[u8]
    
    while i < 1024:
        cell_addr = layout_base + i
        p_cell = cell_addr as ptr[u8]
        *p_cell = 0 as u8
        i = i + 1
        
    # 2. Populate default US QWERTY layout maps
    define_key_bytes(57 as u8, 32 as u8, 0 as u8, 0 as u8, 1 as u8, 32 as u8, 0 as u8, 0 as u8, 1 as u8) # Space
    define_key_bytes(28 as u8, 10 as u8, 0 as u8, 0 as u8, 1 as u8, 10 as u8, 0 as u8, 0 as u8, 1 as u8) # Enter
    define_key_bytes(14 as u8, 8 as u8, 0 as u8, 0 as u8, 1 as u8, 8 as u8, 0 as u8, 0 as u8, 1 as u8)   # Backspace
    
    # Numbers 1-0 keys
    define_key_bytes(2 as u8, 49 as u8, 0 as u8, 0 as u8, 1 as u8, 33 as u8, 0 as u8, 0 as u8, 1 as u8)  # 1 / !
    define_key_bytes(3 as u8, 50 as u8, 0 as u8, 0 as u8, 1 as u8, 64 as u8, 0 as u8, 0 as u8, 1 as u8)  # 2 / @
    define_key_bytes(4 as u8, 51 as u8, 0 as u8, 0 as u8, 1 as u8, 35 as u8, 0 as u8, 0 as u8, 1 as u8)  # 3 / #
    define_key_bytes(5 as u8, 52 as u8, 0 as u8, 0 as u8, 1 as u8, 36 as u8, 0 as u8, 0 as u8, 1 as u8)  # 4 / $
    define_key_bytes(6 as u8, 53 as u8, 0 as u8, 0 as u8, 1 as u8, 37 as u8, 0 as u8, 0 as u8, 1 as u8)  # 5 / %
    define_key_bytes(7 as u8, 54 as u8, 0 as u8, 0 as u8, 1 as u8, 94 as u8, 0 as u8, 0 as u8, 1 as u8)  # 6 / ^
    define_key_bytes(8 as u8, 55 as u8, 0 as u8, 0 as u8, 1 as u8, 38 as u8, 0 as u8, 0 as u8, 1 as u8)  # 7 / &
    define_key_bytes(9 as u8, 56 as u8, 0 as u8, 0 as u8, 1 as u8, 42 as u8, 0 as u8, 0 as u8, 1 as u8)  # 8 / *
    define_key_bytes(10 as u8, 57 as u8, 0 as u8, 0 as u8, 1 as u8, 40 as u8, 0 as u8, 0 as u8, 1 as u8) # 9 / (
    define_key_bytes(11 as u8, 48 as u8, 0 as u8, 0 as u8, 1 as u8, 41 as u8, 0 as u8, 0 as u8, 1 as u8) # 0 / )
    
    # Letters (Normal/Shifted)
    define_key_bytes(16 as u8, 113 as u8, 0 as u8, 0 as u8, 1 as u8, 81 as u8, 0 as u8, 0 as u8, 1 as u8) # q / Q
    define_key_bytes(17 as u8, 119 as u8, 0 as u8, 0 as u8, 1 as u8, 87 as u8, 0 as u8, 0 as u8, 1 as u8) # w / W
    define_key_bytes(18 as u8, 101 as u8, 0 as u8, 0 as u8, 1 as u8, 69 as u8, 0 as u8, 0 as u8, 1 as u8) # e / E
    define_key_bytes(19 as u8, 114 as u8, 0 as u8, 0 as u8, 1 as u8, 82 as u8, 0 as u8, 0 as u8, 1 as u8) # r / R
    define_key_bytes(20 as u8, 116 as u8, 0 as u8, 0 as u8, 1 as u8, 84 as u8, 0 as u8, 0 as u8, 1 as u8) # t / T
    define_key_bytes(21 as u8, 121 as u8, 0 as u8, 0 as u8, 1 as u8, 89 as u8, 0 as u8, 0 as u8, 1 as u8) # y / Y
    define_key_bytes(22 as u8, 117 as u8, 0 as u8, 0 as u8, 1 as u8, 85 as u8, 0 as u8, 0 as u8, 1 as u8) # u / U
    define_key_bytes(23 as u8, 105 as u8, 0 as u8, 0 as u8, 1 as u8, 73 as u8, 0 as u8, 0 as u8, 1 as u8) # i / I
    define_key_bytes(24 as u8, 111 as u8, 0 as u8, 0 as u8, 1 as u8, 79 as u8, 0 as u8, 0 as u8, 1 as u8) # o / O
    define_key_bytes(25 as u8, 112 as u8, 0 as u8, 0 as u8, 1 as u8, 80 as u8, 0 as u8, 0 as u8, 1 as u8) # p / P
    
    define_key_bytes(30 as u8, 97 as u8, 0 as u8, 0 as u8, 1 as u8, 65 as u8, 0 as u8, 0 as u8, 1 as u8)  # a / A
    define_key_bytes(31 as u8, 115 as u8, 0 as u8, 0 as u8, 1 as u8, 83 as u8, 0 as u8, 0 as u8, 1 as u8)  # s / S
    define_key_bytes(32 as u8, 100 as u8, 0 as u8, 0 as u8, 1 as u8, 68 as u8, 0 as u8, 0 as u8, 1 as u8)  # d / D
    define_key_bytes(33 as u8, 102 as u8, 0 as u8, 0 as u8, 1 as u8, 70 as u8, 0 as u8, 0 as u8, 1 as u8)  # f / F
    define_key_bytes(34 as u8, 103 as u8, 0 as u8, 0 as u8, 1 as u8, 71 as u8, 0 as u8, 0 as u8, 1 as u8)  # g / G
    define_key_bytes(35 as u8, 104 as u8, 0 as u8, 0 as u8, 1 as u8, 72 as u8, 0 as u8, 0 as u8, 1 as u8)  # h / H
    define_key_bytes(36 as u8, 106 as u8, 0 as u8, 0 as u8, 1 as u8, 74 as u8, 0 as u8, 0 as u8, 1 as u8)  # j / J
    define_key_bytes(37 as u8, 107 as u8, 0 as u8, 0 as u8, 1 as u8, 75 as u8, 0 as u8, 0 as u8, 1 as u8)  # k / K
    define_key_bytes(38 as u8, 108 as u8, 0 as u8, 0 as u8, 1 as u8, 76 as u8, 0 as u8, 0 as u8, 1 as u8)  # l / L
    
    define_key_bytes(44 as u8, 122 as u8, 0 as u8, 0 as u8, 1 as u8, 90 as u8, 0 as u8, 0 as u8, 1 as u8)  # z / Z
    define_key_bytes(45 as u8, 120 as u8, 0 as u8, 0 as u8, 1 as u8, 88 as u8, 0 as u8, 0 as u8, 1 as u8)  # x / X
    define_key_bytes(46 as u8, 99 as u8, 0 as u8, 0 as u8, 1 as u8, 67 as u8, 0 as u8, 0 as u8, 1 as u8)   # c / C
    define_key_bytes(47 as u8, 118 as u8, 0 as u8, 0 as u8, 1 as u8, 86 as u8, 0 as u8, 0 as u8, 1 as u8)  # v / V
    define_key_bytes(48 as u8, 98 as u8, 0 as u8, 0 as u8, 1 as u8, 66 as u8, 0 as u8, 0 as u8, 1 as u8)   # b / B
    define_key_bytes(49 as u8, 110 as u8, 0 as u8, 0 as u8, 1 as u8, 78 as u8, 0 as u8, 0 as u8, 1 as u8)  # n / N
    define_key_bytes(50 as u8, 109 as u8, 0 as u8, 0 as u8, 1 as u8, 77 as u8, 0 as u8, 0 as u8, 1 as u8)  # m / M
    
    # 3. Punctuation Keys
    define_key_bytes(12 as u8, 45 as u8, 0 as u8, 0 as u8, 1 as u8, 95 as u8, 0 as u8, 0 as u8, 1 as u8)   # - / _
    define_key_bytes(13 as u8, 61 as u8, 0 as u8, 0 as u8, 1 as u8, 43 as u8, 0 as u8, 0 as u8, 1 as u8)   # = / +
    define_key_bytes(26 as u8, 91 as u8, 0 as u8, 0 as u8, 1 as u8, 123 as u8, 0 as u8, 0 as u8, 1 as u8)  # [ / {
    define_key_bytes(27 as u8, 93 as u8, 0 as u8, 0 as u8, 1 as u8, 125 as u8, 0 as u8, 0 as u8, 1 as u8)  # ] / }
    define_key_bytes(39 as u8, 59 as u8, 0 as u8, 0 as u8, 1 as u8, 58 as u8, 0 as u8, 0 as u8, 1 as u8)   # ; / :
    define_key_bytes(40 as u8, 39 as u8, 0 as u8, 0 as u8, 1 as u8, 34 as u8, 0 as u8, 0 as u8, 1 as u8)   # ' / "
    define_key_bytes(41 as u8, 96 as u8, 0 as u8, 0 as u8, 1 as u8, 126 as u8, 0 as u8, 0 as u8, 1 as u8)  # ` / ~
    define_key_bytes(43 as u8, 92 as u8, 0 as u8, 0 as u8, 1 as u8, 124 as u8, 0 as u8, 0 as u8, 1 as u8)  # \ / |
    define_key_bytes(51 as u8, 44 as u8, 0 as u8, 0 as u8, 1 as u8, 60 as u8, 0 as u8, 0 as u8, 1 as u8)   # , / <
    define_key_bytes(52 as u8, 46 as u8, 0 as u8, 0 as u8, 1 as u8, 62 as u8, 0 as u8, 0 as u8, 1 as u8)   # . / >
    define_key_bytes(53 as u8, 47 as u8, 0 as u8, 0 as u8, 1 as u8, 63 as u8, 0 as u8, 0 as u8, 1 as u8)   # / / ?
# Converts a scancode to a UTF-8 character string copied to dest. Returns length.
@unsafe
fn scancode_to_utf8(scancode: u8, dest: ptr) -> int:
    let sc_int: int = scancode as int
    let is_release: int = sc_int >> 7
    let key: int = sc_int & 127
    
    let p_dest: ptr[u8] = dest as ptr[u8]
    
    # 1. Handle modifier keys
    if key == 42: # Left Shift
        if is_release == 0:
            set_shift_state(1 as u8)
        else:
            set_shift_state(0 as u8)
        return 0
        
    if key == 54: # Right Shift
        if is_release == 0:
            set_shift_state(1 as u8)
        else:
            set_shift_state(0 as u8)
        return 0
        
    if key == 58: # Caps Lock
        if is_release == 0:
            let current_caps: u8 = get_caps_state()
            if current_caps == 0 as u8:
                set_caps_state(1 as u8)
            else:
                set_caps_state(0 as u8)
        return 0
        
    if key == 56: # Left Alt
        if is_release == 0:
            set_alt_state(1 as u8)
        else:
            set_alt_state(0 as u8)
        return 0
        
    if is_release == 1:
        return 0
        
    # Determine shift mode (Shift XOR Caps Lock)
    let shift: u8 = get_shift_state()
    let caps: u8 = get_caps_state()
    
    let mut shift_active: u8 = 0 as u8
    if shift == 1 as u8:
        if caps == 0 as u8:
            shift_active = 1 as u8
    if shift == 0 as u8:
        if caps == 1 as u8:
            shift_active = 1 as u8
            
    # Lookup key mapping from the active layout buffer
    let layout_base: int = get_active_layout_addr()
    let entry_offset: int = key * 8
    let entry_addr: int = layout_base + entry_offset
    
    let mut len_addr: int = entry_addr
    let mut data_addr: int = entry_addr + 1
    
    if shift_active == 1 as u8:
        len_addr = entry_addr + 4
        data_addr = entry_addr + 5
        
    let p_len: ptr[u8] = len_addr as ptr[u8]
    let len_u8: u8 = *p_len
    let len: int = len_u8 as int
    
    if len == 0:
        return 0
        
    # Copy layout bytes (up to 3 bytes) to dest (declared outside loop to avoid stack leaks)
    let mut i: int = 0
    let mut src_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut dest_addr: int = 0
    let mut p_dest_byte: ptr[u8] = 0 as ptr[u8]
    
    while i < len:
        src_addr = data_addr + i
        p_src = src_addr as ptr[u8]
        dest_addr = dest as int + i
        p_dest_byte = dest_addr as ptr[u8]
        *p_dest_byte = *p_src
        i = i + 1
        
    return len

# Polls the PS/2 keyboard controller. Returns scancode if key is ready, 0 otherwise.
@unsafe
fn poll_keyboard() -> u8:
    let status: u8 = inb(100 as u16)
    let status_int: int = status as int
    let temp_bit: int = status_int & 1
    let aux_bit: int = status_int & 32
    
    if temp_bit == 1:
        if aux_bit == 0:
            let scancode: u8 = inb(96 as u16)
            return scancode
        
    return 0 as u8
