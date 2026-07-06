# kernel.os - LeopardOS Kernel Entry Point

extern "C" fn clear_screen(color: u8)
extern "C" fn print_string(col: int, row: int, s: str, color: u8)
extern "C" fn init_idt()

# Freestanding runtime panic handler
@noreturn
fn on_panic(file: ptr, line: u32, reason: ptr):
    unsafe:
        # Print a panic message in red (color 12)
        # Note: 'reason' is a ptr to a null-terminated string
        print_string(2, 8, "KERNEL PANIC!!! Exception Intercepted!", 12 as u8)
        print_string(2, 9, "System halted.", 12 as u8)
        cli()
        halt()

@unsafe
fn kernel_main():
    # Clear the screen with grey attribute (0x07)
    clear_screen(7 as u8)
    
    # Print welcome messages with green attribute (0x0A)
    print_string(2, 2, "LeopardOS v1.0.0 is booting...", 10 as u8)
    print_string(2, 3, "Language: OS-Lang freestanding core", 10 as u8)
    print_string(2, 4, "Status: Base initialized successfully!", 10 as u8)
    
    # Initialize the Interrupt Descriptor Table (IDT)
    init_idt()
    print_string(2, 5, "Status: IDT loaded successfully!", 10 as u8)
    
    # Trigger a Division-by-Zero exception to test the handler
    print_string(2, 6, "Testing exception: triggering Divide-by-Zero...", 14 as u8)
    
    let a: u32 = 10 as u32
    let b: u32 = 0 as u32
    let c: u32 = a / b
    
    # We should never reach here if the exception handler works!
    print_string(2, 7, "Error: Divide-by-Zero test failed (reached post-division)!", 12 as u8)
    
    # Wait in a halt loop
    while 1 == 1:
        halt()
