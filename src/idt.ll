; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8* @"get_idt_addr"()

declare void @"on_panic"(i8* %".1", i32 %".2", i8* %".3")

define void @"divide_by_zero_handler"()
{
entry:
  %".2" = bitcast [7 x i8]* @".str.0" to i8*
  %".3" = trunc i64 42 to i32
  %".4" = bitcast [33 x i8]* @".str.1" to i8*
  call void @"on_panic"(i8* %".2", i32 %".3", i8* %".4")
  ret void
}

@".str.0" = internal constant [7 x i8] c"idt.os\00"
@".str.1" = internal constant [33 x i8] c"Divide by Zero Exception Caught!\00"
define void @"divide_by_zero_isr"() naked
{
entry:
  call void asm sideeffect "push %rax", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %rcx", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %rdx", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %rsi", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %rdi", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %r8", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %r9", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %r10", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "push %r11", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "call divide_by_zero_handler", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %r11", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %r10", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %r9", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %r8", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %rdi", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %rsi", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %rdx", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %rcx", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "pop %rax", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  call void asm sideeffect "iretq", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 0)
  ret void
}

define void @"set_idt_gate"(i64 %"num", i64 %"handler_addr", i16 %"selector", i8 %"flags")
{
entry:
  %"num.1" = alloca i64
  store i64 %"num", i64* %"num.1"
  %"handler_addr.1" = alloca i64
  store i64 %"handler_addr", i64* %"handler_addr.1"
  %"selector.1" = alloca i16
  store i16 %"selector", i16* %"selector.1"
  %"flags.1" = alloca i8
  store i8 %"flags", i8* %"flags.1"
  %".10" = call i8* @"get_idt_addr"()
  %".11" = ptrtoint i8* %".10" to i64
  %"idt_base" = alloca i64
  store i64 %".11", i64* %"idt_base"
  %"num_val" = load i64, i64* %"num.1"
  %"mul" = mul i64 %"num_val", 16
  %"entry_offset" = alloca i64
  store i64 %"mul", i64* %"entry_offset"
  %"idt_base_val" = load i64, i64* %"idt_base"
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add" = add i64 %"idt_base_val", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add", i64* %"entry_addr"
  %"handler_addr_val" = load i64, i64* %"handler_addr.1"
  %"and" = and i64 %"handler_addr_val", 65535
  %"temp1" = alloca i64
  store i64 %"and", i64* %"temp1"
  %"temp1_val" = load i64, i64* %"temp1"
  %".16" = trunc i64 %"temp1_val" to i16
  %"offset_low" = alloca i16
  store i16 %".16", i16* %"offset_low"
  %"handler_addr_val.1" = load i64, i64* %"handler_addr.1"
  %"shr" = ashr i64 %"handler_addr_val.1", 16
  %"temp2" = alloca i64
  store i64 %"shr", i64* %"temp2"
  %"temp2_val" = load i64, i64* %"temp2"
  %"and.1" = and i64 %"temp2_val", 65535
  %"temp3" = alloca i64
  store i64 %"and.1", i64* %"temp3"
  %"temp3_val" = load i64, i64* %"temp3"
  %".20" = trunc i64 %"temp3_val" to i16
  %"offset_mid" = alloca i16
  store i16 %".20", i16* %"offset_mid"
  %"handler_addr_val.2" = load i64, i64* %"handler_addr.1"
  %"shr.1" = ashr i64 %"handler_addr_val.2", 32
  %"temp4" = alloca i64
  store i64 %"shr.1", i64* %"temp4"
  %"temp4_val" = load i64, i64* %"temp4"
  %"and.2" = and i64 %"temp4_val", 4294967295
  %"temp5" = alloca i64
  store i64 %"and.2", i64* %"temp5"
  %"temp5_val" = load i64, i64* %"temp5"
  %".24" = trunc i64 %"temp5_val" to i32
  %"offset_high" = alloca i32
  store i32 %".24", i32* %"offset_high"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %"add.1" = add i64 %"entry_addr_val", 2
  %"addr2" = alloca i64
  store i64 %"add.1", i64* %"addr2"
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val.1", 4
  %"addr4" = alloca i64
  store i64 %"add.2", i64* %"addr4"
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.3" = add i64 %"entry_addr_val.2", 5
  %"addr5" = alloca i64
  store i64 %"add.3", i64* %"addr5"
  %"entry_addr_val.3" = load i64, i64* %"entry_addr"
  %"add.4" = add i64 %"entry_addr_val.3", 6
  %"addr6" = alloca i64
  store i64 %"add.4", i64* %"addr6"
  %"entry_addr_val.4" = load i64, i64* %"entry_addr"
  %"add.5" = add i64 %"entry_addr_val.4", 8
  %"addr8" = alloca i64
  store i64 %"add.5", i64* %"addr8"
  %"entry_addr_val.5" = load i64, i64* %"entry_addr"
  %"add.6" = add i64 %"entry_addr_val.5", 12
  %"addr12" = alloca i64
  store i64 %"add.6", i64* %"addr12"
  %"entry_addr_val.6" = load i64, i64* %"entry_addr"
  %".32" = inttoptr i64 %"entry_addr_val.6" to i16*
  %"offset_low_ptr" = alloca i16*
  store i16* %".32", i16** %"offset_low_ptr"
  %"addr2_val" = load i64, i64* %"addr2"
  %".34" = inttoptr i64 %"addr2_val" to i16*
  %"selector_ptr" = alloca i16*
  store i16* %".34", i16** %"selector_ptr"
  %"addr4_val" = load i64, i64* %"addr4"
  %".36" = inttoptr i64 %"addr4_val" to i8*
  %"ist_ptr" = alloca i8*
  store i8* %".36", i8** %"ist_ptr"
  %"addr5_val" = load i64, i64* %"addr5"
  %".38" = inttoptr i64 %"addr5_val" to i8*
  %"type_attr_ptr" = alloca i8*
  store i8* %".38", i8** %"type_attr_ptr"
  %"addr6_val" = load i64, i64* %"addr6"
  %".40" = inttoptr i64 %"addr6_val" to i16*
  %"offset_mid_ptr" = alloca i16*
  store i16* %".40", i16** %"offset_mid_ptr"
  %"addr8_val" = load i64, i64* %"addr8"
  %".42" = inttoptr i64 %"addr8_val" to i32*
  %"offset_high_ptr" = alloca i32*
  store i32* %".42", i32** %"offset_high_ptr"
  %"addr12_val" = load i64, i64* %"addr12"
  %".44" = inttoptr i64 %"addr12_val" to i32*
  %"zero_ptr" = alloca i32*
  store i32* %".44", i32** %"zero_ptr"
  %"offset_low_val" = load i16, i16* %"offset_low"
  %"offset_low_ptr_val" = load i16*, i16** %"offset_low_ptr"
  store i16 %"offset_low_val", i16* %"offset_low_ptr_val"
  %"selector_val" = load i16, i16* %"selector.1"
  %"selector_ptr_val" = load i16*, i16** %"selector_ptr"
  store i16 %"selector_val", i16* %"selector_ptr_val"
  %".48" = trunc i64 0 to i8
  %"ist_ptr_val" = load i8*, i8** %"ist_ptr"
  store i8 %".48", i8* %"ist_ptr_val"
  %"flags_val" = load i8, i8* %"flags.1"
  %"type_attr_ptr_val" = load i8*, i8** %"type_attr_ptr"
  store i8 %"flags_val", i8* %"type_attr_ptr_val"
  %"offset_mid_val" = load i16, i16* %"offset_mid"
  %"offset_mid_ptr_val" = load i16*, i16** %"offset_mid_ptr"
  store i16 %"offset_mid_val", i16* %"offset_mid_ptr_val"
  %"offset_high_val" = load i32, i32* %"offset_high"
  %"offset_high_ptr_val" = load i32*, i32** %"offset_high_ptr"
  store i32 %"offset_high_val", i32* %"offset_high_ptr_val"
  %".53" = trunc i64 0 to i32
  %"zero_ptr_val" = load i32*, i32** %"zero_ptr"
  store i32 %".53", i32* %"zero_ptr_val"
  ret void
}

declare i64 @"get_divide_by_zero_isr"()

declare i64 @"get_syscall_isr"()

define void @"init_idt"()
{
entry:
  %".2" = trunc i64 4095 to i16
  %"limit" = alloca i16
  store i16 %".2", i16* %"limit"
  %".4" = call i8* @"get_idt_addr"()
  %"base" = alloca i8*
  store i8* %".4", i8** %"base"
  %"IDTPointer_lit" = alloca <{i16, i8*}>
  %"limit_val" = load i16, i16* %"limit"
  %".6" = getelementptr inbounds <{i16, i8*}>, <{i16, i8*}>* %"IDTPointer_lit", i32 0, i32 0
  store i16 %"limit_val", i16* %".6"
  %"base_val" = load i8*, i8** %"base"
  %".8" = getelementptr inbounds <{i16, i8*}>, <{i16, i8*}>* %"IDTPointer_lit", i32 0, i32 1
  store i8* %"base_val", i8** %".8"
  %".10" = call i64 @"get_divide_by_zero_isr"()
  %"isr_addr" = alloca i64
  store i64 %".10", i64* %"isr_addr"
  %"isr_addr_val" = load i64, i64* %"isr_addr"
  %".12" = trunc i64 8 to i16
  %".13" = trunc i64 142 to i8
  call void @"set_idt_gate"(i64 0, i64 %"isr_addr_val", i16 %".12", i8 %".13")
  %".15" = call i64 @"get_syscall_isr"()
  %"syscall_isr_addr" = alloca i64
  store i64 %".15", i64* %"syscall_isr_addr"
  %"syscall_isr_addr_val" = load i64, i64* %"syscall_isr_addr"
  %".17" = trunc i64 8 to i16
  %".18" = trunc i64 238 to i8
  call void @"set_idt_gate"(i64 128, i64 %"syscall_isr_addr_val", i16 %".17", i8 %".18")
  %".20" = bitcast <{i16, i8*}>* %"IDTPointer_lit" to i8*
  %"idtp_ptr" = alloca i8*
  store i8* %".20", i8** %"idtp_ptr"
  %"idtp_ptr_val" = load i8*, i8** %"idtp_ptr"
  call void asm sideeffect "lidt ($0)", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i8* %"idtp_ptr_val")
  ret void
}
