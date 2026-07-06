# kernel.os - LeopardOS Kernel Entry Point

extern "C" fn clear_screen(color: u8)
extern "C" fn print_string(col: int, row: int, s: str, color: u8)

# Freestanding runtime panic handler
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        cli()
        halt()

@unsafe
fn kernel_main():
    # Clear the screen with grey attribute (0x07)
    clear_screen(7 as u8)
    
    # Print welcome messages with green attribute (0x0A)
    print_string(2, 2, "LeopardOS v1.0.0 is booting...", 10 as u8)
    print_string(2, 3, "Language: OS-Lang freestanding core", 10 as u8)
    print_string(2, 4, "Base System: x86_64 Long Mode", 10 as u8)
    print_string(2, 5, "Status: Base initialized successfully!", 10 as u8)
    
    # Wait in a halt loop
    while 1 == 1:
        halt()
