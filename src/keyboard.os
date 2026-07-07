# keyboard.os - Keyboard mapping driver with UTF-8 Unicode support

extern "C" fn inb(port: u16) -> u8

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
fn init_keyboard():
    set_shift_state(0 as u8)
    set_caps_state(0 as u8)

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
            
    # Simple scancode character mapping table (English US QWERTY example)
    let mut val: u8 = 0 as u8
    let mut is_valid: u8 = 0 as u8
    
    # We map common keys:
    if key == 57: # Space
        val = 32 as u8
        is_valid = 1 as u8
    elif key == 28: # Enter
        val = 10 as u8 # Newline '\n'
        is_valid = 1 as u8
    elif key == 14: # Backspace
        val = 8 as u8 # Backspace character
        is_valid = 1 as u8
        
    if is_valid == 1 as u8:
        *p_dest = val
        return 1
        
    # Map letters (a-z) and numbers (0-9)
    if key > 1:
        if key < 12: # 1 to 0 keys
            let mut num_val: u8 = 0 as u8
            if shift_active == 1 as u8:
                # shift symbols for 1-0: !, @, #, $, %, ^, &, *, (, )
                if key == 2: num_val = 33 as u8 # !
                elif key == 3: num_val = 64 as u8 # @
                elif key == 4: num_val = 35 as u8 # #
                elif key == 5: num_val = 36 as u8 # $
                elif key == 6: num_val = 37 as u8 # %
                elif key == 7: num_val = 94 as u8 # ^
                elif key == 8: num_val = 38 as u8 # &
                elif key == 9: num_val = 42 as u8 # *
                elif key == 10: num_val = 40 as u8 # (
                elif key == 11: num_val = 41 as u8 # )
            else:
                if key == 11:
                    num_val = 48 as u8 # '0'
                else:
                    let temp_code: int = key + 47
                    num_val = temp_code as u8
            *p_dest = num_val
            return 1
            
    # Map letters: q w e r t y u i o p (scancodes 16-25)
    # a s d f g h j k l (scancodes 30-38)
    # z x c v b n m (scancodes 44-50)
    let mut letter_char: u8 = 0 as u8
    let mut is_letter: u8 = 1 as u8
    
    if key == 16: letter_char = 113 as u8 # q
    elif key == 17: letter_char = 119 as u8 # w
    elif key == 18: letter_char = 101 as u8 # e
    elif key == 19: letter_char = 114 as u8 # r
    elif key == 20: letter_char = 116 as u8 # t
    elif key == 21: letter_char = 121 as u8 # y
    elif key == 22: letter_char = 117 as u8 # u
    elif key == 23: letter_char = 105 as u8 # i
    elif key == 24: letter_char = 111 as u8 # o
    elif key == 25: letter_char = 112 as u8 # p
    elif key == 30: letter_char = 97 as u8 # a
    elif key == 31: letter_char = 115 as u8 # s
    elif key == 32: letter_char = 100 as u8 # d
    elif key == 33: letter_char = 102 as u8 # f
    elif key == 34: letter_char = 103 as u8 # g
    elif key == 35: letter_char = 104 as u8 # h
    elif key == 36: letter_char = 106 as u8 # j
    elif key == 37: letter_char = 107 as u8 # k
    elif key == 38: letter_char = 108 as u8 # l
    elif key == 44: letter_char = 122 as u8 # z
    elif key == 45: letter_char = 120 as u8 # x
    elif key == 46: letter_char = 99 as u8 # c
    elif key == 47: letter_char = 118 as u8 # v
    elif key == 48: letter_char = 98 as u8 # b
    elif key == 49: letter_char = 110 as u8 # n
    elif key == 50: letter_char = 109 as u8 # m
    else:
        is_letter = 0 as u8
        
    if is_letter == 1 as u8:
        if shift_active == 1 as u8:
            let temp_upper: int = letter_char as int - 32
            letter_char = temp_upper as u8
        *p_dest = letter_char
        return 1
        
    # To demonstrate UTF-8 Unicode support:
    # Let's map scancode 26 ('[' key) to the multi-byte Cyrillic character "ф" (UTF-8: 0xD1, 0x84)
    if key == 26:
        *p_dest = 209 as u8 # 0xD1
        let dest_int: int = dest as int
        let offset1: int = dest_int + 1
        let p_dest1: ptr[u8] = offset1 as ptr[u8]
        *p_dest1 = 132 as u8 # 0x84
        return 2
        
    return 0

# Polls the PS/2 keyboard controller. Returns scancode if key is ready, 0 otherwise.
@unsafe
fn poll_keyboard() -> u8:
    let status: u8 = inb(100 as u16)
    let status_int: int = status as int
    let temp_bit: int = status_int & 1
    
    if temp_bit == 1:
        let scancode: u8 = inb(96 as u16)
        return scancode
        
    return 0 as u8
