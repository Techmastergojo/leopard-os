# cursor.os - VGA text mode hardware cursor controller for LeopardOS

extern "C" fn outb(port: u16, val: u8)

# Updates the hardware cursor position on the screen (80x25 text mode)
@unsafe
fn update_cursor(x: int, y: int):
    let pos_int: int = y * 80 + x
    
    # CRT Controller Index Port: 0x3D4 (980), CRT Controller Data Port: 0x3D5 (981)
    
    # 1. Update cursor low position byte (Index 15)
    outb(980 as u16, 15 as u8)
    let temp_low: int = pos_int & 255
    let low_val: u8 = temp_low as u8
    outb(981 as u16, low_val)
    
    # 2. Update cursor high position byte (Index 14)
    outb(980 as u16, 14 as u8)
    let temp_high: int = pos_int >> 8
    let temp_high_mask: int = temp_high & 255
    let high_val: u8 = temp_high_mask as u8
    outb(981 as u16, high_val)

# Disables the blinking hardware cursor
@unsafe
fn disable_cursor():
    outb(980 as u16, 10 as u8) # Cursor Start Register
    outb(981 as u16, 32 as u8) # Bit 5 is the disable bit (0x20)
