; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare void @"outb"(i16 %".1", i8 %".2")

define void @"update_cursor"(i64 %"x", i64 %"y")
{
entry:
  %"x.1" = alloca i64
  store i64 %"x", i64* %"x.1"
  %"y.1" = alloca i64
  store i64 %"y", i64* %"y.1"
  %"y_val" = load i64, i64* %"y.1"
  %"mul" = mul i64 %"y_val", 80
  %"x_val" = load i64, i64* %"x.1"
  %"add" = add i64 %"mul", %"x_val"
  %"pos_int" = alloca i64
  store i64 %"add", i64* %"pos_int"
  %".7" = trunc i64 980 to i16
  %".8" = trunc i64 15 to i8
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".7", i8 %".8")
  %"pos_int_val" = load i64, i64* %"pos_int"
  %"and" = and i64 %"pos_int_val", 255
  %"temp_low" = alloca i64
  store i64 %"and", i64* %"temp_low"
  %"temp_low_val" = load i64, i64* %"temp_low"
  %".11" = trunc i64 %"temp_low_val" to i8
  %"low_val" = alloca i8
  store i8 %".11", i8* %"low_val"
  %".13" = trunc i64 981 to i16
  %"low_val_val" = load i8, i8* %"low_val"
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".13", i8 %"low_val_val")
  %".15" = trunc i64 980 to i16
  %".16" = trunc i64 14 to i8
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".15", i8 %".16")
  %"pos_int_val.1" = load i64, i64* %"pos_int"
  %"shr" = ashr i64 %"pos_int_val.1", 8
  %"temp_high" = alloca i64
  store i64 %"shr", i64* %"temp_high"
  %"temp_high_val" = load i64, i64* %"temp_high"
  %"and.1" = and i64 %"temp_high_val", 255
  %"temp_high_mask" = alloca i64
  store i64 %"and.1", i64* %"temp_high_mask"
  %"temp_high_mask_val" = load i64, i64* %"temp_high_mask"
  %".20" = trunc i64 %"temp_high_mask_val" to i8
  %"high_val" = alloca i8
  store i8 %".20", i8* %"high_val"
  %".22" = trunc i64 981 to i16
  %"high_val_val" = load i8, i8* %"high_val"
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".22", i8 %"high_val_val")
  ret void
}

define void @"disable_cursor"()
{
entry:
  %".2" = trunc i64 980 to i16
  %".3" = trunc i64 10 to i8
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".2", i8 %".3")
  %".5" = trunc i64 981 to i16
  %".6" = trunc i64 32 to i8
  call void asm sideeffect "outb %al,%dx", "{dx},{al},~{dirflag},~{fpsr},~{flags}"(i16 %".5", i8 %".6")
  ret void
}
