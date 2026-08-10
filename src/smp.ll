; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"get_ap_trampoline_addr"()

declare i64 @"get_ap_trampoline_size"()

declare void @"set_ap_stack_ptr"(i64 %".1")

declare i8* @"alloc_page"()

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

declare i64 @"get_cr3"()

declare void @"map_page"(i8* %".1", i64 %".2", i64 %".3", i64 %".4")

define i64 @"lapic_read"(i64 %"reg")
{
entry:
  %"reg.1" = alloca i64
  store i64 %"reg", i64* %"reg.1"
  %"reg_val" = load i64, i64* %"reg.1"
  %"add" = add i64 4276092928, %"reg_val"
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".5" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".5", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".7" = load i64, i64* %"p_val"
  ret i64 %".7"
}

define void @"lapic_write"(i64 %"reg", i64 %"value")
{
entry:
  %"reg.1" = alloca i64
  store i64 %"reg", i64* %"reg.1"
  %"value.1" = alloca i64
  store i64 %"value", i64* %"value.1"
  %"reg_val" = load i64, i64* %"reg.1"
  %"add" = add i64 4276092928, %"reg_val"
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".7" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".7", i64** %"p"
  %"value_val" = load i64, i64* %"value.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"value_val", i64* %"p_val"
  ret void
}

define void @"smp_delay"(i64 %"count")
{
entry:
  %"count.1" = alloca i64
  store i64 %"count", i64* %"count.1"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"count_val" = load i64, i64* %"count.1"
  %"lt" = icmp slt i64 %"i_val", %"count_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %"i_val.1", 1
  store i64 %"add", i64* %"i"
  br label %"while.cond"
while.end:
  ret void
}

define void @"init_lapic"()
{
entry:
  %"lapic_phys" = alloca i64
  store i64 4276092928, i64* %"lapic_phys"
  %".3" = call i64 @"get_cr3"()
  %"cr3_val" = alloca i64
  store i64 %".3", i64* %"cr3_val"
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  %".5" = inttoptr i64 %"cr3_val_val" to i8*
  %"lapic_phys_val" = load i64, i64* %"lapic_phys"
  %"lapic_phys_val.1" = load i64, i64* %"lapic_phys"
  call void @"map_page"(i8* %".5", i64 %"lapic_phys_val", i64 %"lapic_phys_val.1", i64 7)
  call void @"lapic_write"(i64 240, i64 511)
  ret void
}

define i64 @"get_ap_booted_flag"()
{
entry:
  %".2" = inttoptr i64 4197872 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_ap_booted_flag"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4197872 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define void @"ap_kernel_main"()
{
entry:
  call void @"init_lapic"()
  call void @"set_ap_booted_flag"(i64 1)
  %".4" = bitcast [55 x i8]* @".str.0" to i8*
  %".5" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 17, i8* %".4", i8 %".5")
  br label %"while.cond"
while.cond:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body", label %"while.end"
while.body:
  call void asm sideeffect "hlt", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  br label %"while.cond"
while.end:
  ret void
}

@".str.0" = internal constant [55 x i8] c"SMP: Application Processor Core 1 booted successfully!\00"
define void @"boot_ap_cores"()
{
entry:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"booted" = alloca i64
  store i64 0, i64* %"booted"
  %"src_addr" = alloca i64
  store i64 0, i64* %"src_addr"
  %"size" = alloca i64
  store i64 0, i64* %"size"
  %"dest_addr" = alloca i64
  store i64 0, i64* %"dest_addr"
  %"src_byte_addr" = alloca i64
  store i64 0, i64* %"src_byte_addr"
  %".8" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".8", i8** %"p_src"
  %"dest_byte_addr" = alloca i64
  store i64 0, i64* %"dest_byte_addr"
  %".11" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".11", i8** %"p_dest"
  %".13" = inttoptr i64 0 to i8*
  %"ap_stack" = alloca i8*
  store i8* %".13", i8** %"ap_stack"
  %"ap_stack_int" = alloca i64
  store i64 0, i64* %"ap_stack_int"
  %"ap_stack_top" = alloca i64
  store i64 0, i64* %"ap_stack_top"
  %".17" = call i64 @"get_ap_trampoline_addr"()
  store i64 %".17", i64* %"src_addr"
  %".19" = call i64 @"get_ap_trampoline_size"()
  store i64 %".19", i64* %"size"
  store i64 32768, i64* %"dest_addr"
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"size_val" = load i64, i64* %"size"
  %"lt" = icmp slt i64 %"i_val", %"size_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_addr_val" = load i64, i64* %"src_addr"
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %"src_addr_val", %"i_val.1"
  store i64 %"add", i64* %"src_byte_addr"
  %"src_byte_addr_val" = load i64, i64* %"src_byte_addr"
  %".26" = inttoptr i64 %"src_byte_addr_val" to i8*
  store i8* %".26", i8** %"p_src"
  %"dest_addr_val" = load i64, i64* %"dest_addr"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"dest_addr_val", %"i_val.2"
  store i64 %"add.1", i64* %"dest_byte_addr"
  %"dest_byte_addr_val" = load i64, i64* %"dest_byte_addr"
  %".29" = inttoptr i64 %"dest_byte_addr_val" to i8*
  store i8* %".29", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".31" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".31", i8* %"p_dest_val"
  %"i_val.3" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.3", 1
  store i64 %"add.2", i64* %"i"
  br label %"while.cond"
while.end:
  %".35" = bitcast [43 x i8]* @".str.1" to i8*
  %".36" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 16, i8* %".35", i8 %".36")
  %".38" = call i8* @"alloc_page"()
  store i8* %".38", i8** %"ap_stack"
  %"ap_stack_val" = load i8*, i8** %"ap_stack"
  %".40" = ptrtoint i8* %"ap_stack_val" to i64
  store i64 %".40", i64* %"ap_stack_int"
  %"ap_stack_int_val" = load i64, i64* %"ap_stack_int"
  %"add.3" = add i64 %"ap_stack_int_val", 4096
  store i64 %"add.3", i64* %"ap_stack_top"
  %"ap_stack_top_val" = load i64, i64* %"ap_stack_top"
  call void @"set_ap_stack_ptr"(i64 %"ap_stack_top_val")
  call void @"set_ap_booted_flag"(i64 0)
  %"shl" = shl i64 1, 24
  call void @"lapic_write"(i64 784, i64 %"shl")
  call void @"lapic_write"(i64 768, i64 50432)
  call void @"smp_delay"(i64 5000000)
  call void @"lapic_write"(i64 768, i64 1544)
  call void @"smp_delay"(i64 500000)
  %".50" = call i64 @"get_ap_booted_flag"()
  store i64 %".50", i64* %"booted"
  %"booted_val" = load i64, i64* %"booted"
  %"eq" = icmp eq i64 %"booted_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  call void @"lapic_write"(i64 768, i64 1544)
  call void @"smp_delay"(i64 1000000)
  br label %"if.merge"
if.merge:
  ret void
}

@".str.1" = internal constant [43 x i8] c"SMP: Trampoline copied to physical 0x8000.\00"