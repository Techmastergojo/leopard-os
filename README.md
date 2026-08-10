# Leopard OS

Leopard OS is a modern, bare-metal operating system built entirely in **OS-Lang**. It features a fully customizable kernel, a rich GUI system, and a robust architecture.

## The Leopard Extension System (LEX)

Leopard OS is designed to be **infinitely customizable** through the LEX architecture. You can write extensions that hook into the kernel at runtime without ever modifying the core OS code.

### Writing Extensions

All extensions should be placed in the `extensions/` directory and use the `.osext` file extension.

Example extension (`extensions/my_theme.osext`):
```python
@meta(author="Your Name", version="1.0.0", description="My Custom Theme")
@extend

@override(target="draw_mouse_cursor")
@unsafe
fn custom_mouse_cursor(x: int, y: int) -> void:
    # Your custom cursor drawing logic here
    pass
```

The kernel will automatically discover, load, and activate your extensions at boot.

## Building and Running

We have included a unified build script to make compiling and running the OS effortless.

### Requirements

1. **OS-Lang Compiler (`osc`)**: Make sure you have `os-lang` installed via `pip install os-lang`.
2. **WSL with binutils**: The build script requires Windows Subsystem for Linux (WSL) with `binutils` installed (`sudo apt install binutils`) to link the bare-metal ELF binary.
3. **QEMU**: You must have `qemu-system-x86_64` installed and added to your Windows PATH.

### Quick Start

Simply run the build script from PowerShell:

```powershell
.\build.ps1
```

**What it does:**
1. Compiles all `.os` files in `src/`.
2. Compiles all `.osext` extensions in `extensions/`.
3. Invokes WSL to link all object files into `kernel.elf` and converts it to `kernel.bin`.
4. Automatically launches QEMU with the newly built kernel.
