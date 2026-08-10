# Leopard OS

**Leopard OS** is a modern, bare-metal operating system built from scratch, entirely in **OS-Lang**. It aims to be the most customizable operating system ever created, featuring a rich GUI system, a robust architecture, and a zero-overhead extension system.

## 🚀 What We Have Accomplished So Far

Building an OS from scratch is no small feat. Here is everything we have built into Leopard OS up to this point:

1. **Custom Programming Language (OS-Lang)**: We built a fully custom LLVM-based compiler (`osc`) that compiles Pythonic syntax directly to bare-metal object files, giving us total memory control without a garbage collector.
2. **Bare-Metal Booting**: Leopard OS successfully boots in QEMU via a custom Multiboot2 assembly stub (`boot.s`).
3. **Hardware & Memory Management**: We built core modules for Physical Memory Management (PMM), Virtual Memory Management (VMM), and a custom Heap Allocator.
4. **VGA Graphics & GUI**: We moved past basic text mode and built a fully graphical desktop environment (`gui.os`) with custom rendering, shapes, and a built-in mouse cursor.
5. **Drivers**: Implemented custom PS/2 Keyboard (`keyboard.os`), USB Mouse (`usb.os`), and AHCI disk drivers.
6. **Task Scheduling & SMP**: Multi-core Symmetric Multiprocessing (SMP) support and process scheduling.
7. **The Leopard Extension System (LEX)**: A revolutionary zero-boilerplate extension architecture.

---

## 🧩 The Leopard Extension System (LEX)

Our core philosophy is **ultimate customizability**. To achieve this, we built **LEX** — an architecture that allows developers to write extensions that hook into the kernel at runtime without *ever* modifying the core OS code.

### How it Works
Using OS-Lang decorators (`@override`, `@hook`, `@meta`), extensions define which kernel functions they want to replace. The OS-Lang compiler embeds this into a special `.osext_meta` ELF section. When Leopard OS boots, the kernel parses this section and instantly wires up the custom hooks.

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
*Note: With just 1 line of code (`@override`), you can fundamentally alter how the OS behaves!*

---

## 🛠️ Building and Running

We have included a unified build script to make compiling and running the OS effortless.

### Requirements

1. **OS-Lang Compiler (`osc`)**: Make sure you have the custom `os-lang` compiler installed (`pip install os-lang`).
2. **WSL with binutils**: The build script requires Windows Subsystem for Linux (WSL) with `binutils` installed (`sudo apt install binutils`) to link the bare-metal ELF binary.
3. **QEMU**: You must have `qemu-system-x86_64` installed and added to your Windows PATH.

### Quick Start

Simply run the build script from PowerShell:

```powershell
.\build.ps1
```

**What the build script does:**
1. Compiles all core `.os` files in `src/`.
2. Compiles all `.osext` extensions in `extensions/`.
3. Invokes WSL to link all object files into `kernel.elf` and converts it to a flat `kernel.bin`.
4. Automatically launches QEMU with the newly built kernel.
