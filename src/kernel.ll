; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare void @"clear_screen"(i8 %".1")

declare void @"print_char"(i64 %".1", i64 %".2", i8 %".3", i8 %".4")

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

declare void @"init_idt"()

declare void @"init_pmm"(i8* %".1")

declare void @"init_allocator"()

declare i8* @"malloc"(i64 %".1")

declare void @"free"(i8* %".1")

declare i64 @"lz4_compress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

declare i64 @"lz4_decompress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

declare void @"init_zram"()

declare i64 @"zram_write"(i64 %".1", i8* %".2")

declare i64 @"zram_read"(i64 %".1", i8* %".2")

declare void @"update_cursor"(i64 %".1", i64 %".2")

declare void @"disable_cursor"()

declare void @"init_keyboard"()

declare i64 @"scancode_to_utf8"(i8 %".1", i8* %".2")

declare i8 @"poll_keyboard"()

declare i64 @"cvfs_open"(i8* %".1", i8* %".2")

declare i64 @"cvfs_read"(i8* %".1", i64 %".2", i8* %".3")

declare i64 @"cvfs_get_uncompressed_size"(i8* %".1", i64 %".2")

declare void @"init_scheduler"()

declare i64 @"create_task"(i8* %".1", i64 %".2", i64 %".3")

declare void @"yield_task"()

declare i64 @"ipc_send_small"(i64 %".1", i64 %".2", i8* %".3", i8* %".4", i64 %".5")

declare i64 @"ipc_transfer_page"(i64 %".1", i64 %".2", i64 %".3", i64 %".4")

declare i64 @"get_cr3"()

declare i64 @"get_task1_entry"()

declare i64 @"get_task2_entry"()

declare i64 @"init_ahci"()

declare i64 @"mount_fs"()

declare i64 @"write_file"(i8* %".1", i8* %".2", i64 %".3")

declare i64 @"read_file"(i8* %".1", i8* %".2")

declare i64 @"get_mock_elf_entry"()

declare i64 @"elf_load_and_spawn"(i8* %".1", i64 %".2", i64 %".3")

define void @"on_panic"(i8* %"file", i32 %"line", i8* %"reason") noreturn
{
entry:
  %"file.1" = alloca i8*
  store i8* %"file", i8** %"file.1"
  %"line.1" = alloca i32
  store i32 %"line", i32* %"line.1"
  %"reason.1" = alloca i8*
  store i8* %"reason", i8** %"reason.1"
  %".8" = bitcast [39 x i8]* @".str.0" to i8*
  %".9" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 23, i8* %".8", i8 %".9")
  %".11" = bitcast [15 x i8]* @".str.1" to i8*
  %".12" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 24, i8* %".11", i8 %".12")
  call void asm sideeffect "cli", ""()
  call void asm sideeffect "hlt", ""()
  unreachable
}

@".str.0" = internal constant [39 x i8] c"KERNEL PANIC!!! Exception Intercepted!\00"
@".str.1" = internal constant [15 x i8] c"System halted.\00"
define void @"print_hex"(i64 %"col", i64 %"row", i64 %"val", i8 %"color")
{
entry:
  %"col.1" = alloca i64
  store i64 %"col", i64* %"col.1"
  %"row.1" = alloca i64
  store i64 %"row", i64* %"row.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"color.1" = alloca i8
  store i8 %"color", i8* %"color.1"
  %".10" = trunc i64 0 to i8
  %".11" = trunc i64 0 to i8
  %".12" = trunc i64 0 to i8
  %".13" = trunc i64 0 to i8
  %".14" = trunc i64 0 to i8
  %".15" = trunc i64 0 to i8
  %".16" = trunc i64 0 to i8
  %".17" = trunc i64 0 to i8
  %".18" = trunc i64 0 to i8
  %".19" = trunc i64 0 to i8
  %".20" = trunc i64 0 to i8
  %".21" = trunc i64 0 to i8
  %".22" = trunc i64 0 to i8
  %".23" = trunc i64 0 to i8
  %".24" = trunc i64 0 to i8
  %".25" = trunc i64 0 to i8
  %".26" = trunc i64 0 to i8
  %".27" = trunc i64 0 to i8
  %".28" = trunc i64 0 to i8
  %".29" = alloca [19 x i8]
  %".30" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 0
  store i8 %".10", i8* %".30"
  %".32" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 1
  store i8 %".11", i8* %".32"
  %".34" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 2
  store i8 %".12", i8* %".34"
  %".36" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 3
  store i8 %".13", i8* %".36"
  %".38" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 4
  store i8 %".14", i8* %".38"
  %".40" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 5
  store i8 %".15", i8* %".40"
  %".42" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 6
  store i8 %".16", i8* %".42"
  %".44" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 7
  store i8 %".17", i8* %".44"
  %".46" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 8
  store i8 %".18", i8* %".46"
  %".48" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 9
  store i8 %".19", i8* %".48"
  %".50" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 10
  store i8 %".20", i8* %".50"
  %".52" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 11
  store i8 %".21", i8* %".52"
  %".54" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 12
  store i8 %".22", i8* %".54"
  %".56" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 13
  store i8 %".23", i8* %".56"
  %".58" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 14
  store i8 %".24", i8* %".58"
  %".60" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 15
  store i8 %".25", i8* %".60"
  %".62" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 16
  store i8 %".26", i8* %".62"
  %".64" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 17
  store i8 %".27", i8* %".64"
  %".66" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 18
  store i8 %".28", i8* %".66"
  %".68" = trunc i64 48 to i8
  %".69" = trunc i64 0 to i32
  %".70" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".69"
  store i8 %".68", i8* %".70"
  %".72" = trunc i64 120 to i8
  %".73" = trunc i64 1 to i32
  %".74" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".73"
  store i8 %".72", i8* %".74"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"temp_shift" = alloca i64
  store i64 0, i64* %"temp_shift"
  %"shift" = alloca i64
  store i64 0, i64* %"shift"
  %"temp_val" = alloca i64
  store i64 0, i64* %"temp_val"
  %"nibble" = alloca i64
  store i64 0, i64* %"nibble"
  %".81" = trunc i64 0 to i8
  %"char_code" = alloca i8
  store i8 %".81", i8* %"char_code"
  %"temp_code" = alloca i64
  store i64 0, i64* %"temp_code"
  %"idx" = alloca i64
  store i64 0, i64* %"idx"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 16
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"sub" = sub i64 15, %"i_val.1"
  store i64 %"sub", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %"mul" = mul i64 %"temp_shift_val", 4
  store i64 %"mul", i64* %"shift"
  %"val_val" = load i64, i64* %"val.1"
  %"shift_val" = load i64, i64* %"shift"
  %"shr" = ashr i64 %"val_val", %"shift_val"
  store i64 %"shr", i64* %"temp_val"
  %"temp_val_val" = load i64, i64* %"temp_val"
  %"and" = and i64 %"temp_val_val", 15
  store i64 %"and", i64* %"nibble"
  %".91" = trunc i64 0 to i8
  store i8 %".91", i8* %"char_code"
  %"nibble_val" = load i64, i64* %"nibble"
  %"lt.1" = icmp slt i64 %"nibble_val", 10
  br i1 %"lt.1", label %"if.then", label %"if.else"
while.end:
  %".108" = trunc i64 0 to i8
  %".109" = trunc i64 18 to i32
  %".110" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".109"
  store i8 %".108", i8* %".110"
  %"row_val" = load i64, i64* %"row.1"
  %"mul.1" = mul i64 %"row_val", 160
  %"row_offset" = alloca i64
  store i64 %"mul.1", i64* %"row_offset"
  %"col_val" = load i64, i64* %"col.1"
  %"mul.2" = mul i64 %"col_val", 2
  %"col_offset" = alloca i64
  store i64 %"mul.2", i64* %"col_offset"
  %"row_offset_val" = load i64, i64* %"row_offset"
  %"col_offset_val" = load i64, i64* %"col_offset"
  %"add.4" = add i64 %"row_offset_val", %"col_offset_val"
  %"vga_offset" = alloca i64
  store i64 %"add.4", i64* %"vga_offset"
  %"j" = alloca i64
  store i64 0, i64* %"j"
  %".116" = trunc i64 0 to i8
  %"char_val" = alloca i8
  store i8 %".116", i8* %"char_val"
  %"vga_addr" = alloca i64
  store i64 0, i64* %"vga_addr"
  %".119" = inttoptr i64 0 to i8*
  %"p_vga_char" = alloca i8*
  store i8* %".119", i8** %"p_vga_char"
  %"offset1" = alloca i64
  store i64 0, i64* %"offset1"
  %".122" = inttoptr i64 0 to i8*
  %"p_vga_attr" = alloca i8*
  store i8* %".122", i8** %"p_vga_attr"
  br label %"while.cond.1"
if.then:
  %"nibble_val.1" = load i64, i64* %"nibble"
  %"add" = add i64 %"nibble_val.1", 48
  store i64 %"add", i64* %"temp_code"
  %"temp_code_val" = load i64, i64* %"temp_code"
  %".95" = trunc i64 %"temp_code_val" to i8
  store i8 %".95", i8* %"char_code"
  br label %"if.merge"
if.merge:
  %"i_val.2" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.2", 2
  store i64 %"add.2", i64* %"idx"
  %"char_code_val" = load i8, i8* %"char_code"
  %"idx_val" = load i64, i64* %"idx"
  %".103" = trunc i64 %"idx_val" to i32
  %".104" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".103"
  store i8 %"char_code_val", i8* %".104"
  %"i_val.3" = load i64, i64* %"i"
  %"add.3" = add i64 %"i_val.3", 1
  store i64 %"add.3", i64* %"i"
  br label %"while.cond"
if.else:
  %"nibble_val.2" = load i64, i64* %"nibble"
  %"add.1" = add i64 %"nibble_val.2", 55
  store i64 %"add.1", i64* %"temp_code"
  %"temp_code_val.1" = load i64, i64* %"temp_code"
  %".99" = trunc i64 %"temp_code_val.1" to i8
  store i8 %".99", i8* %"char_code"
  br label %"if.merge"
while.cond.1:
  %"j_val" = load i64, i64* %"j"
  %"lt.2" = icmp slt i64 %"j_val", 18
  br i1 %"lt.2", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"j_val.1" = load i64, i64* %"j"
  %".126" = trunc i64 %"j_val.1" to i32
  %".127" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".126"
  %".128" = load i8, i8* %".127"
  store i8 %".128", i8* %"char_val"
  %"vga_offset_val" = load i64, i64* %"vga_offset"
  %"add.5" = add i64 753664, %"vga_offset_val"
  store i64 %"add.5", i64* %"vga_addr"
  %"vga_addr_val" = load i64, i64* %"vga_addr"
  %".131" = inttoptr i64 %"vga_addr_val" to i8*
  store i8* %".131", i8** %"p_vga_char"
  %"char_val_val" = load i8, i8* %"char_val"
  %"p_vga_char_val" = load i8*, i8** %"p_vga_char"
  store i8 %"char_val_val", i8* %"p_vga_char_val"
  %"vga_addr_val.1" = load i64, i64* %"vga_addr"
  %"add.6" = add i64 %"vga_addr_val.1", 1
  store i64 %"add.6", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".135" = inttoptr i64 %"offset1_val" to i8*
  store i8* %".135", i8** %"p_vga_attr"
  %"color_val" = load i8, i8* %"color.1"
  %"p_vga_attr_val" = load i8*, i8** %"p_vga_attr"
  store i8 %"color_val", i8* %"p_vga_attr_val"
  %"vga_offset_val.1" = load i64, i64* %"vga_offset"
  %"add.7" = add i64 %"vga_offset_val.1", 2
  store i64 %"add.7", i64* %"vga_offset"
  %"j_val.2" = load i64, i64* %"j"
  %"add.8" = add i64 %"j_val.2", 1
  store i64 %"add.8", i64* %"j"
  br label %"while.cond.1"
while.end.1:
  ret void
}

define void @"task1_entry"()
{
entry:
  %".2" = bitcast [36 x i8]* @".str.2" to i8*
  %".3" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 17, i8* %".2", i8 %".3")
  call void @"yield_task"()
  %".6" = bitcast [28 x i8]* @".str.3" to i8*
  %".7" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 19, i8* %".6", i8 %".7")
  %".9" = call i8* @"malloc"(i64 32)
  %"src_msg" = alloca i8*
  store i8* %".9", i8** %"src_msg"
  %"src_msg_val" = load i8*, i8** %"src_msg"
  %".11" = ptrtoint i8* %"src_msg_val" to i64
  %"src_msg_int" = alloca i64
  store i64 %".11", i64* %"src_msg_int"
  %"src_msg_val.1" = load i8*, i8** %"src_msg"
  %"p_src" = alloca i8*
  store i8* %"src_msg_val.1", i8** %"p_src"
  %".14" = trunc i64 83 to i8
  %"p_src_val" = load i8*, i8** %"p_src"
  store i8 %".14", i8* %"p_src_val"
  %"src_msg_int_val" = load i64, i64* %"src_msg_int"
  %"add" = add i64 %"src_msg_int_val", 1
  %"offset_s1" = alloca i64
  store i64 %"add", i64* %"offset_s1"
  %"offset_s1_val" = load i64, i64* %"offset_s1"
  %".17" = inttoptr i64 %"offset_s1_val" to i8*
  %"p_src1" = alloca i8*
  store i8* %".17", i8** %"p_src1"
  %".19" = trunc i64 69 to i8
  %"p_src1_val" = load i8*, i8** %"p_src1"
  store i8 %".19", i8* %"p_src1_val"
  %"src_msg_int_val.1" = load i64, i64* %"src_msg_int"
  %"add.1" = add i64 %"src_msg_int_val.1", 2
  %"offset_s2" = alloca i64
  store i64 %"add.1", i64* %"offset_s2"
  %"offset_s2_val" = load i64, i64* %"offset_s2"
  %".22" = inttoptr i64 %"offset_s2_val" to i8*
  %"p_src2" = alloca i8*
  store i8* %".22", i8** %"p_src2"
  %".24" = trunc i64 67 to i8
  %"p_src2_val" = load i8*, i8** %"p_src2"
  store i8 %".24", i8* %"p_src2_val"
  %"src_msg_int_val.2" = load i64, i64* %"src_msg_int"
  %"add.2" = add i64 %"src_msg_int_val.2", 3
  %"offset_s3" = alloca i64
  store i64 %"add.2", i64* %"offset_s3"
  %"offset_s3_val" = load i64, i64* %"offset_s3"
  %".27" = inttoptr i64 %"offset_s3_val" to i8*
  %"p_src3" = alloca i8*
  store i8* %".27", i8** %"p_src3"
  %".29" = trunc i64 0 to i8
  %"p_src3_val" = load i8*, i8** %"p_src3"
  store i8 %".29", i8* %"p_src3_val"
  %".31" = call i8* @"malloc"(i64 32)
  %"dest_msg" = alloca i8*
  store i8* %".31", i8** %"dest_msg"
  %"dest_msg_val" = load i8*, i8** %"dest_msg"
  %".33" = ptrtoint i8* %"dest_msg_val" to i64
  %"dest_msg_int" = alloca i64
  store i64 %".33", i64* %"dest_msg_int"
  %"dest_msg_val.1" = load i8*, i8** %"dest_msg"
  %"p_dest" = alloca i8*
  store i8* %"dest_msg_val.1", i8** %"p_dest"
  %".36" = trunc i64 0 to i8
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".36", i8* %"p_dest_val"
  %"src_msg_val.2" = load i8*, i8** %"src_msg"
  %"dest_msg_val.2" = load i8*, i8** %"dest_msg"
  %".38" = call i64 @"ipc_send_small"(i64 1, i64 2, i8* %"src_msg_val.2", i8* %"dest_msg_val.2", i64 4)
  %"status" = alloca i64
  store i64 %".38", i64* %"status"
  %".40" = bitcast [21 x i8]* @".str.4" to i8*
  %".41" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 20, i8* %".40", i8 %".41")
  %"status_val" = load i64, i64* %"status"
  %".43" = trunc i64 11 to i8
  call void @"print_hex"(i64 22, i64 20, i64 %"status_val", i8 %".43")
  %".45" = bitcast [26 x i8]* @".str.5" to i8*
  %".46" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 21, i8* %".45", i8 %".46")
  %"dest_msg_val.3" = load i8*, i8** %"dest_msg"
  %".48" = trunc i64 10 to i8
  call void @"print_string"(i64 26, i64 21, i8* %"dest_msg_val.3", i8 %".48")
  %"src_msg_val.3" = load i8*, i8** %"src_msg"
  call void @"free"(i8* %"src_msg_val.3")
  %"dest_msg_val.4" = load i8*, i8** %"dest_msg"
  call void @"free"(i8* %"dest_msg_val.4")
  call void @"yield_task"()
  br label %"while.cond"
while.cond:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body", label %"while.end"
while.body:
  call void @"yield_task"()
  br label %"while.cond"
while.end:
  ret void
}

@".str.2" = internal constant [36 x i8] c"Task 1: Running, executing yield...\00"
@".str.3" = internal constant [28 x i8] c"Task 1: Testing Copy IPC...\00"
@".str.4" = internal constant [21 x i8] c"Task 1: IPC status: \00"
@".str.5" = internal constant [26 x i8] c"Task 1: Received buffer: \00"
define void @"task2_entry"()
{
entry:
  %".2" = bitcast [44 x i8]* @".str.6" to i8*
  %".3" = trunc i64 13 to i8
  call void @"print_string"(i64 2, i64 18, i8* %".2", i8 %".3")
  call void @"yield_task"()
  %".6" = bitcast [46 x i8]* @".str.7" to i8*
  %".7" = trunc i64 13 to i8
  call void @"print_string"(i64 2, i64 22, i8* %".6", i8 %".7")
  call void @"yield_task"()
  br label %"while.cond"
while.cond:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body", label %"while.end"
while.body:
  call void @"yield_task"()
  br label %"while.cond"
while.end:
  ret void
}

@".str.6" = internal constant [44 x i8] c"Task 2: Running, yielding back to Task 1...\00"
@".str.7" = internal constant [46 x i8] c"Task 2: Completed, yielding back to kernel...\00"
define void @"kernel_main"(i32 %"magic", i8* %"addr")
{
entry:
  %"magic.1" = alloca i32
  store i32 %"magic", i32* %"magic.1"
  %"addr.1" = alloca i8*
  store i8* %"addr", i8** %"addr.1"
  %"delay" = alloca i64
  store i64 0, i64* %"delay"
  %".7" = inttoptr i64 0 to i8*
  %"p1" = alloca i8*
  store i8* %".7", i8** %"p1"
  %".9" = inttoptr i64 0 to i8*
  %"p2" = alloca i8*
  store i8* %".9", i8** %"p2"
  %".11" = inttoptr i64 0 to i8*
  %"src" = alloca i8*
  store i8* %".11", i8** %"src"
  %"src_int" = alloca i64
  store i64 0, i64* %"src_int"
  %".14" = inttoptr i64 0 to i8*
  %"p_src0" = alloca i8*
  store i8* %".14", i8** %"p_src0"
  %"offset1" = alloca i64
  store i64 0, i64* %"offset1"
  %".17" = inttoptr i64 0 to i8*
  %"p_src1" = alloca i8*
  store i8* %".17", i8** %"p_src1"
  %"offset2" = alloca i64
  store i64 0, i64* %"offset2"
  %".20" = inttoptr i64 0 to i8*
  %"p_src2" = alloca i8*
  store i8* %".20", i8** %"p_src2"
  %"offset3" = alloca i64
  store i64 0, i64* %"offset3"
  %".23" = inttoptr i64 0 to i8*
  %"p_src3" = alloca i8*
  store i8* %".23", i8** %"p_src3"
  %"offset4" = alloca i64
  store i64 0, i64* %"offset4"
  %".26" = inttoptr i64 0 to i8*
  %"p_src4" = alloca i8*
  store i8* %".26", i8** %"p_src4"
  %"offset5" = alloca i64
  store i64 0, i64* %"offset5"
  %".29" = inttoptr i64 0 to i8*
  %"p_src5" = alloca i8*
  store i8* %".29", i8** %"p_src5"
  %"offset6" = alloca i64
  store i64 0, i64* %"offset6"
  %".32" = inttoptr i64 0 to i8*
  %"p_src6" = alloca i8*
  store i8* %".32", i8** %"p_src6"
  %"offset7" = alloca i64
  store i64 0, i64* %"offset7"
  %".35" = inttoptr i64 0 to i8*
  %"p_src7" = alloca i8*
  store i8* %".35", i8** %"p_src7"
  %".37" = inttoptr i64 0 to i8*
  %"dest" = alloca i8*
  store i8* %".37", i8** %"dest"
  %"decomp_size" = alloca i64
  store i64 0, i64* %"decomp_size"
  %"dest_int" = alloca i64
  store i64 0, i64* %"dest_int"
  %"offset_null" = alloca i64
  store i64 0, i64* %"offset_null"
  %".42" = inttoptr i64 0 to i8*
  %"p_null" = alloca i8*
  store i8* %".42", i8** %"p_null"
  %".44" = inttoptr i64 0 to i8*
  %"z_page" = alloca i8*
  store i8* %".44", i8** %"z_page"
  %".46" = inttoptr i64 0 to i8*
  %"p_z" = alloca i8*
  store i8* %".46", i8** %"p_z"
  %"k" = alloca i64
  store i64 0, i64* %"k"
  %"off" = alloca i64
  store i64 0, i64* %"off"
  %".50" = inttoptr i64 0 to i8*
  %"p_byte" = alloca i8*
  store i8* %".50", i8** %"p_byte"
  %"w_status" = alloca i64
  store i64 0, i64* %"w_status"
  %"z" = alloca i64
  store i64 0, i64* %"z"
  %"r_status" = alloca i64
  store i64 0, i64* %"r_status"
  %".55" = trunc i64 0 to i8
  %"char0" = alloca i8
  store i8 %".55", i8* %"char0"
  %"offset_c1" = alloca i64
  store i64 0, i64* %"offset_c1"
  %".58" = inttoptr i64 0 to i8*
  %"p_c1" = alloca i8*
  store i8* %".58", i8** %"p_c1"
  %".60" = trunc i64 0 to i8
  %"char1" = alloca i8
  store i8 %".60", i8* %"char1"
  %"zram_free_ptr_storage" = alloca i64
  store i64 0, i64* %"zram_free_ptr_storage"
  %".63" = inttoptr i64 0 to i64*
  %"p_free" = alloca i64*
  store i64* %".63", i64** %"p_free"
  %"free_ptr" = alloca i64
  store i64 0, i64* %"free_ptr"
  %"comp_size" = alloca i64
  store i64 0, i64* %"comp_size"
  %".67" = inttoptr i64 0 to i8*
  %"archive" = alloca i8*
  store i8* %".67", i8** %"archive"
  %"arch_int" = alloca i64
  store i64 0, i64* %"arch_int"
  %".70" = inttoptr i64 0 to i32*
  %"p_arch" = alloca i32*
  store i32* %".70", i32** %"p_arch"
  %"arch_off4" = alloca i64
  store i64 0, i64* %"arch_off4"
  %".73" = inttoptr i64 0 to i32*
  %"p_off4" = alloca i32*
  store i32* %".73", i32** %"p_off4"
  %"fn_addr" = alloca i64
  store i64 0, i64* %"fn_addr"
  %".76" = inttoptr i64 0 to i8*
  %"p_fn" = alloca i8*
  store i8* %".76", i8** %"p_fn"
  %"fn_off1" = alloca i64
  store i64 0, i64* %"fn_off1"
  %".79" = inttoptr i64 0 to i8*
  %"p_fn1" = alloca i8*
  store i8* %".79", i8** %"p_fn1"
  %"fn_off2" = alloca i64
  store i64 0, i64* %"fn_off2"
  %".82" = inttoptr i64 0 to i8*
  %"p_fn2" = alloca i8*
  store i8* %".82", i8** %"p_fn2"
  %"fn_off3" = alloca i64
  store i64 0, i64* %"fn_off3"
  %".85" = inttoptr i64 0 to i8*
  %"p_fn3" = alloca i8*
  store i8* %".85", i8** %"p_fn3"
  %"fn_off4" = alloca i64
  store i64 0, i64* %"fn_off4"
  %".88" = inttoptr i64 0 to i8*
  %"p_fn4" = alloca i8*
  store i8* %".88", i8** %"p_fn4"
  %"fn_off5" = alloca i64
  store i64 0, i64* %"fn_off5"
  %".91" = inttoptr i64 0 to i8*
  %"p_fn5" = alloca i8*
  store i8* %".91", i8** %"p_fn5"
  %"fn_off6" = alloca i64
  store i64 0, i64* %"fn_off6"
  %".94" = inttoptr i64 0 to i8*
  %"p_fn6" = alloca i8*
  store i8* %".94", i8** %"p_fn6"
  %"fn_off7" = alloca i64
  store i64 0, i64* %"fn_off7"
  %".97" = inttoptr i64 0 to i8*
  %"p_fn7" = alloca i8*
  store i8* %".97", i8** %"p_fn7"
  %"fn_idx" = alloca i64
  store i64 0, i64* %"fn_idx"
  %"fn_off_z" = alloca i64
  store i64 0, i64* %"fn_off_z"
  %".101" = inttoptr i64 0 to i8*
  %"p_fn_z" = alloca i8*
  store i8* %".101", i8** %"p_fn_z"
  %"ent_off" = alloca i64
  store i64 0, i64* %"ent_off"
  %".104" = inttoptr i64 0 to i32*
  %"p_ent_off" = alloca i32*
  store i32* %".104", i32** %"p_ent_off"
  %"ent_csz" = alloca i64
  store i64 0, i64* %"ent_csz"
  %".107" = inttoptr i64 0 to i32*
  %"p_ent_csz" = alloca i32*
  store i32* %".107", i32** %"p_ent_csz"
  %"ent_usz" = alloca i64
  store i64 0, i64* %"ent_usz"
  %".110" = inttoptr i64 0 to i32*
  %"p_ent_usz" = alloca i32*
  store i32* %".110", i32** %"p_ent_usz"
  %"data_addr" = alloca i64
  store i64 0, i64* %"data_addr"
  %".113" = inttoptr i64 0 to i8*
  %"p_data" = alloca i8*
  store i8* %".113", i8** %"p_data"
  %"d_off1" = alloca i64
  store i64 0, i64* %"d_off1"
  %".116" = inttoptr i64 0 to i8*
  %"p_d1" = alloca i8*
  store i8* %".116", i8** %"p_d1"
  %"d_off2" = alloca i64
  store i64 0, i64* %"d_off2"
  %".119" = inttoptr i64 0 to i8*
  %"p_d2" = alloca i8*
  store i8* %".119", i8** %"p_d2"
  %"d_off3" = alloca i64
  store i64 0, i64* %"d_off3"
  %".122" = inttoptr i64 0 to i8*
  %"p_d3" = alloca i8*
  store i8* %".122", i8** %"p_d3"
  %"d_off4" = alloca i64
  store i64 0, i64* %"d_off4"
  %".125" = inttoptr i64 0 to i8*
  %"p_d4" = alloca i8*
  store i8* %".125", i8** %"p_d4"
  %"d_off5" = alloca i64
  store i64 0, i64* %"d_off5"
  %".128" = inttoptr i64 0 to i8*
  %"p_d5" = alloca i8*
  store i8* %".128", i8** %"p_d5"
  %"d_off6" = alloca i64
  store i64 0, i64* %"d_off6"
  %".131" = inttoptr i64 0 to i8*
  %"p_d6" = alloca i8*
  store i8* %".131", i8** %"p_d6"
  %"d_off7" = alloca i64
  store i64 0, i64* %"d_off7"
  %".134" = inttoptr i64 0 to i8*
  %"p_d7" = alloca i8*
  store i8* %".134", i8** %"p_d7"
  %"fd" = alloca i64
  store i64 0, i64* %"fd"
  %".137" = inttoptr i64 0 to i8*
  %"out_buf" = alloca i8*
  store i8* %".137", i8** %"out_buf"
  %"read_len" = alloca i64
  store i64 0, i64* %"read_len"
  %"out_buf_int" = alloca i64
  store i64 0, i64* %"out_buf_int"
  %"null_off" = alloca i64
  store i64 0, i64* %"null_off"
  %".142" = inttoptr i64 0 to i8*
  %"p_out_null" = alloca i8*
  store i8* %".142", i8** %"p_out_null"
  %".144" = inttoptr i64 0 to i8*
  %"kbd_buf" = alloca i8*
  store i8* %".144", i8** %"kbd_buf"
  %"len1" = alloca i64
  store i64 0, i64* %"len1"
  %"kbd_buf_int" = alloca i64
  store i64 0, i64* %"kbd_buf_int"
  %"kbd_null_off1" = alloca i64
  store i64 0, i64* %"kbd_null_off1"
  %".149" = inttoptr i64 0 to i8*
  %"p_kbd_null1" = alloca i8*
  store i8* %".149", i8** %"p_kbd_null1"
  %"len2" = alloca i64
  store i64 0, i64* %"len2"
  %"kbd_null_off2" = alloca i64
  store i64 0, i64* %"kbd_null_off2"
  %".153" = inttoptr i64 0 to i8*
  %"p_kbd_null2" = alloca i8*
  store i8* %".153", i8** %"p_kbd_null2"
  %".155" = inttoptr i64 0 to i8*
  %"p_kbd" = alloca i8*
  store i8* %".155", i8** %"p_kbd"
  %".157" = trunc i64 0 to i8
  %"b0" = alloca i8
  store i8 %".157", i8* %"b0"
  %"kbd_off1" = alloca i64
  store i64 0, i64* %"kbd_off1"
  %".160" = inttoptr i64 0 to i8*
  %"p_kbd1" = alloca i8*
  store i8* %".160", i8** %"p_kbd1"
  %".162" = trunc i64 0 to i8
  %"b1" = alloca i8
  store i8 %".162", i8* %"b1"
  %".164" = trunc i64 0 to i32
  %"a" = alloca i32
  store i32 %".164", i32* %"a"
  %".166" = trunc i64 0 to i32
  %"b" = alloca i32
  store i32 %".166", i32* %"b"
  %".168" = trunc i64 0 to i32
  %"c" = alloca i32
  store i32 %".168", i32* %"c"
  %"cur_col" = alloca i64
  store i64 0, i64* %"cur_col"
  %"cur_row" = alloca i64
  store i64 0, i64* %"cur_row"
  %".172" = trunc i64 0 to i8
  %"scancode" = alloca i8
  store i8 %".172", i8* %"scancode"
  %"char_len" = alloca i64
  store i64 0, i64* %"char_len"
  %"cr3_val" = alloca i64
  store i64 0, i64* %"cr3_val"
  %"t1" = alloca i64
  store i64 0, i64* %"t1"
  %"t2" = alloca i64
  store i64 0, i64* %"t2"
  %"ahci_res" = alloca i64
  store i64 0, i64* %"ahci_res"
  %"mount_res" = alloca i64
  store i64 0, i64* %"mount_res"
  %".180" = bitcast [1 x i8]* @".str.8" to i8*
  %"diag_str" = alloca i8*
  store i8* %".180", i8** %"diag_str"
  %"diag_len" = alloca i64
  store i64 0, i64* %"diag_len"
  %"write_res" = alloca i64
  store i64 0, i64* %"write_res"
  %".184" = inttoptr i64 0 to i8*
  %"read_buf" = alloca i8*
  store i8* %".184", i8** %"read_buf"
  %"read_res" = alloca i64
  store i64 0, i64* %"read_res"
  %"term_addr" = alloca i64
  store i64 0, i64* %"term_addr"
  %".188" = inttoptr i64 0 to i8*
  %"p_term" = alloca i8*
  store i8* %".188", i8** %"p_term"
  %".190" = inttoptr i64 0 to i8*
  %"elf_file" = alloca i8*
  store i8* %".190", i8** %"elf_file"
  %"t3" = alloca i64
  store i64 0, i64* %"t3"
  %"j" = alloca i64
  store i64 0, i64* %"j"
  %"k_copy" = alloca i64
  store i64 0, i64* %"k_copy"
  %"code_src" = alloca i64
  store i64 0, i64* %"code_src"
  %"code_dest" = alloca i64
  store i64 0, i64* %"code_dest"
  %"src_byte_addr" = alloca i64
  store i64 0, i64* %"src_byte_addr"
  %".198" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".198", i8** %"p_src"
  %"dest_byte_addr" = alloca i64
  store i64 0, i64* %"dest_byte_addr"
  %".201" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".201", i8** %"p_dest"
  %".203" = trunc i64 0 to i8
  call void @"clear_screen"(i8 %".203")
  %".205" = bitcast [20 x i8]* @".str.9" to i8*
  %".206" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 6, i8* %".205", i8 %".206")
  %".208" = bitcast [20 x i8]* @".str.10" to i8*
  %".209" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 7, i8* %".208", i8 %".209")
  %".211" = bitcast [18 x i8]* @".str.11" to i8*
  %".212" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 8, i8* %".211", i8 %".212")
  %".214" = bitcast [18 x i8]* @".str.12" to i8*
  %".215" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 9, i8* %".214", i8 %".215")
  %".217" = bitcast [20 x i8]* @".str.13" to i8*
  %".218" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 10, i8* %".217", i8 %".218")
  %".220" = bitcast [19 x i8]* @".str.14" to i8*
  %".221" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 11, i8* %".220", i8 %".221")
  %".223" = bitcast [20 x i8]* @".str.15" to i8*
  %".224" = trunc i64 15 to i8
  call void @"print_string"(i64 30, i64 13, i8* %".223", i8 %".224")
  %".226" = bitcast [30 x i8]* @".str.16" to i8*
  %".227" = trunc i64 8 to i8
  call void @"print_string"(i64 27, i64 15, i8* %".226", i8 %".227")
  store i64 0, i64* %"delay"
  br label %"while.cond"
while.cond:
  %"delay_val" = load i64, i64* %"delay"
  %"lt" = icmp slt i64 %"delay_val", 50000000
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"delay_val.1" = load i64, i64* %"delay"
  %"add" = add i64 %"delay_val.1", 1
  store i64 %"add", i64* %"delay"
  br label %"while.cond"
while.end:
  %".234" = trunc i64 1 to i8
  call void @"clear_screen"(i8 %".234")
  %".236" = bitcast [31 x i8]* @".str.17" to i8*
  %".237" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".236", i8 %".237")
  %".239" = bitcast [35 x i8]* @".str.18" to i8*
  %".240" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".239", i8 %".240")
  %".242" = bitcast [49 x i8]* @".str.19" to i8*
  %".243" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".242", i8 %".243")
  call void @"init_idt"()
  %".246" = bitcast [50 x i8]* @".str.20" to i8*
  %".247" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".246", i8 %".247")
  %"addr_val" = load i8*, i8** %"addr.1"
  call void @"init_pmm"(i8* %"addr_val")
  %".250" = bitcast [46 x i8]* @".str.21" to i8*
  %".251" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".250", i8 %".251")
  call void @"init_allocator"()
  %".254" = bitcast [48 x i8]* @".str.22" to i8*
  %".255" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".254", i8 %".255")
  %".257" = call i8* @"malloc"(i64 128)
  store i8* %".257", i8** %"p1"
  %".259" = call i8* @"malloc"(i64 256)
  store i8* %".259", i8** %"p2"
  %".261" = bitcast [16 x i8]* @".str.23" to i8*
  %".262" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".261", i8 %".262")
  %"p1_val" = load i8*, i8** %"p1"
  %".264" = ptrtoint i8* %"p1_val" to i64
  %".265" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 7, i64 %".264", i8 %".265")
  %".267" = bitcast [16 x i8]* @".str.24" to i8*
  %".268" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 8, i8* %".267", i8 %".268")
  %"p2_val" = load i8*, i8** %"p2"
  %".270" = ptrtoint i8* %"p2_val" to i64
  %".271" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 8, i64 %".270", i8 %".271")
  %"p1_val.1" = load i8*, i8** %"p1"
  call void @"free"(i8* %"p1_val.1")
  %"p2_val.1" = load i8*, i8** %"p2"
  call void @"free"(i8* %"p2_val.1")
  %".275" = bitcast [37 x i8]* @".str.25" to i8*
  %".276" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 9, i8* %".275", i8 %".276")
  %".278" = call i8* @"malloc"(i64 8)
  store i8* %".278", i8** %"src"
  %"src_val" = load i8*, i8** %"src"
  %".280" = ptrtoint i8* %"src_val" to i64
  store i64 %".280", i64* %"src_int"
  %"src_int_val" = load i64, i64* %"src_int"
  %".282" = inttoptr i64 %"src_int_val" to i8*
  store i8* %".282", i8** %"p_src0"
  %".284" = trunc i64 80 to i8
  %"p_src0_val" = load i8*, i8** %"p_src0"
  store i8 %".284", i8* %"p_src0_val"
  %"src_int_val.1" = load i64, i64* %"src_int"
  %"add.1" = add i64 %"src_int_val.1", 1
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".287" = inttoptr i64 %"offset1_val" to i8*
  store i8* %".287", i8** %"p_src1"
  %".289" = trunc i64 65 to i8
  %"p_src1_val" = load i8*, i8** %"p_src1"
  store i8 %".289", i8* %"p_src1_val"
  %"src_int_val.2" = load i64, i64* %"src_int"
  %"add.2" = add i64 %"src_int_val.2", 2
  store i64 %"add.2", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".292" = inttoptr i64 %"offset2_val" to i8*
  store i8* %".292", i8** %"p_src2"
  %".294" = trunc i64 65 to i8
  %"p_src2_val" = load i8*, i8** %"p_src2"
  store i8 %".294", i8* %"p_src2_val"
  %"src_int_val.3" = load i64, i64* %"src_int"
  %"add.3" = add i64 %"src_int_val.3", 3
  store i64 %"add.3", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".297" = inttoptr i64 %"offset3_val" to i8*
  store i8* %".297", i8** %"p_src3"
  %".299" = trunc i64 65 to i8
  %"p_src3_val" = load i8*, i8** %"p_src3"
  store i8 %".299", i8* %"p_src3_val"
  %"src_int_val.4" = load i64, i64* %"src_int"
  %"add.4" = add i64 %"src_int_val.4", 4
  store i64 %"add.4", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".302" = inttoptr i64 %"offset4_val" to i8*
  store i8* %".302", i8** %"p_src4"
  %".304" = trunc i64 65 to i8
  %"p_src4_val" = load i8*, i8** %"p_src4"
  store i8 %".304", i8* %"p_src4_val"
  %"src_int_val.5" = load i64, i64* %"src_int"
  %"add.5" = add i64 %"src_int_val.5", 5
  store i64 %"add.5", i64* %"offset5"
  %"offset5_val" = load i64, i64* %"offset5"
  %".307" = inttoptr i64 %"offset5_val" to i8*
  store i8* %".307", i8** %"p_src5"
  %".309" = trunc i64 32 to i8
  %"p_src5_val" = load i8*, i8** %"p_src5"
  store i8 %".309", i8* %"p_src5_val"
  %"src_int_val.6" = load i64, i64* %"src_int"
  %"add.6" = add i64 %"src_int_val.6", 6
  store i64 %"add.6", i64* %"offset6"
  %"offset6_val" = load i64, i64* %"offset6"
  %".312" = inttoptr i64 %"offset6_val" to i8*
  store i8* %".312", i8** %"p_src6"
  %".314" = trunc i64 5 to i8
  %"p_src6_val" = load i8*, i8** %"p_src6"
  store i8 %".314", i8* %"p_src6_val"
  %"src_int_val.7" = load i64, i64* %"src_int"
  %"add.7" = add i64 %"src_int_val.7", 7
  store i64 %"add.7", i64* %"offset7"
  %"offset7_val" = load i64, i64* %"offset7"
  %".317" = inttoptr i64 %"offset7_val" to i8*
  store i8* %".317", i8** %"p_src7"
  %".319" = trunc i64 0 to i8
  %"p_src7_val" = load i8*, i8** %"p_src7"
  store i8 %".319", i8* %"p_src7_val"
  %".321" = call i8* @"malloc"(i64 32)
  store i8* %".321", i8** %"dest"
  %"src_val.1" = load i8*, i8** %"src"
  %"dest_val" = load i8*, i8** %"dest"
  %".323" = call i64 @"lz4_decompress"(i8* %"src_val.1", i8* %"dest_val", i64 8, i64 32)
  store i64 %".323", i64* %"decomp_size"
  %"dest_val.1" = load i8*, i8** %"dest"
  %".325" = ptrtoint i8* %"dest_val.1" to i64
  store i64 %".325", i64* %"dest_int"
  %"dest_int_val" = load i64, i64* %"dest_int"
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  %"add.8" = add i64 %"dest_int_val", %"decomp_size_val"
  store i64 %"add.8", i64* %"offset_null"
  %"offset_null_val" = load i64, i64* %"offset_null"
  %".328" = inttoptr i64 %"offset_null_val" to i8*
  store i8* %".328", i8** %"p_null"
  %".330" = trunc i64 0 to i8
  %"p_null_val" = load i8*, i8** %"p_null"
  store i8 %".330", i8* %"p_null_val"
  %".332" = bitcast [22 x i8]* @".str.26" to i8*
  %".333" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".332", i8 %".333")
  %"dest_val.2" = load i8*, i8** %"dest"
  %".335" = trunc i64 11 to i8
  call void @"print_string"(i64 23, i64 10, i8* %"dest_val.2", i8 %".335")
  %"src_val.2" = load i8*, i8** %"src"
  call void @"free"(i8* %"src_val.2")
  %"dest_val.3" = load i8*, i8** %"dest"
  call void @"free"(i8* %"dest_val.3")
  call void @"init_zram"()
  %".340" = call i8* @"malloc"(i64 4096)
  store i8* %".340", i8** %"z_page"
  %"z_page_val" = load i8*, i8** %"z_page"
  store i8* %"z_page_val", i8** %"p_z"
  store i64 0, i64* %"k"
  br label %"while.cond.1"
while.cond.1:
  %"k_val" = load i64, i64* %"k"
  %"lt.1" = icmp slt i64 %"k_val", 4096
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"z_page_val.1" = load i8*, i8** %"z_page"
  %".346" = ptrtoint i8* %"z_page_val.1" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.9" = add i64 %".346", %"k_val.1"
  store i64 %"add.9", i64* %"off"
  %"off_val" = load i64, i64* %"off"
  %".348" = inttoptr i64 %"off_val" to i8*
  store i8* %".348", i8** %"p_byte"
  %".350" = trunc i64 67 to i8
  %"p_byte_val" = load i8*, i8** %"p_byte"
  store i8 %".350", i8* %"p_byte_val"
  %"k_val.2" = load i64, i64* %"k"
  %"add.10" = add i64 %"k_val.2", 1
  store i64 %"add.10", i64* %"k"
  br label %"while.cond.1"
while.end.1:
  %"z_page_val.2" = load i8*, i8** %"z_page"
  %".354" = call i64 @"zram_write"(i64 0, i8* %"z_page_val.2")
  store i64 %".354", i64* %"w_status"
  store i64 0, i64* %"z"
  br label %"while.cond.2"
while.cond.2:
  %"z_val" = load i64, i64* %"z"
  %"lt.2" = icmp slt i64 %"z_val", 4096
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"z_page_val.3" = load i8*, i8** %"z_page"
  %".359" = ptrtoint i8* %"z_page_val.3" to i64
  %"z_val.1" = load i64, i64* %"z"
  %"add.11" = add i64 %".359", %"z_val.1"
  store i64 %"add.11", i64* %"off"
  %"off_val.1" = load i64, i64* %"off"
  %".361" = inttoptr i64 %"off_val.1" to i8*
  store i8* %".361", i8** %"p_byte"
  %".363" = trunc i64 0 to i8
  %"p_byte_val.1" = load i8*, i8** %"p_byte"
  store i8 %".363", i8* %"p_byte_val.1"
  %"z_val.2" = load i64, i64* %"z"
  %"add.12" = add i64 %"z_val.2", 1
  store i64 %"add.12", i64* %"z"
  br label %"while.cond.2"
while.end.2:
  %"z_page_val.4" = load i8*, i8** %"z_page"
  %".367" = call i64 @"zram_read"(i64 0, i8* %"z_page_val.4")
  store i64 %".367", i64* %"r_status"
  %"p_z_val" = load i8*, i8** %"p_z"
  %".369" = load i8, i8* %"p_z_val"
  store i8 %".369", i8* %"char0"
  %"z_page_val.5" = load i8*, i8** %"z_page"
  %".371" = ptrtoint i8* %"z_page_val.5" to i64
  %"add.13" = add i64 %".371", 1
  store i64 %"add.13", i64* %"offset_c1"
  %"offset_c1_val" = load i64, i64* %"offset_c1"
  %".373" = inttoptr i64 %"offset_c1_val" to i8*
  store i8* %".373", i8** %"p_c1"
  %"p_c1_val" = load i8*, i8** %"p_c1"
  %".375" = load i8, i8* %"p_c1_val"
  store i8 %".375", i8* %"char1"
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".378" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  store i64* %".378", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  %".380" = load i64, i64* %"p_free_val"
  store i64 %".380", i64* %"free_ptr"
  %"free_ptr_val" = load i64, i64* %"free_ptr"
  %"sub" = sub i64 %"free_ptr_val", 4198400
  store i64 %"sub", i64* %"comp_size"
  %".383" = bitcast [25 x i8]* @".str.27" to i8*
  %".384" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".383", i8 %".384")
  %"char0_val" = load i8, i8* %"char0"
  %".386" = zext i8 %"char0_val" to i64
  %".387" = trunc i64 10 to i8
  call void @"print_hex"(i64 26, i64 11, i64 %".386", i8 %".387")
  %"char1_val" = load i8, i8* %"char1"
  %".389" = zext i8 %"char1_val" to i64
  %".390" = trunc i64 10 to i8
  call void @"print_hex"(i64 45, i64 11, i64 %".389", i8 %".390")
  %".392" = bitcast [7 x i8]* @".str.28" to i8*
  %".393" = trunc i64 10 to i8
  call void @"print_string"(i64 64, i64 11, i8* %".392", i8 %".393")
  %"comp_size_val" = load i64, i64* %"comp_size"
  %".395" = trunc i64 10 to i8
  call void @"print_hex"(i64 70, i64 11, i64 %"comp_size_val", i8 %".395")
  %"z_page_val.6" = load i8*, i8** %"z_page"
  call void @"free"(i8* %"z_page_val.6")
  %".398" = call i8* @"malloc"(i64 64)
  store i8* %".398", i8** %"archive"
  %"archive_val" = load i8*, i8** %"archive"
  %".400" = ptrtoint i8* %"archive_val" to i64
  store i64 %".400", i64* %"arch_int"
  %"arch_int_val" = load i64, i64* %"arch_int"
  %".402" = inttoptr i64 %"arch_int_val" to i32*
  store i32* %".402", i32** %"p_arch"
  %".404" = trunc i64 1179866691 to i32
  %"p_arch_val" = load i32*, i32** %"p_arch"
  store i32 %".404", i32* %"p_arch_val"
  %"arch_int_val.1" = load i64, i64* %"arch_int"
  %"add.14" = add i64 %"arch_int_val.1", 4
  store i64 %"add.14", i64* %"arch_off4"
  %"arch_off4_val" = load i64, i64* %"arch_off4"
  %".407" = inttoptr i64 %"arch_off4_val" to i32*
  store i32* %".407", i32** %"p_off4"
  %".409" = trunc i64 1 to i32
  %"p_off4_val" = load i32*, i32** %"p_off4"
  store i32 %".409", i32* %"p_off4_val"
  %"arch_int_val.2" = load i64, i64* %"arch_int"
  %"add.15" = add i64 %"arch_int_val.2", 8
  store i64 %"add.15", i64* %"fn_addr"
  %"fn_addr_val" = load i64, i64* %"fn_addr"
  %".412" = inttoptr i64 %"fn_addr_val" to i8*
  store i8* %".412", i8** %"p_fn"
  %".414" = trunc i64 116 to i8
  %"p_fn_val" = load i8*, i8** %"p_fn"
  store i8 %".414", i8* %"p_fn_val"
  %"fn_addr_val.1" = load i64, i64* %"fn_addr"
  %"add.16" = add i64 %"fn_addr_val.1", 1
  store i64 %"add.16", i64* %"fn_off1"
  %"fn_off1_val" = load i64, i64* %"fn_off1"
  %".417" = inttoptr i64 %"fn_off1_val" to i8*
  store i8* %".417", i8** %"p_fn1"
  %".419" = trunc i64 101 to i8
  %"p_fn1_val" = load i8*, i8** %"p_fn1"
  store i8 %".419", i8* %"p_fn1_val"
  %"fn_addr_val.2" = load i64, i64* %"fn_addr"
  %"add.17" = add i64 %"fn_addr_val.2", 2
  store i64 %"add.17", i64* %"fn_off2"
  %"fn_off2_val" = load i64, i64* %"fn_off2"
  %".422" = inttoptr i64 %"fn_off2_val" to i8*
  store i8* %".422", i8** %"p_fn2"
  %".424" = trunc i64 115 to i8
  %"p_fn2_val" = load i8*, i8** %"p_fn2"
  store i8 %".424", i8* %"p_fn2_val"
  %"fn_addr_val.3" = load i64, i64* %"fn_addr"
  %"add.18" = add i64 %"fn_addr_val.3", 3
  store i64 %"add.18", i64* %"fn_off3"
  %"fn_off3_val" = load i64, i64* %"fn_off3"
  %".427" = inttoptr i64 %"fn_off3_val" to i8*
  store i8* %".427", i8** %"p_fn3"
  %".429" = trunc i64 116 to i8
  %"p_fn3_val" = load i8*, i8** %"p_fn3"
  store i8 %".429", i8* %"p_fn3_val"
  %"fn_addr_val.4" = load i64, i64* %"fn_addr"
  %"add.19" = add i64 %"fn_addr_val.4", 4
  store i64 %"add.19", i64* %"fn_off4"
  %"fn_off4_val" = load i64, i64* %"fn_off4"
  %".432" = inttoptr i64 %"fn_off4_val" to i8*
  store i8* %".432", i8** %"p_fn4"
  %".434" = trunc i64 46 to i8
  %"p_fn4_val" = load i8*, i8** %"p_fn4"
  store i8 %".434", i8* %"p_fn4_val"
  %"fn_addr_val.5" = load i64, i64* %"fn_addr"
  %"add.20" = add i64 %"fn_addr_val.5", 5
  store i64 %"add.20", i64* %"fn_off5"
  %"fn_off5_val" = load i64, i64* %"fn_off5"
  %".437" = inttoptr i64 %"fn_off5_val" to i8*
  store i8* %".437", i8** %"p_fn5"
  %".439" = trunc i64 116 to i8
  %"p_fn5_val" = load i8*, i8** %"p_fn5"
  store i8 %".439", i8* %"p_fn5_val"
  %"fn_addr_val.6" = load i64, i64* %"fn_addr"
  %"add.21" = add i64 %"fn_addr_val.6", 6
  store i64 %"add.21", i64* %"fn_off6"
  %"fn_off6_val" = load i64, i64* %"fn_off6"
  %".442" = inttoptr i64 %"fn_off6_val" to i8*
  store i8* %".442", i8** %"p_fn6"
  %".444" = trunc i64 120 to i8
  %"p_fn6_val" = load i8*, i8** %"p_fn6"
  store i8 %".444", i8* %"p_fn6_val"
  %"fn_addr_val.7" = load i64, i64* %"fn_addr"
  %"add.22" = add i64 %"fn_addr_val.7", 7
  store i64 %"add.22", i64* %"fn_off7"
  %"fn_off7_val" = load i64, i64* %"fn_off7"
  %".447" = inttoptr i64 %"fn_off7_val" to i8*
  store i8* %".447", i8** %"p_fn7"
  %".449" = trunc i64 116 to i8
  %"p_fn7_val" = load i8*, i8** %"p_fn7"
  store i8 %".449", i8* %"p_fn7_val"
  store i64 8, i64* %"fn_idx"
  br label %"while.cond.3"
while.cond.3:
  %"fn_idx_val" = load i64, i64* %"fn_idx"
  %"lt.3" = icmp slt i64 %"fn_idx_val", 32
  br i1 %"lt.3", label %"while.body.3", label %"while.end.3"
while.body.3:
  %"fn_addr_val.8" = load i64, i64* %"fn_addr"
  %"fn_idx_val.1" = load i64, i64* %"fn_idx"
  %"add.23" = add i64 %"fn_addr_val.8", %"fn_idx_val.1"
  store i64 %"add.23", i64* %"fn_off_z"
  %"fn_off_z_val" = load i64, i64* %"fn_off_z"
  %".455" = inttoptr i64 %"fn_off_z_val" to i8*
  store i8* %".455", i8** %"p_fn_z"
  %".457" = trunc i64 0 to i8
  %"p_fn_z_val" = load i8*, i8** %"p_fn_z"
  store i8 %".457", i8* %"p_fn_z_val"
  %"fn_idx_val.2" = load i64, i64* %"fn_idx"
  %"add.24" = add i64 %"fn_idx_val.2", 1
  store i64 %"add.24", i64* %"fn_idx"
  br label %"while.cond.3"
while.end.3:
  %"fn_addr_val.9" = load i64, i64* %"fn_addr"
  %"add.25" = add i64 %"fn_addr_val.9", 32
  store i64 %"add.25", i64* %"ent_off"
  %"ent_off_val" = load i64, i64* %"ent_off"
  %".462" = inttoptr i64 %"ent_off_val" to i32*
  store i32* %".462", i32** %"p_ent_off"
  %".464" = trunc i64 56 to i32
  %"p_ent_off_val" = load i32*, i32** %"p_ent_off"
  store i32 %".464", i32* %"p_ent_off_val"
  %"fn_addr_val.10" = load i64, i64* %"fn_addr"
  %"add.26" = add i64 %"fn_addr_val.10", 36
  store i64 %"add.26", i64* %"ent_csz"
  %"ent_csz_val" = load i64, i64* %"ent_csz"
  %".467" = inttoptr i64 %"ent_csz_val" to i32*
  store i32* %".467", i32** %"p_ent_csz"
  %".469" = trunc i64 8 to i32
  %"p_ent_csz_val" = load i32*, i32** %"p_ent_csz"
  store i32 %".469", i32* %"p_ent_csz_val"
  %"fn_addr_val.11" = load i64, i64* %"fn_addr"
  %"add.27" = add i64 %"fn_addr_val.11", 40
  store i64 %"add.27", i64* %"ent_usz"
  %"ent_usz_val" = load i64, i64* %"ent_usz"
  %".472" = inttoptr i64 %"ent_usz_val" to i32*
  store i32* %".472", i32** %"p_ent_usz"
  %".474" = trunc i64 9 to i32
  %"p_ent_usz_val" = load i32*, i32** %"p_ent_usz"
  store i32 %".474", i32* %"p_ent_usz_val"
  %"arch_int_val.3" = load i64, i64* %"arch_int"
  %"add.28" = add i64 %"arch_int_val.3", 56
  store i64 %"add.28", i64* %"data_addr"
  %"data_addr_val" = load i64, i64* %"data_addr"
  %".477" = inttoptr i64 %"data_addr_val" to i8*
  store i8* %".477", i8** %"p_data"
  %".479" = trunc i64 80 to i8
  %"p_data_val" = load i8*, i8** %"p_data"
  store i8 %".479", i8* %"p_data_val"
  %"data_addr_val.1" = load i64, i64* %"data_addr"
  %"add.29" = add i64 %"data_addr_val.1", 1
  store i64 %"add.29", i64* %"d_off1"
  %"d_off1_val" = load i64, i64* %"d_off1"
  %".482" = inttoptr i64 %"d_off1_val" to i8*
  store i8* %".482", i8** %"p_d1"
  %".484" = trunc i64 65 to i8
  %"p_d1_val" = load i8*, i8** %"p_d1"
  store i8 %".484", i8* %"p_d1_val"
  %"data_addr_val.2" = load i64, i64* %"data_addr"
  %"add.30" = add i64 %"data_addr_val.2", 2
  store i64 %"add.30", i64* %"d_off2"
  %"d_off2_val" = load i64, i64* %"d_off2"
  %".487" = inttoptr i64 %"d_off2_val" to i8*
  store i8* %".487", i8** %"p_d2"
  %".489" = trunc i64 65 to i8
  %"p_d2_val" = load i8*, i8** %"p_d2"
  store i8 %".489", i8* %"p_d2_val"
  %"data_addr_val.3" = load i64, i64* %"data_addr"
  %"add.31" = add i64 %"data_addr_val.3", 3
  store i64 %"add.31", i64* %"d_off3"
  %"d_off3_val" = load i64, i64* %"d_off3"
  %".492" = inttoptr i64 %"d_off3_val" to i8*
  store i8* %".492", i8** %"p_d3"
  %".494" = trunc i64 65 to i8
  %"p_d3_val" = load i8*, i8** %"p_d3"
  store i8 %".494", i8* %"p_d3_val"
  %"data_addr_val.4" = load i64, i64* %"data_addr"
  %"add.32" = add i64 %"data_addr_val.4", 4
  store i64 %"add.32", i64* %"d_off4"
  %"d_off4_val" = load i64, i64* %"d_off4"
  %".497" = inttoptr i64 %"d_off4_val" to i8*
  store i8* %".497", i8** %"p_d4"
  %".499" = trunc i64 65 to i8
  %"p_d4_val" = load i8*, i8** %"p_d4"
  store i8 %".499", i8* %"p_d4_val"
  %"data_addr_val.5" = load i64, i64* %"data_addr"
  %"add.33" = add i64 %"data_addr_val.5", 5
  store i64 %"add.33", i64* %"d_off5"
  %"d_off5_val" = load i64, i64* %"d_off5"
  %".502" = inttoptr i64 %"d_off5_val" to i8*
  store i8* %".502", i8** %"p_d5"
  %".504" = trunc i64 32 to i8
  %"p_d5_val" = load i8*, i8** %"p_d5"
  store i8 %".504", i8* %"p_d5_val"
  %"data_addr_val.6" = load i64, i64* %"data_addr"
  %"add.34" = add i64 %"data_addr_val.6", 6
  store i64 %"add.34", i64* %"d_off6"
  %"d_off6_val" = load i64, i64* %"d_off6"
  %".507" = inttoptr i64 %"d_off6_val" to i8*
  store i8* %".507", i8** %"p_d6"
  %".509" = trunc i64 5 to i8
  %"p_d6_val" = load i8*, i8** %"p_d6"
  store i8 %".509", i8* %"p_d6_val"
  %"data_addr_val.7" = load i64, i64* %"data_addr"
  %"add.35" = add i64 %"data_addr_val.7", 7
  store i64 %"add.35", i64* %"d_off7"
  %"d_off7_val" = load i64, i64* %"d_off7"
  %".512" = inttoptr i64 %"d_off7_val" to i8*
  store i8* %".512", i8** %"p_d7"
  %".514" = trunc i64 0 to i8
  %"p_d7_val" = load i8*, i8** %"p_d7"
  store i8 %".514", i8* %"p_d7_val"
  %"archive_val.1" = load i8*, i8** %"archive"
  %".516" = bitcast [9 x i8]* @".str.29" to i8*
  %".517" = call i64 @"cvfs_open"(i8* %"archive_val.1", i8* %".516")
  store i64 %".517", i64* %"fd"
  %".519" = call i8* @"malloc"(i64 32)
  store i8* %".519", i8** %"out_buf"
  %"archive_val.2" = load i8*, i8** %"archive"
  %"fd_val" = load i64, i64* %"fd"
  %"out_buf_val" = load i8*, i8** %"out_buf"
  %".521" = call i64 @"cvfs_read"(i8* %"archive_val.2", i64 %"fd_val", i8* %"out_buf_val")
  store i64 %".521", i64* %"read_len"
  %"out_buf_val.1" = load i8*, i8** %"out_buf"
  %".523" = ptrtoint i8* %"out_buf_val.1" to i64
  store i64 %".523", i64* %"out_buf_int"
  %"out_buf_int_val" = load i64, i64* %"out_buf_int"
  %"read_len_val" = load i64, i64* %"read_len"
  %"add.36" = add i64 %"out_buf_int_val", %"read_len_val"
  store i64 %"add.36", i64* %"null_off"
  %"null_off_val" = load i64, i64* %"null_off"
  %".526" = inttoptr i64 %"null_off_val" to i8*
  store i8* %".526", i8** %"p_out_null"
  %".528" = trunc i64 0 to i8
  %"p_out_null_val" = load i8*, i8** %"p_out_null"
  store i8 %".528", i8* %"p_out_null_val"
  %".530" = bitcast [17 x i8]* @".str.30" to i8*
  %".531" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 12, i8* %".530", i8 %".531")
  %"out_buf_val.2" = load i8*, i8** %"out_buf"
  %".533" = trunc i64 11 to i8
  call void @"print_string"(i64 18, i64 12, i8* %"out_buf_val.2", i8 %".533")
  %"archive_val.3" = load i8*, i8** %"archive"
  call void @"free"(i8* %"archive_val.3")
  %"out_buf_val.3" = load i8*, i8** %"out_buf"
  call void @"free"(i8* %"out_buf_val.3")
  call void @"init_keyboard"()
  %".538" = call i8* @"malloc"(i64 8)
  store i8* %".538", i8** %"kbd_buf"
  %".540" = trunc i64 16 to i8
  %"kbd_buf_val" = load i8*, i8** %"kbd_buf"
  %".541" = call i64 @"scancode_to_utf8"(i8 %".540", i8* %"kbd_buf_val")
  store i64 %".541", i64* %"len1"
  %"kbd_buf_val.1" = load i8*, i8** %"kbd_buf"
  %".543" = ptrtoint i8* %"kbd_buf_val.1" to i64
  store i64 %".543", i64* %"kbd_buf_int"
  %"kbd_buf_int_val" = load i64, i64* %"kbd_buf_int"
  %"len1_val" = load i64, i64* %"len1"
  %"add.37" = add i64 %"kbd_buf_int_val", %"len1_val"
  store i64 %"add.37", i64* %"kbd_null_off1"
  %"kbd_null_off1_val" = load i64, i64* %"kbd_null_off1"
  %".546" = inttoptr i64 %"kbd_null_off1_val" to i8*
  store i8* %".546", i8** %"p_kbd_null1"
  %".548" = trunc i64 0 to i8
  %"p_kbd_null1_val" = load i8*, i8** %"p_kbd_null1"
  store i8 %".548", i8* %"p_kbd_null1_val"
  %".550" = bitcast [10 x i8]* @".str.31" to i8*
  %".551" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".550", i8 %".551")
  %"kbd_buf_val.2" = load i8*, i8** %"kbd_buf"
  %".553" = trunc i64 11 to i8
  call void @"print_string"(i64 11, i64 13, i8* %"kbd_buf_val.2", i8 %".553")
  %".555" = trunc i64 26 to i8
  %"kbd_buf_val.3" = load i8*, i8** %"kbd_buf"
  %".556" = call i64 @"scancode_to_utf8"(i8 %".555", i8* %"kbd_buf_val.3")
  store i64 %".556", i64* %"len2"
  %"kbd_buf_int_val.1" = load i64, i64* %"kbd_buf_int"
  %"len2_val" = load i64, i64* %"len2"
  %"add.38" = add i64 %"kbd_buf_int_val.1", %"len2_val"
  store i64 %"add.38", i64* %"kbd_null_off2"
  %"kbd_null_off2_val" = load i64, i64* %"kbd_null_off2"
  %".559" = inttoptr i64 %"kbd_null_off2_val" to i8*
  store i8* %".559", i8** %"p_kbd_null2"
  %".561" = trunc i64 0 to i8
  %"p_kbd_null2_val" = load i8*, i8** %"p_kbd_null2"
  store i8 %".561", i8* %"p_kbd_null2_val"
  %"kbd_buf_val.4" = load i8*, i8** %"kbd_buf"
  store i8* %"kbd_buf_val.4", i8** %"p_kbd"
  %"p_kbd_val" = load i8*, i8** %"p_kbd"
  %".564" = load i8, i8* %"p_kbd_val"
  store i8 %".564", i8* %"b0"
  %"kbd_buf_int_val.2" = load i64, i64* %"kbd_buf_int"
  %"add.39" = add i64 %"kbd_buf_int_val.2", 1
  store i64 %"add.39", i64* %"kbd_off1"
  %"kbd_off1_val" = load i64, i64* %"kbd_off1"
  %".567" = inttoptr i64 %"kbd_off1_val" to i8*
  store i8* %".567", i8** %"p_kbd1"
  %"p_kbd1_val" = load i8*, i8** %"p_kbd1"
  %".569" = load i8, i8* %"p_kbd1_val"
  store i8 %".569", i8* %"b1"
  %".571" = bitcast [21 x i8]* @".str.32" to i8*
  %".572" = trunc i64 10 to i8
  call void @"print_string"(i64 15, i64 13, i8* %".571", i8 %".572")
  %"b0_val" = load i8, i8* %"b0"
  %".574" = zext i8 %"b0_val" to i64
  %".575" = trunc i64 11 to i8
  call void @"print_hex"(i64 35, i64 13, i64 %".574", i8 %".575")
  %"b1_val" = load i8, i8* %"b1"
  %".577" = zext i8 %"b1_val" to i64
  %".578" = trunc i64 11 to i8
  call void @"print_hex"(i64 54, i64 13, i64 %".577", i8 %".578")
  %"kbd_buf_val.5" = load i8*, i8** %"kbd_buf"
  call void @"free"(i8* %"kbd_buf_val.5")
  call void @"update_cursor"(i64 2, i64 15)
  call void @"init_scheduler"()
  %".583" = bitcast [31 x i8]* @".str.33" to i8*
  %".584" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 14, i8* %".583", i8 %".584")
  %".586" = call i64 @"get_task1_entry"()
  %"t1_addr" = alloca i64
  store i64 %".586", i64* %"t1_addr"
  %".588" = call i64 @"get_cr3"()
  store i64 %".588", i64* %"cr3_val"
  %"t1_addr_val" = load i64, i64* %"t1_addr"
  %".590" = inttoptr i64 %"t1_addr_val" to i8*
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  %".591" = call i64 @"create_task"(i8* %".590", i64 %"cr3_val_val", i64 15)
  store i64 %".591", i64* %"t1"
  %".593" = call i8* @"malloc"(i64 128)
  store i8* %".593", i8** %"elf_file"
  store i64 0, i64* %"j"
  br label %"while.cond.4"
while.cond.4:
  %"j_val" = load i64, i64* %"j"
  %"lt.4" = icmp slt i64 %"j_val", 128
  br i1 %"lt.4", label %"while.body.4", label %"while.end.4"
while.body.4:
  %"elf_file_val" = load i8*, i8** %"elf_file"
  %".598" = ptrtoint i8* %"elf_file_val" to i64
  %"j_val.1" = load i64, i64* %"j"
  %"add.40" = add i64 %".598", %"j_val.1"
  %"b_addr" = alloca i64
  store i64 %"add.40", i64* %"b_addr"
  %"b_addr_val" = load i64, i64* %"b_addr"
  %".600" = inttoptr i64 %"b_addr_val" to i8*
  %"p_b" = alloca i8*
  store i8* %".600", i8** %"p_b"
  %".602" = trunc i64 0 to i8
  %"p_b_val" = load i8*, i8** %"p_b"
  store i8 %".602", i8* %"p_b_val"
  %"j_val.2" = load i64, i64* %"j"
  %"add.41" = add i64 %"j_val.2", 1
  store i64 %"add.41", i64* %"j"
  br label %"while.cond.4"
while.end.4:
  %"elf_file_val.1" = load i8*, i8** %"elf_file"
  %".606" = bitcast i8* %"elf_file_val.1" to i32*
  %"p_magic" = alloca i32*
  store i32* %".606", i32** %"p_magic"
  %"p_magic_val" = load i32*, i32** %"p_magic"
  %".608" = trunc i64 1179403647 to i32
  store i32 %".608", i32* %"p_magic_val"
  %"elf_file_val.2" = load i8*, i8** %"elf_file"
  %".610" = ptrtoint i8* %"elf_file_val.2" to i64
  %"add.42" = add i64 %".610", 4
  %"off4" = alloca i64
  store i64 %"add.42", i64* %"off4"
  %"off4_val" = load i64, i64* %"off4"
  %".612" = inttoptr i64 %"off4_val" to i8*
  %"class_ptr" = alloca i8*
  store i8* %".612", i8** %"class_ptr"
  %".614" = trunc i64 2 to i8
  %"class_ptr_val" = load i8*, i8** %"class_ptr"
  store i8 %".614", i8* %"class_ptr_val"
  %"elf_file_val.3" = load i8*, i8** %"elf_file"
  %".616" = ptrtoint i8* %"elf_file_val.3" to i64
  %"add.43" = add i64 %".616", 5
  %"off5" = alloca i64
  store i64 %"add.43", i64* %"off5"
  %"off5_val" = load i64, i64* %"off5"
  %".618" = inttoptr i64 %"off5_val" to i8*
  %"data_ptr" = alloca i8*
  store i8* %".618", i8** %"data_ptr"
  %".620" = trunc i64 1 to i8
  %"data_ptr_val" = load i8*, i8** %"data_ptr"
  store i8 %".620", i8* %"data_ptr_val"
  %"elf_file_val.4" = load i8*, i8** %"elf_file"
  %".622" = ptrtoint i8* %"elf_file_val.4" to i64
  %"add.44" = add i64 %".622", 6
  %"off6" = alloca i64
  store i64 %"add.44", i64* %"off6"
  %"off6_val" = load i64, i64* %"off6"
  %".624" = inttoptr i64 %"off6_val" to i8*
  %"ver_ptr" = alloca i8*
  store i8* %".624", i8** %"ver_ptr"
  %".626" = trunc i64 1 to i8
  %"ver_ptr_val" = load i8*, i8** %"ver_ptr"
  store i8 %".626", i8* %"ver_ptr_val"
  %"elf_file_val.5" = load i8*, i8** %"elf_file"
  %".628" = ptrtoint i8* %"elf_file_val.5" to i64
  %"add.45" = add i64 %".628", 16
  %"off16" = alloca i64
  store i64 %"add.45", i64* %"off16"
  %"off16_val" = load i64, i64* %"off16"
  %".630" = inttoptr i64 %"off16_val" to i16*
  %"type_ptr" = alloca i16*
  store i16* %".630", i16** %"type_ptr"
  %".632" = trunc i64 2 to i16
  %"type_ptr_val" = load i16*, i16** %"type_ptr"
  store i16 %".632", i16* %"type_ptr_val"
  %"elf_file_val.6" = load i8*, i8** %"elf_file"
  %".634" = ptrtoint i8* %"elf_file_val.6" to i64
  %"add.46" = add i64 %".634", 18
  %"off18" = alloca i64
  store i64 %"add.46", i64* %"off18"
  %"off18_val" = load i64, i64* %"off18"
  %".636" = inttoptr i64 %"off18_val" to i16*
  %"mach_ptr" = alloca i16*
  store i16* %".636", i16** %"mach_ptr"
  %".638" = trunc i64 62 to i16
  %"mach_ptr_val" = load i16*, i16** %"mach_ptr"
  store i16 %".638", i16* %"mach_ptr_val"
  %"vaddr_val" = alloca i64
  store i64 536870912, i64* %"vaddr_val"
  %"elf_file_val.7" = load i8*, i8** %"elf_file"
  %".641" = ptrtoint i8* %"elf_file_val.7" to i64
  %"add.47" = add i64 %".641", 24
  %"off24" = alloca i64
  store i64 %"add.47", i64* %"off24"
  %"off24_val" = load i64, i64* %"off24"
  %".643" = inttoptr i64 %"off24_val" to i64*
  %"entry_ptr" = alloca i64*
  store i64* %".643", i64** %"entry_ptr"
  %"vaddr_val_val" = load i64, i64* %"vaddr_val"
  %"entry_ptr_val" = load i64*, i64** %"entry_ptr"
  store i64 %"vaddr_val_val", i64* %"entry_ptr_val"
  %"elf_file_val.8" = load i8*, i8** %"elf_file"
  %".646" = ptrtoint i8* %"elf_file_val.8" to i64
  %"add.48" = add i64 %".646", 32
  %"off32" = alloca i64
  store i64 %"add.48", i64* %"off32"
  %"off32_val" = load i64, i64* %"off32"
  %".648" = inttoptr i64 %"off32_val" to i64*
  %"phoff_ptr" = alloca i64*
  store i64* %".648", i64** %"phoff_ptr"
  %"phoff_ptr_val" = load i64*, i64** %"phoff_ptr"
  store i64 64, i64* %"phoff_ptr_val"
  %"elf_file_val.9" = load i8*, i8** %"elf_file"
  %".651" = ptrtoint i8* %"elf_file_val.9" to i64
  %"add.49" = add i64 %".651", 52
  %"off52" = alloca i64
  store i64 %"add.49", i64* %"off52"
  %"off52_val" = load i64, i64* %"off52"
  %".653" = inttoptr i64 %"off52_val" to i16*
  %"ehsz_ptr" = alloca i16*
  store i16* %".653", i16** %"ehsz_ptr"
  %".655" = trunc i64 64 to i16
  %"ehsz_ptr_val" = load i16*, i16** %"ehsz_ptr"
  store i16 %".655", i16* %"ehsz_ptr_val"
  %"elf_file_val.10" = load i8*, i8** %"elf_file"
  %".657" = ptrtoint i8* %"elf_file_val.10" to i64
  %"add.50" = add i64 %".657", 54
  %"off54" = alloca i64
  store i64 %"add.50", i64* %"off54"
  %"off54_val" = load i64, i64* %"off54"
  %".659" = inttoptr i64 %"off54_val" to i16*
  %"phent_ptr" = alloca i16*
  store i16* %".659", i16** %"phent_ptr"
  %".661" = trunc i64 56 to i16
  %"phent_ptr_val" = load i16*, i16** %"phent_ptr"
  store i16 %".661", i16* %"phent_ptr_val"
  %"elf_file_val.11" = load i8*, i8** %"elf_file"
  %".663" = ptrtoint i8* %"elf_file_val.11" to i64
  %"add.51" = add i64 %".663", 56
  %"off56" = alloca i64
  store i64 %"add.51", i64* %"off56"
  %"off56_val" = load i64, i64* %"off56"
  %".665" = inttoptr i64 %"off56_val" to i16*
  %"phnum_ptr" = alloca i16*
  store i16* %".665", i16** %"phnum_ptr"
  %".667" = trunc i64 1 to i16
  %"phnum_ptr_val" = load i16*, i16** %"phnum_ptr"
  store i16 %".667", i16* %"phnum_ptr_val"
  %"elf_file_val.12" = load i8*, i8** %"elf_file"
  %".669" = ptrtoint i8* %"elf_file_val.12" to i64
  %"add.52" = add i64 %".669", 64
  %"off64" = alloca i64
  store i64 %"add.52", i64* %"off64"
  %"off64_val" = load i64, i64* %"off64"
  %".671" = inttoptr i64 %"off64_val" to i32*
  %"ph_type_ptr" = alloca i32*
  store i32* %".671", i32** %"ph_type_ptr"
  %".673" = trunc i64 1 to i32
  %"ph_type_ptr_val" = load i32*, i32** %"ph_type_ptr"
  store i32 %".673", i32* %"ph_type_ptr_val"
  %"elf_file_val.13" = load i8*, i8** %"elf_file"
  %".675" = ptrtoint i8* %"elf_file_val.13" to i64
  %"add.53" = add i64 %".675", 68
  %"off68" = alloca i64
  store i64 %"add.53", i64* %"off68"
  %"off68_val" = load i64, i64* %"off68"
  %".677" = inttoptr i64 %"off68_val" to i32*
  %"ph_flags_ptr" = alloca i32*
  store i32* %".677", i32** %"ph_flags_ptr"
  %".679" = trunc i64 7 to i32
  %"ph_flags_ptr_val" = load i32*, i32** %"ph_flags_ptr"
  store i32 %".679", i32* %"ph_flags_ptr_val"
  %"elf_file_val.14" = load i8*, i8** %"elf_file"
  %".681" = ptrtoint i8* %"elf_file_val.14" to i64
  %"add.54" = add i64 %".681", 72
  %"off72" = alloca i64
  store i64 %"add.54", i64* %"off72"
  %"off72_val" = load i64, i64* %"off72"
  %".683" = inttoptr i64 %"off72_val" to i64*
  %"ph_offset_ptr" = alloca i64*
  store i64* %".683", i64** %"ph_offset_ptr"
  %"ph_offset_ptr_val" = load i64*, i64** %"ph_offset_ptr"
  store i64 120, i64* %"ph_offset_ptr_val"
  %"elf_file_val.15" = load i8*, i8** %"elf_file"
  %".686" = ptrtoint i8* %"elf_file_val.15" to i64
  %"add.55" = add i64 %".686", 80
  %"off80" = alloca i64
  store i64 %"add.55", i64* %"off80"
  %"off80_val" = load i64, i64* %"off80"
  %".688" = inttoptr i64 %"off80_val" to i64*
  %"ph_vaddr_ptr" = alloca i64*
  store i64* %".688", i64** %"ph_vaddr_ptr"
  %"vaddr_val_val.1" = load i64, i64* %"vaddr_val"
  %"ph_vaddr_ptr_val" = load i64*, i64** %"ph_vaddr_ptr"
  store i64 %"vaddr_val_val.1", i64* %"ph_vaddr_ptr_val"
  %"elf_file_val.16" = load i8*, i8** %"elf_file"
  %".691" = ptrtoint i8* %"elf_file_val.16" to i64
  %"add.56" = add i64 %".691", 96
  %"off96" = alloca i64
  store i64 %"add.56", i64* %"off96"
  %"off96_val" = load i64, i64* %"off96"
  %".693" = inttoptr i64 %"off96_val" to i64*
  %"ph_filesz_ptr" = alloca i64*
  store i64* %".693", i64** %"ph_filesz_ptr"
  %"ph_filesz_ptr_val" = load i64*, i64** %"ph_filesz_ptr"
  store i64 25, i64* %"ph_filesz_ptr_val"
  %"elf_file_val.17" = load i8*, i8** %"elf_file"
  %".696" = ptrtoint i8* %"elf_file_val.17" to i64
  %"add.57" = add i64 %".696", 104
  %"off104" = alloca i64
  store i64 %"add.57", i64* %"off104"
  %"off104_val" = load i64, i64* %"off104"
  %".698" = inttoptr i64 %"off104_val" to i64*
  %"ph_memsz_ptr" = alloca i64*
  store i64* %".698", i64** %"ph_memsz_ptr"
  %"ph_memsz_ptr_val" = load i64*, i64** %"ph_memsz_ptr"
  store i64 25, i64* %"ph_memsz_ptr_val"
  %".701" = call i64 @"get_mock_elf_entry"()
  %"add.58" = add i64 %".701", 8
  store i64 %"add.58", i64* %"code_src"
  %"elf_file_val.18" = load i8*, i8** %"elf_file"
  %".703" = ptrtoint i8* %"elf_file_val.18" to i64
  %"add.59" = add i64 %".703", 120
  store i64 %"add.59", i64* %"code_dest"
  store i64 0, i64* %"k_copy"
  br label %"while.cond.5"
while.cond.5:
  %"k_copy_val" = load i64, i64* %"k_copy"
  %"lt.5" = icmp slt i64 %"k_copy_val", 25
  br i1 %"lt.5", label %"while.body.5", label %"while.end.5"
while.body.5:
  %"code_src_val" = load i64, i64* %"code_src"
  %"k_copy_val.1" = load i64, i64* %"k_copy"
  %"add.60" = add i64 %"code_src_val", %"k_copy_val.1"
  store i64 %"add.60", i64* %"src_byte_addr"
  %"src_byte_addr_val" = load i64, i64* %"src_byte_addr"
  %".709" = inttoptr i64 %"src_byte_addr_val" to i8*
  store i8* %".709", i8** %"p_src"
  %"code_dest_val" = load i64, i64* %"code_dest"
  %"k_copy_val.2" = load i64, i64* %"k_copy"
  %"add.61" = add i64 %"code_dest_val", %"k_copy_val.2"
  store i64 %"add.61", i64* %"dest_byte_addr"
  %"dest_byte_addr_val" = load i64, i64* %"dest_byte_addr"
  %".712" = inttoptr i64 %"dest_byte_addr_val" to i8*
  store i8* %".712", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".714" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".714", i8* %"p_dest_val"
  %"k_copy_val.3" = load i64, i64* %"k_copy"
  %"add.62" = add i64 %"k_copy_val.3", 1
  store i64 %"add.62", i64* %"k_copy"
  br label %"while.cond.5"
while.end.5:
  %"elf_file_val.19" = load i8*, i8** %"elf_file"
  %".718" = call i64 @"elf_load_and_spawn"(i8* %"elf_file_val.19", i64 128, i64 15)
  store i64 %".718", i64* %"t2"
  %"elf_file_val.20" = load i8*, i8** %"elf_file"
  %".720" = call i64 @"elf_load_and_spawn"(i8* %"elf_file_val.20", i64 128, i64 14)
  store i64 %".720", i64* %"t3"
  %"elf_file_val.21" = load i8*, i8** %"elf_file"
  call void @"free"(i8* %"elf_file_val.21")
  %".723" = bitcast [13 x i8]* @".str.34" to i8*
  %".724" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 15, i8* %".723", i8 %".724")
  %"t1_val" = load i64, i64* %"t1"
  %".726" = trunc i64 10 to i8
  call void @"print_hex"(i64 14, i64 15, i64 %"t1_val", i8 %".726")
  %".728" = bitcast [22 x i8]* @".str.35" to i8*
  %".729" = trunc i64 10 to i8
  call void @"print_string"(i64 25, i64 15, i8* %".728", i8 %".729")
  %"t2_val" = load i64, i64* %"t2"
  %".731" = trunc i64 10 to i8
  call void @"print_hex"(i64 46, i64 15, i64 %"t2_val", i8 %".731")
  %".733" = bitcast [20 x i8]* @".str.36" to i8*
  %".734" = trunc i64 10 to i8
  call void @"print_string"(i64 57, i64 15, i8* %".733", i8 %".734")
  %"t3_val" = load i64, i64* %"t3"
  %".736" = trunc i64 10 to i8
  call void @"print_hex"(i64 76, i64 15, i64 %"t3_val", i8 %".736")
  call void @"yield_task"()
  %".739" = trunc i64 9 to i8
  call void @"clear_screen"(i8 %".739")
  %".741" = bitcast [42 x i8]* @".str.37" to i8*
  %".742" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 0, i8* %".741", i8 %".742")
  %".744" = bitcast [42 x i8]* @".str.38" to i8*
  %".745" = trunc i64 15 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".744", i8 %".745")
  %".747" = bitcast [42 x i8]* @".str.39" to i8*
  %".748" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".747", i8 %".748")
  %".750" = call i64 @"init_ahci"()
  store i64 %".750", i64* %"ahci_res"
  %"ahci_res_val" = load i64, i64* %"ahci_res"
  %"lt.6" = icmp slt i64 %"ahci_res_val", 1
  br i1 %"lt.6", label %"if.then", label %"if.else"
if.then:
  %".753" = bitcast [48 x i8]* @".str.40" to i8*
  %".754" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".753", i8 %".754")
  %"ahci_res_val.1" = load i64, i64* %"ahci_res"
  %".756" = trunc i64 12 to i8
  call void @"print_hex"(i64 48, i64 4, i64 %"ahci_res_val.1", i8 %".756")
  br label %"if.merge"
if.merge:
  %".803" = bitcast [42 x i8]* @".str.49" to i8*
  %".804" = trunc i64 15 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".803", i8 %".804")
  %".806" = bitcast [70 x i8]* @".str.50" to i8*
  %".807" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".806", i8 %".807")
  call void @"update_cursor"(i64 2, i64 12)
  store i64 2, i64* %"cur_col"
  store i64 12, i64* %"cur_row"
  %".812" = trunc i64 0 to i8
  store i8 %".812", i8* %"scancode"
  store i64 0, i64* %"char_len"
  %".815" = call i8* @"malloc"(i64 8)
  store i8* %".815", i8** %"kbd_buf"
  %"kbd_buf_val.6" = load i8*, i8** %"kbd_buf"
  %".817" = ptrtoint i8* %"kbd_buf_val.6" to i64
  store i64 %".817", i64* %"kbd_buf_int"
  %"kbd_buf_val.7" = load i8*, i8** %"kbd_buf"
  store i8* %"kbd_buf_val.7", i8** %"p_kbd"
  br label %"while.cond.6"
if.else:
  %".759" = bitcast [52 x i8]* @".str.41" to i8*
  %".760" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".759", i8 %".760")
  %".762" = call i64 @"mount_fs"()
  store i64 %".762", i64* %"mount_res"
  %"mount_res_val" = load i64, i64* %"mount_res"
  %"lt.7" = icmp slt i64 %"mount_res_val", 1
  br i1 %"lt.7", label %"if.then.1", label %"if.else.1"
if.then.1:
  %".765" = bitcast [42 x i8]* @".str.42" to i8*
  %".766" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".765", i8 %".766")
  br label %"if.merge.1"
if.merge.1:
  br label %"if.merge"
if.else.1:
  %".769" = bitcast [50 x i8]* @".str.43" to i8*
  %".770" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".769", i8 %".770")
  %".772" = bitcast [72 x i8]* @".str.44" to i8*
  store i8* %".772", i8** %"diag_str"
  store i64 72, i64* %"diag_len"
  %".775" = bitcast [9 x i8]* @".str.45" to i8*
  %"diag_str_val" = load i8*, i8** %"diag_str"
  %"diag_len_val" = load i64, i64* %"diag_len"
  %".776" = call i64 @"write_file"(i8* %".775", i8* %"diag_str_val", i64 %"diag_len_val")
  store i64 %".776", i64* %"write_res"
  %".778" = bitcast [30 x i8]* @".str.46" to i8*
  %".779" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".778", i8 %".779")
  %"write_res_val" = load i64, i64* %"write_res"
  %".781" = trunc i64 11 to i8
  call void @"print_hex"(i64 31, i64 6, i64 %"write_res_val", i8 %".781")
  %".783" = call i8* @"malloc"(i64 128)
  store i8* %".783", i8** %"read_buf"
  %".785" = bitcast [9 x i8]* @".str.47" to i8*
  %"read_buf_val" = load i8*, i8** %"read_buf"
  %".786" = call i64 @"read_file"(i8* %".785", i8* %"read_buf_val")
  store i64 %".786", i64* %"read_res"
  %"read_buf_val.1" = load i8*, i8** %"read_buf"
  %".788" = ptrtoint i8* %"read_buf_val.1" to i64
  %"read_res_val" = load i64, i64* %"read_res"
  %"add.63" = add i64 %".788", %"read_res_val"
  store i64 %"add.63", i64* %"term_addr"
  %"term_addr_val" = load i64, i64* %"term_addr"
  %".790" = inttoptr i64 %"term_addr_val" to i8*
  store i8* %".790", i8** %"p_term"
  %".792" = trunc i64 0 to i8
  %"p_term_val" = load i8*, i8** %"p_term"
  store i8 %".792", i8* %"p_term_val"
  %".794" = bitcast [29 x i8]* @".str.48" to i8*
  %".795" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".794", i8 %".795")
  %"read_res_val.1" = load i64, i64* %"read_res"
  %".797" = trunc i64 11 to i8
  call void @"print_hex"(i64 30, i64 7, i64 %"read_res_val.1", i8 %".797")
  %"read_buf_val.2" = load i8*, i8** %"read_buf"
  %".799" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 8, i8* %"read_buf_val.2", i8 %".799")
  br label %"if.merge.1"
while.cond.6:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body.6", label %"while.end.6"
while.body.6:
  %".822" = call i8 @"poll_keyboard"()
  store i8 %".822", i8* %"scancode"
  %"scancode_val" = load i8, i8* %"scancode"
  %".824" = trunc i64 0 to i8
  %"neq" = icmp ne i8 %"scancode_val", %".824"
  br i1 %"neq", label %"if.then.2", label %"if.merge.2"
while.end.6:
  ret void
if.then.2:
  %"scancode_val.1" = load i8, i8* %"scancode"
  %".826" = trunc i64 1 to i8
  %"eq.1" = icmp eq i8 %"scancode_val.1", %".826"
  br i1 %"eq.1", label %"if.then.3", label %"if.else.2"
if.merge.2:
  br label %"while.cond.6"
if.then.3:
  %".828" = bitcast [49 x i8]* @".str.51" to i8*
  %".829" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 16, i8* %".828", i8 %".829")
  %".831" = trunc i64 10 to i32
  store i32 %".831", i32* %"a"
  %".833" = trunc i64 0 to i32
  store i32 %".833", i32* %"b"
  %"a_val" = load i32, i32* %"a"
  %"b_val" = load i32, i32* %"b"
  %"div" = sdiv i32 %"a_val", %"b_val"
  store i32 %"div", i32* %"c"
  %"c_val" = load i32, i32* %"c"
  %".836" = zext i32 %"c_val" to i64
  %".837" = trunc i64 10 to i8
  call void @"print_hex"(i64 48, i64 16, i64 %".836", i8 %".837")
  br label %"if.merge.3"
if.merge.3:
  br label %"if.merge.2"
if.else.2:
  %"scancode_val.2" = load i8, i8* %"scancode"
  %"kbd_buf_val.8" = load i8*, i8** %"kbd_buf"
  %".840" = call i64 @"scancode_to_utf8"(i8 %"scancode_val.2", i8* %"kbd_buf_val.8")
  store i64 %".840", i64* %"char_len"
  %"char_len_val" = load i64, i64* %"char_len"
  %"gt" = icmp sgt i64 %"char_len_val", 0
  br i1 %"gt", label %"if.then.4", label %"if.merge.4"
if.then.4:
  %"p_kbd_val.1" = load i8*, i8** %"p_kbd"
  %".843" = load i8, i8* %"p_kbd_val.1"
  store i8 %".843", i8* %"b0"
  %"b0_val.1" = load i8, i8* %"b0"
  %".845" = trunc i64 10 to i8
  %"eq.2" = icmp eq i8 %"b0_val.1", %".845"
  br i1 %"eq.2", label %"if.then.5", label %"if.else.3"
if.merge.4:
  br label %"if.merge.3"
if.then.5:
  %"cur_row_val" = load i64, i64* %"cur_row"
  %"add.64" = add i64 %"cur_row_val", 1
  store i64 %"add.64", i64* %"cur_row"
  store i64 2, i64* %"cur_col"
  br label %"if.merge.5"
if.merge.5:
  %"cur_col_val.6" = load i64, i64* %"cur_col"
  %"cur_row_val.4" = load i64, i64* %"cur_row"
  call void @"update_cursor"(i64 %"cur_col_val.6", i64 %"cur_row_val.4")
  br label %"if.merge.4"
if.else.3:
  %"b0_val.2" = load i8, i8* %"b0"
  %".850" = trunc i64 8 to i8
  %"eq.3" = icmp eq i8 %"b0_val.2", %".850"
  br i1 %"eq.3", label %"elif.then.0", label %"else"
elif.then.0:
  %"cur_col_val" = load i64, i64* %"cur_col"
  %"gt.1" = icmp sgt i64 %"cur_col_val", 2
  br i1 %"gt.1", label %"if.then.6", label %"if.merge.6"
else:
  %"cur_col_val.3" = load i64, i64* %"cur_col"
  %"cur_row_val.2" = load i64, i64* %"cur_row"
  %"b0_val.3" = load i8, i8* %"b0"
  %".859" = trunc i64 15 to i8
  call void @"print_char"(i64 %"cur_col_val.3", i64 %"cur_row_val.2", i8 %"b0_val.3", i8 %".859")
  %"cur_col_val.4" = load i64, i64* %"cur_col"
  %"add.65" = add i64 %"cur_col_val.4", 1
  store i64 %"add.65", i64* %"cur_col"
  %"cur_col_val.5" = load i64, i64* %"cur_col"
  %"gt.2" = icmp sgt i64 %"cur_col_val.5", 78
  br i1 %"gt.2", label %"if.then.7", label %"if.merge.7"
if.then.6:
  %"cur_col_val.1" = load i64, i64* %"cur_col"
  %"sub.1" = sub i64 %"cur_col_val.1", 1
  store i64 %"sub.1", i64* %"cur_col"
  %"cur_col_val.2" = load i64, i64* %"cur_col"
  %"cur_row_val.1" = load i64, i64* %"cur_row"
  %".854" = trunc i64 32 to i8
  %".855" = trunc i64 15 to i8
  call void @"print_char"(i64 %"cur_col_val.2", i64 %"cur_row_val.1", i8 %".854", i8 %".855")
  br label %"if.merge.6"
if.merge.6:
  br label %"if.merge.5"
if.then.7:
  %"cur_row_val.3" = load i64, i64* %"cur_row"
  %"add.66" = add i64 %"cur_row_val.3", 1
  store i64 %"add.66", i64* %"cur_row"
  store i64 2, i64* %"cur_col"
  br label %"if.merge.7"
if.merge.7:
  br label %"if.merge.5"
}

@".str.8" = internal constant [1 x i8] c"\00"
@".str.9" = internal constant [20 x i8] c"   /\5c\5c       /\5c\5c   \00"
@".str.10" = internal constant [20 x i8] c"  /  \5c\5c__*__/  \5c\5c  \00"
@".str.11" = internal constant [18 x i8] c" (  * o   o *  ) \00"
@".str.12" = internal constant [18 x i8] c" (    .---.    ) \00"
@".str.13" = internal constant [20 x i8] c"  \5c\5c  / * * \5c\5c  /  \00"
@".str.14" = internal constant [19 x i8] c"   \5c\5c_________/   \00"
@".str.15" = internal constant [20 x i8] c"L E O P A R D   O S\00"
@".str.16" = internal constant [30 x i8] c"Loading secure microkernel...\00"
@".str.17" = internal constant [31 x i8] c"LeopardOS 64-bit Kernel v1.0.0\00"
@".str.18" = internal constant [35 x i8] c"==================================\00"
@".str.19" = internal constant [49 x i8] c"Status: Booted successfully in 64-bit Long Mode!\00"
@".str.20" = internal constant [50 x i8] c"Status: 64-bit Interrupt Descriptor Table loaded!\00"
@".str.21" = internal constant [46 x i8] c"Status: Physical Memory Manager (PMM) loaded!\00"
@".str.22" = internal constant [48 x i8] c"Status: Heap Allocator (Slab/First-Fit) active!\00"
@".str.23" = internal constant [16 x i8] c"Heap Alloc p1: \00"
@".str.24" = internal constant [16 x i8] c"Heap Alloc p2: \00"
@".str.25" = internal constant [37 x i8] c"Status: Heap verification completed!\00"
@".str.26" = internal constant [22 x i8] c"Decompressed output: \00"
@".str.27" = internal constant [25 x i8] c"ZRAM recovered ch0/ch1: \00"
@".str.28" = internal constant [7 x i8] c"Size: \00"
@".str.29" = internal constant [9 x i8] c"test.txt\00"
@".str.30" = internal constant [17 x i8] c"CVFS file read: \00"
@".str.31" = internal constant [10 x i8] c"Kbd 'q': \00"
@".str.32" = internal constant [21 x i8] c"Unicode '[' (UTF8): \00"
@".str.33" = internal constant [31 x i8] c"Status: Scheduler initialized!\00"
@".str.34" = internal constant [13 x i8] c"Spawned T1: \00"
@".str.35" = internal constant [22 x i8] c"T2 (ELF Authorized): \00"
@".str.36" = internal constant [20 x i8] c"T3 (Unauthorized): \00"
@".str.37" = internal constant [42 x i8] c"LeopardOS Storage & Filesystem Diagnostic\00"
@".str.38" = internal constant [42 x i8] c"=========================================\00"
@".str.39" = internal constant [42 x i8] c"Status: Scanning PCI for AHCI SATA HBA...\00"
@".str.40" = internal constant [48 x i8] c"Status: AHCI/SATA initialization failed! Code: \00"
@".str.41" = internal constant [52 x i8] c"Status: AHCI SATA controller found & Port 0 active!\00"
@".str.42" = internal constant [42 x i8] c"Status: LeopardFS partition mount failed!\00"
@".str.43" = internal constant [50 x i8] c"Status: LeopardFS partition mounted successfully!\00"
@".str.44" = internal constant [72 x i8] c"LeopardFS block-compressed I/O test verified! Native AHCI driver works.\00"
@".str.45" = internal constant [9 x i8] c"diag.txt\00"
@".str.46" = internal constant [30 x i8] c"LeopardFS write bytes count: \00"
@".str.47" = internal constant [9 x i8] c"diag.txt\00"
@".str.48" = internal constant [29 x i8] c"LeopardFS read bytes count: \00"
@".str.49" = internal constant [42 x i8] c"=========================================\00"
@".str.50" = internal constant [70 x i8] c"Interactive typing shell. Press ESC to trigger Div-by-Zero exception.\00"
@".str.51" = internal constant [49 x i8] c"Status: Triggering division-by-zero exception...\00"