; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"inl"(i16 %".1")

declare i64 @"outl"(i16 %".1", i64 %".2")

declare i8* @"malloc"(i64 %".1")

declare void @"free"(i8* %".1")

declare i64 @"get_cr3"()

declare void @"map_page"(i8* %".1", i64 %".2", i64 %".3", i64 %".4")

define i64 @"pci_config_read"(i64 %"bus", i64 %"slot", i64 %"func", i64 %"offset")
{
entry:
  %"bus.1" = alloca i64
  store i64 %"bus", i64* %"bus.1"
  %"slot.1" = alloca i64
  store i64 %"slot", i64* %"slot.1"
  %"func.1" = alloca i64
  store i64 %"func", i64* %"func.1"
  %"offset.1" = alloca i64
  store i64 %"offset", i64* %"offset.1"
  %"bus_val" = load i64, i64* %"bus.1"
  %"shl" = shl i64 %"bus_val", 16
  %"bus_shift" = alloca i64
  store i64 %"shl", i64* %"bus_shift"
  %"slot_val" = load i64, i64* %"slot.1"
  %"shl.1" = shl i64 %"slot_val", 11
  %"slot_shift" = alloca i64
  store i64 %"shl.1", i64* %"slot_shift"
  %"func_val" = load i64, i64* %"func.1"
  %"shl.2" = shl i64 %"func_val", 8
  %"func_shift" = alloca i64
  store i64 %"shl.2", i64* %"func_shift"
  %"offset_val" = load i64, i64* %"offset.1"
  %"and" = and i64 %"offset_val", 252
  %"offset_align" = alloca i64
  store i64 %"and", i64* %"offset_align"
  %"bus_shift_val" = load i64, i64* %"bus_shift"
  %"or" = or i64 2147483648, %"bus_shift_val"
  %"slot_shift_val" = load i64, i64* %"slot_shift"
  %"or.1" = or i64 %"or", %"slot_shift_val"
  %"func_shift_val" = load i64, i64* %"func_shift"
  %"or.2" = or i64 %"or.1", %"func_shift_val"
  %"offset_align_val" = load i64, i64* %"offset_align"
  %"or.3" = or i64 %"or.2", %"offset_align_val"
  %"address" = alloca i64
  store i64 %"or.3", i64* %"address"
  %".15" = trunc i64 3320 to i16
  %"address_val" = load i64, i64* %"address"
  %".16" = trunc i64 %"address_val" to i32
  call void asm sideeffect "outl %eax,%dx", "{dx},{eax},~{dirflag},~{fpsr},~{flags}"(i16 %".15", i32 %".16")
  %".18" = trunc i64 3324 to i16
  %".19" = call i32 asm sideeffect "inl %dx,%eax", "={eax},{dx},~{dirflag},~{fpsr},~{flags}"(i16 %".18")
  %".20" = zext i32 %".19" to i64
  %"val" = alloca i64
  store i64 %".20", i64* %"val"
  %"val_val" = load i64, i64* %"val"
  ret i64 %"val_val"
}

define i64 @"find_ahci_bar5"()
{
entry:
  %"bus" = alloca i64
  store i64 0, i64* %"bus"
  %"slot" = alloca i64
  store i64 0, i64* %"slot"
  %"func" = alloca i64
  store i64 0, i64* %"func"
  %"found" = alloca i64
  store i64 0, i64* %"found"
  %"target_bar" = alloca i64
  store i64 0, i64* %"target_bar"
  %"id_reg" = alloca i64
  store i64 0, i64* %"id_reg"
  %"class_reg" = alloca i64
  store i64 0, i64* %"class_reg"
  %"class_shift" = alloca i64
  store i64 0, i64* %"class_shift"
  %"class_code" = alloca i64
  store i64 0, i64* %"class_code"
  %"subclass_shift" = alloca i64
  store i64 0, i64* %"subclass_shift"
  %"subclass_code" = alloca i64
  store i64 0, i64* %"subclass_code"
  %"cmd_reg" = alloca i64
  store i64 0, i64* %"cmd_reg"
  %"new_cmd" = alloca i64
  store i64 0, i64* %"new_cmd"
  %"bus_s" = alloca i64
  store i64 0, i64* %"bus_s"
  %"slot_s" = alloca i64
  store i64 0, i64* %"slot_s"
  %"func_s" = alloca i64
  store i64 0, i64* %"func_s"
  %"addr" = alloca i64
  store i64 0, i64* %"addr"
  br label %"while.cond"
while.cond:
  %"bus_val" = load i64, i64* %"bus"
  %"lt" = icmp slt i64 %"bus_val", 8
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  store i64 0, i64* %"slot"
  br label %"while.cond.1"
while.end:
  %"found_val" = load i64, i64* %"found"
  %"eq.2" = icmp eq i64 %"found_val", 1
  br i1 %"eq.2", label %"if.then.3", label %"if.merge.3"
while.cond.1:
  %"slot_val" = load i64, i64* %"slot"
  %"lt.1" = icmp slt i64 %"slot_val", 32
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  store i64 0, i64* %"func"
  br label %"while.cond.2"
while.end.1:
  %"bus_val.6" = load i64, i64* %"bus"
  %"add.2" = add i64 %"bus_val.6", 1
  store i64 %"add.2", i64* %"bus"
  br label %"while.cond"
while.cond.2:
  %"func_val" = load i64, i64* %"func"
  %"lt.2" = icmp slt i64 %"func_val", 8
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"bus_val.1" = load i64, i64* %"bus"
  %"slot_val.1" = load i64, i64* %"slot"
  %"func_val.1" = load i64, i64* %"func"
  %".27" = call i64 @"pci_config_read"(i64 %"bus_val.1", i64 %"slot_val.1", i64 %"func_val.1", i64 0)
  store i64 %".27", i64* %"id_reg"
  %"id_reg_val" = load i64, i64* %"id_reg"
  %"sub" = sub i64 0, 1
  %"neq" = icmp ne i64 %"id_reg_val", %"sub"
  br i1 %"neq", label %"if.then", label %"if.merge"
while.end.2:
  %"slot_val.6" = load i64, i64* %"slot"
  %"add.1" = add i64 %"slot_val.6", 1
  store i64 %"add.1", i64* %"slot"
  br label %"while.cond.1"
if.then:
  %"bus_val.2" = load i64, i64* %"bus"
  %"slot_val.2" = load i64, i64* %"slot"
  %"func_val.2" = load i64, i64* %"func"
  %".30" = call i64 @"pci_config_read"(i64 %"bus_val.2", i64 %"slot_val.2", i64 %"func_val.2", i64 8)
  store i64 %".30", i64* %"class_reg"
  %"class_reg_val" = load i64, i64* %"class_reg"
  %"shr" = ashr i64 %"class_reg_val", 24
  store i64 %"shr", i64* %"class_shift"
  %"class_shift_val" = load i64, i64* %"class_shift"
  %"and" = and i64 %"class_shift_val", 255
  store i64 %"and", i64* %"class_code"
  %"class_reg_val.1" = load i64, i64* %"class_reg"
  %"shr.1" = ashr i64 %"class_reg_val.1", 16
  store i64 %"shr.1", i64* %"subclass_shift"
  %"subclass_shift_val" = load i64, i64* %"subclass_shift"
  %"and.1" = and i64 %"subclass_shift_val", 255
  store i64 %"and.1", i64* %"subclass_code"
  %"class_code_val" = load i64, i64* %"class_code"
  %"eq" = icmp eq i64 %"class_code_val", 1
  br i1 %"eq", label %"if.then.1", label %"if.merge.1"
if.merge:
  %"func_val.6" = load i64, i64* %"func"
  %"add" = add i64 %"func_val.6", 1
  store i64 %"add", i64* %"func"
  br label %"while.cond.2"
if.then.1:
  %"subclass_code_val" = load i64, i64* %"subclass_code"
  %"eq.1" = icmp eq i64 %"subclass_code_val", 6
  br i1 %"eq.1", label %"if.then.2", label %"if.merge.2"
if.merge.1:
  br label %"if.merge"
if.then.2:
  %"bus_val.3" = load i64, i64* %"bus"
  %"slot_val.3" = load i64, i64* %"slot"
  %"func_val.3" = load i64, i64* %"func"
  %".38" = call i64 @"pci_config_read"(i64 %"bus_val.3", i64 %"slot_val.3", i64 %"func_val.3", i64 36)
  store i64 %".38", i64* %"target_bar"
  %"bus_val.4" = load i64, i64* %"bus"
  %"slot_val.4" = load i64, i64* %"slot"
  %"func_val.4" = load i64, i64* %"func"
  %".40" = call i64 @"pci_config_read"(i64 %"bus_val.4", i64 %"slot_val.4", i64 %"func_val.4", i64 4)
  store i64 %".40", i64* %"cmd_reg"
  %"cmd_reg_val" = load i64, i64* %"cmd_reg"
  %"or" = or i64 %"cmd_reg_val", 6
  store i64 %"or", i64* %"new_cmd"
  %"bus_val.5" = load i64, i64* %"bus"
  %"shl" = shl i64 %"bus_val.5", 16
  store i64 %"shl", i64* %"bus_s"
  %"slot_val.5" = load i64, i64* %"slot"
  %"shl.1" = shl i64 %"slot_val.5", 11
  store i64 %"shl.1", i64* %"slot_s"
  %"func_val.5" = load i64, i64* %"func"
  %"shl.2" = shl i64 %"func_val.5", 8
  store i64 %"shl.2", i64* %"func_s"
  %"bus_s_val" = load i64, i64* %"bus_s"
  %"or.1" = or i64 2147483648, %"bus_s_val"
  %"slot_s_val" = load i64, i64* %"slot_s"
  %"or.2" = or i64 %"or.1", %"slot_s_val"
  %"func_s_val" = load i64, i64* %"func_s"
  %"or.3" = or i64 %"or.2", %"func_s_val"
  %"or.4" = or i64 %"or.3", 4
  store i64 %"or.4", i64* %"addr"
  %".47" = trunc i64 3320 to i16
  %"addr_val" = load i64, i64* %"addr"
  %".48" = trunc i64 %"addr_val" to i32
  call void asm sideeffect "outl %eax,%dx", "{dx},{eax},~{dirflag},~{fpsr},~{flags}"(i16 %".47", i32 %".48")
  %".50" = trunc i64 3324 to i16
  %"new_cmd_val" = load i64, i64* %"new_cmd"
  %".51" = trunc i64 %"new_cmd_val" to i32
  call void asm sideeffect "outl %eax,%dx", "{dx},{eax},~{dirflag},~{fpsr},~{flags}"(i16 %".50", i32 %".51")
  store i64 1, i64* %"found"
  store i64 8, i64* %"func"
  store i64 32, i64* %"slot"
  store i64 8, i64* %"bus"
  br label %"if.merge.2"
if.merge.2:
  br label %"if.merge.1"
if.then.3:
  %"target_bar_val" = load i64, i64* %"target_bar"
  ret i64 %"target_bar_val"
if.merge.3:
  ret i64 0
}

define i64 @"get_ahci_port_base"()
{
entry:
  %".2" = inttoptr i64 4197888 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_ahci_port_base"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4197888 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_ahci_cmd_list"()
{
entry:
  %".2" = inttoptr i64 4197896 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_ahci_cmd_list"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4197896 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_ahci_cmd_table"()
{
entry:
  %".2" = inttoptr i64 4197904 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_ahci_cmd_table"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4197904 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_ahci_init_flag"()
{
entry:
  %".2" = inttoptr i64 4197912 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_ahci_init_flag"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4197912 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"ahci_cmd_send"(i64 %"port_addr", i64 %"cmd_list_phys", i64 %"cmd_table_phys", i64 %"is_write", i64 %"sector", i64 %"count", i64 %"buffer_phys")
{
entry:
  %"port_addr.1" = alloca i64
  store i64 %"port_addr", i64* %"port_addr.1"
  %"cmd_list_phys.1" = alloca i64
  store i64 %"cmd_list_phys", i64* %"cmd_list_phys.1"
  %"cmd_table_phys.1" = alloca i64
  store i64 %"cmd_table_phys", i64* %"cmd_table_phys.1"
  %"is_write.1" = alloca i64
  store i64 %"is_write", i64* %"is_write.1"
  %"sector.1" = alloca i64
  store i64 %"sector", i64* %"sector.1"
  %"count.1" = alloca i64
  store i64 %"count", i64* %"count.1"
  %"buffer_phys.1" = alloca i64
  store i64 %"buffer_phys", i64* %"buffer_phys.1"
  %"port_addr_val" = load i64, i64* %"port_addr.1"
  %"add" = add i64 %"port_addr_val", 16
  %"is_addr" = alloca i64
  store i64 %"add", i64* %"is_addr"
  %"is_addr_val" = load i64, i64* %"is_addr"
  %".17" = inttoptr i64 %"is_addr_val" to i32*
  %"p_is" = alloca i32*
  store i32* %".17", i32** %"p_is"
  %".19" = trunc i64 4294967295 to i32
  %"p_is_val" = load i32*, i32** %"p_is"
  store i32 %".19", i32* %"p_is_val"
  %"cmd_list_phys_val" = load i64, i64* %"cmd_list_phys.1"
  %".21" = inttoptr i64 %"cmd_list_phys_val" to i16*
  %"p_flags" = alloca i16*
  store i16* %".21", i16** %"p_flags"
  %"shl" = shl i64 1, 6
  %"prd_pref" = alloca i64
  store i64 %"shl", i64* %"prd_pref"
  %"prd_pref_val" = load i64, i64* %"prd_pref"
  %"or" = or i64 5, %"prd_pref_val"
  %"flags_val" = alloca i64
  store i64 %"or", i64* %"flags_val"
  %"is_write_val" = load i64, i64* %"is_write.1"
  %"eq" = icmp eq i64 %"is_write_val", 1
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"shl.1" = shl i64 1, 5
  %"write_bit" = alloca i64
  store i64 %"shl.1", i64* %"write_bit"
  %"flags_val_val" = load i64, i64* %"flags_val"
  %"write_bit_val" = load i64, i64* %"write_bit"
  %"or.1" = or i64 %"flags_val_val", %"write_bit_val"
  store i64 %"or.1", i64* %"flags_val"
  br label %"if.merge"
if.merge:
  %"flags_val_val.1" = load i64, i64* %"flags_val"
  %".29" = trunc i64 %"flags_val_val.1" to i16
  %"p_flags_val" = load i16*, i16** %"p_flags"
  store i16 %".29", i16* %"p_flags_val"
  %"cmd_list_phys_val.1" = load i64, i64* %"cmd_list_phys.1"
  %"add.1" = add i64 %"cmd_list_phys_val.1", 2
  %"len_addr" = alloca i64
  store i64 %"add.1", i64* %"len_addr"
  %"len_addr_val" = load i64, i64* %"len_addr"
  %".32" = inttoptr i64 %"len_addr_val" to i16*
  %"p_prdt_len" = alloca i16*
  store i16* %".32", i16** %"p_prdt_len"
  %".34" = trunc i64 1 to i16
  %"p_prdt_len_val" = load i16*, i16** %"p_prdt_len"
  store i16 %".34", i16* %"p_prdt_len_val"
  %"cmd_list_phys_val.2" = load i64, i64* %"cmd_list_phys.1"
  %"add.2" = add i64 %"cmd_list_phys_val.2", 4
  %"bc_addr" = alloca i64
  store i64 %"add.2", i64* %"bc_addr"
  %"bc_addr_val" = load i64, i64* %"bc_addr"
  %".37" = inttoptr i64 %"bc_addr_val" to i32*
  %"p_prdbc" = alloca i32*
  store i32* %".37", i32** %"p_prdbc"
  %".39" = trunc i64 0 to i32
  %"p_prdbc_val" = load i32*, i32** %"p_prdbc"
  store i32 %".39", i32* %"p_prdbc_val"
  %"cmd_list_phys_val.3" = load i64, i64* %"cmd_list_phys.1"
  %"add.3" = add i64 %"cmd_list_phys_val.3", 8
  %"ba_addr" = alloca i64
  store i64 %"add.3", i64* %"ba_addr"
  %"ba_addr_val" = load i64, i64* %"ba_addr"
  %".42" = inttoptr i64 %"ba_addr_val" to i32*
  %"p_ctba" = alloca i32*
  store i32* %".42", i32** %"p_ctba"
  %"cmd_table_phys_val" = load i64, i64* %"cmd_table_phys.1"
  %".44" = trunc i64 %"cmd_table_phys_val" to i32
  %"p_ctba_val" = load i32*, i32** %"p_ctba"
  store i32 %".44", i32* %"p_ctba_val"
  %"cmd_list_phys_val.4" = load i64, i64* %"cmd_list_phys.1"
  %"add.4" = add i64 %"cmd_list_phys_val.4", 12
  %"bau_addr" = alloca i64
  store i64 %"add.4", i64* %"bau_addr"
  %"bau_addr_val" = load i64, i64* %"bau_addr"
  %".47" = inttoptr i64 %"bau_addr_val" to i32*
  %"p_ctbau" = alloca i32*
  store i32* %".47", i32** %"p_ctbau"
  %".49" = trunc i64 0 to i32
  %"p_ctbau_val" = load i32*, i32** %"p_ctbau"
  store i32 %".49", i32* %"p_ctbau_val"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"next_tbl" = alloca i64
  store i64 0, i64* %"next_tbl"
  %".53" = inttoptr i64 0 to i8*
  %"p_t" = alloca i8*
  store i8* %".53", i8** %"p_t"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 128
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"cmd_table_phys_val.1" = load i64, i64* %"cmd_table_phys.1"
  %"i_val.1" = load i64, i64* %"i"
  %"add.5" = add i64 %"cmd_table_phys_val.1", %"i_val.1"
  store i64 %"add.5", i64* %"next_tbl"
  %"next_tbl_val" = load i64, i64* %"next_tbl"
  %".58" = inttoptr i64 %"next_tbl_val" to i8*
  store i8* %".58", i8** %"p_t"
  %".60" = trunc i64 0 to i8
  %"p_t_val" = load i8*, i8** %"p_t"
  store i8 %".60", i8* %"p_t_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.6" = add i64 %"i_val.2", 1
  store i64 %"add.6", i64* %"i"
  br label %"while.cond"
while.end:
  %"cmd_table_phys_val.2" = load i64, i64* %"cmd_table_phys.1"
  %".64" = inttoptr i64 %"cmd_table_phys_val.2" to i8*
  %"p_fis" = alloca i8*
  store i8* %".64", i8** %"p_fis"
  %".66" = trunc i64 39 to i8
  %"p_fis_val" = load i8*, i8** %"p_fis"
  store i8 %".66", i8* %"p_fis_val"
  %"cmd_table_phys_val.3" = load i64, i64* %"cmd_table_phys.1"
  %"add.7" = add i64 %"cmd_table_phys_val.3", 1
  %"c_addr" = alloca i64
  store i64 %"add.7", i64* %"c_addr"
  %"c_addr_val" = load i64, i64* %"c_addr"
  %".69" = inttoptr i64 %"c_addr_val" to i8*
  %"p_fis_c" = alloca i8*
  store i8* %".69", i8** %"p_fis_c"
  %".71" = trunc i64 128 to i8
  %"p_fis_c_val" = load i8*, i8** %"p_fis_c"
  store i8 %".71", i8* %"p_fis_c_val"
  %"cmd_table_phys_val.4" = load i64, i64* %"cmd_table_phys.1"
  %"add.8" = add i64 %"cmd_table_phys_val.4", 2
  %"cmd_t_addr" = alloca i64
  store i64 %"add.8", i64* %"cmd_t_addr"
  %"cmd_t_addr_val" = load i64, i64* %"cmd_t_addr"
  %".74" = inttoptr i64 %"cmd_t_addr_val" to i8*
  %"p_fis_cmd" = alloca i8*
  store i8* %".74", i8** %"p_fis_cmd"
  %"is_write_val.1" = load i64, i64* %"is_write.1"
  %"eq.1" = icmp eq i64 %"is_write_val.1", 1
  br i1 %"eq.1", label %"if.then.1", label %"if.else"
if.then.1:
  %".77" = trunc i64 53 to i8
  %"p_fis_cmd_val" = load i8*, i8** %"p_fis_cmd"
  store i8 %".77", i8* %"p_fis_cmd_val"
  br label %"if.merge.1"
if.merge.1:
  %"cmd_table_phys_val.5" = load i64, i64* %"cmd_table_phys.1"
  %"add.9" = add i64 %"cmd_table_phys_val.5", 4
  %"lba0_addr" = alloca i64
  store i64 %"add.9", i64* %"lba0_addr"
  %"lba0_addr_val" = load i64, i64* %"lba0_addr"
  %".84" = inttoptr i64 %"lba0_addr_val" to i8*
  %"p_fis_lba0" = alloca i8*
  store i8* %".84", i8** %"p_fis_lba0"
  %"sector_val" = load i64, i64* %"sector.1"
  %"and" = and i64 %"sector_val", 255
  %"lba0_val" = alloca i64
  store i64 %"and", i64* %"lba0_val"
  %"lba0_val_val" = load i64, i64* %"lba0_val"
  %".87" = trunc i64 %"lba0_val_val" to i8
  %"p_fis_lba0_val" = load i8*, i8** %"p_fis_lba0"
  store i8 %".87", i8* %"p_fis_lba0_val"
  %"cmd_table_phys_val.6" = load i64, i64* %"cmd_table_phys.1"
  %"add.10" = add i64 %"cmd_table_phys_val.6", 5
  %"lba1_addr" = alloca i64
  store i64 %"add.10", i64* %"lba1_addr"
  %"lba1_addr_val" = load i64, i64* %"lba1_addr"
  %".90" = inttoptr i64 %"lba1_addr_val" to i8*
  %"p_fis_lba1" = alloca i8*
  store i8* %".90", i8** %"p_fis_lba1"
  %"sector_val.1" = load i64, i64* %"sector.1"
  %"shr" = ashr i64 %"sector_val.1", 8
  %"lba1_shift" = alloca i64
  store i64 %"shr", i64* %"lba1_shift"
  %"lba1_shift_val" = load i64, i64* %"lba1_shift"
  %"and.1" = and i64 %"lba1_shift_val", 255
  %"lba1_val" = alloca i64
  store i64 %"and.1", i64* %"lba1_val"
  %"lba1_val_val" = load i64, i64* %"lba1_val"
  %".94" = trunc i64 %"lba1_val_val" to i8
  %"p_fis_lba1_val" = load i8*, i8** %"p_fis_lba1"
  store i8 %".94", i8* %"p_fis_lba1_val"
  %"cmd_table_phys_val.7" = load i64, i64* %"cmd_table_phys.1"
  %"add.11" = add i64 %"cmd_table_phys_val.7", 6
  %"lba2_addr" = alloca i64
  store i64 %"add.11", i64* %"lba2_addr"
  %"lba2_addr_val" = load i64, i64* %"lba2_addr"
  %".97" = inttoptr i64 %"lba2_addr_val" to i8*
  %"p_fis_lba2" = alloca i8*
  store i8* %".97", i8** %"p_fis_lba2"
  %"sector_val.2" = load i64, i64* %"sector.1"
  %"shr.1" = ashr i64 %"sector_val.2", 16
  %"lba2_shift" = alloca i64
  store i64 %"shr.1", i64* %"lba2_shift"
  %"lba2_shift_val" = load i64, i64* %"lba2_shift"
  %"and.2" = and i64 %"lba2_shift_val", 255
  %"lba2_val" = alloca i64
  store i64 %"and.2", i64* %"lba2_val"
  %"lba2_val_val" = load i64, i64* %"lba2_val"
  %".101" = trunc i64 %"lba2_val_val" to i8
  %"p_fis_lba2_val" = load i8*, i8** %"p_fis_lba2"
  store i8 %".101", i8* %"p_fis_lba2_val"
  %"cmd_table_phys_val.8" = load i64, i64* %"cmd_table_phys.1"
  %"add.12" = add i64 %"cmd_table_phys_val.8", 7
  %"dev_addr" = alloca i64
  store i64 %"add.12", i64* %"dev_addr"
  %"dev_addr_val" = load i64, i64* %"dev_addr"
  %".104" = inttoptr i64 %"dev_addr_val" to i8*
  %"p_fis_device" = alloca i8*
  store i8* %".104", i8** %"p_fis_device"
  %".106" = trunc i64 64 to i8
  %"p_fis_device_val" = load i8*, i8** %"p_fis_device"
  store i8 %".106", i8* %"p_fis_device_val"
  %"cmd_table_phys_val.9" = load i64, i64* %"cmd_table_phys.1"
  %"add.13" = add i64 %"cmd_table_phys_val.9", 8
  %"lba3_addr" = alloca i64
  store i64 %"add.13", i64* %"lba3_addr"
  %"lba3_addr_val" = load i64, i64* %"lba3_addr"
  %".109" = inttoptr i64 %"lba3_addr_val" to i8*
  %"p_fis_lba3" = alloca i8*
  store i8* %".109", i8** %"p_fis_lba3"
  %"sector_val.3" = load i64, i64* %"sector.1"
  %"shr.2" = ashr i64 %"sector_val.3", 24
  %"lba3_shift" = alloca i64
  store i64 %"shr.2", i64* %"lba3_shift"
  %"lba3_shift_val" = load i64, i64* %"lba3_shift"
  %"and.3" = and i64 %"lba3_shift_val", 255
  %"lba3_val" = alloca i64
  store i64 %"and.3", i64* %"lba3_val"
  %"lba3_val_val" = load i64, i64* %"lba3_val"
  %".113" = trunc i64 %"lba3_val_val" to i8
  %"p_fis_lba3_val" = load i8*, i8** %"p_fis_lba3"
  store i8 %".113", i8* %"p_fis_lba3_val"
  %"cmd_table_phys_val.10" = load i64, i64* %"cmd_table_phys.1"
  %"add.14" = add i64 %"cmd_table_phys_val.10", 9
  %"lba4_addr" = alloca i64
  store i64 %"add.14", i64* %"lba4_addr"
  %"lba4_addr_val" = load i64, i64* %"lba4_addr"
  %".116" = inttoptr i64 %"lba4_addr_val" to i8*
  %"p_fis_lba4" = alloca i8*
  store i8* %".116", i8** %"p_fis_lba4"
  %".118" = trunc i64 0 to i8
  %"p_fis_lba4_val" = load i8*, i8** %"p_fis_lba4"
  store i8 %".118", i8* %"p_fis_lba4_val"
  %"cmd_table_phys_val.11" = load i64, i64* %"cmd_table_phys.1"
  %"add.15" = add i64 %"cmd_table_phys_val.11", 10
  %"lba5_addr" = alloca i64
  store i64 %"add.15", i64* %"lba5_addr"
  %"lba5_addr_val" = load i64, i64* %"lba5_addr"
  %".121" = inttoptr i64 %"lba5_addr_val" to i8*
  %"p_fis_lba5" = alloca i8*
  store i8* %".121", i8** %"p_fis_lba5"
  %".123" = trunc i64 0 to i8
  %"p_fis_lba5_val" = load i8*, i8** %"p_fis_lba5"
  store i8 %".123", i8* %"p_fis_lba5_val"
  %"cmd_table_phys_val.12" = load i64, i64* %"cmd_table_phys.1"
  %"add.16" = add i64 %"cmd_table_phys_val.12", 12
  %"cntl_addr" = alloca i64
  store i64 %"add.16", i64* %"cntl_addr"
  %"cntl_addr_val" = load i64, i64* %"cntl_addr"
  %".126" = inttoptr i64 %"cntl_addr_val" to i8*
  %"p_fis_cnt_l" = alloca i8*
  store i8* %".126", i8** %"p_fis_cnt_l"
  %"count_val" = load i64, i64* %"count.1"
  %"and.4" = and i64 %"count_val", 255
  %"cnt_l_val" = alloca i64
  store i64 %"and.4", i64* %"cnt_l_val"
  %"cnt_l_val_val" = load i64, i64* %"cnt_l_val"
  %".129" = trunc i64 %"cnt_l_val_val" to i8
  %"p_fis_cnt_l_val" = load i8*, i8** %"p_fis_cnt_l"
  store i8 %".129", i8* %"p_fis_cnt_l_val"
  %"cmd_table_phys_val.13" = load i64, i64* %"cmd_table_phys.1"
  %"add.17" = add i64 %"cmd_table_phys_val.13", 13
  %"cnth_addr" = alloca i64
  store i64 %"add.17", i64* %"cnth_addr"
  %"cnth_addr_val" = load i64, i64* %"cnth_addr"
  %".132" = inttoptr i64 %"cnth_addr_val" to i8*
  %"p_fis_cnt_h" = alloca i8*
  store i8* %".132", i8** %"p_fis_cnt_h"
  %"count_val.1" = load i64, i64* %"count.1"
  %"shr.3" = ashr i64 %"count_val.1", 8
  %"cnt_h_shift" = alloca i64
  store i64 %"shr.3", i64* %"cnt_h_shift"
  %"cnt_h_shift_val" = load i64, i64* %"cnt_h_shift"
  %"and.5" = and i64 %"cnt_h_shift_val", 255
  %"cnt_h_val" = alloca i64
  store i64 %"and.5", i64* %"cnt_h_val"
  %"cnt_h_val_val" = load i64, i64* %"cnt_h_val"
  %".136" = trunc i64 %"cnt_h_val_val" to i8
  %"p_fis_cnt_h_val" = load i8*, i8** %"p_fis_cnt_h"
  store i8 %".136", i8* %"p_fis_cnt_h_val"
  %"cmd_table_phys_val.14" = load i64, i64* %"cmd_table_phys.1"
  %"add.18" = add i64 %"cmd_table_phys_val.14", 128
  %"prdt_offset" = alloca i64
  store i64 %"add.18", i64* %"prdt_offset"
  %"prdt_offset_val" = load i64, i64* %"prdt_offset"
  %".139" = inttoptr i64 %"prdt_offset_val" to i32*
  %"p_prd_dba" = alloca i32*
  store i32* %".139", i32** %"p_prd_dba"
  %"buffer_phys_val" = load i64, i64* %"buffer_phys.1"
  %".141" = trunc i64 %"buffer_phys_val" to i32
  %"p_prd_dba_val" = load i32*, i32** %"p_prd_dba"
  store i32 %".141", i32* %"p_prd_dba_val"
  %"prdt_offset_val.1" = load i64, i64* %"prdt_offset"
  %"add.19" = add i64 %"prdt_offset_val.1", 4
  %"dbau_addr" = alloca i64
  store i64 %"add.19", i64* %"dbau_addr"
  %"dbau_addr_val" = load i64, i64* %"dbau_addr"
  %".144" = inttoptr i64 %"dbau_addr_val" to i32*
  %"p_prd_dbau" = alloca i32*
  store i32* %".144", i32** %"p_prd_dbau"
  %".146" = trunc i64 0 to i32
  %"p_prd_dbau_val" = load i32*, i32** %"p_prd_dbau"
  store i32 %".146", i32* %"p_prd_dbau_val"
  %"prdt_offset_val.2" = load i64, i64* %"prdt_offset"
  %"add.20" = add i64 %"prdt_offset_val.2", 12
  %"sz_addr" = alloca i64
  store i64 %"add.20", i64* %"sz_addr"
  %"sz_addr_val" = load i64, i64* %"sz_addr"
  %".149" = inttoptr i64 %"sz_addr_val" to i32*
  %"p_prd_sz" = alloca i32*
  store i32* %".149", i32** %"p_prd_sz"
  %"count_val.2" = load i64, i64* %"count.1"
  %"mul" = mul i64 %"count_val.2", 512
  %"byte_size" = alloca i64
  store i64 %"mul", i64* %"byte_size"
  %"byte_size_val" = load i64, i64* %"byte_size"
  %"sub" = sub i64 %"byte_size_val", 1
  %"sz_offset" = alloca i64
  store i64 %"sub", i64* %"sz_offset"
  %"shl.2" = shl i64 1, 31
  %"intr_bit" = alloca i64
  store i64 %"shl.2", i64* %"intr_bit"
  %"sz_offset_val" = load i64, i64* %"sz_offset"
  %"intr_bit_val" = load i64, i64* %"intr_bit"
  %"or.2" = or i64 %"sz_offset_val", %"intr_bit_val"
  %"sz_val" = alloca i64
  store i64 %"or.2", i64* %"sz_val"
  %"sz_val_val" = load i64, i64* %"sz_val"
  %".155" = trunc i64 %"sz_val_val" to i32
  %"p_prd_sz_val" = load i32*, i32** %"p_prd_sz"
  store i32 %".155", i32* %"p_prd_sz_val"
  %"port_addr_val.1" = load i64, i64* %"port_addr.1"
  %"add.21" = add i64 %"port_addr_val.1", 56
  %"ci_addr" = alloca i64
  store i64 %"add.21", i64* %"ci_addr"
  %"ci_addr_val" = load i64, i64* %"ci_addr"
  %".158" = inttoptr i64 %"ci_addr_val" to i32*
  %"p_ci" = alloca i32*
  store i32* %".158", i32** %"p_ci"
  %".160" = trunc i64 1 to i32
  %"p_ci_val" = load i32*, i32** %"p_ci"
  store i32 %".160", i32* %"p_ci_val"
  %"spins" = alloca i64
  store i64 0, i64* %"spins"
  %"p_ci_val.1" = load i32*, i32** %"p_ci"
  %".163" = load i32, i32* %"p_ci_val.1"
  %"ci_val" = alloca i32
  store i32 %".163", i32* %"ci_val"
  br label %"while.cond.1"
if.else:
  %".80" = trunc i64 37 to i8
  %"p_fis_cmd_val.1" = load i8*, i8** %"p_fis_cmd"
  store i8 %".80", i8* %"p_fis_cmd_val.1"
  br label %"if.merge.1"
while.cond.1:
  %"ci_val_val" = load i32, i32* %"ci_val"
  %".166" = trunc i64 0 to i32
  %"neq" = icmp ne i32 %"ci_val_val", %".166"
  br i1 %"neq", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"p_ci_val.2" = load i32*, i32** %"p_ci"
  %".168" = load i32, i32* %"p_ci_val.2"
  store i32 %".168", i32* %"ci_val"
  %"spins_val" = load i64, i64* %"spins"
  %"add.22" = add i64 %"spins_val", 1
  store i64 %"add.22", i64* %"spins"
  %"spins_val.1" = load i64, i64* %"spins"
  %"gt" = icmp sgt i64 %"spins_val.1", 1000000
  br i1 %"gt", label %"if.then.2", label %"if.merge.2"
while.end.1:
  %"port_addr_val.2" = load i64, i64* %"port_addr.1"
  %"add.23" = add i64 %"port_addr_val.2", 32
  %"tfd_addr" = alloca i64
  store i64 %"add.23", i64* %"tfd_addr"
  %"tfd_addr_val" = load i64, i64* %"tfd_addr"
  %".175" = inttoptr i64 %"tfd_addr_val" to i32*
  %"p_tfd" = alloca i32*
  store i32* %".175", i32** %"p_tfd"
  %"p_tfd_val" = load i32*, i32** %"p_tfd"
  %".177" = load i32, i32* %"p_tfd_val"
  %"tfd_val" = alloca i32
  store i32 %".177", i32* %"tfd_val"
  %"tfd_val_val" = load i32, i32* %"tfd_val"
  %".179" = zext i32 %"tfd_val_val" to i64
  %"tfd_int" = alloca i64
  store i64 %".179", i64* %"tfd_int"
  %"tfd_int_val" = load i64, i64* %"tfd_int"
  %"and.6" = and i64 %"tfd_int_val", 1
  %"err_bit" = alloca i64
  store i64 %"and.6", i64* %"err_bit"
  %"err_bit_val" = load i64, i64* %"err_bit"
  %"eq.2" = icmp eq i64 %"err_bit_val", 1
  br i1 %"eq.2", label %"if.then.3", label %"if.merge.3"
if.then.2:
  %"sub.1" = sub i64 0, 1
  ret i64 %"sub.1"
if.merge.2:
  br label %"while.cond.1"
if.then.3:
  %"sub.2" = sub i64 0, 2
  ret i64 %"sub.2"
if.merge.3:
  %"count_val.3" = load i64, i64* %"count.1"
  ret i64 %"count_val.3"
}

define i64 @"init_ahci"()
{
entry:
  %".2" = call i64 @"find_ahci_bar5"()
  %"bar5" = alloca i64
  store i64 %".2", i64* %"bar5"
  %"bar5_val" = load i64, i64* %"bar5"
  %"eq" = icmp eq i64 %"bar5_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 1
  ret i64 %"sub"
if.merge:
  %"sub.1" = sub i64 0, 4096
  %"hba_mask" = alloca i64
  store i64 %"sub.1", i64* %"hba_mask"
  %"bar5_val.1" = load i64, i64* %"bar5"
  %"hba_mask_val" = load i64, i64* %"hba_mask"
  %"and" = and i64 %"bar5_val.1", %"hba_mask_val"
  %"hba_base" = alloca i64
  store i64 %"and", i64* %"hba_base"
  %".8" = call i64 @"get_cr3"()
  %"cr3_val" = alloca i64
  store i64 %".8", i64* %"cr3_val"
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  %".10" = inttoptr i64 %"cr3_val_val" to i8*
  %"hba_base_val" = load i64, i64* %"hba_base"
  %"hba_base_val.1" = load i64, i64* %"hba_base"
  call void @"map_page"(i8* %".10", i64 %"hba_base_val", i64 %"hba_base_val.1", i64 7)
  %"hba_base_val.2" = load i64, i64* %"hba_base"
  %"add" = add i64 %"hba_base_val.2", 256
  %"port_addr" = alloca i64
  store i64 %"add", i64* %"port_addr"
  %"port_addr_val" = load i64, i64* %"port_addr"
  %"add.1" = add i64 %"port_addr_val", 40
  %"ssts_addr" = alloca i64
  store i64 %"add.1", i64* %"ssts_addr"
  %"ssts_addr_val" = load i64, i64* %"ssts_addr"
  %".14" = inttoptr i64 %"ssts_addr_val" to i32*
  %"p_ssts" = alloca i32*
  store i32* %".14", i32** %"p_ssts"
  %"p_ssts_val" = load i32*, i32** %"p_ssts"
  %".16" = load i32, i32* %"p_ssts_val"
  %".17" = zext i32 %".16" to i64
  %"ssts_val" = alloca i64
  store i64 %".17", i64* %"ssts_val"
  %"ssts_val_val" = load i64, i64* %"ssts_val"
  %"and.1" = and i64 %"ssts_val_val", 15
  %"det_state" = alloca i64
  store i64 %"and.1", i64* %"det_state"
  %"det_state_val" = load i64, i64* %"det_state"
  %"neq" = icmp ne i64 %"det_state_val", 3
  br i1 %"neq", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.2" = sub i64 0, 2
  ret i64 %"sub.2"
if.merge.1:
  %"port_addr_val.1" = load i64, i64* %"port_addr"
  %"add.2" = add i64 %"port_addr_val.1", 36
  %"sig_addr" = alloca i64
  store i64 %"add.2", i64* %"sig_addr"
  %"sig_addr_val" = load i64, i64* %"sig_addr"
  %".23" = inttoptr i64 %"sig_addr_val" to i32*
  %"p_sig" = alloca i32*
  store i32* %".23", i32** %"p_sig"
  %"p_sig_val" = load i32*, i32** %"p_sig"
  %".25" = load i32, i32* %"p_sig_val"
  %".26" = zext i32 %".25" to i64
  %"sig_val" = alloca i64
  store i64 %".26", i64* %"sig_val"
  %"sig_val_val" = load i64, i64* %"sig_val"
  %"neq.1" = icmp ne i64 %"sig_val_val", 257
  br i1 %"neq.1", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %"sub.3" = sub i64 0, 3
  ret i64 %"sub.3"
if.merge.2:
  %".30" = call i8* @"malloc"(i64 4096)
  %"raw_buf" = alloca i8*
  store i8* %".30", i8** %"raw_buf"
  %"raw_buf_val" = load i8*, i8** %"raw_buf"
  %".32" = ptrtoint i8* %"raw_buf_val" to i64
  %"eq.1" = icmp eq i64 %".32", 0
  br i1 %"eq.1", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"sub.4" = sub i64 0, 4
  ret i64 %"sub.4"
if.merge.3:
  %"raw_buf_val.1" = load i8*, i8** %"raw_buf"
  %".35" = ptrtoint i8* %"raw_buf_val.1" to i64
  %"raw_int" = alloca i64
  store i64 %".35", i64* %"raw_int"
  %"raw_int_val" = load i64, i64* %"raw_int"
  %"add.3" = add i64 %"raw_int_val", 1023
  %"list_align" = alloca i64
  store i64 %"add.3", i64* %"list_align"
  %"sub.5" = sub i64 0, 1024
  %"list_mask" = alloca i64
  store i64 %"sub.5", i64* %"list_mask"
  %"list_align_val" = load i64, i64* %"list_align"
  %"list_mask_val" = load i64, i64* %"list_mask"
  %"and.2" = and i64 %"list_align_val", %"list_mask_val"
  %"cmd_list_phys" = alloca i64
  store i64 %"and.2", i64* %"cmd_list_phys"
  %"cmd_list_phys_val" = load i64, i64* %"cmd_list_phys"
  %"add.4" = add i64 %"cmd_list_phys_val", 1279
  %"fis_align" = alloca i64
  store i64 %"add.4", i64* %"fis_align"
  %"sub.6" = sub i64 0, 256
  %"fis_mask" = alloca i64
  store i64 %"sub.6", i64* %"fis_mask"
  %"fis_align_val" = load i64, i64* %"fis_align"
  %"fis_mask_val" = load i64, i64* %"fis_mask"
  %"and.3" = and i64 %"fis_align_val", %"fis_mask_val"
  %"fis_phys" = alloca i64
  store i64 %"and.3", i64* %"fis_phys"
  %"fis_phys_val" = load i64, i64* %"fis_phys"
  %"add.5" = add i64 %"fis_phys_val", 383
  %"tbl_align" = alloca i64
  store i64 %"add.5", i64* %"tbl_align"
  %"sub.7" = sub i64 0, 128
  %"tbl_mask" = alloca i64
  store i64 %"sub.7", i64* %"tbl_mask"
  %"tbl_align_val" = load i64, i64* %"tbl_align"
  %"tbl_mask_val" = load i64, i64* %"tbl_mask"
  %"and.4" = and i64 %"tbl_align_val", %"tbl_mask_val"
  %"cmd_table_phys" = alloca i64
  store i64 %"and.4", i64* %"cmd_table_phys"
  %"port_addr_val.2" = load i64, i64* %"port_addr"
  %"add.6" = add i64 %"port_addr_val.2", 24
  %"cmd_addr" = alloca i64
  store i64 %"add.6", i64* %"cmd_addr"
  %"cmd_addr_val" = load i64, i64* %"cmd_addr"
  %".47" = inttoptr i64 %"cmd_addr_val" to i32*
  %"p_cmd" = alloca i32*
  store i32* %".47", i32** %"p_cmd"
  %"p_cmd_val" = load i32*, i32** %"p_cmd"
  %".49" = load i32, i32* %"p_cmd_val"
  %".50" = zext i32 %".49" to i64
  %"cmd_val" = alloca i64
  store i64 %".50", i64* %"cmd_val"
  %"sub.8" = sub i64 0, 2
  %"mask_st" = alloca i64
  store i64 %"sub.8", i64* %"mask_st"
  %"cmd_val_val" = load i64, i64* %"cmd_val"
  %"mask_st_val" = load i64, i64* %"mask_st"
  %"and.5" = and i64 %"cmd_val_val", %"mask_st_val"
  store i64 %"and.5", i64* %"cmd_val"
  %"sub.9" = sub i64 0, 17
  %"mask_fre" = alloca i64
  store i64 %"sub.9", i64* %"mask_fre"
  %"cmd_val_val.1" = load i64, i64* %"cmd_val"
  %"mask_fre_val" = load i64, i64* %"mask_fre"
  %"and.6" = and i64 %"cmd_val_val.1", %"mask_fre_val"
  store i64 %"and.6", i64* %"cmd_val"
  %"cmd_val_val.2" = load i64, i64* %"cmd_val"
  %".56" = trunc i64 %"cmd_val_val.2" to i32
  %"p_cmd_val.1" = load i32*, i32** %"p_cmd"
  store i32 %".56", i32* %"p_cmd_val.1"
  %"spins" = alloca i64
  store i64 0, i64* %"spins"
  %"active" = alloca i64
  store i64 1, i64* %"active"
  %"cur_cmd" = alloca i64
  store i64 0, i64* %"cur_cmd"
  %"cr" = alloca i64
  store i64 0, i64* %"cr"
  %"fr" = alloca i64
  store i64 0, i64* %"fr"
  br label %"while.cond"
while.cond:
  %"active_val" = load i64, i64* %"active"
  %"eq.2" = icmp eq i64 %"active_val", 1
  br i1 %"eq.2", label %"while.body", label %"while.end"
while.body:
  %"p_cmd_val.2" = load i32*, i32** %"p_cmd"
  %".65" = load i32, i32* %"p_cmd_val.2"
  %".66" = zext i32 %".65" to i64
  store i64 %".66", i64* %"cur_cmd"
  %"cur_cmd_val" = load i64, i64* %"cur_cmd"
  %"and.7" = and i64 %"cur_cmd_val", 32768
  store i64 %"and.7", i64* %"cr"
  %"cur_cmd_val.1" = load i64, i64* %"cur_cmd"
  %"and.8" = and i64 %"cur_cmd_val.1", 16384
  store i64 %"and.8", i64* %"fr"
  %"cr_val" = load i64, i64* %"cr"
  %"eq.3" = icmp eq i64 %"cr_val", 0
  br i1 %"eq.3", label %"if.then.4", label %"if.merge.4"
while.end:
  %"port_addr_val.3" = load i64, i64* %"port_addr"
  %".79" = inttoptr i64 %"port_addr_val.3" to i32*
  %"p_clb" = alloca i32*
  store i32* %".79", i32** %"p_clb"
  %"cmd_list_phys_val.1" = load i64, i64* %"cmd_list_phys"
  %".81" = trunc i64 %"cmd_list_phys_val.1" to i32
  %"p_clb_val" = load i32*, i32** %"p_clb"
  store i32 %".81", i32* %"p_clb_val"
  %"port_addr_val.4" = load i64, i64* %"port_addr"
  %"add.8" = add i64 %"port_addr_val.4", 4
  %"clbu_addr" = alloca i64
  store i64 %"add.8", i64* %"clbu_addr"
  %"clbu_addr_val" = load i64, i64* %"clbu_addr"
  %".84" = inttoptr i64 %"clbu_addr_val" to i32*
  %"p_clbu" = alloca i32*
  store i32* %".84", i32** %"p_clbu"
  %".86" = trunc i64 0 to i32
  %"p_clbu_val" = load i32*, i32** %"p_clbu"
  store i32 %".86", i32* %"p_clbu_val"
  %"port_addr_val.5" = load i64, i64* %"port_addr"
  %"add.9" = add i64 %"port_addr_val.5", 8
  %"fb_addr" = alloca i64
  store i64 %"add.9", i64* %"fb_addr"
  %"fb_addr_val" = load i64, i64* %"fb_addr"
  %".89" = inttoptr i64 %"fb_addr_val" to i32*
  %"p_fb" = alloca i32*
  store i32* %".89", i32** %"p_fb"
  %"fis_phys_val.1" = load i64, i64* %"fis_phys"
  %".91" = trunc i64 %"fis_phys_val.1" to i32
  %"p_fb_val" = load i32*, i32** %"p_fb"
  store i32 %".91", i32* %"p_fb_val"
  %"port_addr_val.6" = load i64, i64* %"port_addr"
  %"add.10" = add i64 %"port_addr_val.6", 12
  %"fbu_addr" = alloca i64
  store i64 %"add.10", i64* %"fbu_addr"
  %"fbu_addr_val" = load i64, i64* %"fbu_addr"
  %".94" = inttoptr i64 %"fbu_addr_val" to i32*
  %"p_fbu" = alloca i32*
  store i32* %".94", i32** %"p_fbu"
  %".96" = trunc i64 0 to i32
  %"p_fbu_val" = load i32*, i32** %"p_fbu"
  store i32 %".96", i32* %"p_fbu_val"
  %"p_cmd_val.3" = load i32*, i32** %"p_cmd"
  %".98" = load i32, i32* %"p_cmd_val.3"
  %".99" = zext i32 %".98" to i64
  store i64 %".99", i64* %"cur_cmd"
  %"cur_cmd_val.2" = load i64, i64* %"cur_cmd"
  %"or" = or i64 %"cur_cmd_val.2", 16
  store i64 %"or", i64* %"cur_cmd"
  %"cur_cmd_val.3" = load i64, i64* %"cur_cmd"
  %".102" = trunc i64 %"cur_cmd_val.3" to i32
  %"p_cmd_val.4" = load i32*, i32** %"p_cmd"
  store i32 %".102", i32* %"p_cmd_val.4"
  %"port_addr_val.7" = load i64, i64* %"port_addr"
  %"add.11" = add i64 %"port_addr_val.7", 32
  %"tfd_addr" = alloca i64
  store i64 %"add.11", i64* %"tfd_addr"
  %"tfd_addr_val" = load i64, i64* %"tfd_addr"
  %".105" = inttoptr i64 %"tfd_addr_val" to i32*
  %"p_tfd" = alloca i32*
  store i32* %".105", i32** %"p_tfd"
  %"p_tfd_val" = load i32*, i32** %"p_tfd"
  %".107" = load i32, i32* %"p_tfd_val"
  %".108" = zext i32 %".107" to i64
  %"tfd_val" = alloca i64
  store i64 %".108", i64* %"tfd_val"
  %"t_spins" = alloca i64
  store i64 0, i64* %"t_spins"
  %"tfd_val_val" = load i64, i64* %"tfd_val"
  %"and.9" = and i64 %"tfd_val_val", 136
  %"busy_val" = alloca i64
  store i64 %"and.9", i64* %"busy_val"
  br label %"while.cond.1"
if.then.4:
  %"fr_val" = load i64, i64* %"fr"
  %"eq.4" = icmp eq i64 %"fr_val", 0
  br i1 %"eq.4", label %"if.then.5", label %"if.merge.5"
if.merge.4:
  %"spins_val" = load i64, i64* %"spins"
  %"add.7" = add i64 %"spins_val", 1
  store i64 %"add.7", i64* %"spins"
  %"spins_val.1" = load i64, i64* %"spins"
  %"gt" = icmp sgt i64 %"spins_val.1", 1000000
  br i1 %"gt", label %"if.then.6", label %"if.merge.6"
if.then.5:
  store i64 0, i64* %"active"
  br label %"if.merge.5"
if.merge.5:
  br label %"if.merge.4"
if.then.6:
  %"sub.10" = sub i64 0, 5
  ret i64 %"sub.10"
if.merge.6:
  br label %"while.cond"
while.cond.1:
  %"busy_val_val" = load i64, i64* %"busy_val"
  %"neq.2" = icmp ne i64 %"busy_val_val", 0
  br i1 %"neq.2", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"p_tfd_val.1" = load i32*, i32** %"p_tfd"
  %".114" = load i32, i32* %"p_tfd_val.1"
  %".115" = zext i32 %".114" to i64
  store i64 %".115", i64* %"tfd_val"
  %"tfd_val_val.1" = load i64, i64* %"tfd_val"
  %"and.10" = and i64 %"tfd_val_val.1", 136
  store i64 %"and.10", i64* %"busy_val"
  %"t_spins_val" = load i64, i64* %"t_spins"
  %"add.12" = add i64 %"t_spins_val", 1
  store i64 %"add.12", i64* %"t_spins"
  %"t_spins_val.1" = load i64, i64* %"t_spins"
  %"gt.1" = icmp sgt i64 %"t_spins_val.1", 1000000
  br i1 %"gt.1", label %"if.then.7", label %"if.merge.7"
while.end.1:
  %"p_cmd_val.5" = load i32*, i32** %"p_cmd"
  %".122" = load i32, i32* %"p_cmd_val.5"
  %".123" = zext i32 %".122" to i64
  %"cur_cmd2" = alloca i64
  store i64 %".123", i64* %"cur_cmd2"
  %"cur_cmd2_val" = load i64, i64* %"cur_cmd2"
  %"or.1" = or i64 %"cur_cmd2_val", 1
  store i64 %"or.1", i64* %"cur_cmd2"
  %"cur_cmd2_val.1" = load i64, i64* %"cur_cmd2"
  %".126" = trunc i64 %"cur_cmd2_val.1" to i32
  %"p_cmd_val.6" = load i32*, i32** %"p_cmd"
  store i32 %".126", i32* %"p_cmd_val.6"
  %"port_addr_val.8" = load i64, i64* %"port_addr"
  call void @"set_ahci_port_base"(i64 %"port_addr_val.8")
  %"cmd_list_phys_val.2" = load i64, i64* %"cmd_list_phys"
  call void @"set_ahci_cmd_list"(i64 %"cmd_list_phys_val.2")
  %"cmd_table_phys_val" = load i64, i64* %"cmd_table_phys"
  call void @"set_ahci_cmd_table"(i64 %"cmd_table_phys_val")
  call void @"set_ahci_init_flag"(i64 1)
  ret i64 1
if.then.7:
  %"sub.11" = sub i64 0, 6
  ret i64 %"sub.11"
if.merge.7:
  br label %"while.cond.1"
}

define i64 @"ahci_read"(i64 %"sector", i64 %"count", i8* %"dest_buf")
{
entry:
  %"sector.1" = alloca i64
  store i64 %"sector", i64* %"sector.1"
  %"count.1" = alloca i64
  store i64 %"count", i64* %"count.1"
  %"dest_buf.1" = alloca i8*
  store i8* %"dest_buf", i8** %"dest_buf.1"
  %".8" = call i64 @"get_ahci_init_flag"()
  %"eq" = icmp eq i64 %".8", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 10
  ret i64 %"sub"
if.merge:
  %".11" = call i64 @"get_ahci_port_base"()
  %"port_addr" = alloca i64
  store i64 %".11", i64* %"port_addr"
  %".13" = call i64 @"get_ahci_cmd_list"()
  %"cmd_list" = alloca i64
  store i64 %".13", i64* %"cmd_list"
  %".15" = call i64 @"get_ahci_cmd_table"()
  %"cmd_table" = alloca i64
  store i64 %".15", i64* %"cmd_table"
  %"port_addr_val" = load i64, i64* %"port_addr"
  %"cmd_list_val" = load i64, i64* %"cmd_list"
  %"cmd_table_val" = load i64, i64* %"cmd_table"
  %"sector_val" = load i64, i64* %"sector.1"
  %"count_val" = load i64, i64* %"count.1"
  %"dest_buf_val" = load i8*, i8** %"dest_buf.1"
  %".17" = ptrtoint i8* %"dest_buf_val" to i64
  %".18" = call i64 @"ahci_cmd_send"(i64 %"port_addr_val", i64 %"cmd_list_val", i64 %"cmd_table_val", i64 0, i64 %"sector_val", i64 %"count_val", i64 %".17")
  ret i64 %".18"
}

define i64 @"ahci_write"(i64 %"sector", i64 %"count", i8* %"src_buf")
{
entry:
  %"sector.1" = alloca i64
  store i64 %"sector", i64* %"sector.1"
  %"count.1" = alloca i64
  store i64 %"count", i64* %"count.1"
  %"src_buf.1" = alloca i8*
  store i8* %"src_buf", i8** %"src_buf.1"
  %".8" = call i64 @"get_ahci_init_flag"()
  %"eq" = icmp eq i64 %".8", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 10
  ret i64 %"sub"
if.merge:
  %".11" = call i64 @"get_ahci_port_base"()
  %"port_addr" = alloca i64
  store i64 %".11", i64* %"port_addr"
  %".13" = call i64 @"get_ahci_cmd_list"()
  %"cmd_list" = alloca i64
  store i64 %".13", i64* %"cmd_list"
  %".15" = call i64 @"get_ahci_cmd_table"()
  %"cmd_table" = alloca i64
  store i64 %".15", i64* %"cmd_table"
  %"port_addr_val" = load i64, i64* %"port_addr"
  %"cmd_list_val" = load i64, i64* %"cmd_list"
  %"cmd_table_val" = load i64, i64* %"cmd_table"
  %"sector_val" = load i64, i64* %"sector.1"
  %"count_val" = load i64, i64* %"count.1"
  %"src_buf_val" = load i8*, i8** %"src_buf.1"
  %".17" = ptrtoint i8* %"src_buf_val" to i64
  %".18" = call i64 @"ahci_cmd_send"(i64 %"port_addr_val", i64 %"cmd_list_val", i64 %"cmd_table_val", i64 1, i64 %"sector_val", i64 %"count_val", i64 %".17")
  ret i64 %".18"
}
