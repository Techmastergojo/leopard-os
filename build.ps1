<#
.SYNOPSIS
Builds and runs LeopardOS using the OS-Lang compiler.

.DESCRIPTION
This script compiles all .os and .osext files using osc, links them via WSL binutils, and boots the kernel using QEMU.
#>

$ErrorActionPreference = "Stop"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   Leopard OS Builder " -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# Ensure WSL is accessible
$wslTest = wsl bash -c "ld --version" 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Could not run 'ld' in WSL. Make sure WSL is installed and binutils is installed (sudo apt install binutils)." -ForegroundColor Red
    exit 1
}

Write-Host "[1/4] Compiling Core OS files..." -ForegroundColor Yellow
$coreFiles = Get-ChildItem -Path "src" -Filter "*.os"
foreach ($file in $coreFiles) {
    Write-Host "  -> Compiling $($file.Name)..."
    osc $file.FullName
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to compile $($file.Name)" -ForegroundColor Red
        exit 1
    }
}

Write-Host "`n[2/4] Compiling Extensions..." -ForegroundColor Yellow
$extDir = "extensions"
if (Test-Path $extDir) {
    $extFiles = Get-ChildItem -Path $extDir -Filter "*.osext"
    foreach ($file in $extFiles) {
        Write-Host "  -> Compiling $($file.Name)..."
        osc $file.FullName
        if ($LASTEXITCODE -ne 0) {
            Write-Host "ERROR: Failed to compile $($file.Name)" -ForegroundColor Red
            exit 1
        }
    }
} else {
    Write-Host "  -> No extensions directory found."
}

# The boot.s was already assembled by us, but it's good practice to re-assemble
Write-Host "`n[3/4] Assembling Bootloader & Linking Kernel..." -ForegroundColor Yellow
wsl bash -c "as --64 -o boot.o src/boot.s"
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to assemble src/boot.s" -ForegroundColor Red
    exit 1
}

# Link all objects
wsl bash -c "ld -T linker.ld -o kernel.elf boot.o src/*.o extensions/*.o"
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Linker failed!" -ForegroundColor Red
    exit 1
}

# Convert ELF to Binary
wsl bash -c "objcopy -O binary kernel.elf kernel.bin"
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: objcopy failed!" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Kernel successfully linked to kernel.bin!" -ForegroundColor Green

Write-Host "`n[4/4] Booting LeopardOS in QEMU..." -ForegroundColor Yellow
qemu-system-x86_64 -kernel kernel.bin -m 256M -vga std -smp 2 -drive id=disk,file=disk.img,format=raw,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 -device qemu-xhci,id=xhci -device usb-mouse,bus=xhci.0 -device usb-kbd,bus=xhci.0
