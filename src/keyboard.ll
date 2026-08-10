; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8 @"inb"(i16 %".1")

declare i64 @"get_hacker_space"()

declare i64 @"get_gamer_mode"()

define i64 @"get_kbd_state_addr"()
{
entry:
  ret i64 4198112
}

define i8 @"get_shift_state"()
{
entry:
  %".2" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".2", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".4" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".4", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".6" = load i8, i8* %"p_val"
  ret i8 %".6"
}

define void @"set_shift_state"(i8 %"val")
{
entry:
  %"val.1" = alloca i8
  store i8 %"val", i8* %"val.1"
  %".4" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".4", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".6", i8** %"p"
  %"val_val" = load i8, i8* %"val.1"
  %"p_val" = load i8*, i8** %"p"
  store i8 %"val_val", i8* %"p_val"
  ret void
}

define i8 @"get_caps_state"()
{
entry:
  %".2" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".2", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %"add" = add i64 %"addr_val", 1
  %"offset_addr" = alloca i64
  store i64 %"add", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".5" = inttoptr i64 %"offset_addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".5", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".7" = load i8, i8* %"p_val"
  ret i8 %".7"
}

define void @"set_caps_state"(i8 %"val")
{
entry:
  %"val.1" = alloca i8
  store i8 %"val", i8* %"val.1"
  %".4" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".4", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %"add" = add i64 %"addr_val", 1
  %"offset_addr" = alloca i64
  store i64 %"add", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".7" = inttoptr i64 %"offset_addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".7", i8** %"p"
  %"val_val" = load i8, i8* %"val.1"
  %"p_val" = load i8*, i8** %"p"
  store i8 %"val_val", i8* %"p_val"
  ret void
}

define i8 @"get_alt_state"()
{
entry:
  %".2" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".2", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %"add" = add i64 %"addr_val", 2
  %"offset_addr" = alloca i64
  store i64 %"add", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".5" = inttoptr i64 %"offset_addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".5", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".7" = load i8, i8* %"p_val"
  ret i8 %".7"
}

define void @"set_alt_state"(i8 %"val")
{
entry:
  %"val.1" = alloca i8
  store i8 %"val", i8* %"val.1"
  %".4" = call i64 @"get_kbd_state_addr"()
  %"addr" = alloca i64
  store i64 %".4", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %"add" = add i64 %"addr_val", 2
  %"offset_addr" = alloca i64
  store i64 %"add", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".7" = inttoptr i64 %"offset_addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".7", i8** %"p"
  %"val_val" = load i8, i8* %"val.1"
  %"p_val" = load i8*, i8** %"p"
  store i8 %"val_val", i8* %"p_val"
  ret void
}

define i64 @"get_active_layout_addr"()
{
entry:
  ret i64 4197632
}

define void @"define_key_bytes"(i8 %"scancode", i8 %"b0", i8 %"b1", i8 %"b2", i8 %"norm_len", i8 %"sb0", i8 %"sb1", i8 %"sb2", i8 %"shft_len")
{
entry:
  %"scancode.1" = alloca i8
  store i8 %"scancode", i8* %"scancode.1"
  %"b0.1" = alloca i8
  store i8 %"b0", i8* %"b0.1"
  %"b1.1" = alloca i8
  store i8 %"b1", i8* %"b1.1"
  %"b2.1" = alloca i8
  store i8 %"b2", i8* %"b2.1"
  %"norm_len.1" = alloca i8
  store i8 %"norm_len", i8* %"norm_len.1"
  %"sb0.1" = alloca i8
  store i8 %"sb0", i8* %"sb0.1"
  %"sb1.1" = alloca i8
  store i8 %"sb1", i8* %"sb1.1"
  %"sb2.1" = alloca i8
  store i8 %"sb2", i8* %"sb2.1"
  %"shft_len.1" = alloca i8
  store i8 %"shft_len", i8* %"shft_len.1"
  %".20" = call i64 @"get_active_layout_addr"()
  %"layout_base" = alloca i64
  store i64 %".20", i64* %"layout_base"
  %"scancode_val" = load i8, i8* %"scancode.1"
  %".22" = zext i8 %"scancode_val" to i64
  %"mul" = mul i64 %".22", 8
  %"entry_offset" = alloca i64
  store i64 %"mul", i64* %"entry_offset"
  %"layout_base_val" = load i64, i64* %"layout_base"
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add" = add i64 %"layout_base_val", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".25" = inttoptr i64 %"entry_addr_val" to i8*
  %"p_len" = alloca i8*
  store i8* %".25", i8** %"p_len"
  %"norm_len_val" = load i8, i8* %"norm_len.1"
  %"p_len_val" = load i8*, i8** %"p_len"
  store i8 %"norm_len_val", i8* %"p_len_val"
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.1" = add i64 %"entry_addr_val.1", 1
  %"offset1" = alloca i64
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".29" = inttoptr i64 %"offset1_val" to i8*
  %"p_b0" = alloca i8*
  store i8* %".29", i8** %"p_b0"
  %"b0_val" = load i8, i8* %"b0.1"
  %"p_b0_val" = load i8*, i8** %"p_b0"
  store i8 %"b0_val", i8* %"p_b0_val"
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val.2", 2
  %"offset2" = alloca i64
  store i64 %"add.2", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".33" = inttoptr i64 %"offset2_val" to i8*
  %"p_b1" = alloca i8*
  store i8* %".33", i8** %"p_b1"
  %"b1_val" = load i8, i8* %"b1.1"
  %"p_b1_val" = load i8*, i8** %"p_b1"
  store i8 %"b1_val", i8* %"p_b1_val"
  %"entry_addr_val.3" = load i64, i64* %"entry_addr"
  %"add.3" = add i64 %"entry_addr_val.3", 3
  %"offset3" = alloca i64
  store i64 %"add.3", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".37" = inttoptr i64 %"offset3_val" to i8*
  %"p_b2" = alloca i8*
  store i8* %".37", i8** %"p_b2"
  %"b2_val" = load i8, i8* %"b2.1"
  %"p_b2_val" = load i8*, i8** %"p_b2"
  store i8 %"b2_val", i8* %"p_b2_val"
  %"entry_addr_val.4" = load i64, i64* %"entry_addr"
  %"add.4" = add i64 %"entry_addr_val.4", 4
  %"offset4" = alloca i64
  store i64 %"add.4", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".41" = inttoptr i64 %"offset4_val" to i8*
  %"p_slen" = alloca i8*
  store i8* %".41", i8** %"p_slen"
  %"shft_len_val" = load i8, i8* %"shft_len.1"
  %"p_slen_val" = load i8*, i8** %"p_slen"
  store i8 %"shft_len_val", i8* %"p_slen_val"
  %"entry_addr_val.5" = load i64, i64* %"entry_addr"
  %"add.5" = add i64 %"entry_addr_val.5", 5
  %"offset5" = alloca i64
  store i64 %"add.5", i64* %"offset5"
  %"offset5_val" = load i64, i64* %"offset5"
  %".45" = inttoptr i64 %"offset5_val" to i8*
  %"p_sb0" = alloca i8*
  store i8* %".45", i8** %"p_sb0"
  %"sb0_val" = load i8, i8* %"sb0.1"
  %"p_sb0_val" = load i8*, i8** %"p_sb0"
  store i8 %"sb0_val", i8* %"p_sb0_val"
  %"entry_addr_val.6" = load i64, i64* %"entry_addr"
  %"add.6" = add i64 %"entry_addr_val.6", 6
  %"offset6" = alloca i64
  store i64 %"add.6", i64* %"offset6"
  %"offset6_val" = load i64, i64* %"offset6"
  %".49" = inttoptr i64 %"offset6_val" to i8*
  %"p_sb1" = alloca i8*
  store i8* %".49", i8** %"p_sb1"
  %"sb1_val" = load i8, i8* %"sb1.1"
  %"p_sb1_val" = load i8*, i8** %"p_sb1"
  store i8 %"sb1_val", i8* %"p_sb1_val"
  %"entry_addr_val.7" = load i64, i64* %"entry_addr"
  %"add.7" = add i64 %"entry_addr_val.7", 7
  %"offset7" = alloca i64
  store i64 %"add.7", i64* %"offset7"
  %"offset7_val" = load i64, i64* %"offset7"
  %".53" = inttoptr i64 %"offset7_val" to i8*
  %"p_sb2" = alloca i8*
  store i8* %".53", i8** %"p_sb2"
  %"sb2_val" = load i8, i8* %"sb2.1"
  %"p_sb2_val" = load i8*, i8** %"p_sb2"
  store i8 %"sb2_val", i8* %"p_sb2_val"
  ret void
}

define void @"init_keyboard"()
{
entry:
  %".2" = trunc i64 0 to i8
  call void @"set_shift_state"(i8 %".2")
  %".4" = trunc i64 0 to i8
  call void @"set_caps_state"(i8 %".4")
  %".6" = call i64 @"get_active_layout_addr"()
  %"layout_base" = alloca i64
  store i64 %".6", i64* %"layout_base"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"cell_addr" = alloca i64
  store i64 0, i64* %"cell_addr"
  %".10" = inttoptr i64 0 to i8*
  %"p_cell" = alloca i8*
  store i8* %".10", i8** %"p_cell"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 1024
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"layout_base_val" = load i64, i64* %"layout_base"
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %"layout_base_val", %"i_val.1"
  store i64 %"add", i64* %"cell_addr"
  %"cell_addr_val" = load i64, i64* %"cell_addr"
  %".15" = inttoptr i64 %"cell_addr_val" to i8*
  store i8* %".15", i8** %"p_cell"
  %".17" = trunc i64 0 to i8
  %"p_cell_val" = load i8*, i8** %"p_cell"
  store i8 %".17", i8* %"p_cell_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.2", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
while.end:
  %".21" = trunc i64 57 to i8
  %".22" = trunc i64 32 to i8
  %".23" = trunc i64 0 to i8
  %".24" = trunc i64 0 to i8
  %".25" = trunc i64 1 to i8
  %".26" = trunc i64 32 to i8
  %".27" = trunc i64 0 to i8
  %".28" = trunc i64 0 to i8
  %".29" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".21", i8 %".22", i8 %".23", i8 %".24", i8 %".25", i8 %".26", i8 %".27", i8 %".28", i8 %".29")
  %".31" = trunc i64 28 to i8
  %".32" = trunc i64 10 to i8
  %".33" = trunc i64 0 to i8
  %".34" = trunc i64 0 to i8
  %".35" = trunc i64 1 to i8
  %".36" = trunc i64 10 to i8
  %".37" = trunc i64 0 to i8
  %".38" = trunc i64 0 to i8
  %".39" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".31", i8 %".32", i8 %".33", i8 %".34", i8 %".35", i8 %".36", i8 %".37", i8 %".38", i8 %".39")
  %".41" = trunc i64 14 to i8
  %".42" = trunc i64 8 to i8
  %".43" = trunc i64 0 to i8
  %".44" = trunc i64 0 to i8
  %".45" = trunc i64 1 to i8
  %".46" = trunc i64 8 to i8
  %".47" = trunc i64 0 to i8
  %".48" = trunc i64 0 to i8
  %".49" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".41", i8 %".42", i8 %".43", i8 %".44", i8 %".45", i8 %".46", i8 %".47", i8 %".48", i8 %".49")
  %".51" = trunc i64 2 to i8
  %".52" = trunc i64 49 to i8
  %".53" = trunc i64 0 to i8
  %".54" = trunc i64 0 to i8
  %".55" = trunc i64 1 to i8
  %".56" = trunc i64 33 to i8
  %".57" = trunc i64 0 to i8
  %".58" = trunc i64 0 to i8
  %".59" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".51", i8 %".52", i8 %".53", i8 %".54", i8 %".55", i8 %".56", i8 %".57", i8 %".58", i8 %".59")
  %".61" = trunc i64 3 to i8
  %".62" = trunc i64 50 to i8
  %".63" = trunc i64 0 to i8
  %".64" = trunc i64 0 to i8
  %".65" = trunc i64 1 to i8
  %".66" = trunc i64 64 to i8
  %".67" = trunc i64 0 to i8
  %".68" = trunc i64 0 to i8
  %".69" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".61", i8 %".62", i8 %".63", i8 %".64", i8 %".65", i8 %".66", i8 %".67", i8 %".68", i8 %".69")
  %".71" = trunc i64 4 to i8
  %".72" = trunc i64 51 to i8
  %".73" = trunc i64 0 to i8
  %".74" = trunc i64 0 to i8
  %".75" = trunc i64 1 to i8
  %".76" = trunc i64 35 to i8
  %".77" = trunc i64 0 to i8
  %".78" = trunc i64 0 to i8
  %".79" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".71", i8 %".72", i8 %".73", i8 %".74", i8 %".75", i8 %".76", i8 %".77", i8 %".78", i8 %".79")
  %".81" = trunc i64 5 to i8
  %".82" = trunc i64 52 to i8
  %".83" = trunc i64 0 to i8
  %".84" = trunc i64 0 to i8
  %".85" = trunc i64 1 to i8
  %".86" = trunc i64 36 to i8
  %".87" = trunc i64 0 to i8
  %".88" = trunc i64 0 to i8
  %".89" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".81", i8 %".82", i8 %".83", i8 %".84", i8 %".85", i8 %".86", i8 %".87", i8 %".88", i8 %".89")
  %".91" = trunc i64 6 to i8
  %".92" = trunc i64 53 to i8
  %".93" = trunc i64 0 to i8
  %".94" = trunc i64 0 to i8
  %".95" = trunc i64 1 to i8
  %".96" = trunc i64 37 to i8
  %".97" = trunc i64 0 to i8
  %".98" = trunc i64 0 to i8
  %".99" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".91", i8 %".92", i8 %".93", i8 %".94", i8 %".95", i8 %".96", i8 %".97", i8 %".98", i8 %".99")
  %".101" = trunc i64 7 to i8
  %".102" = trunc i64 54 to i8
  %".103" = trunc i64 0 to i8
  %".104" = trunc i64 0 to i8
  %".105" = trunc i64 1 to i8
  %".106" = trunc i64 94 to i8
  %".107" = trunc i64 0 to i8
  %".108" = trunc i64 0 to i8
  %".109" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".101", i8 %".102", i8 %".103", i8 %".104", i8 %".105", i8 %".106", i8 %".107", i8 %".108", i8 %".109")
  %".111" = trunc i64 8 to i8
  %".112" = trunc i64 55 to i8
  %".113" = trunc i64 0 to i8
  %".114" = trunc i64 0 to i8
  %".115" = trunc i64 1 to i8
  %".116" = trunc i64 38 to i8
  %".117" = trunc i64 0 to i8
  %".118" = trunc i64 0 to i8
  %".119" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".111", i8 %".112", i8 %".113", i8 %".114", i8 %".115", i8 %".116", i8 %".117", i8 %".118", i8 %".119")
  %".121" = trunc i64 9 to i8
  %".122" = trunc i64 56 to i8
  %".123" = trunc i64 0 to i8
  %".124" = trunc i64 0 to i8
  %".125" = trunc i64 1 to i8
  %".126" = trunc i64 42 to i8
  %".127" = trunc i64 0 to i8
  %".128" = trunc i64 0 to i8
  %".129" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".121", i8 %".122", i8 %".123", i8 %".124", i8 %".125", i8 %".126", i8 %".127", i8 %".128", i8 %".129")
  %".131" = trunc i64 10 to i8
  %".132" = trunc i64 57 to i8
  %".133" = trunc i64 0 to i8
  %".134" = trunc i64 0 to i8
  %".135" = trunc i64 1 to i8
  %".136" = trunc i64 40 to i8
  %".137" = trunc i64 0 to i8
  %".138" = trunc i64 0 to i8
  %".139" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".131", i8 %".132", i8 %".133", i8 %".134", i8 %".135", i8 %".136", i8 %".137", i8 %".138", i8 %".139")
  %".141" = trunc i64 11 to i8
  %".142" = trunc i64 48 to i8
  %".143" = trunc i64 0 to i8
  %".144" = trunc i64 0 to i8
  %".145" = trunc i64 1 to i8
  %".146" = trunc i64 41 to i8
  %".147" = trunc i64 0 to i8
  %".148" = trunc i64 0 to i8
  %".149" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".141", i8 %".142", i8 %".143", i8 %".144", i8 %".145", i8 %".146", i8 %".147", i8 %".148", i8 %".149")
  %".151" = trunc i64 16 to i8
  %".152" = trunc i64 113 to i8
  %".153" = trunc i64 0 to i8
  %".154" = trunc i64 0 to i8
  %".155" = trunc i64 1 to i8
  %".156" = trunc i64 81 to i8
  %".157" = trunc i64 0 to i8
  %".158" = trunc i64 0 to i8
  %".159" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".151", i8 %".152", i8 %".153", i8 %".154", i8 %".155", i8 %".156", i8 %".157", i8 %".158", i8 %".159")
  %".161" = trunc i64 17 to i8
  %".162" = trunc i64 119 to i8
  %".163" = trunc i64 0 to i8
  %".164" = trunc i64 0 to i8
  %".165" = trunc i64 1 to i8
  %".166" = trunc i64 87 to i8
  %".167" = trunc i64 0 to i8
  %".168" = trunc i64 0 to i8
  %".169" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".161", i8 %".162", i8 %".163", i8 %".164", i8 %".165", i8 %".166", i8 %".167", i8 %".168", i8 %".169")
  %".171" = trunc i64 18 to i8
  %".172" = trunc i64 101 to i8
  %".173" = trunc i64 0 to i8
  %".174" = trunc i64 0 to i8
  %".175" = trunc i64 1 to i8
  %".176" = trunc i64 69 to i8
  %".177" = trunc i64 0 to i8
  %".178" = trunc i64 0 to i8
  %".179" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".171", i8 %".172", i8 %".173", i8 %".174", i8 %".175", i8 %".176", i8 %".177", i8 %".178", i8 %".179")
  %".181" = trunc i64 19 to i8
  %".182" = trunc i64 114 to i8
  %".183" = trunc i64 0 to i8
  %".184" = trunc i64 0 to i8
  %".185" = trunc i64 1 to i8
  %".186" = trunc i64 82 to i8
  %".187" = trunc i64 0 to i8
  %".188" = trunc i64 0 to i8
  %".189" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".181", i8 %".182", i8 %".183", i8 %".184", i8 %".185", i8 %".186", i8 %".187", i8 %".188", i8 %".189")
  %".191" = trunc i64 20 to i8
  %".192" = trunc i64 116 to i8
  %".193" = trunc i64 0 to i8
  %".194" = trunc i64 0 to i8
  %".195" = trunc i64 1 to i8
  %".196" = trunc i64 84 to i8
  %".197" = trunc i64 0 to i8
  %".198" = trunc i64 0 to i8
  %".199" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".191", i8 %".192", i8 %".193", i8 %".194", i8 %".195", i8 %".196", i8 %".197", i8 %".198", i8 %".199")
  %".201" = trunc i64 21 to i8
  %".202" = trunc i64 121 to i8
  %".203" = trunc i64 0 to i8
  %".204" = trunc i64 0 to i8
  %".205" = trunc i64 1 to i8
  %".206" = trunc i64 89 to i8
  %".207" = trunc i64 0 to i8
  %".208" = trunc i64 0 to i8
  %".209" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".201", i8 %".202", i8 %".203", i8 %".204", i8 %".205", i8 %".206", i8 %".207", i8 %".208", i8 %".209")
  %".211" = trunc i64 22 to i8
  %".212" = trunc i64 117 to i8
  %".213" = trunc i64 0 to i8
  %".214" = trunc i64 0 to i8
  %".215" = trunc i64 1 to i8
  %".216" = trunc i64 85 to i8
  %".217" = trunc i64 0 to i8
  %".218" = trunc i64 0 to i8
  %".219" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".211", i8 %".212", i8 %".213", i8 %".214", i8 %".215", i8 %".216", i8 %".217", i8 %".218", i8 %".219")
  %".221" = trunc i64 23 to i8
  %".222" = trunc i64 105 to i8
  %".223" = trunc i64 0 to i8
  %".224" = trunc i64 0 to i8
  %".225" = trunc i64 1 to i8
  %".226" = trunc i64 73 to i8
  %".227" = trunc i64 0 to i8
  %".228" = trunc i64 0 to i8
  %".229" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".221", i8 %".222", i8 %".223", i8 %".224", i8 %".225", i8 %".226", i8 %".227", i8 %".228", i8 %".229")
  %".231" = trunc i64 24 to i8
  %".232" = trunc i64 111 to i8
  %".233" = trunc i64 0 to i8
  %".234" = trunc i64 0 to i8
  %".235" = trunc i64 1 to i8
  %".236" = trunc i64 79 to i8
  %".237" = trunc i64 0 to i8
  %".238" = trunc i64 0 to i8
  %".239" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".231", i8 %".232", i8 %".233", i8 %".234", i8 %".235", i8 %".236", i8 %".237", i8 %".238", i8 %".239")
  %".241" = trunc i64 25 to i8
  %".242" = trunc i64 112 to i8
  %".243" = trunc i64 0 to i8
  %".244" = trunc i64 0 to i8
  %".245" = trunc i64 1 to i8
  %".246" = trunc i64 80 to i8
  %".247" = trunc i64 0 to i8
  %".248" = trunc i64 0 to i8
  %".249" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".241", i8 %".242", i8 %".243", i8 %".244", i8 %".245", i8 %".246", i8 %".247", i8 %".248", i8 %".249")
  %".251" = trunc i64 30 to i8
  %".252" = trunc i64 97 to i8
  %".253" = trunc i64 0 to i8
  %".254" = trunc i64 0 to i8
  %".255" = trunc i64 1 to i8
  %".256" = trunc i64 65 to i8
  %".257" = trunc i64 0 to i8
  %".258" = trunc i64 0 to i8
  %".259" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".251", i8 %".252", i8 %".253", i8 %".254", i8 %".255", i8 %".256", i8 %".257", i8 %".258", i8 %".259")
  %".261" = trunc i64 31 to i8
  %".262" = trunc i64 115 to i8
  %".263" = trunc i64 0 to i8
  %".264" = trunc i64 0 to i8
  %".265" = trunc i64 1 to i8
  %".266" = trunc i64 83 to i8
  %".267" = trunc i64 0 to i8
  %".268" = trunc i64 0 to i8
  %".269" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".261", i8 %".262", i8 %".263", i8 %".264", i8 %".265", i8 %".266", i8 %".267", i8 %".268", i8 %".269")
  %".271" = trunc i64 32 to i8
  %".272" = trunc i64 100 to i8
  %".273" = trunc i64 0 to i8
  %".274" = trunc i64 0 to i8
  %".275" = trunc i64 1 to i8
  %".276" = trunc i64 68 to i8
  %".277" = trunc i64 0 to i8
  %".278" = trunc i64 0 to i8
  %".279" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".271", i8 %".272", i8 %".273", i8 %".274", i8 %".275", i8 %".276", i8 %".277", i8 %".278", i8 %".279")
  %".281" = trunc i64 33 to i8
  %".282" = trunc i64 102 to i8
  %".283" = trunc i64 0 to i8
  %".284" = trunc i64 0 to i8
  %".285" = trunc i64 1 to i8
  %".286" = trunc i64 70 to i8
  %".287" = trunc i64 0 to i8
  %".288" = trunc i64 0 to i8
  %".289" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".281", i8 %".282", i8 %".283", i8 %".284", i8 %".285", i8 %".286", i8 %".287", i8 %".288", i8 %".289")
  %".291" = trunc i64 34 to i8
  %".292" = trunc i64 103 to i8
  %".293" = trunc i64 0 to i8
  %".294" = trunc i64 0 to i8
  %".295" = trunc i64 1 to i8
  %".296" = trunc i64 71 to i8
  %".297" = trunc i64 0 to i8
  %".298" = trunc i64 0 to i8
  %".299" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".291", i8 %".292", i8 %".293", i8 %".294", i8 %".295", i8 %".296", i8 %".297", i8 %".298", i8 %".299")
  %".301" = trunc i64 35 to i8
  %".302" = trunc i64 104 to i8
  %".303" = trunc i64 0 to i8
  %".304" = trunc i64 0 to i8
  %".305" = trunc i64 1 to i8
  %".306" = trunc i64 72 to i8
  %".307" = trunc i64 0 to i8
  %".308" = trunc i64 0 to i8
  %".309" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".301", i8 %".302", i8 %".303", i8 %".304", i8 %".305", i8 %".306", i8 %".307", i8 %".308", i8 %".309")
  %".311" = trunc i64 36 to i8
  %".312" = trunc i64 106 to i8
  %".313" = trunc i64 0 to i8
  %".314" = trunc i64 0 to i8
  %".315" = trunc i64 1 to i8
  %".316" = trunc i64 74 to i8
  %".317" = trunc i64 0 to i8
  %".318" = trunc i64 0 to i8
  %".319" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".311", i8 %".312", i8 %".313", i8 %".314", i8 %".315", i8 %".316", i8 %".317", i8 %".318", i8 %".319")
  %".321" = trunc i64 37 to i8
  %".322" = trunc i64 107 to i8
  %".323" = trunc i64 0 to i8
  %".324" = trunc i64 0 to i8
  %".325" = trunc i64 1 to i8
  %".326" = trunc i64 75 to i8
  %".327" = trunc i64 0 to i8
  %".328" = trunc i64 0 to i8
  %".329" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".321", i8 %".322", i8 %".323", i8 %".324", i8 %".325", i8 %".326", i8 %".327", i8 %".328", i8 %".329")
  %".331" = trunc i64 38 to i8
  %".332" = trunc i64 108 to i8
  %".333" = trunc i64 0 to i8
  %".334" = trunc i64 0 to i8
  %".335" = trunc i64 1 to i8
  %".336" = trunc i64 76 to i8
  %".337" = trunc i64 0 to i8
  %".338" = trunc i64 0 to i8
  %".339" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".331", i8 %".332", i8 %".333", i8 %".334", i8 %".335", i8 %".336", i8 %".337", i8 %".338", i8 %".339")
  %".341" = trunc i64 44 to i8
  %".342" = trunc i64 122 to i8
  %".343" = trunc i64 0 to i8
  %".344" = trunc i64 0 to i8
  %".345" = trunc i64 1 to i8
  %".346" = trunc i64 90 to i8
  %".347" = trunc i64 0 to i8
  %".348" = trunc i64 0 to i8
  %".349" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".341", i8 %".342", i8 %".343", i8 %".344", i8 %".345", i8 %".346", i8 %".347", i8 %".348", i8 %".349")
  %".351" = trunc i64 45 to i8
  %".352" = trunc i64 120 to i8
  %".353" = trunc i64 0 to i8
  %".354" = trunc i64 0 to i8
  %".355" = trunc i64 1 to i8
  %".356" = trunc i64 88 to i8
  %".357" = trunc i64 0 to i8
  %".358" = trunc i64 0 to i8
  %".359" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".351", i8 %".352", i8 %".353", i8 %".354", i8 %".355", i8 %".356", i8 %".357", i8 %".358", i8 %".359")
  %".361" = trunc i64 46 to i8
  %".362" = trunc i64 99 to i8
  %".363" = trunc i64 0 to i8
  %".364" = trunc i64 0 to i8
  %".365" = trunc i64 1 to i8
  %".366" = trunc i64 67 to i8
  %".367" = trunc i64 0 to i8
  %".368" = trunc i64 0 to i8
  %".369" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".361", i8 %".362", i8 %".363", i8 %".364", i8 %".365", i8 %".366", i8 %".367", i8 %".368", i8 %".369")
  %".371" = trunc i64 47 to i8
  %".372" = trunc i64 118 to i8
  %".373" = trunc i64 0 to i8
  %".374" = trunc i64 0 to i8
  %".375" = trunc i64 1 to i8
  %".376" = trunc i64 86 to i8
  %".377" = trunc i64 0 to i8
  %".378" = trunc i64 0 to i8
  %".379" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".371", i8 %".372", i8 %".373", i8 %".374", i8 %".375", i8 %".376", i8 %".377", i8 %".378", i8 %".379")
  %".381" = trunc i64 48 to i8
  %".382" = trunc i64 98 to i8
  %".383" = trunc i64 0 to i8
  %".384" = trunc i64 0 to i8
  %".385" = trunc i64 1 to i8
  %".386" = trunc i64 66 to i8
  %".387" = trunc i64 0 to i8
  %".388" = trunc i64 0 to i8
  %".389" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".381", i8 %".382", i8 %".383", i8 %".384", i8 %".385", i8 %".386", i8 %".387", i8 %".388", i8 %".389")
  %".391" = trunc i64 49 to i8
  %".392" = trunc i64 110 to i8
  %".393" = trunc i64 0 to i8
  %".394" = trunc i64 0 to i8
  %".395" = trunc i64 1 to i8
  %".396" = trunc i64 78 to i8
  %".397" = trunc i64 0 to i8
  %".398" = trunc i64 0 to i8
  %".399" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".391", i8 %".392", i8 %".393", i8 %".394", i8 %".395", i8 %".396", i8 %".397", i8 %".398", i8 %".399")
  %".401" = trunc i64 50 to i8
  %".402" = trunc i64 109 to i8
  %".403" = trunc i64 0 to i8
  %".404" = trunc i64 0 to i8
  %".405" = trunc i64 1 to i8
  %".406" = trunc i64 77 to i8
  %".407" = trunc i64 0 to i8
  %".408" = trunc i64 0 to i8
  %".409" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".401", i8 %".402", i8 %".403", i8 %".404", i8 %".405", i8 %".406", i8 %".407", i8 %".408", i8 %".409")
  %".411" = trunc i64 12 to i8
  %".412" = trunc i64 45 to i8
  %".413" = trunc i64 0 to i8
  %".414" = trunc i64 0 to i8
  %".415" = trunc i64 1 to i8
  %".416" = trunc i64 95 to i8
  %".417" = trunc i64 0 to i8
  %".418" = trunc i64 0 to i8
  %".419" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".411", i8 %".412", i8 %".413", i8 %".414", i8 %".415", i8 %".416", i8 %".417", i8 %".418", i8 %".419")
  %".421" = trunc i64 13 to i8
  %".422" = trunc i64 61 to i8
  %".423" = trunc i64 0 to i8
  %".424" = trunc i64 0 to i8
  %".425" = trunc i64 1 to i8
  %".426" = trunc i64 43 to i8
  %".427" = trunc i64 0 to i8
  %".428" = trunc i64 0 to i8
  %".429" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".421", i8 %".422", i8 %".423", i8 %".424", i8 %".425", i8 %".426", i8 %".427", i8 %".428", i8 %".429")
  %".431" = trunc i64 26 to i8
  %".432" = trunc i64 91 to i8
  %".433" = trunc i64 0 to i8
  %".434" = trunc i64 0 to i8
  %".435" = trunc i64 1 to i8
  %".436" = trunc i64 123 to i8
  %".437" = trunc i64 0 to i8
  %".438" = trunc i64 0 to i8
  %".439" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".431", i8 %".432", i8 %".433", i8 %".434", i8 %".435", i8 %".436", i8 %".437", i8 %".438", i8 %".439")
  %".441" = trunc i64 27 to i8
  %".442" = trunc i64 93 to i8
  %".443" = trunc i64 0 to i8
  %".444" = trunc i64 0 to i8
  %".445" = trunc i64 1 to i8
  %".446" = trunc i64 125 to i8
  %".447" = trunc i64 0 to i8
  %".448" = trunc i64 0 to i8
  %".449" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".441", i8 %".442", i8 %".443", i8 %".444", i8 %".445", i8 %".446", i8 %".447", i8 %".448", i8 %".449")
  %".451" = trunc i64 39 to i8
  %".452" = trunc i64 59 to i8
  %".453" = trunc i64 0 to i8
  %".454" = trunc i64 0 to i8
  %".455" = trunc i64 1 to i8
  %".456" = trunc i64 58 to i8
  %".457" = trunc i64 0 to i8
  %".458" = trunc i64 0 to i8
  %".459" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".451", i8 %".452", i8 %".453", i8 %".454", i8 %".455", i8 %".456", i8 %".457", i8 %".458", i8 %".459")
  %".461" = trunc i64 40 to i8
  %".462" = trunc i64 39 to i8
  %".463" = trunc i64 0 to i8
  %".464" = trunc i64 0 to i8
  %".465" = trunc i64 1 to i8
  %".466" = trunc i64 34 to i8
  %".467" = trunc i64 0 to i8
  %".468" = trunc i64 0 to i8
  %".469" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".461", i8 %".462", i8 %".463", i8 %".464", i8 %".465", i8 %".466", i8 %".467", i8 %".468", i8 %".469")
  %".471" = trunc i64 41 to i8
  %".472" = trunc i64 96 to i8
  %".473" = trunc i64 0 to i8
  %".474" = trunc i64 0 to i8
  %".475" = trunc i64 1 to i8
  %".476" = trunc i64 126 to i8
  %".477" = trunc i64 0 to i8
  %".478" = trunc i64 0 to i8
  %".479" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".471", i8 %".472", i8 %".473", i8 %".474", i8 %".475", i8 %".476", i8 %".477", i8 %".478", i8 %".479")
  %".481" = trunc i64 43 to i8
  %".482" = trunc i64 92 to i8
  %".483" = trunc i64 0 to i8
  %".484" = trunc i64 0 to i8
  %".485" = trunc i64 1 to i8
  %".486" = trunc i64 124 to i8
  %".487" = trunc i64 0 to i8
  %".488" = trunc i64 0 to i8
  %".489" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".481", i8 %".482", i8 %".483", i8 %".484", i8 %".485", i8 %".486", i8 %".487", i8 %".488", i8 %".489")
  %".491" = trunc i64 51 to i8
  %".492" = trunc i64 44 to i8
  %".493" = trunc i64 0 to i8
  %".494" = trunc i64 0 to i8
  %".495" = trunc i64 1 to i8
  %".496" = trunc i64 60 to i8
  %".497" = trunc i64 0 to i8
  %".498" = trunc i64 0 to i8
  %".499" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".491", i8 %".492", i8 %".493", i8 %".494", i8 %".495", i8 %".496", i8 %".497", i8 %".498", i8 %".499")
  %".501" = trunc i64 52 to i8
  %".502" = trunc i64 46 to i8
  %".503" = trunc i64 0 to i8
  %".504" = trunc i64 0 to i8
  %".505" = trunc i64 1 to i8
  %".506" = trunc i64 62 to i8
  %".507" = trunc i64 0 to i8
  %".508" = trunc i64 0 to i8
  %".509" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".501", i8 %".502", i8 %".503", i8 %".504", i8 %".505", i8 %".506", i8 %".507", i8 %".508", i8 %".509")
  %".511" = trunc i64 53 to i8
  %".512" = trunc i64 47 to i8
  %".513" = trunc i64 0 to i8
  %".514" = trunc i64 0 to i8
  %".515" = trunc i64 1 to i8
  %".516" = trunc i64 63 to i8
  %".517" = trunc i64 0 to i8
  %".518" = trunc i64 0 to i8
  %".519" = trunc i64 1 to i8
  call void @"define_key_bytes"(i8 %".511", i8 %".512", i8 %".513", i8 %".514", i8 %".515", i8 %".516", i8 %".517", i8 %".518", i8 %".519")
  ret void
}

define i64 @"scancode_to_utf8"(i8 %"scancode", i8* %"dest")
{
entry:
  %"scancode.1" = alloca i8
  store i8 %"scancode", i8* %"scancode.1"
  %"dest.1" = alloca i8*
  store i8* %"dest", i8** %"dest.1"
  %"scancode_val" = load i8, i8* %"scancode.1"
  %".6" = zext i8 %"scancode_val" to i64
  %"sc_int" = alloca i64
  store i64 %".6", i64* %"sc_int"
  %"sc_int_val" = load i64, i64* %"sc_int"
  %"shr" = ashr i64 %"sc_int_val", 7
  %"is_release" = alloca i64
  store i64 %"shr", i64* %"is_release"
  %"sc_int_val.1" = load i64, i64* %"sc_int"
  %"and" = and i64 %"sc_int_val.1", 127
  %"key" = alloca i64
  store i64 %"and", i64* %"key"
  %"dest_val" = load i8*, i8** %"dest.1"
  %"p_dest" = alloca i8*
  store i8* %"dest_val", i8** %"p_dest"
  %"key_val" = load i64, i64* %"key"
  %"eq" = icmp eq i64 %"key_val", 42
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"is_release_val" = load i64, i64* %"is_release"
  %"eq.1" = icmp eq i64 %"is_release_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.else"
if.merge:
  %"key_val.1" = load i64, i64* %"key"
  %"eq.2" = icmp eq i64 %"key_val.1", 54
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
if.then.1:
  %".13" = trunc i64 1 to i8
  call void @"set_shift_state"(i8 %".13")
  br label %"if.merge.1"
if.merge.1:
  ret i64 0
if.else:
  %".16" = trunc i64 0 to i8
  call void @"set_shift_state"(i8 %".16")
  br label %"if.merge.1"
if.then.2:
  %"is_release_val.1" = load i64, i64* %"is_release"
  %"eq.3" = icmp eq i64 %"is_release_val.1", 0
  br i1 %"eq.3", label %"if.then.3", label %"if.else.1"
if.merge.2:
  %"key_val.2" = load i64, i64* %"key"
  %"eq.4" = icmp eq i64 %"key_val.2", 58
  br i1 %"eq.4", label %"if.then.4", label %"if.merge.4"
if.then.3:
  %".22" = trunc i64 1 to i8
  call void @"set_shift_state"(i8 %".22")
  br label %"if.merge.3"
if.merge.3:
  ret i64 0
if.else.1:
  %".25" = trunc i64 0 to i8
  call void @"set_shift_state"(i8 %".25")
  br label %"if.merge.3"
if.then.4:
  %"is_release_val.2" = load i64, i64* %"is_release"
  %"eq.5" = icmp eq i64 %"is_release_val.2", 0
  br i1 %"eq.5", label %"if.then.5", label %"if.merge.5"
if.merge.4:
  %"key_val.3" = load i64, i64* %"key"
  %"eq.7" = icmp eq i64 %"key_val.3", 56
  br i1 %"eq.7", label %"if.then.7", label %"if.merge.7"
if.then.5:
  %".31" = call i8 @"get_caps_state"()
  %"current_caps" = alloca i8
  store i8 %".31", i8* %"current_caps"
  %"current_caps_val" = load i8, i8* %"current_caps"
  %".33" = trunc i64 0 to i8
  %"eq.6" = icmp eq i8 %"current_caps_val", %".33"
  br i1 %"eq.6", label %"if.then.6", label %"if.else.2"
if.merge.5:
  ret i64 0
if.then.6:
  %".35" = trunc i64 1 to i8
  call void @"set_caps_state"(i8 %".35")
  br label %"if.merge.6"
if.merge.6:
  br label %"if.merge.5"
if.else.2:
  %".38" = trunc i64 0 to i8
  call void @"set_caps_state"(i8 %".38")
  br label %"if.merge.6"
if.then.7:
  %"is_release_val.3" = load i64, i64* %"is_release"
  %"eq.8" = icmp eq i64 %"is_release_val.3", 0
  br i1 %"eq.8", label %"if.then.8", label %"if.else.3"
if.merge.7:
  %"is_release_val.4" = load i64, i64* %"is_release"
  %"eq.9" = icmp eq i64 %"is_release_val.4", 1
  br i1 %"eq.9", label %"if.then.9", label %"if.merge.9"
if.then.8:
  %".45" = trunc i64 1 to i8
  call void @"set_alt_state"(i8 %".45")
  br label %"if.merge.8"
if.merge.8:
  ret i64 0
if.else.3:
  %".48" = trunc i64 0 to i8
  call void @"set_alt_state"(i8 %".48")
  br label %"if.merge.8"
if.then.9:
  ret i64 0
if.merge.9:
  %".54" = call i8 @"get_shift_state"()
  %"shift" = alloca i8
  store i8 %".54", i8* %"shift"
  %".56" = call i8 @"get_caps_state"()
  %"caps" = alloca i8
  store i8 %".56", i8* %"caps"
  %".58" = trunc i64 0 to i8
  %"shift_active" = alloca i8
  store i8 %".58", i8* %"shift_active"
  %"shift_val" = load i8, i8* %"shift"
  %".60" = trunc i64 1 to i8
  %"eq.10" = icmp eq i8 %"shift_val", %".60"
  br i1 %"eq.10", label %"if.then.10", label %"if.merge.10"
if.then.10:
  %"caps_val" = load i8, i8* %"caps"
  %".62" = trunc i64 0 to i8
  %"eq.11" = icmp eq i8 %"caps_val", %".62"
  br i1 %"eq.11", label %"if.then.11", label %"if.merge.11"
if.merge.10:
  %"shift_val.1" = load i8, i8* %"shift"
  %".68" = trunc i64 0 to i8
  %"eq.12" = icmp eq i8 %"shift_val.1", %".68"
  br i1 %"eq.12", label %"if.then.12", label %"if.merge.12"
if.then.11:
  %".64" = trunc i64 1 to i8
  store i8 %".64", i8* %"shift_active"
  br label %"if.merge.11"
if.merge.11:
  br label %"if.merge.10"
if.then.12:
  %"caps_val.1" = load i8, i8* %"caps"
  %".70" = trunc i64 1 to i8
  %"eq.13" = icmp eq i8 %"caps_val.1", %".70"
  br i1 %"eq.13", label %"if.then.13", label %"if.merge.13"
if.merge.12:
  %".76" = call i64 @"get_active_layout_addr"()
  %"layout_base" = alloca i64
  store i64 %".76", i64* %"layout_base"
  %"key_val.4" = load i64, i64* %"key"
  %"mul" = mul i64 %"key_val.4", 8
  %"entry_offset" = alloca i64
  store i64 %"mul", i64* %"entry_offset"
  %"layout_base_val" = load i64, i64* %"layout_base"
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add" = add i64 %"layout_base_val", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %"len_addr" = alloca i64
  store i64 %"entry_addr_val", i64* %"len_addr"
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.1" = add i64 %"entry_addr_val.1", 1
  %"data_addr" = alloca i64
  store i64 %"add.1", i64* %"data_addr"
  %"shift_active_val" = load i8, i8* %"shift_active"
  %".82" = trunc i64 1 to i8
  %"eq.14" = icmp eq i8 %"shift_active_val", %".82"
  br i1 %"eq.14", label %"if.then.14", label %"if.merge.14"
if.then.13:
  %".72" = trunc i64 1 to i8
  store i8 %".72", i8* %"shift_active"
  br label %"if.merge.13"
if.merge.13:
  br label %"if.merge.12"
if.then.14:
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val.2", 4
  store i64 %"add.2", i64* %"len_addr"
  %"entry_addr_val.3" = load i64, i64* %"entry_addr"
  %"add.3" = add i64 %"entry_addr_val.3", 5
  store i64 %"add.3", i64* %"data_addr"
  br label %"if.merge.14"
if.merge.14:
  %"len_addr_val" = load i64, i64* %"len_addr"
  %".87" = inttoptr i64 %"len_addr_val" to i8*
  %"p_len" = alloca i8*
  store i8* %".87", i8** %"p_len"
  %"p_len_val" = load i8*, i8** %"p_len"
  %".89" = load i8, i8* %"p_len_val"
  %"len_u8" = alloca i8
  store i8 %".89", i8* %"len_u8"
  %"len_u8_val" = load i8, i8* %"len_u8"
  %".91" = zext i8 %"len_u8_val" to i64
  %"len" = alloca i64
  store i64 %".91", i64* %"len"
  %"len_val" = load i64, i64* %"len"
  %"eq.15" = icmp eq i64 %"len_val", 0
  br i1 %"eq.15", label %"if.then.15", label %"if.merge.15"
if.then.15:
  ret i64 0
if.merge.15:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"src_addr" = alloca i64
  store i64 0, i64* %"src_addr"
  %".97" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".97", i8** %"p_src"
  %"dest_addr" = alloca i64
  store i64 0, i64* %"dest_addr"
  %".100" = inttoptr i64 0 to i8*
  %"p_dest_byte" = alloca i8*
  store i8* %".100", i8** %"p_dest_byte"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"len_val.1" = load i64, i64* %"len"
  %"lt" = icmp slt i64 %"i_val", %"len_val.1"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"data_addr_val" = load i64, i64* %"data_addr"
  %"i_val.1" = load i64, i64* %"i"
  %"add.4" = add i64 %"data_addr_val", %"i_val.1"
  store i64 %"add.4", i64* %"src_addr"
  %"src_addr_val" = load i64, i64* %"src_addr"
  %".105" = inttoptr i64 %"src_addr_val" to i8*
  store i8* %".105", i8** %"p_src"
  %"dest_val.1" = load i8*, i8** %"dest.1"
  %".107" = ptrtoint i8* %"dest_val.1" to i64
  %"i_val.2" = load i64, i64* %"i"
  %"add.5" = add i64 %".107", %"i_val.2"
  store i64 %"add.5", i64* %"dest_addr"
  %"dest_addr_val" = load i64, i64* %"dest_addr"
  %".109" = inttoptr i64 %"dest_addr_val" to i8*
  store i8* %".109", i8** %"p_dest_byte"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".111" = load i8, i8* %"p_src_val"
  %"p_dest_byte_val" = load i8*, i8** %"p_dest_byte"
  store i8 %".111", i8* %"p_dest_byte_val"
  %"i_val.3" = load i64, i64* %"i"
  %"add.6" = add i64 %"i_val.3", 1
  store i64 %"add.6", i64* %"i"
  br label %"while.cond"
while.end:
  %"len_val.2" = load i64, i64* %"len"
  ret i64 %"len_val.2"
}

define i8 @"poll_keyboard"()
{
entry:
  %".2" = trunc i64 100 to i16
  %".3" = call i8 asm sideeffect "inb %dx,%al", "={al},{dx},~{dirflag},~{fpsr},~{flags}"(i16 %".2")
  %".4" = zext i8 %".3" to i64
  %"status" = alloca i8
  %".5" = trunc i64 %".4" to i8
  store i8 %".5", i8* %"status"
  %"status_val" = load i8, i8* %"status"
  %".7" = zext i8 %"status_val" to i64
  %"status_int" = alloca i64
  store i64 %".7", i64* %"status_int"
  %"status_int_val" = load i64, i64* %"status_int"
  %"and" = and i64 %"status_int_val", 1
  %"temp_bit" = alloca i64
  store i64 %"and", i64* %"temp_bit"
  %"status_int_val.1" = load i64, i64* %"status_int"
  %"and.1" = and i64 %"status_int_val.1", 32
  %"aux_bit" = alloca i64
  store i64 %"and.1", i64* %"aux_bit"
  %"temp_bit_val" = load i64, i64* %"temp_bit"
  %"eq" = icmp eq i64 %"temp_bit_val", 1
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"aux_bit_val" = load i64, i64* %"aux_bit"
  %"eq.1" = icmp eq i64 %"aux_bit_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.merge:
  %".20" = trunc i64 0 to i8
  ret i8 %".20"
if.then.1:
  %".13" = trunc i64 96 to i16
  %".14" = call i8 asm sideeffect "inb %dx,%al", "={al},{dx},~{dirflag},~{fpsr},~{flags}"(i16 %".13")
  %".15" = zext i8 %".14" to i64
  %"scancode" = alloca i8
  %".16" = trunc i64 %".15" to i8
  store i8 %".16", i8* %"scancode"
  %"scancode_val" = load i8, i8* %"scancode"
  ret i8 %"scancode_val"
if.merge.1:
  br label %"if.merge"
}
