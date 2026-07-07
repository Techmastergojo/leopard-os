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
  %".190" = trunc i64 0 to i8
  call void @"clear_screen"(i8 %".190")
  %".192" = bitcast [20 x i8]* @".str.9" to i8*
  %".193" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 6, i8* %".192", i8 %".193")
  %".195" = bitcast [20 x i8]* @".str.10" to i8*
  %".196" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 7, i8* %".195", i8 %".196")
  %".198" = bitcast [18 x i8]* @".str.11" to i8*
  %".199" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 8, i8* %".198", i8 %".199")
  %".201" = bitcast [18 x i8]* @".str.12" to i8*
  %".202" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 9, i8* %".201", i8 %".202")
  %".204" = bitcast [20 x i8]* @".str.13" to i8*
  %".205" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 10, i8* %".204", i8 %".205")
  %".207" = bitcast [19 x i8]* @".str.14" to i8*
  %".208" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 11, i8* %".207", i8 %".208")
  %".210" = bitcast [20 x i8]* @".str.15" to i8*
  %".211" = trunc i64 15 to i8
  call void @"print_string"(i64 30, i64 13, i8* %".210", i8 %".211")
  %".213" = bitcast [30 x i8]* @".str.16" to i8*
  %".214" = trunc i64 8 to i8
  call void @"print_string"(i64 27, i64 15, i8* %".213", i8 %".214")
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
  %".221" = trunc i64 1 to i8
  call void @"clear_screen"(i8 %".221")
  %".223" = bitcast [31 x i8]* @".str.17" to i8*
  %".224" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".223", i8 %".224")
  %".226" = bitcast [35 x i8]* @".str.18" to i8*
  %".227" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".226", i8 %".227")
  %".229" = bitcast [49 x i8]* @".str.19" to i8*
  %".230" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".229", i8 %".230")
  call void @"init_idt"()
  %".233" = bitcast [50 x i8]* @".str.20" to i8*
  %".234" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".233", i8 %".234")
  %"addr_val" = load i8*, i8** %"addr.1"
  call void @"init_pmm"(i8* %"addr_val")
  %".237" = bitcast [46 x i8]* @".str.21" to i8*
  %".238" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".237", i8 %".238")
  call void @"init_allocator"()
  %".241" = bitcast [48 x i8]* @".str.22" to i8*
  %".242" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".241", i8 %".242")
  %".244" = call i8* @"malloc"(i64 128)
  store i8* %".244", i8** %"p1"
  %".246" = call i8* @"malloc"(i64 256)
  store i8* %".246", i8** %"p2"
  %".248" = bitcast [16 x i8]* @".str.23" to i8*
  %".249" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".248", i8 %".249")
  %"p1_val" = load i8*, i8** %"p1"
  %".251" = ptrtoint i8* %"p1_val" to i64
  %".252" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 7, i64 %".251", i8 %".252")
  %".254" = bitcast [16 x i8]* @".str.24" to i8*
  %".255" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 8, i8* %".254", i8 %".255")
  %"p2_val" = load i8*, i8** %"p2"
  %".257" = ptrtoint i8* %"p2_val" to i64
  %".258" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 8, i64 %".257", i8 %".258")
  %"p1_val.1" = load i8*, i8** %"p1"
  call void @"free"(i8* %"p1_val.1")
  %"p2_val.1" = load i8*, i8** %"p2"
  call void @"free"(i8* %"p2_val.1")
  %".262" = bitcast [37 x i8]* @".str.25" to i8*
  %".263" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 9, i8* %".262", i8 %".263")
  %".265" = call i8* @"malloc"(i64 8)
  store i8* %".265", i8** %"src"
  %"src_val" = load i8*, i8** %"src"
  %".267" = ptrtoint i8* %"src_val" to i64
  store i64 %".267", i64* %"src_int"
  %"src_int_val" = load i64, i64* %"src_int"
  %".269" = inttoptr i64 %"src_int_val" to i8*
  store i8* %".269", i8** %"p_src0"
  %".271" = trunc i64 80 to i8
  %"p_src0_val" = load i8*, i8** %"p_src0"
  store i8 %".271", i8* %"p_src0_val"
  %"src_int_val.1" = load i64, i64* %"src_int"
  %"add.1" = add i64 %"src_int_val.1", 1
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".274" = inttoptr i64 %"offset1_val" to i8*
  store i8* %".274", i8** %"p_src1"
  %".276" = trunc i64 65 to i8
  %"p_src1_val" = load i8*, i8** %"p_src1"
  store i8 %".276", i8* %"p_src1_val"
  %"src_int_val.2" = load i64, i64* %"src_int"
  %"add.2" = add i64 %"src_int_val.2", 2
  store i64 %"add.2", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".279" = inttoptr i64 %"offset2_val" to i8*
  store i8* %".279", i8** %"p_src2"
  %".281" = trunc i64 65 to i8
  %"p_src2_val" = load i8*, i8** %"p_src2"
  store i8 %".281", i8* %"p_src2_val"
  %"src_int_val.3" = load i64, i64* %"src_int"
  %"add.3" = add i64 %"src_int_val.3", 3
  store i64 %"add.3", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".284" = inttoptr i64 %"offset3_val" to i8*
  store i8* %".284", i8** %"p_src3"
  %".286" = trunc i64 65 to i8
  %"p_src3_val" = load i8*, i8** %"p_src3"
  store i8 %".286", i8* %"p_src3_val"
  %"src_int_val.4" = load i64, i64* %"src_int"
  %"add.4" = add i64 %"src_int_val.4", 4
  store i64 %"add.4", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".289" = inttoptr i64 %"offset4_val" to i8*
  store i8* %".289", i8** %"p_src4"
  %".291" = trunc i64 65 to i8
  %"p_src4_val" = load i8*, i8** %"p_src4"
  store i8 %".291", i8* %"p_src4_val"
  %"src_int_val.5" = load i64, i64* %"src_int"
  %"add.5" = add i64 %"src_int_val.5", 5
  store i64 %"add.5", i64* %"offset5"
  %"offset5_val" = load i64, i64* %"offset5"
  %".294" = inttoptr i64 %"offset5_val" to i8*
  store i8* %".294", i8** %"p_src5"
  %".296" = trunc i64 32 to i8
  %"p_src5_val" = load i8*, i8** %"p_src5"
  store i8 %".296", i8* %"p_src5_val"
  %"src_int_val.6" = load i64, i64* %"src_int"
  %"add.6" = add i64 %"src_int_val.6", 6
  store i64 %"add.6", i64* %"offset6"
  %"offset6_val" = load i64, i64* %"offset6"
  %".299" = inttoptr i64 %"offset6_val" to i8*
  store i8* %".299", i8** %"p_src6"
  %".301" = trunc i64 5 to i8
  %"p_src6_val" = load i8*, i8** %"p_src6"
  store i8 %".301", i8* %"p_src6_val"
  %"src_int_val.7" = load i64, i64* %"src_int"
  %"add.7" = add i64 %"src_int_val.7", 7
  store i64 %"add.7", i64* %"offset7"
  %"offset7_val" = load i64, i64* %"offset7"
  %".304" = inttoptr i64 %"offset7_val" to i8*
  store i8* %".304", i8** %"p_src7"
  %".306" = trunc i64 0 to i8
  %"p_src7_val" = load i8*, i8** %"p_src7"
  store i8 %".306", i8* %"p_src7_val"
  %".308" = call i8* @"malloc"(i64 32)
  store i8* %".308", i8** %"dest"
  %"src_val.1" = load i8*, i8** %"src"
  %"dest_val" = load i8*, i8** %"dest"
  %".310" = call i64 @"lz4_decompress"(i8* %"src_val.1", i8* %"dest_val", i64 8, i64 32)
  store i64 %".310", i64* %"decomp_size"
  %"dest_val.1" = load i8*, i8** %"dest"
  %".312" = ptrtoint i8* %"dest_val.1" to i64
  store i64 %".312", i64* %"dest_int"
  %"dest_int_val" = load i64, i64* %"dest_int"
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  %"add.8" = add i64 %"dest_int_val", %"decomp_size_val"
  store i64 %"add.8", i64* %"offset_null"
  %"offset_null_val" = load i64, i64* %"offset_null"
  %".315" = inttoptr i64 %"offset_null_val" to i8*
  store i8* %".315", i8** %"p_null"
  %".317" = trunc i64 0 to i8
  %"p_null_val" = load i8*, i8** %"p_null"
  store i8 %".317", i8* %"p_null_val"
  %".319" = bitcast [22 x i8]* @".str.26" to i8*
  %".320" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".319", i8 %".320")
  %"dest_val.2" = load i8*, i8** %"dest"
  %".322" = trunc i64 11 to i8
  call void @"print_string"(i64 23, i64 10, i8* %"dest_val.2", i8 %".322")
  %"src_val.2" = load i8*, i8** %"src"
  call void @"free"(i8* %"src_val.2")
  %"dest_val.3" = load i8*, i8** %"dest"
  call void @"free"(i8* %"dest_val.3")
  call void @"init_zram"()
  %".327" = call i8* @"malloc"(i64 4096)
  store i8* %".327", i8** %"z_page"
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
  %".333" = ptrtoint i8* %"z_page_val.1" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.9" = add i64 %".333", %"k_val.1"
  store i64 %"add.9", i64* %"off"
  %"off_val" = load i64, i64* %"off"
  %".335" = inttoptr i64 %"off_val" to i8*
  store i8* %".335", i8** %"p_byte"
  %".337" = trunc i64 67 to i8
  %"p_byte_val" = load i8*, i8** %"p_byte"
  store i8 %".337", i8* %"p_byte_val"
  %"k_val.2" = load i64, i64* %"k"
  %"add.10" = add i64 %"k_val.2", 1
  store i64 %"add.10", i64* %"k"
  br label %"while.cond.1"
while.end.1:
  %"z_page_val.2" = load i8*, i8** %"z_page"
  %".341" = call i64 @"zram_write"(i64 0, i8* %"z_page_val.2")
  store i64 %".341", i64* %"w_status"
  store i64 0, i64* %"z"
  br label %"while.cond.2"
while.cond.2:
  %"z_val" = load i64, i64* %"z"
  %"lt.2" = icmp slt i64 %"z_val", 4096
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"z_page_val.3" = load i8*, i8** %"z_page"
  %".346" = ptrtoint i8* %"z_page_val.3" to i64
  %"z_val.1" = load i64, i64* %"z"
  %"add.11" = add i64 %".346", %"z_val.1"
  store i64 %"add.11", i64* %"off"
  %"off_val.1" = load i64, i64* %"off"
  %".348" = inttoptr i64 %"off_val.1" to i8*
  store i8* %".348", i8** %"p_byte"
  %".350" = trunc i64 0 to i8
  %"p_byte_val.1" = load i8*, i8** %"p_byte"
  store i8 %".350", i8* %"p_byte_val.1"
  %"z_val.2" = load i64, i64* %"z"
  %"add.12" = add i64 %"z_val.2", 1
  store i64 %"add.12", i64* %"z"
  br label %"while.cond.2"
while.end.2:
  %"z_page_val.4" = load i8*, i8** %"z_page"
  %".354" = call i64 @"zram_read"(i64 0, i8* %"z_page_val.4")
  store i64 %".354", i64* %"r_status"
  %"p_z_val" = load i8*, i8** %"p_z"
  %".356" = load i8, i8* %"p_z_val"
  store i8 %".356", i8* %"char0"
  %"z_page_val.5" = load i8*, i8** %"z_page"
  %".358" = ptrtoint i8* %"z_page_val.5" to i64
  %"add.13" = add i64 %".358", 1
  store i64 %"add.13", i64* %"offset_c1"
  %"offset_c1_val" = load i64, i64* %"offset_c1"
  %".360" = inttoptr i64 %"offset_c1_val" to i8*
  store i8* %".360", i8** %"p_c1"
  %"p_c1_val" = load i8*, i8** %"p_c1"
  %".362" = load i8, i8* %"p_c1_val"
  store i8 %".362", i8* %"char1"
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".365" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  store i64* %".365", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  %".367" = load i64, i64* %"p_free_val"
  store i64 %".367", i64* %"free_ptr"
  %"free_ptr_val" = load i64, i64* %"free_ptr"
  %"sub" = sub i64 %"free_ptr_val", 4198400
  store i64 %"sub", i64* %"comp_size"
  %".370" = bitcast [25 x i8]* @".str.27" to i8*
  %".371" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".370", i8 %".371")
  %"char0_val" = load i8, i8* %"char0"
  %".373" = zext i8 %"char0_val" to i64
  %".374" = trunc i64 10 to i8
  call void @"print_hex"(i64 26, i64 11, i64 %".373", i8 %".374")
  %"char1_val" = load i8, i8* %"char1"
  %".376" = zext i8 %"char1_val" to i64
  %".377" = trunc i64 10 to i8
  call void @"print_hex"(i64 45, i64 11, i64 %".376", i8 %".377")
  %".379" = bitcast [7 x i8]* @".str.28" to i8*
  %".380" = trunc i64 10 to i8
  call void @"print_string"(i64 64, i64 11, i8* %".379", i8 %".380")
  %"comp_size_val" = load i64, i64* %"comp_size"
  %".382" = trunc i64 10 to i8
  call void @"print_hex"(i64 70, i64 11, i64 %"comp_size_val", i8 %".382")
  %"z_page_val.6" = load i8*, i8** %"z_page"
  call void @"free"(i8* %"z_page_val.6")
  %".385" = call i8* @"malloc"(i64 64)
  store i8* %".385", i8** %"archive"
  %"archive_val" = load i8*, i8** %"archive"
  %".387" = ptrtoint i8* %"archive_val" to i64
  store i64 %".387", i64* %"arch_int"
  %"arch_int_val" = load i64, i64* %"arch_int"
  %".389" = inttoptr i64 %"arch_int_val" to i32*
  store i32* %".389", i32** %"p_arch"
  %".391" = trunc i64 1179866691 to i32
  %"p_arch_val" = load i32*, i32** %"p_arch"
  store i32 %".391", i32* %"p_arch_val"
  %"arch_int_val.1" = load i64, i64* %"arch_int"
  %"add.14" = add i64 %"arch_int_val.1", 4
  store i64 %"add.14", i64* %"arch_off4"
  %"arch_off4_val" = load i64, i64* %"arch_off4"
  %".394" = inttoptr i64 %"arch_off4_val" to i32*
  store i32* %".394", i32** %"p_off4"
  %".396" = trunc i64 1 to i32
  %"p_off4_val" = load i32*, i32** %"p_off4"
  store i32 %".396", i32* %"p_off4_val"
  %"arch_int_val.2" = load i64, i64* %"arch_int"
  %"add.15" = add i64 %"arch_int_val.2", 8
  store i64 %"add.15", i64* %"fn_addr"
  %"fn_addr_val" = load i64, i64* %"fn_addr"
  %".399" = inttoptr i64 %"fn_addr_val" to i8*
  store i8* %".399", i8** %"p_fn"
  %".401" = trunc i64 116 to i8
  %"p_fn_val" = load i8*, i8** %"p_fn"
  store i8 %".401", i8* %"p_fn_val"
  %"fn_addr_val.1" = load i64, i64* %"fn_addr"
  %"add.16" = add i64 %"fn_addr_val.1", 1
  store i64 %"add.16", i64* %"fn_off1"
  %"fn_off1_val" = load i64, i64* %"fn_off1"
  %".404" = inttoptr i64 %"fn_off1_val" to i8*
  store i8* %".404", i8** %"p_fn1"
  %".406" = trunc i64 101 to i8
  %"p_fn1_val" = load i8*, i8** %"p_fn1"
  store i8 %".406", i8* %"p_fn1_val"
  %"fn_addr_val.2" = load i64, i64* %"fn_addr"
  %"add.17" = add i64 %"fn_addr_val.2", 2
  store i64 %"add.17", i64* %"fn_off2"
  %"fn_off2_val" = load i64, i64* %"fn_off2"
  %".409" = inttoptr i64 %"fn_off2_val" to i8*
  store i8* %".409", i8** %"p_fn2"
  %".411" = trunc i64 115 to i8
  %"p_fn2_val" = load i8*, i8** %"p_fn2"
  store i8 %".411", i8* %"p_fn2_val"
  %"fn_addr_val.3" = load i64, i64* %"fn_addr"
  %"add.18" = add i64 %"fn_addr_val.3", 3
  store i64 %"add.18", i64* %"fn_off3"
  %"fn_off3_val" = load i64, i64* %"fn_off3"
  %".414" = inttoptr i64 %"fn_off3_val" to i8*
  store i8* %".414", i8** %"p_fn3"
  %".416" = trunc i64 116 to i8
  %"p_fn3_val" = load i8*, i8** %"p_fn3"
  store i8 %".416", i8* %"p_fn3_val"
  %"fn_addr_val.4" = load i64, i64* %"fn_addr"
  %"add.19" = add i64 %"fn_addr_val.4", 4
  store i64 %"add.19", i64* %"fn_off4"
  %"fn_off4_val" = load i64, i64* %"fn_off4"
  %".419" = inttoptr i64 %"fn_off4_val" to i8*
  store i8* %".419", i8** %"p_fn4"
  %".421" = trunc i64 46 to i8
  %"p_fn4_val" = load i8*, i8** %"p_fn4"
  store i8 %".421", i8* %"p_fn4_val"
  %"fn_addr_val.5" = load i64, i64* %"fn_addr"
  %"add.20" = add i64 %"fn_addr_val.5", 5
  store i64 %"add.20", i64* %"fn_off5"
  %"fn_off5_val" = load i64, i64* %"fn_off5"
  %".424" = inttoptr i64 %"fn_off5_val" to i8*
  store i8* %".424", i8** %"p_fn5"
  %".426" = trunc i64 116 to i8
  %"p_fn5_val" = load i8*, i8** %"p_fn5"
  store i8 %".426", i8* %"p_fn5_val"
  %"fn_addr_val.6" = load i64, i64* %"fn_addr"
  %"add.21" = add i64 %"fn_addr_val.6", 6
  store i64 %"add.21", i64* %"fn_off6"
  %"fn_off6_val" = load i64, i64* %"fn_off6"
  %".429" = inttoptr i64 %"fn_off6_val" to i8*
  store i8* %".429", i8** %"p_fn6"
  %".431" = trunc i64 120 to i8
  %"p_fn6_val" = load i8*, i8** %"p_fn6"
  store i8 %".431", i8* %"p_fn6_val"
  %"fn_addr_val.7" = load i64, i64* %"fn_addr"
  %"add.22" = add i64 %"fn_addr_val.7", 7
  store i64 %"add.22", i64* %"fn_off7"
  %"fn_off7_val" = load i64, i64* %"fn_off7"
  %".434" = inttoptr i64 %"fn_off7_val" to i8*
  store i8* %".434", i8** %"p_fn7"
  %".436" = trunc i64 116 to i8
  %"p_fn7_val" = load i8*, i8** %"p_fn7"
  store i8 %".436", i8* %"p_fn7_val"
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
  %".442" = inttoptr i64 %"fn_off_z_val" to i8*
  store i8* %".442", i8** %"p_fn_z"
  %".444" = trunc i64 0 to i8
  %"p_fn_z_val" = load i8*, i8** %"p_fn_z"
  store i8 %".444", i8* %"p_fn_z_val"
  %"fn_idx_val.2" = load i64, i64* %"fn_idx"
  %"add.24" = add i64 %"fn_idx_val.2", 1
  store i64 %"add.24", i64* %"fn_idx"
  br label %"while.cond.3"
while.end.3:
  %"fn_addr_val.9" = load i64, i64* %"fn_addr"
  %"add.25" = add i64 %"fn_addr_val.9", 32
  store i64 %"add.25", i64* %"ent_off"
  %"ent_off_val" = load i64, i64* %"ent_off"
  %".449" = inttoptr i64 %"ent_off_val" to i32*
  store i32* %".449", i32** %"p_ent_off"
  %".451" = trunc i64 56 to i32
  %"p_ent_off_val" = load i32*, i32** %"p_ent_off"
  store i32 %".451", i32* %"p_ent_off_val"
  %"fn_addr_val.10" = load i64, i64* %"fn_addr"
  %"add.26" = add i64 %"fn_addr_val.10", 36
  store i64 %"add.26", i64* %"ent_csz"
  %"ent_csz_val" = load i64, i64* %"ent_csz"
  %".454" = inttoptr i64 %"ent_csz_val" to i32*
  store i32* %".454", i32** %"p_ent_csz"
  %".456" = trunc i64 8 to i32
  %"p_ent_csz_val" = load i32*, i32** %"p_ent_csz"
  store i32 %".456", i32* %"p_ent_csz_val"
  %"fn_addr_val.11" = load i64, i64* %"fn_addr"
  %"add.27" = add i64 %"fn_addr_val.11", 40
  store i64 %"add.27", i64* %"ent_usz"
  %"ent_usz_val" = load i64, i64* %"ent_usz"
  %".459" = inttoptr i64 %"ent_usz_val" to i32*
  store i32* %".459", i32** %"p_ent_usz"
  %".461" = trunc i64 9 to i32
  %"p_ent_usz_val" = load i32*, i32** %"p_ent_usz"
  store i32 %".461", i32* %"p_ent_usz_val"
  %"arch_int_val.3" = load i64, i64* %"arch_int"
  %"add.28" = add i64 %"arch_int_val.3", 56
  store i64 %"add.28", i64* %"data_addr"
  %"data_addr_val" = load i64, i64* %"data_addr"
  %".464" = inttoptr i64 %"data_addr_val" to i8*
  store i8* %".464", i8** %"p_data"
  %".466" = trunc i64 80 to i8
  %"p_data_val" = load i8*, i8** %"p_data"
  store i8 %".466", i8* %"p_data_val"
  %"data_addr_val.1" = load i64, i64* %"data_addr"
  %"add.29" = add i64 %"data_addr_val.1", 1
  store i64 %"add.29", i64* %"d_off1"
  %"d_off1_val" = load i64, i64* %"d_off1"
  %".469" = inttoptr i64 %"d_off1_val" to i8*
  store i8* %".469", i8** %"p_d1"
  %".471" = trunc i64 65 to i8
  %"p_d1_val" = load i8*, i8** %"p_d1"
  store i8 %".471", i8* %"p_d1_val"
  %"data_addr_val.2" = load i64, i64* %"data_addr"
  %"add.30" = add i64 %"data_addr_val.2", 2
  store i64 %"add.30", i64* %"d_off2"
  %"d_off2_val" = load i64, i64* %"d_off2"
  %".474" = inttoptr i64 %"d_off2_val" to i8*
  store i8* %".474", i8** %"p_d2"
  %".476" = trunc i64 65 to i8
  %"p_d2_val" = load i8*, i8** %"p_d2"
  store i8 %".476", i8* %"p_d2_val"
  %"data_addr_val.3" = load i64, i64* %"data_addr"
  %"add.31" = add i64 %"data_addr_val.3", 3
  store i64 %"add.31", i64* %"d_off3"
  %"d_off3_val" = load i64, i64* %"d_off3"
  %".479" = inttoptr i64 %"d_off3_val" to i8*
  store i8* %".479", i8** %"p_d3"
  %".481" = trunc i64 65 to i8
  %"p_d3_val" = load i8*, i8** %"p_d3"
  store i8 %".481", i8* %"p_d3_val"
  %"data_addr_val.4" = load i64, i64* %"data_addr"
  %"add.32" = add i64 %"data_addr_val.4", 4
  store i64 %"add.32", i64* %"d_off4"
  %"d_off4_val" = load i64, i64* %"d_off4"
  %".484" = inttoptr i64 %"d_off4_val" to i8*
  store i8* %".484", i8** %"p_d4"
  %".486" = trunc i64 65 to i8
  %"p_d4_val" = load i8*, i8** %"p_d4"
  store i8 %".486", i8* %"p_d4_val"
  %"data_addr_val.5" = load i64, i64* %"data_addr"
  %"add.33" = add i64 %"data_addr_val.5", 5
  store i64 %"add.33", i64* %"d_off5"
  %"d_off5_val" = load i64, i64* %"d_off5"
  %".489" = inttoptr i64 %"d_off5_val" to i8*
  store i8* %".489", i8** %"p_d5"
  %".491" = trunc i64 32 to i8
  %"p_d5_val" = load i8*, i8** %"p_d5"
  store i8 %".491", i8* %"p_d5_val"
  %"data_addr_val.6" = load i64, i64* %"data_addr"
  %"add.34" = add i64 %"data_addr_val.6", 6
  store i64 %"add.34", i64* %"d_off6"
  %"d_off6_val" = load i64, i64* %"d_off6"
  %".494" = inttoptr i64 %"d_off6_val" to i8*
  store i8* %".494", i8** %"p_d6"
  %".496" = trunc i64 5 to i8
  %"p_d6_val" = load i8*, i8** %"p_d6"
  store i8 %".496", i8* %"p_d6_val"
  %"data_addr_val.7" = load i64, i64* %"data_addr"
  %"add.35" = add i64 %"data_addr_val.7", 7
  store i64 %"add.35", i64* %"d_off7"
  %"d_off7_val" = load i64, i64* %"d_off7"
  %".499" = inttoptr i64 %"d_off7_val" to i8*
  store i8* %".499", i8** %"p_d7"
  %".501" = trunc i64 0 to i8
  %"p_d7_val" = load i8*, i8** %"p_d7"
  store i8 %".501", i8* %"p_d7_val"
  %"archive_val.1" = load i8*, i8** %"archive"
  %".503" = bitcast [9 x i8]* @".str.29" to i8*
  %".504" = call i64 @"cvfs_open"(i8* %"archive_val.1", i8* %".503")
  store i64 %".504", i64* %"fd"
  %".506" = call i8* @"malloc"(i64 32)
  store i8* %".506", i8** %"out_buf"
  %"archive_val.2" = load i8*, i8** %"archive"
  %"fd_val" = load i64, i64* %"fd"
  %"out_buf_val" = load i8*, i8** %"out_buf"
  %".508" = call i64 @"cvfs_read"(i8* %"archive_val.2", i64 %"fd_val", i8* %"out_buf_val")
  store i64 %".508", i64* %"read_len"
  %"out_buf_val.1" = load i8*, i8** %"out_buf"
  %".510" = ptrtoint i8* %"out_buf_val.1" to i64
  store i64 %".510", i64* %"out_buf_int"
  %"out_buf_int_val" = load i64, i64* %"out_buf_int"
  %"read_len_val" = load i64, i64* %"read_len"
  %"add.36" = add i64 %"out_buf_int_val", %"read_len_val"
  store i64 %"add.36", i64* %"null_off"
  %"null_off_val" = load i64, i64* %"null_off"
  %".513" = inttoptr i64 %"null_off_val" to i8*
  store i8* %".513", i8** %"p_out_null"
  %".515" = trunc i64 0 to i8
  %"p_out_null_val" = load i8*, i8** %"p_out_null"
  store i8 %".515", i8* %"p_out_null_val"
  %".517" = bitcast [17 x i8]* @".str.30" to i8*
  %".518" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 12, i8* %".517", i8 %".518")
  %"out_buf_val.2" = load i8*, i8** %"out_buf"
  %".520" = trunc i64 11 to i8
  call void @"print_string"(i64 18, i64 12, i8* %"out_buf_val.2", i8 %".520")
  %"archive_val.3" = load i8*, i8** %"archive"
  call void @"free"(i8* %"archive_val.3")
  %"out_buf_val.3" = load i8*, i8** %"out_buf"
  call void @"free"(i8* %"out_buf_val.3")
  call void @"init_keyboard"()
  %".525" = call i8* @"malloc"(i64 8)
  store i8* %".525", i8** %"kbd_buf"
  %".527" = trunc i64 16 to i8
  %"kbd_buf_val" = load i8*, i8** %"kbd_buf"
  %".528" = call i64 @"scancode_to_utf8"(i8 %".527", i8* %"kbd_buf_val")
  store i64 %".528", i64* %"len1"
  %"kbd_buf_val.1" = load i8*, i8** %"kbd_buf"
  %".530" = ptrtoint i8* %"kbd_buf_val.1" to i64
  store i64 %".530", i64* %"kbd_buf_int"
  %"kbd_buf_int_val" = load i64, i64* %"kbd_buf_int"
  %"len1_val" = load i64, i64* %"len1"
  %"add.37" = add i64 %"kbd_buf_int_val", %"len1_val"
  store i64 %"add.37", i64* %"kbd_null_off1"
  %"kbd_null_off1_val" = load i64, i64* %"kbd_null_off1"
  %".533" = inttoptr i64 %"kbd_null_off1_val" to i8*
  store i8* %".533", i8** %"p_kbd_null1"
  %".535" = trunc i64 0 to i8
  %"p_kbd_null1_val" = load i8*, i8** %"p_kbd_null1"
  store i8 %".535", i8* %"p_kbd_null1_val"
  %".537" = bitcast [10 x i8]* @".str.31" to i8*
  %".538" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".537", i8 %".538")
  %"kbd_buf_val.2" = load i8*, i8** %"kbd_buf"
  %".540" = trunc i64 11 to i8
  call void @"print_string"(i64 11, i64 13, i8* %"kbd_buf_val.2", i8 %".540")
  %".542" = trunc i64 26 to i8
  %"kbd_buf_val.3" = load i8*, i8** %"kbd_buf"
  %".543" = call i64 @"scancode_to_utf8"(i8 %".542", i8* %"kbd_buf_val.3")
  store i64 %".543", i64* %"len2"
  %"kbd_buf_int_val.1" = load i64, i64* %"kbd_buf_int"
  %"len2_val" = load i64, i64* %"len2"
  %"add.38" = add i64 %"kbd_buf_int_val.1", %"len2_val"
  store i64 %"add.38", i64* %"kbd_null_off2"
  %"kbd_null_off2_val" = load i64, i64* %"kbd_null_off2"
  %".546" = inttoptr i64 %"kbd_null_off2_val" to i8*
  store i8* %".546", i8** %"p_kbd_null2"
  %".548" = trunc i64 0 to i8
  %"p_kbd_null2_val" = load i8*, i8** %"p_kbd_null2"
  store i8 %".548", i8* %"p_kbd_null2_val"
  %"kbd_buf_val.4" = load i8*, i8** %"kbd_buf"
  store i8* %"kbd_buf_val.4", i8** %"p_kbd"
  %"p_kbd_val" = load i8*, i8** %"p_kbd"
  %".551" = load i8, i8* %"p_kbd_val"
  store i8 %".551", i8* %"b0"
  %"kbd_buf_int_val.2" = load i64, i64* %"kbd_buf_int"
  %"add.39" = add i64 %"kbd_buf_int_val.2", 1
  store i64 %"add.39", i64* %"kbd_off1"
  %"kbd_off1_val" = load i64, i64* %"kbd_off1"
  %".554" = inttoptr i64 %"kbd_off1_val" to i8*
  store i8* %".554", i8** %"p_kbd1"
  %"p_kbd1_val" = load i8*, i8** %"p_kbd1"
  %".556" = load i8, i8* %"p_kbd1_val"
  store i8 %".556", i8* %"b1"
  %".558" = bitcast [21 x i8]* @".str.32" to i8*
  %".559" = trunc i64 10 to i8
  call void @"print_string"(i64 15, i64 13, i8* %".558", i8 %".559")
  %"b0_val" = load i8, i8* %"b0"
  %".561" = zext i8 %"b0_val" to i64
  %".562" = trunc i64 11 to i8
  call void @"print_hex"(i64 35, i64 13, i64 %".561", i8 %".562")
  %"b1_val" = load i8, i8* %"b1"
  %".564" = zext i8 %"b1_val" to i64
  %".565" = trunc i64 11 to i8
  call void @"print_hex"(i64 54, i64 13, i64 %".564", i8 %".565")
  %"kbd_buf_val.5" = load i8*, i8** %"kbd_buf"
  call void @"free"(i8* %"kbd_buf_val.5")
  call void @"update_cursor"(i64 2, i64 15)
  call void @"init_scheduler"()
  %".570" = bitcast [31 x i8]* @".str.33" to i8*
  %".571" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 14, i8* %".570", i8 %".571")
  %".573" = call i64 @"get_task1_entry"()
  %"t1_addr" = alloca i64
  store i64 %".573", i64* %"t1_addr"
  %".575" = call i64 @"get_task2_entry"()
  %"t2_addr" = alloca i64
  store i64 %".575", i64* %"t2_addr"
  %".577" = call i64 @"get_cr3"()
  store i64 %".577", i64* %"cr3_val"
  %"t1_addr_val" = load i64, i64* %"t1_addr"
  %".579" = inttoptr i64 %"t1_addr_val" to i8*
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  %".580" = call i64 @"create_task"(i8* %".579", i64 %"cr3_val_val", i64 15)
  store i64 %".580", i64* %"t1"
  %"t2_addr_val" = load i64, i64* %"t2_addr"
  %".582" = inttoptr i64 %"t2_addr_val" to i8*
  %"cr3_val_val.1" = load i64, i64* %"cr3_val"
  %".583" = call i64 @"create_task"(i8* %".582", i64 %"cr3_val_val.1", i64 15)
  store i64 %".583", i64* %"t2"
  %".585" = bitcast [32 x i8]* @".str.34" to i8*
  %".586" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 15, i8* %".585", i8 %".586")
  %"t1_val" = load i64, i64* %"t1"
  %".588" = trunc i64 10 to i8
  call void @"print_hex"(i64 33, i64 15, i64 %"t1_val", i8 %".588")
  %".590" = bitcast [16 x i8]* @".str.35" to i8*
  %".591" = trunc i64 10 to i8
  call void @"print_string"(i64 52, i64 15, i8* %".590", i8 %".591")
  %"t2_val" = load i64, i64* %"t2"
  %".593" = trunc i64 10 to i8
  call void @"print_hex"(i64 67, i64 15, i64 %"t2_val", i8 %".593")
  call void @"yield_task"()
  %".596" = trunc i64 9 to i8
  call void @"clear_screen"(i8 %".596")
  %".598" = bitcast [42 x i8]* @".str.36" to i8*
  %".599" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 0, i8* %".598", i8 %".599")
  %".601" = bitcast [42 x i8]* @".str.37" to i8*
  %".602" = trunc i64 15 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".601", i8 %".602")
  %".604" = bitcast [42 x i8]* @".str.38" to i8*
  %".605" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".604", i8 %".605")
  %".607" = call i64 @"init_ahci"()
  store i64 %".607", i64* %"ahci_res"
  %"ahci_res_val" = load i64, i64* %"ahci_res"
  %"lt.4" = icmp slt i64 %"ahci_res_val", 1
  br i1 %"lt.4", label %"if.then", label %"if.else"
if.then:
  %".610" = bitcast [48 x i8]* @".str.39" to i8*
  %".611" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".610", i8 %".611")
  %"ahci_res_val.1" = load i64, i64* %"ahci_res"
  %".613" = trunc i64 12 to i8
  call void @"print_hex"(i64 48, i64 4, i64 %"ahci_res_val.1", i8 %".613")
  br label %"if.merge"
if.merge:
  %".660" = bitcast [42 x i8]* @".str.48" to i8*
  %".661" = trunc i64 15 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".660", i8 %".661")
  %".663" = bitcast [70 x i8]* @".str.49" to i8*
  %".664" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".663", i8 %".664")
  call void @"update_cursor"(i64 2, i64 12)
  store i64 2, i64* %"cur_col"
  store i64 12, i64* %"cur_row"
  %".669" = trunc i64 0 to i8
  store i8 %".669", i8* %"scancode"
  store i64 0, i64* %"char_len"
  %".672" = call i8* @"malloc"(i64 8)
  store i8* %".672", i8** %"kbd_buf"
  %"kbd_buf_val.6" = load i8*, i8** %"kbd_buf"
  %".674" = ptrtoint i8* %"kbd_buf_val.6" to i64
  store i64 %".674", i64* %"kbd_buf_int"
  %"kbd_buf_val.7" = load i8*, i8** %"kbd_buf"
  store i8* %"kbd_buf_val.7", i8** %"p_kbd"
  br label %"while.cond.4"
if.else:
  %".616" = bitcast [52 x i8]* @".str.40" to i8*
  %".617" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".616", i8 %".617")
  %".619" = call i64 @"mount_fs"()
  store i64 %".619", i64* %"mount_res"
  %"mount_res_val" = load i64, i64* %"mount_res"
  %"lt.5" = icmp slt i64 %"mount_res_val", 1
  br i1 %"lt.5", label %"if.then.1", label %"if.else.1"
if.then.1:
  %".622" = bitcast [42 x i8]* @".str.41" to i8*
  %".623" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".622", i8 %".623")
  br label %"if.merge.1"
if.merge.1:
  br label %"if.merge"
if.else.1:
  %".626" = bitcast [50 x i8]* @".str.42" to i8*
  %".627" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".626", i8 %".627")
  %".629" = bitcast [72 x i8]* @".str.43" to i8*
  store i8* %".629", i8** %"diag_str"
  store i64 72, i64* %"diag_len"
  %".632" = bitcast [9 x i8]* @".str.44" to i8*
  %"diag_str_val" = load i8*, i8** %"diag_str"
  %"diag_len_val" = load i64, i64* %"diag_len"
  %".633" = call i64 @"write_file"(i8* %".632", i8* %"diag_str_val", i64 %"diag_len_val")
  store i64 %".633", i64* %"write_res"
  %".635" = bitcast [30 x i8]* @".str.45" to i8*
  %".636" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".635", i8 %".636")
  %"write_res_val" = load i64, i64* %"write_res"
  %".638" = trunc i64 11 to i8
  call void @"print_hex"(i64 31, i64 6, i64 %"write_res_val", i8 %".638")
  %".640" = call i8* @"malloc"(i64 128)
  store i8* %".640", i8** %"read_buf"
  %".642" = bitcast [9 x i8]* @".str.46" to i8*
  %"read_buf_val" = load i8*, i8** %"read_buf"
  %".643" = call i64 @"read_file"(i8* %".642", i8* %"read_buf_val")
  store i64 %".643", i64* %"read_res"
  %"read_buf_val.1" = load i8*, i8** %"read_buf"
  %".645" = ptrtoint i8* %"read_buf_val.1" to i64
  %"read_res_val" = load i64, i64* %"read_res"
  %"add.40" = add i64 %".645", %"read_res_val"
  store i64 %"add.40", i64* %"term_addr"
  %"term_addr_val" = load i64, i64* %"term_addr"
  %".647" = inttoptr i64 %"term_addr_val" to i8*
  store i8* %".647", i8** %"p_term"
  %".649" = trunc i64 0 to i8
  %"p_term_val" = load i8*, i8** %"p_term"
  store i8 %".649", i8* %"p_term_val"
  %".651" = bitcast [29 x i8]* @".str.47" to i8*
  %".652" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".651", i8 %".652")
  %"read_res_val.1" = load i64, i64* %"read_res"
  %".654" = trunc i64 11 to i8
  call void @"print_hex"(i64 30, i64 7, i64 %"read_res_val.1", i8 %".654")
  %"read_buf_val.2" = load i8*, i8** %"read_buf"
  %".656" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 8, i8* %"read_buf_val.2", i8 %".656")
  br label %"if.merge.1"
while.cond.4:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body.4", label %"while.end.4"
while.body.4:
  %".679" = call i8 @"poll_keyboard"()
  store i8 %".679", i8* %"scancode"
  %"scancode_val" = load i8, i8* %"scancode"
  %".681" = trunc i64 0 to i8
  %"neq" = icmp ne i8 %"scancode_val", %".681"
  br i1 %"neq", label %"if.then.2", label %"if.merge.2"
while.end.4:
  ret void
if.then.2:
  %"scancode_val.1" = load i8, i8* %"scancode"
  %".683" = trunc i64 1 to i8
  %"eq.1" = icmp eq i8 %"scancode_val.1", %".683"
  br i1 %"eq.1", label %"if.then.3", label %"if.else.2"
if.merge.2:
  br label %"while.cond.4"
if.then.3:
  %".685" = bitcast [49 x i8]* @".str.50" to i8*
  %".686" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 16, i8* %".685", i8 %".686")
  %".688" = trunc i64 10 to i32
  store i32 %".688", i32* %"a"
  %".690" = trunc i64 0 to i32
  store i32 %".690", i32* %"b"
  %"a_val" = load i32, i32* %"a"
  %"b_val" = load i32, i32* %"b"
  %"div" = sdiv i32 %"a_val", %"b_val"
  store i32 %"div", i32* %"c"
  %"c_val" = load i32, i32* %"c"
  %".693" = zext i32 %"c_val" to i64
  %".694" = trunc i64 10 to i8
  call void @"print_hex"(i64 48, i64 16, i64 %".693", i8 %".694")
  br label %"if.merge.3"
if.merge.3:
  br label %"if.merge.2"
if.else.2:
  %"scancode_val.2" = load i8, i8* %"scancode"
  %"kbd_buf_val.8" = load i8*, i8** %"kbd_buf"
  %".697" = call i64 @"scancode_to_utf8"(i8 %"scancode_val.2", i8* %"kbd_buf_val.8")
  store i64 %".697", i64* %"char_len"
  %"char_len_val" = load i64, i64* %"char_len"
  %"gt" = icmp sgt i64 %"char_len_val", 0
  br i1 %"gt", label %"if.then.4", label %"if.merge.4"
if.then.4:
  %"p_kbd_val.1" = load i8*, i8** %"p_kbd"
  %".700" = load i8, i8* %"p_kbd_val.1"
  store i8 %".700", i8* %"b0"
  %"b0_val.1" = load i8, i8* %"b0"
  %".702" = trunc i64 10 to i8
  %"eq.2" = icmp eq i8 %"b0_val.1", %".702"
  br i1 %"eq.2", label %"if.then.5", label %"if.else.3"
if.merge.4:
  br label %"if.merge.3"
if.then.5:
  %"cur_row_val" = load i64, i64* %"cur_row"
  %"add.41" = add i64 %"cur_row_val", 1
  store i64 %"add.41", i64* %"cur_row"
  store i64 2, i64* %"cur_col"
  br label %"if.merge.5"
if.merge.5:
  %"cur_col_val.6" = load i64, i64* %"cur_col"
  %"cur_row_val.4" = load i64, i64* %"cur_row"
  call void @"update_cursor"(i64 %"cur_col_val.6", i64 %"cur_row_val.4")
  br label %"if.merge.4"
if.else.3:
  %"b0_val.2" = load i8, i8* %"b0"
  %".707" = trunc i64 8 to i8
  %"eq.3" = icmp eq i8 %"b0_val.2", %".707"
  br i1 %"eq.3", label %"elif.then.0", label %"else"
elif.then.0:
  %"cur_col_val" = load i64, i64* %"cur_col"
  %"gt.1" = icmp sgt i64 %"cur_col_val", 2
  br i1 %"gt.1", label %"if.then.6", label %"if.merge.6"
else:
  %"cur_col_val.3" = load i64, i64* %"cur_col"
  %"cur_row_val.2" = load i64, i64* %"cur_row"
  %"b0_val.3" = load i8, i8* %"b0"
  %".716" = trunc i64 15 to i8
  call void @"print_char"(i64 %"cur_col_val.3", i64 %"cur_row_val.2", i8 %"b0_val.3", i8 %".716")
  %"cur_col_val.4" = load i64, i64* %"cur_col"
  %"add.42" = add i64 %"cur_col_val.4", 1
  store i64 %"add.42", i64* %"cur_col"
  %"cur_col_val.5" = load i64, i64* %"cur_col"
  %"gt.2" = icmp sgt i64 %"cur_col_val.5", 78
  br i1 %"gt.2", label %"if.then.7", label %"if.merge.7"
if.then.6:
  %"cur_col_val.1" = load i64, i64* %"cur_col"
  %"sub.1" = sub i64 %"cur_col_val.1", 1
  store i64 %"sub.1", i64* %"cur_col"
  %"cur_col_val.2" = load i64, i64* %"cur_col"
  %"cur_row_val.1" = load i64, i64* %"cur_row"
  %".711" = trunc i64 32 to i8
  %".712" = trunc i64 15 to i8
  call void @"print_char"(i64 %"cur_col_val.2", i64 %"cur_row_val.1", i8 %".711", i8 %".712")
  br label %"if.merge.6"
if.merge.6:
  br label %"if.merge.5"
if.then.7:
  %"cur_row_val.3" = load i64, i64* %"cur_row"
  %"add.43" = add i64 %"cur_row_val.3", 1
  store i64 %"add.43", i64* %"cur_row"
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
@".str.34" = internal constant [32 x i8] c"Scheduler: Task 1 spawned (ID: \00"
@".str.35" = internal constant [16 x i8] c"), Task 2 (ID: \00"
@".str.36" = internal constant [42 x i8] c"LeopardOS Storage & Filesystem Diagnostic\00"
@".str.37" = internal constant [42 x i8] c"=========================================\00"
@".str.38" = internal constant [42 x i8] c"Status: Scanning PCI for AHCI SATA HBA...\00"
@".str.39" = internal constant [48 x i8] c"Status: AHCI/SATA initialization failed! Code: \00"
@".str.40" = internal constant [52 x i8] c"Status: AHCI SATA controller found & Port 0 active!\00"
@".str.41" = internal constant [42 x i8] c"Status: LeopardFS partition mount failed!\00"
@".str.42" = internal constant [50 x i8] c"Status: LeopardFS partition mounted successfully!\00"
@".str.43" = internal constant [72 x i8] c"LeopardFS block-compressed I/O test verified! Native AHCI driver works.\00"
@".str.44" = internal constant [9 x i8] c"diag.txt\00"
@".str.45" = internal constant [30 x i8] c"LeopardFS write bytes count: \00"
@".str.46" = internal constant [9 x i8] c"diag.txt\00"
@".str.47" = internal constant [29 x i8] c"LeopardFS read bytes count: \00"
@".str.48" = internal constant [42 x i8] c"=========================================\00"
@".str.49" = internal constant [70 x i8] c"Interactive typing shell. Press ESC to trigger Div-by-Zero exception.\00"
@".str.50" = internal constant [49 x i8] c"Status: Triggering division-by-zero exception...\00"