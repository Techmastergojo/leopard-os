; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8 @"inb"(i16 %".1")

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

define void @"init_keyboard"()
{
entry:
  %".2" = trunc i64 0 to i8
  call void @"set_shift_state"(i8 %".2")
  %".4" = trunc i64 0 to i8
  call void @"set_caps_state"(i8 %".4")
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
  %"is_release_val.3" = load i64, i64* %"is_release"
  %"eq.7" = icmp eq i64 %"is_release_val.3", 1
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
  ret i64 0
if.merge.7:
  %".45" = call i8 @"get_shift_state"()
  %"shift" = alloca i8
  store i8 %".45", i8* %"shift"
  %".47" = call i8 @"get_caps_state"()
  %"caps" = alloca i8
  store i8 %".47", i8* %"caps"
  %".49" = trunc i64 0 to i8
  %"shift_active" = alloca i8
  store i8 %".49", i8* %"shift_active"
  %"shift_val" = load i8, i8* %"shift"
  %".51" = trunc i64 1 to i8
  %"eq.8" = icmp eq i8 %"shift_val", %".51"
  br i1 %"eq.8", label %"if.then.8", label %"if.merge.8"
if.then.8:
  %"caps_val" = load i8, i8* %"caps"
  %".53" = trunc i64 0 to i8
  %"eq.9" = icmp eq i8 %"caps_val", %".53"
  br i1 %"eq.9", label %"if.then.9", label %"if.merge.9"
if.merge.8:
  %"shift_val.1" = load i8, i8* %"shift"
  %".59" = trunc i64 0 to i8
  %"eq.10" = icmp eq i8 %"shift_val.1", %".59"
  br i1 %"eq.10", label %"if.then.10", label %"if.merge.10"
if.then.9:
  %".55" = trunc i64 1 to i8
  store i8 %".55", i8* %"shift_active"
  br label %"if.merge.9"
if.merge.9:
  br label %"if.merge.8"
if.then.10:
  %"caps_val.1" = load i8, i8* %"caps"
  %".61" = trunc i64 1 to i8
  %"eq.11" = icmp eq i8 %"caps_val.1", %".61"
  br i1 %"eq.11", label %"if.then.11", label %"if.merge.11"
if.merge.10:
  %".67" = trunc i64 0 to i8
  %"val" = alloca i8
  store i8 %".67", i8* %"val"
  %".69" = trunc i64 0 to i8
  %"is_valid" = alloca i8
  store i8 %".69", i8* %"is_valid"
  %"key_val.3" = load i64, i64* %"key"
  %"eq.12" = icmp eq i64 %"key_val.3", 57
  br i1 %"eq.12", label %"if.then.12", label %"if.else.3"
if.then.11:
  %".63" = trunc i64 1 to i8
  store i8 %".63", i8* %"shift_active"
  br label %"if.merge.11"
if.merge.11:
  br label %"if.merge.10"
if.then.12:
  %".72" = trunc i64 32 to i8
  store i8 %".72", i8* %"val"
  %".74" = trunc i64 1 to i8
  store i8 %".74", i8* %"is_valid"
  br label %"if.merge.12"
if.merge.12:
  %"is_valid_val" = load i8, i8* %"is_valid"
  %".89" = trunc i64 1 to i8
  %"eq.15" = icmp eq i8 %"is_valid_val", %".89"
  br i1 %"eq.15", label %"if.then.13", label %"if.merge.13"
if.else.3:
  %"key_val.4" = load i64, i64* %"key"
  %"eq.13" = icmp eq i64 %"key_val.4", 28
  br i1 %"eq.13", label %"elif.then.0", label %"elif.else.0"
elif.then.0:
  %".78" = trunc i64 10 to i8
  store i8 %".78", i8* %"val"
  %".80" = trunc i64 1 to i8
  store i8 %".80", i8* %"is_valid"
  br label %"if.merge.12"
elif.else.0:
  %"key_val.5" = load i64, i64* %"key"
  %"eq.14" = icmp eq i64 %"key_val.5", 14
  br i1 %"eq.14", label %"elif.then.1", label %"if.merge.12"
elif.then.1:
  %".84" = trunc i64 8 to i8
  store i8 %".84", i8* %"val"
  %".86" = trunc i64 1 to i8
  store i8 %".86", i8* %"is_valid"
  br label %"if.merge.12"
if.then.13:
  %"val_val" = load i8, i8* %"val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %"val_val", i8* %"p_dest_val"
  ret i64 1
if.merge.13:
  %"key_val.6" = load i64, i64* %"key"
  %"gt" = icmp sgt i64 %"key_val.6", 1
  br i1 %"gt", label %"if.then.14", label %"if.merge.14"
if.then.14:
  %"key_val.7" = load i64, i64* %"key"
  %"lt" = icmp slt i64 %"key_val.7", 12
  br i1 %"lt", label %"if.then.15", label %"if.merge.15"
if.merge.14:
  %".152" = trunc i64 0 to i8
  %"letter_char" = alloca i8
  store i8 %".152", i8* %"letter_char"
  %".154" = trunc i64 1 to i8
  %"is_letter" = alloca i8
  store i8 %".154", i8* %"is_letter"
  %"key_val.20" = load i64, i64* %"key"
  %"eq.28" = icmp eq i64 %"key_val.20", 16
  br i1 %"eq.28", label %"if.then.19", label %"if.else.7"
if.then.15:
  %".95" = trunc i64 0 to i8
  %"num_val" = alloca i8
  store i8 %".95", i8* %"num_val"
  %"shift_active_val" = load i8, i8* %"shift_active"
  %".97" = trunc i64 1 to i8
  %"eq.16" = icmp eq i8 %"shift_active_val", %".97"
  br i1 %"eq.16", label %"if.then.16", label %"if.else.4"
if.merge.15:
  br label %"if.merge.14"
if.then.16:
  %"key_val.8" = load i64, i64* %"key"
  %"eq.17" = icmp eq i64 %"key_val.8", 2
  br i1 %"eq.17", label %"if.then.17", label %"if.else.5"
if.merge.16:
  %"num_val_val" = load i8, i8* %"num_val"
  %"p_dest_val.1" = load i8*, i8** %"p_dest"
  store i8 %"num_val_val", i8* %"p_dest_val.1"
  ret i64 1
if.else.4:
  %"key_val.18" = load i64, i64* %"key"
  %"eq.27" = icmp eq i64 %"key_val.18", 11
  br i1 %"eq.27", label %"if.then.18", label %"if.else.6"
if.then.17:
  %".100" = trunc i64 33 to i8
  store i8 %".100", i8* %"num_val"
  br label %"if.merge.17"
if.merge.17:
  br label %"if.merge.16"
if.else.5:
  %"key_val.9" = load i64, i64* %"key"
  %"eq.18" = icmp eq i64 %"key_val.9", 3
  br i1 %"eq.18", label %"elif.then.0.1", label %"elif.else.0.1"
elif.then.0.1:
  %".104" = trunc i64 64 to i8
  store i8 %".104", i8* %"num_val"
  br label %"if.merge.17"
elif.else.0.1:
  %"key_val.10" = load i64, i64* %"key"
  %"eq.19" = icmp eq i64 %"key_val.10", 4
  br i1 %"eq.19", label %"elif.then.1.1", label %"elif.else.1"
elif.then.1.1:
  %".108" = trunc i64 35 to i8
  store i8 %".108", i8* %"num_val"
  br label %"if.merge.17"
elif.else.1:
  %"key_val.11" = load i64, i64* %"key"
  %"eq.20" = icmp eq i64 %"key_val.11", 5
  br i1 %"eq.20", label %"elif.then.2", label %"elif.else.2"
elif.then.2:
  %".112" = trunc i64 36 to i8
  store i8 %".112", i8* %"num_val"
  br label %"if.merge.17"
elif.else.2:
  %"key_val.12" = load i64, i64* %"key"
  %"eq.21" = icmp eq i64 %"key_val.12", 6
  br i1 %"eq.21", label %"elif.then.3", label %"elif.else.3"
elif.then.3:
  %".116" = trunc i64 37 to i8
  store i8 %".116", i8* %"num_val"
  br label %"if.merge.17"
elif.else.3:
  %"key_val.13" = load i64, i64* %"key"
  %"eq.22" = icmp eq i64 %"key_val.13", 7
  br i1 %"eq.22", label %"elif.then.4", label %"elif.else.4"
elif.then.4:
  %".120" = trunc i64 94 to i8
  store i8 %".120", i8* %"num_val"
  br label %"if.merge.17"
elif.else.4:
  %"key_val.14" = load i64, i64* %"key"
  %"eq.23" = icmp eq i64 %"key_val.14", 8
  br i1 %"eq.23", label %"elif.then.5", label %"elif.else.5"
elif.then.5:
  %".124" = trunc i64 38 to i8
  store i8 %".124", i8* %"num_val"
  br label %"if.merge.17"
elif.else.5:
  %"key_val.15" = load i64, i64* %"key"
  %"eq.24" = icmp eq i64 %"key_val.15", 9
  br i1 %"eq.24", label %"elif.then.6", label %"elif.else.6"
elif.then.6:
  %".128" = trunc i64 42 to i8
  store i8 %".128", i8* %"num_val"
  br label %"if.merge.17"
elif.else.6:
  %"key_val.16" = load i64, i64* %"key"
  %"eq.25" = icmp eq i64 %"key_val.16", 10
  br i1 %"eq.25", label %"elif.then.7", label %"elif.else.7"
elif.then.7:
  %".132" = trunc i64 40 to i8
  store i8 %".132", i8* %"num_val"
  br label %"if.merge.17"
elif.else.7:
  %"key_val.17" = load i64, i64* %"key"
  %"eq.26" = icmp eq i64 %"key_val.17", 11
  br i1 %"eq.26", label %"elif.then.8", label %"if.merge.17"
elif.then.8:
  %".136" = trunc i64 41 to i8
  store i8 %".136", i8* %"num_val"
  br label %"if.merge.17"
if.then.18:
  %".141" = trunc i64 48 to i8
  store i8 %".141", i8* %"num_val"
  br label %"if.merge.18"
if.merge.18:
  br label %"if.merge.16"
if.else.6:
  %"key_val.19" = load i64, i64* %"key"
  %"add" = add i64 %"key_val.19", 47
  %"temp_code" = alloca i64
  store i64 %"add", i64* %"temp_code"
  %"temp_code_val" = load i64, i64* %"temp_code"
  %".145" = trunc i64 %"temp_code_val" to i8
  store i8 %".145", i8* %"num_val"
  br label %"if.merge.18"
if.then.19:
  %".157" = trunc i64 113 to i8
  store i8 %".157", i8* %"letter_char"
  br label %"if.merge.19"
if.merge.19:
  %"is_letter_val" = load i8, i8* %"is_letter"
  %".263" = trunc i64 1 to i8
  %"eq.54" = icmp eq i8 %"is_letter_val", %".263"
  br i1 %"eq.54", label %"if.then.20", label %"if.merge.20"
if.else.7:
  %"key_val.21" = load i64, i64* %"key"
  %"eq.29" = icmp eq i64 %"key_val.21", 17
  br i1 %"eq.29", label %"elif.then.0.2", label %"elif.else.0.2"
elif.then.0.2:
  %".161" = trunc i64 119 to i8
  store i8 %".161", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.0.2:
  %"key_val.22" = load i64, i64* %"key"
  %"eq.30" = icmp eq i64 %"key_val.22", 18
  br i1 %"eq.30", label %"elif.then.1.2", label %"elif.else.1.1"
elif.then.1.2:
  %".165" = trunc i64 101 to i8
  store i8 %".165", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.1.1:
  %"key_val.23" = load i64, i64* %"key"
  %"eq.31" = icmp eq i64 %"key_val.23", 19
  br i1 %"eq.31", label %"elif.then.2.1", label %"elif.else.2.1"
elif.then.2.1:
  %".169" = trunc i64 114 to i8
  store i8 %".169", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.2.1:
  %"key_val.24" = load i64, i64* %"key"
  %"eq.32" = icmp eq i64 %"key_val.24", 20
  br i1 %"eq.32", label %"elif.then.3.1", label %"elif.else.3.1"
elif.then.3.1:
  %".173" = trunc i64 116 to i8
  store i8 %".173", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.3.1:
  %"key_val.25" = load i64, i64* %"key"
  %"eq.33" = icmp eq i64 %"key_val.25", 21
  br i1 %"eq.33", label %"elif.then.4.1", label %"elif.else.4.1"
elif.then.4.1:
  %".177" = trunc i64 121 to i8
  store i8 %".177", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.4.1:
  %"key_val.26" = load i64, i64* %"key"
  %"eq.34" = icmp eq i64 %"key_val.26", 22
  br i1 %"eq.34", label %"elif.then.5.1", label %"elif.else.5.1"
elif.then.5.1:
  %".181" = trunc i64 117 to i8
  store i8 %".181", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.5.1:
  %"key_val.27" = load i64, i64* %"key"
  %"eq.35" = icmp eq i64 %"key_val.27", 23
  br i1 %"eq.35", label %"elif.then.6.1", label %"elif.else.6.1"
elif.then.6.1:
  %".185" = trunc i64 105 to i8
  store i8 %".185", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.6.1:
  %"key_val.28" = load i64, i64* %"key"
  %"eq.36" = icmp eq i64 %"key_val.28", 24
  br i1 %"eq.36", label %"elif.then.7.1", label %"elif.else.7.1"
elif.then.7.1:
  %".189" = trunc i64 111 to i8
  store i8 %".189", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.7.1:
  %"key_val.29" = load i64, i64* %"key"
  %"eq.37" = icmp eq i64 %"key_val.29", 25
  br i1 %"eq.37", label %"elif.then.8.1", label %"elif.else.8"
elif.then.8.1:
  %".193" = trunc i64 112 to i8
  store i8 %".193", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.8:
  %"key_val.30" = load i64, i64* %"key"
  %"eq.38" = icmp eq i64 %"key_val.30", 30
  br i1 %"eq.38", label %"elif.then.9", label %"elif.else.9"
elif.then.9:
  %".197" = trunc i64 97 to i8
  store i8 %".197", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.9:
  %"key_val.31" = load i64, i64* %"key"
  %"eq.39" = icmp eq i64 %"key_val.31", 31
  br i1 %"eq.39", label %"elif.then.10", label %"elif.else.10"
elif.then.10:
  %".201" = trunc i64 115 to i8
  store i8 %".201", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.10:
  %"key_val.32" = load i64, i64* %"key"
  %"eq.40" = icmp eq i64 %"key_val.32", 32
  br i1 %"eq.40", label %"elif.then.11", label %"elif.else.11"
elif.then.11:
  %".205" = trunc i64 100 to i8
  store i8 %".205", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.11:
  %"key_val.33" = load i64, i64* %"key"
  %"eq.41" = icmp eq i64 %"key_val.33", 33
  br i1 %"eq.41", label %"elif.then.12", label %"elif.else.12"
elif.then.12:
  %".209" = trunc i64 102 to i8
  store i8 %".209", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.12:
  %"key_val.34" = load i64, i64* %"key"
  %"eq.42" = icmp eq i64 %"key_val.34", 34
  br i1 %"eq.42", label %"elif.then.13", label %"elif.else.13"
elif.then.13:
  %".213" = trunc i64 103 to i8
  store i8 %".213", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.13:
  %"key_val.35" = load i64, i64* %"key"
  %"eq.43" = icmp eq i64 %"key_val.35", 35
  br i1 %"eq.43", label %"elif.then.14", label %"elif.else.14"
elif.then.14:
  %".217" = trunc i64 104 to i8
  store i8 %".217", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.14:
  %"key_val.36" = load i64, i64* %"key"
  %"eq.44" = icmp eq i64 %"key_val.36", 36
  br i1 %"eq.44", label %"elif.then.15", label %"elif.else.15"
elif.then.15:
  %".221" = trunc i64 106 to i8
  store i8 %".221", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.15:
  %"key_val.37" = load i64, i64* %"key"
  %"eq.45" = icmp eq i64 %"key_val.37", 37
  br i1 %"eq.45", label %"elif.then.16", label %"elif.else.16"
elif.then.16:
  %".225" = trunc i64 107 to i8
  store i8 %".225", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.16:
  %"key_val.38" = load i64, i64* %"key"
  %"eq.46" = icmp eq i64 %"key_val.38", 38
  br i1 %"eq.46", label %"elif.then.17", label %"elif.else.17"
elif.then.17:
  %".229" = trunc i64 108 to i8
  store i8 %".229", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.17:
  %"key_val.39" = load i64, i64* %"key"
  %"eq.47" = icmp eq i64 %"key_val.39", 44
  br i1 %"eq.47", label %"elif.then.18", label %"elif.else.18"
elif.then.18:
  %".233" = trunc i64 122 to i8
  store i8 %".233", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.18:
  %"key_val.40" = load i64, i64* %"key"
  %"eq.48" = icmp eq i64 %"key_val.40", 45
  br i1 %"eq.48", label %"elif.then.19", label %"elif.else.19"
elif.then.19:
  %".237" = trunc i64 120 to i8
  store i8 %".237", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.19:
  %"key_val.41" = load i64, i64* %"key"
  %"eq.49" = icmp eq i64 %"key_val.41", 46
  br i1 %"eq.49", label %"elif.then.20", label %"elif.else.20"
elif.then.20:
  %".241" = trunc i64 99 to i8
  store i8 %".241", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.20:
  %"key_val.42" = load i64, i64* %"key"
  %"eq.50" = icmp eq i64 %"key_val.42", 47
  br i1 %"eq.50", label %"elif.then.21", label %"elif.else.21"
elif.then.21:
  %".245" = trunc i64 118 to i8
  store i8 %".245", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.21:
  %"key_val.43" = load i64, i64* %"key"
  %"eq.51" = icmp eq i64 %"key_val.43", 48
  br i1 %"eq.51", label %"elif.then.22", label %"elif.else.22"
elif.then.22:
  %".249" = trunc i64 98 to i8
  store i8 %".249", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.22:
  %"key_val.44" = load i64, i64* %"key"
  %"eq.52" = icmp eq i64 %"key_val.44", 49
  br i1 %"eq.52", label %"elif.then.23", label %"elif.else.23"
elif.then.23:
  %".253" = trunc i64 110 to i8
  store i8 %".253", i8* %"letter_char"
  br label %"if.merge.19"
elif.else.23:
  %"key_val.45" = load i64, i64* %"key"
  %"eq.53" = icmp eq i64 %"key_val.45", 50
  br i1 %"eq.53", label %"elif.then.24", label %"else"
elif.then.24:
  %".257" = trunc i64 109 to i8
  store i8 %".257", i8* %"letter_char"
  br label %"if.merge.19"
else:
  %".260" = trunc i64 0 to i8
  store i8 %".260", i8* %"is_letter"
  br label %"if.merge.19"
if.then.20:
  %"shift_active_val.1" = load i8, i8* %"shift_active"
  %".265" = trunc i64 1 to i8
  %"eq.55" = icmp eq i8 %"shift_active_val.1", %".265"
  br i1 %"eq.55", label %"if.then.21", label %"if.merge.21"
if.merge.20:
  %"key_val.46" = load i64, i64* %"key"
  %"eq.56" = icmp eq i64 %"key_val.46", 26
  br i1 %"eq.56", label %"if.then.22", label %"if.merge.22"
if.then.21:
  %"letter_char_val" = load i8, i8* %"letter_char"
  %".267" = zext i8 %"letter_char_val" to i64
  %"sub" = sub i64 %".267", 32
  %"temp_upper" = alloca i64
  store i64 %"sub", i64* %"temp_upper"
  %"temp_upper_val" = load i64, i64* %"temp_upper"
  %".269" = trunc i64 %"temp_upper_val" to i8
  store i8 %".269", i8* %"letter_char"
  br label %"if.merge.21"
if.merge.21:
  %"letter_char_val.1" = load i8, i8* %"letter_char"
  %"p_dest_val.2" = load i8*, i8** %"p_dest"
  store i8 %"letter_char_val.1", i8* %"p_dest_val.2"
  ret i64 1
if.then.22:
  %".275" = trunc i64 209 to i8
  %"p_dest_val.3" = load i8*, i8** %"p_dest"
  store i8 %".275", i8* %"p_dest_val.3"
  %"dest_val.1" = load i8*, i8** %"dest.1"
  %".277" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_int" = alloca i64
  store i64 %".277", i64* %"dest_int"
  %"dest_int_val" = load i64, i64* %"dest_int"
  %"add.1" = add i64 %"dest_int_val", 1
  %"offset1" = alloca i64
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".280" = inttoptr i64 %"offset1_val" to i8*
  %"p_dest1" = alloca i8*
  store i8* %".280", i8** %"p_dest1"
  %".282" = trunc i64 132 to i8
  %"p_dest1_val" = load i8*, i8** %"p_dest1"
  store i8 %".282", i8* %"p_dest1_val"
  ret i64 2
if.merge.22:
  ret i64 0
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
  %"temp_bit_val" = load i64, i64* %"temp_bit"
  %"eq" = icmp eq i64 %"temp_bit_val", 1
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %".11" = trunc i64 96 to i16
  %".12" = call i8 asm sideeffect "inb %dx,%al", "={al},{dx},~{dirflag},~{fpsr},~{flags}"(i16 %".11")
  %".13" = zext i8 %".12" to i64
  %"scancode" = alloca i8
  %".14" = trunc i64 %".13" to i8
  store i8 %".14", i8* %"scancode"
  %"scancode_val" = load i8, i8* %"scancode"
  ret i8 %"scancode_val"
if.merge:
  %".17" = trunc i64 0 to i8
  ret i8 %".17"
}
