; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare void @"clear_screen"(i8 %".1")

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
  call void @"print_string"(i64 2, i64 17, i8* %".8", i8 %".9")
  %".11" = bitcast [15 x i8]* @".str.1" to i8*
  %".12" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 18, i8* %".11", i8 %".12")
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
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 16
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"sub" = sub i64 15, %"i_val.1"
  %"temp_shift" = alloca i64
  store i64 %"sub", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %"mul" = mul i64 %"temp_shift_val", 4
  %"shift" = alloca i64
  store i64 %"mul", i64* %"shift"
  %"val_val" = load i64, i64* %"val.1"
  %"shift_val" = load i64, i64* %"shift"
  %"shr" = ashr i64 %"val_val", %"shift_val"
  %"temp_val" = alloca i64
  store i64 %"shr", i64* %"temp_val"
  %"temp_val_val" = load i64, i64* %"temp_val"
  %"and" = and i64 %"temp_val_val", 15
  %"nibble" = alloca i64
  store i64 %"and", i64* %"nibble"
  %".83" = trunc i64 0 to i8
  %"char_code" = alloca i8
  store i8 %".83", i8* %"char_code"
  %"nibble_val" = load i64, i64* %"nibble"
  %"lt.1" = icmp slt i64 %"nibble_val", 10
  br i1 %"lt.1", label %"if.then", label %"if.else"
while.end:
  %".100" = trunc i64 0 to i8
  %".101" = trunc i64 18 to i32
  %".102" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".101"
  store i8 %".100", i8* %".102"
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
  br label %"while.cond.1"
if.then:
  %"nibble_val.1" = load i64, i64* %"nibble"
  %"add" = add i64 %"nibble_val.1", 48
  %"temp_code" = alloca i64
  store i64 %"add", i64* %"temp_code"
  %"temp_code_val" = load i64, i64* %"temp_code"
  %".87" = trunc i64 %"temp_code_val" to i8
  store i8 %".87", i8* %"char_code"
  br label %"if.merge"
if.merge:
  %"i_val.2" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.2", 2
  %"idx" = alloca i64
  store i64 %"add.2", i64* %"idx"
  %"char_code_val" = load i8, i8* %"char_code"
  %"idx_val" = load i64, i64* %"idx"
  %".95" = trunc i64 %"idx_val" to i32
  %".96" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".95"
  store i8 %"char_code_val", i8* %".96"
  %"i_val.3" = load i64, i64* %"i"
  %"add.3" = add i64 %"i_val.3", 1
  store i64 %"add.3", i64* %"i"
  br label %"while.cond"
if.else:
  %"nibble_val.2" = load i64, i64* %"nibble"
  %"add.1" = add i64 %"nibble_val.2", 55
  %"temp_code.1" = alloca i64
  store i64 %"add.1", i64* %"temp_code.1"
  %"temp_code_val.1" = load i64, i64* %"temp_code.1"
  %".91" = trunc i64 %"temp_code_val.1" to i8
  store i8 %".91", i8* %"char_code"
  br label %"if.merge"
while.cond.1:
  %"j_val" = load i64, i64* %"j"
  %"lt.2" = icmp slt i64 %"j_val", 18
  br i1 %"lt.2", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"j_val.1" = load i64, i64* %"j"
  %".110" = trunc i64 %"j_val.1" to i32
  %".111" = getelementptr inbounds [19 x i8], [19 x i8]* %".29", i32 0, i32 %".110"
  %".112" = load i8, i8* %".111"
  %"char_val" = alloca i8
  store i8 %".112", i8* %"char_val"
  %"vga_offset_val" = load i64, i64* %"vga_offset"
  %"add.5" = add i64 753664, %"vga_offset_val"
  %"vga_addr" = alloca i64
  store i64 %"add.5", i64* %"vga_addr"
  %"vga_addr_val" = load i64, i64* %"vga_addr"
  %".115" = inttoptr i64 %"vga_addr_val" to i8*
  %"p_vga_char" = alloca i8*
  store i8* %".115", i8** %"p_vga_char"
  %"char_val_val" = load i8, i8* %"char_val"
  %"p_vga_char_val" = load i8*, i8** %"p_vga_char"
  store i8 %"char_val_val", i8* %"p_vga_char_val"
  %"vga_addr_val.1" = load i64, i64* %"vga_addr"
  %"add.6" = add i64 %"vga_addr_val.1", 1
  %"offset1" = alloca i64
  store i64 %"add.6", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".119" = inttoptr i64 %"offset1_val" to i8*
  %"p_vga_attr" = alloca i8*
  store i8* %".119", i8** %"p_vga_attr"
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

define void @"kernel_main"(i32 %"magic", i8* %"addr")
{
entry:
  %"magic.1" = alloca i32
  store i32 %"magic", i32* %"magic.1"
  %"addr.1" = alloca i8*
  store i8* %"addr", i8** %"addr.1"
  %".6" = trunc i64 0 to i8
  call void @"clear_screen"(i8 %".6")
  %".8" = bitcast [20 x i8]* @".str.2" to i8*
  %".9" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 6, i8* %".8", i8 %".9")
  %".11" = bitcast [20 x i8]* @".str.3" to i8*
  %".12" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 7, i8* %".11", i8 %".12")
  %".14" = bitcast [18 x i8]* @".str.4" to i8*
  %".15" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 8, i8* %".14", i8 %".15")
  %".17" = bitcast [18 x i8]* @".str.5" to i8*
  %".18" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 9, i8* %".17", i8 %".18")
  %".20" = bitcast [20 x i8]* @".str.6" to i8*
  %".21" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 10, i8* %".20", i8 %".21")
  %".23" = bitcast [19 x i8]* @".str.7" to i8*
  %".24" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 11, i8* %".23", i8 %".24")
  %".26" = bitcast [20 x i8]* @".str.8" to i8*
  %".27" = trunc i64 15 to i8
  call void @"print_string"(i64 30, i64 13, i8* %".26", i8 %".27")
  %".29" = bitcast [30 x i8]* @".str.9" to i8*
  %".30" = trunc i64 8 to i8
  call void @"print_string"(i64 27, i64 15, i8* %".29", i8 %".30")
  %"delay" = alloca i64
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
  %".37" = trunc i64 1 to i8
  call void @"clear_screen"(i8 %".37")
  %".39" = bitcast [31 x i8]* @".str.10" to i8*
  %".40" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".39", i8 %".40")
  %".42" = bitcast [35 x i8]* @".str.11" to i8*
  %".43" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".42", i8 %".43")
  %".45" = bitcast [49 x i8]* @".str.12" to i8*
  %".46" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".45", i8 %".46")
  call void @"init_idt"()
  %".49" = bitcast [50 x i8]* @".str.13" to i8*
  %".50" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".49", i8 %".50")
  %"addr_val" = load i8*, i8** %"addr.1"
  call void @"init_pmm"(i8* %"addr_val")
  %".53" = bitcast [46 x i8]* @".str.14" to i8*
  %".54" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".53", i8 %".54")
  call void @"init_allocator"()
  %".57" = bitcast [48 x i8]* @".str.15" to i8*
  %".58" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".57", i8 %".58")
  %".60" = call i8* @"malloc"(i64 128)
  %"p1" = alloca i8*
  store i8* %".60", i8** %"p1"
  %".62" = call i8* @"malloc"(i64 256)
  %"p2" = alloca i8*
  store i8* %".62", i8** %"p2"
  %".64" = bitcast [16 x i8]* @".str.16" to i8*
  %".65" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".64", i8 %".65")
  %"p1_val" = load i8*, i8** %"p1"
  %".67" = ptrtoint i8* %"p1_val" to i64
  %".68" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 7, i64 %".67", i8 %".68")
  %".70" = bitcast [16 x i8]* @".str.17" to i8*
  %".71" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 8, i8* %".70", i8 %".71")
  %"p2_val" = load i8*, i8** %"p2"
  %".73" = ptrtoint i8* %"p2_val" to i64
  %".74" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 8, i64 %".73", i8 %".74")
  %"p1_val.1" = load i8*, i8** %"p1"
  call void @"free"(i8* %"p1_val.1")
  %"p2_val.1" = load i8*, i8** %"p2"
  call void @"free"(i8* %"p2_val.1")
  %".78" = bitcast [37 x i8]* @".str.18" to i8*
  %".79" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 9, i8* %".78", i8 %".79")
  %".81" = call i8* @"malloc"(i64 8)
  %"src" = alloca i8*
  store i8* %".81", i8** %"src"
  %"src_val" = load i8*, i8** %"src"
  %".83" = ptrtoint i8* %"src_val" to i64
  %"src_int" = alloca i64
  store i64 %".83", i64* %"src_int"
  %"src_int_val" = load i64, i64* %"src_int"
  %".85" = inttoptr i64 %"src_int_val" to i8*
  %"p_src0" = alloca i8*
  store i8* %".85", i8** %"p_src0"
  %".87" = trunc i64 80 to i8
  %"p_src0_val" = load i8*, i8** %"p_src0"
  store i8 %".87", i8* %"p_src0_val"
  %"src_int_val.1" = load i64, i64* %"src_int"
  %"add.1" = add i64 %"src_int_val.1", 1
  %"offset1" = alloca i64
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".90" = inttoptr i64 %"offset1_val" to i8*
  %"p_src1" = alloca i8*
  store i8* %".90", i8** %"p_src1"
  %".92" = trunc i64 65 to i8
  %"p_src1_val" = load i8*, i8** %"p_src1"
  store i8 %".92", i8* %"p_src1_val"
  %"src_int_val.2" = load i64, i64* %"src_int"
  %"add.2" = add i64 %"src_int_val.2", 2
  %"offset2" = alloca i64
  store i64 %"add.2", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".95" = inttoptr i64 %"offset2_val" to i8*
  %"p_src2" = alloca i8*
  store i8* %".95", i8** %"p_src2"
  %".97" = trunc i64 65 to i8
  %"p_src2_val" = load i8*, i8** %"p_src2"
  store i8 %".97", i8* %"p_src2_val"
  %"src_int_val.3" = load i64, i64* %"src_int"
  %"add.3" = add i64 %"src_int_val.3", 3
  %"offset3" = alloca i64
  store i64 %"add.3", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".100" = inttoptr i64 %"offset3_val" to i8*
  %"p_src3" = alloca i8*
  store i8* %".100", i8** %"p_src3"
  %".102" = trunc i64 65 to i8
  %"p_src3_val" = load i8*, i8** %"p_src3"
  store i8 %".102", i8* %"p_src3_val"
  %"src_int_val.4" = load i64, i64* %"src_int"
  %"add.4" = add i64 %"src_int_val.4", 4
  %"offset4" = alloca i64
  store i64 %"add.4", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".105" = inttoptr i64 %"offset4_val" to i8*
  %"p_src4" = alloca i8*
  store i8* %".105", i8** %"p_src4"
  %".107" = trunc i64 65 to i8
  %"p_src4_val" = load i8*, i8** %"p_src4"
  store i8 %".107", i8* %"p_src4_val"
  %"src_int_val.5" = load i64, i64* %"src_int"
  %"add.5" = add i64 %"src_int_val.5", 5
  %"offset5" = alloca i64
  store i64 %"add.5", i64* %"offset5"
  %"offset5_val" = load i64, i64* %"offset5"
  %".110" = inttoptr i64 %"offset5_val" to i8*
  %"p_src5" = alloca i8*
  store i8* %".110", i8** %"p_src5"
  %".112" = trunc i64 32 to i8
  %"p_src5_val" = load i8*, i8** %"p_src5"
  store i8 %".112", i8* %"p_src5_val"
  %"src_int_val.6" = load i64, i64* %"src_int"
  %"add.6" = add i64 %"src_int_val.6", 6
  %"offset6" = alloca i64
  store i64 %"add.6", i64* %"offset6"
  %"offset6_val" = load i64, i64* %"offset6"
  %".115" = inttoptr i64 %"offset6_val" to i8*
  %"p_src6" = alloca i8*
  store i8* %".115", i8** %"p_src6"
  %".117" = trunc i64 5 to i8
  %"p_src6_val" = load i8*, i8** %"p_src6"
  store i8 %".117", i8* %"p_src6_val"
  %"src_int_val.7" = load i64, i64* %"src_int"
  %"add.7" = add i64 %"src_int_val.7", 7
  %"offset7" = alloca i64
  store i64 %"add.7", i64* %"offset7"
  %"offset7_val" = load i64, i64* %"offset7"
  %".120" = inttoptr i64 %"offset7_val" to i8*
  %"p_src7" = alloca i8*
  store i8* %".120", i8** %"p_src7"
  %".122" = trunc i64 0 to i8
  %"p_src7_val" = load i8*, i8** %"p_src7"
  store i8 %".122", i8* %"p_src7_val"
  %".124" = call i8* @"malloc"(i64 32)
  %"dest" = alloca i8*
  store i8* %".124", i8** %"dest"
  %"src_val.1" = load i8*, i8** %"src"
  %"dest_val" = load i8*, i8** %"dest"
  %".126" = call i64 @"lz4_decompress"(i8* %"src_val.1", i8* %"dest_val", i64 8, i64 32)
  %"decomp_size" = alloca i64
  store i64 %".126", i64* %"decomp_size"
  %"dest_val.1" = load i8*, i8** %"dest"
  %".128" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_int" = alloca i64
  store i64 %".128", i64* %"dest_int"
  %"dest_int_val" = load i64, i64* %"dest_int"
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  %"add.8" = add i64 %"dest_int_val", %"decomp_size_val"
  %"offset_null" = alloca i64
  store i64 %"add.8", i64* %"offset_null"
  %"offset_null_val" = load i64, i64* %"offset_null"
  %".131" = inttoptr i64 %"offset_null_val" to i8*
  %"p_null" = alloca i8*
  store i8* %".131", i8** %"p_null"
  %".133" = trunc i64 0 to i8
  %"p_null_val" = load i8*, i8** %"p_null"
  store i8 %".133", i8* %"p_null_val"
  %".135" = bitcast [22 x i8]* @".str.19" to i8*
  %".136" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".135", i8 %".136")
  %"dest_val.2" = load i8*, i8** %"dest"
  %".138" = trunc i64 11 to i8
  call void @"print_string"(i64 23, i64 10, i8* %"dest_val.2", i8 %".138")
  %"src_val.2" = load i8*, i8** %"src"
  call void @"free"(i8* %"src_val.2")
  %"dest_val.3" = load i8*, i8** %"dest"
  call void @"free"(i8* %"dest_val.3")
  call void @"init_zram"()
  %".143" = call i8* @"malloc"(i64 4096)
  %"z_page" = alloca i8*
  store i8* %".143", i8** %"z_page"
  %"z_page_val" = load i8*, i8** %"z_page"
  %"p_z" = alloca i8*
  store i8* %"z_page_val", i8** %"p_z"
  %"k" = alloca i64
  store i64 0, i64* %"k"
  br label %"while.cond.1"
while.cond.1:
  %"k_val" = load i64, i64* %"k"
  %"lt.1" = icmp slt i64 %"k_val", 4096
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"z_page_val.1" = load i8*, i8** %"z_page"
  %".149" = ptrtoint i8* %"z_page_val.1" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.9" = add i64 %".149", %"k_val.1"
  %"off" = alloca i64
  store i64 %"add.9", i64* %"off"
  %"off_val" = load i64, i64* %"off"
  %".151" = inttoptr i64 %"off_val" to i8*
  %"p_byte" = alloca i8*
  store i8* %".151", i8** %"p_byte"
  %".153" = trunc i64 67 to i8
  %"p_byte_val" = load i8*, i8** %"p_byte"
  store i8 %".153", i8* %"p_byte_val"
  %"k_val.2" = load i64, i64* %"k"
  %"add.10" = add i64 %"k_val.2", 1
  store i64 %"add.10", i64* %"k"
  br label %"while.cond.1"
while.end.1:
  %"z_page_val.2" = load i8*, i8** %"z_page"
  %".157" = call i64 @"zram_write"(i64 0, i8* %"z_page_val.2")
  %"w_status" = alloca i64
  store i64 %".157", i64* %"w_status"
  %"z" = alloca i64
  store i64 0, i64* %"z"
  br label %"while.cond.2"
while.cond.2:
  %"z_val" = load i64, i64* %"z"
  %"lt.2" = icmp slt i64 %"z_val", 4096
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"z_page_val.3" = load i8*, i8** %"z_page"
  %".162" = ptrtoint i8* %"z_page_val.3" to i64
  %"z_val.1" = load i64, i64* %"z"
  %"add.11" = add i64 %".162", %"z_val.1"
  %"off.1" = alloca i64
  store i64 %"add.11", i64* %"off.1"
  %"off_val.1" = load i64, i64* %"off.1"
  %".164" = inttoptr i64 %"off_val.1" to i8*
  %"p_byte.1" = alloca i8*
  store i8* %".164", i8** %"p_byte.1"
  %".166" = trunc i64 0 to i8
  %"p_byte_val.1" = load i8*, i8** %"p_byte.1"
  store i8 %".166", i8* %"p_byte_val.1"
  %"z_val.2" = load i64, i64* %"z"
  %"add.12" = add i64 %"z_val.2", 1
  store i64 %"add.12", i64* %"z"
  br label %"while.cond.2"
while.end.2:
  %"z_page_val.4" = load i8*, i8** %"z_page"
  %".170" = call i64 @"zram_read"(i64 0, i8* %"z_page_val.4")
  %"r_status" = alloca i64
  store i64 %".170", i64* %"r_status"
  %"p_z_val" = load i8*, i8** %"p_z"
  %".172" = load i8, i8* %"p_z_val"
  %"char0" = alloca i8
  store i8 %".172", i8* %"char0"
  %"z_page_val.5" = load i8*, i8** %"z_page"
  %".174" = ptrtoint i8* %"z_page_val.5" to i64
  %"add.13" = add i64 %".174", 1
  %"offset_c1" = alloca i64
  store i64 %"add.13", i64* %"offset_c1"
  %"offset_c1_val" = load i64, i64* %"offset_c1"
  %".176" = inttoptr i64 %"offset_c1_val" to i8*
  %"p_c1" = alloca i8*
  store i8* %".176", i8** %"p_c1"
  %"p_c1_val" = load i8*, i8** %"p_c1"
  %".178" = load i8, i8* %"p_c1_val"
  %"char1" = alloca i8
  store i8 %".178", i8* %"char1"
  %"zram_free_ptr_storage" = alloca i64
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".181" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  %"p_free" = alloca i64*
  store i64* %".181", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  %".183" = load i64, i64* %"p_free_val"
  %"free_ptr" = alloca i64
  store i64 %".183", i64* %"free_ptr"
  %"free_ptr_val" = load i64, i64* %"free_ptr"
  %"sub" = sub i64 %"free_ptr_val", 4198400
  %"comp_size" = alloca i64
  store i64 %"sub", i64* %"comp_size"
  %".186" = bitcast [25 x i8]* @".str.20" to i8*
  %".187" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".186", i8 %".187")
  %"char0_val" = load i8, i8* %"char0"
  %".189" = zext i8 %"char0_val" to i64
  %".190" = trunc i64 10 to i8
  call void @"print_hex"(i64 26, i64 11, i64 %".189", i8 %".190")
  %"char1_val" = load i8, i8* %"char1"
  %".192" = zext i8 %"char1_val" to i64
  %".193" = trunc i64 10 to i8
  call void @"print_hex"(i64 45, i64 11, i64 %".192", i8 %".193")
  %".195" = bitcast [7 x i8]* @".str.21" to i8*
  %".196" = trunc i64 10 to i8
  call void @"print_string"(i64 64, i64 11, i8* %".195", i8 %".196")
  %"comp_size_val" = load i64, i64* %"comp_size"
  %".198" = trunc i64 10 to i8
  call void @"print_hex"(i64 70, i64 11, i64 %"comp_size_val", i8 %".198")
  %"z_page_val.6" = load i8*, i8** %"z_page"
  call void @"free"(i8* %"z_page_val.6")
  %".201" = call i8* @"malloc"(i64 64)
  %"archive" = alloca i8*
  store i8* %".201", i8** %"archive"
  %"archive_val" = load i8*, i8** %"archive"
  %".203" = ptrtoint i8* %"archive_val" to i64
  %"arch_int" = alloca i64
  store i64 %".203", i64* %"arch_int"
  %"arch_int_val" = load i64, i64* %"arch_int"
  %".205" = inttoptr i64 %"arch_int_val" to i32*
  %"p_arch" = alloca i32*
  store i32* %".205", i32** %"p_arch"
  %".207" = trunc i64 1179866691 to i32
  %"p_arch_val" = load i32*, i32** %"p_arch"
  store i32 %".207", i32* %"p_arch_val"
  %"arch_int_val.1" = load i64, i64* %"arch_int"
  %"add.14" = add i64 %"arch_int_val.1", 4
  %"arch_off4" = alloca i64
  store i64 %"add.14", i64* %"arch_off4"
  %"arch_off4_val" = load i64, i64* %"arch_off4"
  %".210" = inttoptr i64 %"arch_off4_val" to i32*
  %"p_off4" = alloca i32*
  store i32* %".210", i32** %"p_off4"
  %".212" = trunc i64 1 to i32
  %"p_off4_val" = load i32*, i32** %"p_off4"
  store i32 %".212", i32* %"p_off4_val"
  %"arch_int_val.2" = load i64, i64* %"arch_int"
  %"add.15" = add i64 %"arch_int_val.2", 8
  %"fn_addr" = alloca i64
  store i64 %"add.15", i64* %"fn_addr"
  %"fn_addr_val" = load i64, i64* %"fn_addr"
  %".215" = inttoptr i64 %"fn_addr_val" to i8*
  %"p_fn" = alloca i8*
  store i8* %".215", i8** %"p_fn"
  %".217" = trunc i64 116 to i8
  %"p_fn_val" = load i8*, i8** %"p_fn"
  store i8 %".217", i8* %"p_fn_val"
  %"fn_addr_val.1" = load i64, i64* %"fn_addr"
  %"add.16" = add i64 %"fn_addr_val.1", 1
  %"fn_off1" = alloca i64
  store i64 %"add.16", i64* %"fn_off1"
  %"fn_off1_val" = load i64, i64* %"fn_off1"
  %".220" = inttoptr i64 %"fn_off1_val" to i8*
  %"p_fn1" = alloca i8*
  store i8* %".220", i8** %"p_fn1"
  %".222" = trunc i64 101 to i8
  %"p_fn1_val" = load i8*, i8** %"p_fn1"
  store i8 %".222", i8* %"p_fn1_val"
  %"fn_addr_val.2" = load i64, i64* %"fn_addr"
  %"add.17" = add i64 %"fn_addr_val.2", 2
  %"fn_off2" = alloca i64
  store i64 %"add.17", i64* %"fn_off2"
  %"fn_off2_val" = load i64, i64* %"fn_off2"
  %".225" = inttoptr i64 %"fn_off2_val" to i8*
  %"p_fn2" = alloca i8*
  store i8* %".225", i8** %"p_fn2"
  %".227" = trunc i64 115 to i8
  %"p_fn2_val" = load i8*, i8** %"p_fn2"
  store i8 %".227", i8* %"p_fn2_val"
  %"fn_addr_val.3" = load i64, i64* %"fn_addr"
  %"add.18" = add i64 %"fn_addr_val.3", 3
  %"fn_off3" = alloca i64
  store i64 %"add.18", i64* %"fn_off3"
  %"fn_off3_val" = load i64, i64* %"fn_off3"
  %".230" = inttoptr i64 %"fn_off3_val" to i8*
  %"p_fn3" = alloca i8*
  store i8* %".230", i8** %"p_fn3"
  %".232" = trunc i64 116 to i8
  %"p_fn3_val" = load i8*, i8** %"p_fn3"
  store i8 %".232", i8* %"p_fn3_val"
  %"fn_addr_val.4" = load i64, i64* %"fn_addr"
  %"add.19" = add i64 %"fn_addr_val.4", 4
  %"fn_off4" = alloca i64
  store i64 %"add.19", i64* %"fn_off4"
  %"fn_off4_val" = load i64, i64* %"fn_off4"
  %".235" = inttoptr i64 %"fn_off4_val" to i8*
  %"p_fn4" = alloca i8*
  store i8* %".235", i8** %"p_fn4"
  %".237" = trunc i64 46 to i8
  %"p_fn4_val" = load i8*, i8** %"p_fn4"
  store i8 %".237", i8* %"p_fn4_val"
  %"fn_addr_val.5" = load i64, i64* %"fn_addr"
  %"add.20" = add i64 %"fn_addr_val.5", 5
  %"fn_off5" = alloca i64
  store i64 %"add.20", i64* %"fn_off5"
  %"fn_off5_val" = load i64, i64* %"fn_off5"
  %".240" = inttoptr i64 %"fn_off5_val" to i8*
  %"p_fn5" = alloca i8*
  store i8* %".240", i8** %"p_fn5"
  %".242" = trunc i64 116 to i8
  %"p_fn5_val" = load i8*, i8** %"p_fn5"
  store i8 %".242", i8* %"p_fn5_val"
  %"fn_addr_val.6" = load i64, i64* %"fn_addr"
  %"add.21" = add i64 %"fn_addr_val.6", 6
  %"fn_off6" = alloca i64
  store i64 %"add.21", i64* %"fn_off6"
  %"fn_off6_val" = load i64, i64* %"fn_off6"
  %".245" = inttoptr i64 %"fn_off6_val" to i8*
  %"p_fn6" = alloca i8*
  store i8* %".245", i8** %"p_fn6"
  %".247" = trunc i64 120 to i8
  %"p_fn6_val" = load i8*, i8** %"p_fn6"
  store i8 %".247", i8* %"p_fn6_val"
  %"fn_addr_val.7" = load i64, i64* %"fn_addr"
  %"add.22" = add i64 %"fn_addr_val.7", 7
  %"fn_off7" = alloca i64
  store i64 %"add.22", i64* %"fn_off7"
  %"fn_off7_val" = load i64, i64* %"fn_off7"
  %".250" = inttoptr i64 %"fn_off7_val" to i8*
  %"p_fn7" = alloca i8*
  store i8* %".250", i8** %"p_fn7"
  %".252" = trunc i64 116 to i8
  %"p_fn7_val" = load i8*, i8** %"p_fn7"
  store i8 %".252", i8* %"p_fn7_val"
  %"fn_idx" = alloca i64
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
  %"fn_off_z" = alloca i64
  store i64 %"add.23", i64* %"fn_off_z"
  %"fn_off_z_val" = load i64, i64* %"fn_off_z"
  %".258" = inttoptr i64 %"fn_off_z_val" to i8*
  %"p_fn_z" = alloca i8*
  store i8* %".258", i8** %"p_fn_z"
  %".260" = trunc i64 0 to i8
  %"p_fn_z_val" = load i8*, i8** %"p_fn_z"
  store i8 %".260", i8* %"p_fn_z_val"
  %"fn_idx_val.2" = load i64, i64* %"fn_idx"
  %"add.24" = add i64 %"fn_idx_val.2", 1
  store i64 %"add.24", i64* %"fn_idx"
  br label %"while.cond.3"
while.end.3:
  %"fn_addr_val.9" = load i64, i64* %"fn_addr"
  %"add.25" = add i64 %"fn_addr_val.9", 32
  %"ent_off" = alloca i64
  store i64 %"add.25", i64* %"ent_off"
  %"ent_off_val" = load i64, i64* %"ent_off"
  %".265" = inttoptr i64 %"ent_off_val" to i32*
  %"p_ent_off" = alloca i32*
  store i32* %".265", i32** %"p_ent_off"
  %".267" = trunc i64 56 to i32
  %"p_ent_off_val" = load i32*, i32** %"p_ent_off"
  store i32 %".267", i32* %"p_ent_off_val"
  %"fn_addr_val.10" = load i64, i64* %"fn_addr"
  %"add.26" = add i64 %"fn_addr_val.10", 36
  %"ent_csz" = alloca i64
  store i64 %"add.26", i64* %"ent_csz"
  %"ent_csz_val" = load i64, i64* %"ent_csz"
  %".270" = inttoptr i64 %"ent_csz_val" to i32*
  %"p_ent_csz" = alloca i32*
  store i32* %".270", i32** %"p_ent_csz"
  %".272" = trunc i64 8 to i32
  %"p_ent_csz_val" = load i32*, i32** %"p_ent_csz"
  store i32 %".272", i32* %"p_ent_csz_val"
  %"fn_addr_val.11" = load i64, i64* %"fn_addr"
  %"add.27" = add i64 %"fn_addr_val.11", 40
  %"ent_usz" = alloca i64
  store i64 %"add.27", i64* %"ent_usz"
  %"ent_usz_val" = load i64, i64* %"ent_usz"
  %".275" = inttoptr i64 %"ent_usz_val" to i32*
  %"p_ent_usz" = alloca i32*
  store i32* %".275", i32** %"p_ent_usz"
  %".277" = trunc i64 9 to i32
  %"p_ent_usz_val" = load i32*, i32** %"p_ent_usz"
  store i32 %".277", i32* %"p_ent_usz_val"
  %"arch_int_val.3" = load i64, i64* %"arch_int"
  %"add.28" = add i64 %"arch_int_val.3", 56
  %"data_addr" = alloca i64
  store i64 %"add.28", i64* %"data_addr"
  %"data_addr_val" = load i64, i64* %"data_addr"
  %".280" = inttoptr i64 %"data_addr_val" to i8*
  %"p_data" = alloca i8*
  store i8* %".280", i8** %"p_data"
  %".282" = trunc i64 80 to i8
  %"p_data_val" = load i8*, i8** %"p_data"
  store i8 %".282", i8* %"p_data_val"
  %"data_addr_val.1" = load i64, i64* %"data_addr"
  %"add.29" = add i64 %"data_addr_val.1", 1
  %"d_off1" = alloca i64
  store i64 %"add.29", i64* %"d_off1"
  %"d_off1_val" = load i64, i64* %"d_off1"
  %".285" = inttoptr i64 %"d_off1_val" to i8*
  %"p_d1" = alloca i8*
  store i8* %".285", i8** %"p_d1"
  %".287" = trunc i64 65 to i8
  %"p_d1_val" = load i8*, i8** %"p_d1"
  store i8 %".287", i8* %"p_d1_val"
  %"data_addr_val.2" = load i64, i64* %"data_addr"
  %"add.30" = add i64 %"data_addr_val.2", 2
  %"d_off2" = alloca i64
  store i64 %"add.30", i64* %"d_off2"
  %"d_off2_val" = load i64, i64* %"d_off2"
  %".290" = inttoptr i64 %"d_off2_val" to i8*
  %"p_d2" = alloca i8*
  store i8* %".290", i8** %"p_d2"
  %".292" = trunc i64 65 to i8
  %"p_d2_val" = load i8*, i8** %"p_d2"
  store i8 %".292", i8* %"p_d2_val"
  %"data_addr_val.3" = load i64, i64* %"data_addr"
  %"add.31" = add i64 %"data_addr_val.3", 3
  %"d_off3" = alloca i64
  store i64 %"add.31", i64* %"d_off3"
  %"d_off3_val" = load i64, i64* %"d_off3"
  %".295" = inttoptr i64 %"d_off3_val" to i8*
  %"p_d3" = alloca i8*
  store i8* %".295", i8** %"p_d3"
  %".297" = trunc i64 65 to i8
  %"p_d3_val" = load i8*, i8** %"p_d3"
  store i8 %".297", i8* %"p_d3_val"
  %"data_addr_val.4" = load i64, i64* %"data_addr"
  %"add.32" = add i64 %"data_addr_val.4", 4
  %"d_off4" = alloca i64
  store i64 %"add.32", i64* %"d_off4"
  %"d_off4_val" = load i64, i64* %"d_off4"
  %".300" = inttoptr i64 %"d_off4_val" to i8*
  %"p_d4" = alloca i8*
  store i8* %".300", i8** %"p_d4"
  %".302" = trunc i64 65 to i8
  %"p_d4_val" = load i8*, i8** %"p_d4"
  store i8 %".302", i8* %"p_d4_val"
  %"data_addr_val.5" = load i64, i64* %"data_addr"
  %"add.33" = add i64 %"data_addr_val.5", 5
  %"d_off5" = alloca i64
  store i64 %"add.33", i64* %"d_off5"
  %"d_off5_val" = load i64, i64* %"d_off5"
  %".305" = inttoptr i64 %"d_off5_val" to i8*
  %"p_d5" = alloca i8*
  store i8* %".305", i8** %"p_d5"
  %".307" = trunc i64 32 to i8
  %"p_d5_val" = load i8*, i8** %"p_d5"
  store i8 %".307", i8* %"p_d5_val"
  %"data_addr_val.6" = load i64, i64* %"data_addr"
  %"add.34" = add i64 %"data_addr_val.6", 6
  %"d_off6" = alloca i64
  store i64 %"add.34", i64* %"d_off6"
  %"d_off6_val" = load i64, i64* %"d_off6"
  %".310" = inttoptr i64 %"d_off6_val" to i8*
  %"p_d6" = alloca i8*
  store i8* %".310", i8** %"p_d6"
  %".312" = trunc i64 5 to i8
  %"p_d6_val" = load i8*, i8** %"p_d6"
  store i8 %".312", i8* %"p_d6_val"
  %"data_addr_val.7" = load i64, i64* %"data_addr"
  %"add.35" = add i64 %"data_addr_val.7", 7
  %"d_off7" = alloca i64
  store i64 %"add.35", i64* %"d_off7"
  %"d_off7_val" = load i64, i64* %"d_off7"
  %".315" = inttoptr i64 %"d_off7_val" to i8*
  %"p_d7" = alloca i8*
  store i8* %".315", i8** %"p_d7"
  %".317" = trunc i64 0 to i8
  %"p_d7_val" = load i8*, i8** %"p_d7"
  store i8 %".317", i8* %"p_d7_val"
  %"archive_val.1" = load i8*, i8** %"archive"
  %".319" = bitcast [9 x i8]* @".str.22" to i8*
  %".320" = call i64 @"cvfs_open"(i8* %"archive_val.1", i8* %".319")
  %"fd" = alloca i64
  store i64 %".320", i64* %"fd"
  %".322" = call i8* @"malloc"(i64 32)
  %"out_buf" = alloca i8*
  store i8* %".322", i8** %"out_buf"
  %"archive_val.2" = load i8*, i8** %"archive"
  %"fd_val" = load i64, i64* %"fd"
  %"out_buf_val" = load i8*, i8** %"out_buf"
  %".324" = call i64 @"cvfs_read"(i8* %"archive_val.2", i64 %"fd_val", i8* %"out_buf_val")
  %"read_len" = alloca i64
  store i64 %".324", i64* %"read_len"
  %"out_buf_val.1" = load i8*, i8** %"out_buf"
  %".326" = ptrtoint i8* %"out_buf_val.1" to i64
  %"out_buf_int" = alloca i64
  store i64 %".326", i64* %"out_buf_int"
  %"out_buf_int_val" = load i64, i64* %"out_buf_int"
  %"read_len_val" = load i64, i64* %"read_len"
  %"add.36" = add i64 %"out_buf_int_val", %"read_len_val"
  %"null_off" = alloca i64
  store i64 %"add.36", i64* %"null_off"
  %"null_off_val" = load i64, i64* %"null_off"
  %".329" = inttoptr i64 %"null_off_val" to i8*
  %"p_out_null" = alloca i8*
  store i8* %".329", i8** %"p_out_null"
  %".331" = trunc i64 0 to i8
  %"p_out_null_val" = load i8*, i8** %"p_out_null"
  store i8 %".331", i8* %"p_out_null_val"
  %".333" = bitcast [17 x i8]* @".str.23" to i8*
  %".334" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 12, i8* %".333", i8 %".334")
  %"out_buf_val.2" = load i8*, i8** %"out_buf"
  %".336" = trunc i64 11 to i8
  call void @"print_string"(i64 18, i64 12, i8* %"out_buf_val.2", i8 %".336")
  %"archive_val.3" = load i8*, i8** %"archive"
  call void @"free"(i8* %"archive_val.3")
  %"out_buf_val.3" = load i8*, i8** %"out_buf"
  call void @"free"(i8* %"out_buf_val.3")
  call void @"init_keyboard"()
  %".341" = call i8* @"malloc"(i64 8)
  %"kbd_buf" = alloca i8*
  store i8* %".341", i8** %"kbd_buf"
  %".343" = trunc i64 16 to i8
  %"kbd_buf_val" = load i8*, i8** %"kbd_buf"
  %".344" = call i64 @"scancode_to_utf8"(i8 %".343", i8* %"kbd_buf_val")
  %"len1" = alloca i64
  store i64 %".344", i64* %"len1"
  %"kbd_buf_val.1" = load i8*, i8** %"kbd_buf"
  %".346" = ptrtoint i8* %"kbd_buf_val.1" to i64
  %"kbd_buf_int" = alloca i64
  store i64 %".346", i64* %"kbd_buf_int"
  %"kbd_buf_int_val" = load i64, i64* %"kbd_buf_int"
  %"len1_val" = load i64, i64* %"len1"
  %"add.37" = add i64 %"kbd_buf_int_val", %"len1_val"
  %"kbd_null_off1" = alloca i64
  store i64 %"add.37", i64* %"kbd_null_off1"
  %"kbd_null_off1_val" = load i64, i64* %"kbd_null_off1"
  %".349" = inttoptr i64 %"kbd_null_off1_val" to i8*
  %"p_kbd_null1" = alloca i8*
  store i8* %".349", i8** %"p_kbd_null1"
  %".351" = trunc i64 0 to i8
  %"p_kbd_null1_val" = load i8*, i8** %"p_kbd_null1"
  store i8 %".351", i8* %"p_kbd_null1_val"
  %".353" = bitcast [10 x i8]* @".str.24" to i8*
  %".354" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".353", i8 %".354")
  %"kbd_buf_val.2" = load i8*, i8** %"kbd_buf"
  %".356" = trunc i64 11 to i8
  call void @"print_string"(i64 11, i64 13, i8* %"kbd_buf_val.2", i8 %".356")
  %".358" = trunc i64 26 to i8
  %"kbd_buf_val.3" = load i8*, i8** %"kbd_buf"
  %".359" = call i64 @"scancode_to_utf8"(i8 %".358", i8* %"kbd_buf_val.3")
  %"len2" = alloca i64
  store i64 %".359", i64* %"len2"
  %"kbd_buf_int_val.1" = load i64, i64* %"kbd_buf_int"
  %"len2_val" = load i64, i64* %"len2"
  %"add.38" = add i64 %"kbd_buf_int_val.1", %"len2_val"
  %"kbd_null_off2" = alloca i64
  store i64 %"add.38", i64* %"kbd_null_off2"
  %"kbd_null_off2_val" = load i64, i64* %"kbd_null_off2"
  %".362" = inttoptr i64 %"kbd_null_off2_val" to i8*
  %"p_kbd_null2" = alloca i8*
  store i8* %".362", i8** %"p_kbd_null2"
  %".364" = trunc i64 0 to i8
  %"p_kbd_null2_val" = load i8*, i8** %"p_kbd_null2"
  store i8 %".364", i8* %"p_kbd_null2_val"
  %"kbd_buf_val.4" = load i8*, i8** %"kbd_buf"
  %"p_kbd" = alloca i8*
  store i8* %"kbd_buf_val.4", i8** %"p_kbd"
  %"p_kbd_val" = load i8*, i8** %"p_kbd"
  %".367" = load i8, i8* %"p_kbd_val"
  %"b0" = alloca i8
  store i8 %".367", i8* %"b0"
  %"kbd_buf_int_val.2" = load i64, i64* %"kbd_buf_int"
  %"add.39" = add i64 %"kbd_buf_int_val.2", 1
  %"kbd_off1" = alloca i64
  store i64 %"add.39", i64* %"kbd_off1"
  %"kbd_off1_val" = load i64, i64* %"kbd_off1"
  %".370" = inttoptr i64 %"kbd_off1_val" to i8*
  %"p_kbd1" = alloca i8*
  store i8* %".370", i8** %"p_kbd1"
  %"p_kbd1_val" = load i8*, i8** %"p_kbd1"
  %".372" = load i8, i8* %"p_kbd1_val"
  %"b1" = alloca i8
  store i8 %".372", i8* %"b1"
  %".374" = bitcast [21 x i8]* @".str.25" to i8*
  %".375" = trunc i64 10 to i8
  call void @"print_string"(i64 15, i64 13, i8* %".374", i8 %".375")
  %"b0_val" = load i8, i8* %"b0"
  %".377" = zext i8 %"b0_val" to i64
  %".378" = trunc i64 11 to i8
  call void @"print_hex"(i64 35, i64 13, i64 %".377", i8 %".378")
  %"b1_val" = load i8, i8* %"b1"
  %".380" = zext i8 %"b1_val" to i64
  %".381" = trunc i64 11 to i8
  call void @"print_hex"(i64 54, i64 13, i64 %".380", i8 %".381")
  %"kbd_buf_val.5" = load i8*, i8** %"kbd_buf"
  call void @"free"(i8* %"kbd_buf_val.5")
  call void @"update_cursor"(i64 2, i64 15)
  %".385" = bitcast [59 x i8]* @".str.26" to i8*
  %".386" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 15, i8* %".385", i8 %".386")
  %".388" = trunc i64 10 to i32
  %"a" = alloca i32
  store i32 %".388", i32* %"a"
  %".390" = trunc i64 0 to i32
  %"b" = alloca i32
  store i32 %".390", i32* %"b"
  %"a_val" = load i32, i32* %"a"
  %"b_val" = load i32, i32* %"b"
  %"div" = sdiv i32 %"a_val", %"b_val"
  %"c" = alloca i32
  store i32 %"div", i32* %"c"
  %".393" = bitcast [38 x i8]* @".str.27" to i8*
  %".394" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 16, i8* %".393", i8 %".394")
  br label %"while.cond.4"
while.cond.4:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body.4", label %"while.end.4"
while.body.4:
  call void asm sideeffect "hlt", ""()
  br label %"while.cond.4"
while.end.4:
  ret void
}

@".str.2" = internal constant [20 x i8] c"   /\5c\5c       /\5c\5c   \00"
@".str.3" = internal constant [20 x i8] c"  /  \5c\5c__*__/  \5c\5c  \00"
@".str.4" = internal constant [18 x i8] c" (  * o   o *  ) \00"
@".str.5" = internal constant [18 x i8] c" (    .---.    ) \00"
@".str.6" = internal constant [20 x i8] c"  \5c\5c  / * * \5c\5c  /  \00"
@".str.7" = internal constant [19 x i8] c"   \5c\5c_________/   \00"
@".str.8" = internal constant [20 x i8] c"L E O P A R D   O S\00"
@".str.9" = internal constant [30 x i8] c"Loading secure microkernel...\00"
@".str.10" = internal constant [31 x i8] c"LeopardOS 64-bit Kernel v1.0.0\00"
@".str.11" = internal constant [35 x i8] c"==================================\00"
@".str.12" = internal constant [49 x i8] c"Status: Booted successfully in 64-bit Long Mode!\00"
@".str.13" = internal constant [50 x i8] c"Status: 64-bit Interrupt Descriptor Table loaded!\00"
@".str.14" = internal constant [46 x i8] c"Status: Physical Memory Manager (PMM) loaded!\00"
@".str.15" = internal constant [48 x i8] c"Status: Heap Allocator (Slab/First-Fit) active!\00"
@".str.16" = internal constant [16 x i8] c"Heap Alloc p1: \00"
@".str.17" = internal constant [16 x i8] c"Heap Alloc p2: \00"
@".str.18" = internal constant [37 x i8] c"Status: Heap verification completed!\00"
@".str.19" = internal constant [22 x i8] c"Decompressed output: \00"
@".str.20" = internal constant [25 x i8] c"ZRAM recovered ch0/ch1: \00"
@".str.21" = internal constant [7 x i8] c"Size: \00"
@".str.22" = internal constant [9 x i8] c"test.txt\00"
@".str.23" = internal constant [17 x i8] c"CVFS file read: \00"
@".str.24" = internal constant [10 x i8] c"Kbd 'q': \00"
@".str.25" = internal constant [21 x i8] c"Unicode '[' (UTF8): \00"
@".str.26" = internal constant [59 x i8] c"Status: Testing exceptions, triggering division-by-zero...\00"
@".str.27" = internal constant [38 x i8] c"Error: Exception verification failed!\00"