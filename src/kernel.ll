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
  %".170" = trunc i64 0 to i8
  call void @"clear_screen"(i8 %".170")
  %".172" = bitcast [20 x i8]* @".str.2" to i8*
  %".173" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 6, i8* %".172", i8 %".173")
  %".175" = bitcast [20 x i8]* @".str.3" to i8*
  %".176" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 7, i8* %".175", i8 %".176")
  %".178" = bitcast [18 x i8]* @".str.4" to i8*
  %".179" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 8, i8* %".178", i8 %".179")
  %".181" = bitcast [18 x i8]* @".str.5" to i8*
  %".182" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 9, i8* %".181", i8 %".182")
  %".184" = bitcast [20 x i8]* @".str.6" to i8*
  %".185" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 10, i8* %".184", i8 %".185")
  %".187" = bitcast [19 x i8]* @".str.7" to i8*
  %".188" = trunc i64 14 to i8
  call void @"print_string"(i64 31, i64 11, i8* %".187", i8 %".188")
  %".190" = bitcast [20 x i8]* @".str.8" to i8*
  %".191" = trunc i64 15 to i8
  call void @"print_string"(i64 30, i64 13, i8* %".190", i8 %".191")
  %".193" = bitcast [30 x i8]* @".str.9" to i8*
  %".194" = trunc i64 8 to i8
  call void @"print_string"(i64 27, i64 15, i8* %".193", i8 %".194")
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
  %".201" = trunc i64 1 to i8
  call void @"clear_screen"(i8 %".201")
  %".203" = bitcast [31 x i8]* @".str.10" to i8*
  %".204" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 1, i8* %".203", i8 %".204")
  %".206" = bitcast [35 x i8]* @".str.11" to i8*
  %".207" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".206", i8 %".207")
  %".209" = bitcast [49 x i8]* @".str.12" to i8*
  %".210" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".209", i8 %".210")
  call void @"init_idt"()
  %".213" = bitcast [50 x i8]* @".str.13" to i8*
  %".214" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".213", i8 %".214")
  %"addr_val" = load i8*, i8** %"addr.1"
  call void @"init_pmm"(i8* %"addr_val")
  %".217" = bitcast [46 x i8]* @".str.14" to i8*
  %".218" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".217", i8 %".218")
  call void @"init_allocator"()
  %".221" = bitcast [48 x i8]* @".str.15" to i8*
  %".222" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".221", i8 %".222")
  %".224" = call i8* @"malloc"(i64 128)
  store i8* %".224", i8** %"p1"
  %".226" = call i8* @"malloc"(i64 256)
  store i8* %".226", i8** %"p2"
  %".228" = bitcast [16 x i8]* @".str.16" to i8*
  %".229" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".228", i8 %".229")
  %"p1_val" = load i8*, i8** %"p1"
  %".231" = ptrtoint i8* %"p1_val" to i64
  %".232" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 7, i64 %".231", i8 %".232")
  %".234" = bitcast [16 x i8]* @".str.17" to i8*
  %".235" = trunc i64 11 to i8
  call void @"print_string"(i64 2, i64 8, i8* %".234", i8 %".235")
  %"p2_val" = load i8*, i8** %"p2"
  %".237" = ptrtoint i8* %"p2_val" to i64
  %".238" = trunc i64 11 to i8
  call void @"print_hex"(i64 17, i64 8, i64 %".237", i8 %".238")
  %"p1_val.1" = load i8*, i8** %"p1"
  call void @"free"(i8* %"p1_val.1")
  %"p2_val.1" = load i8*, i8** %"p2"
  call void @"free"(i8* %"p2_val.1")
  %".242" = bitcast [37 x i8]* @".str.18" to i8*
  %".243" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 9, i8* %".242", i8 %".243")
  %".245" = call i8* @"malloc"(i64 8)
  store i8* %".245", i8** %"src"
  %"src_val" = load i8*, i8** %"src"
  %".247" = ptrtoint i8* %"src_val" to i64
  store i64 %".247", i64* %"src_int"
  %"src_int_val" = load i64, i64* %"src_int"
  %".249" = inttoptr i64 %"src_int_val" to i8*
  store i8* %".249", i8** %"p_src0"
  %".251" = trunc i64 80 to i8
  %"p_src0_val" = load i8*, i8** %"p_src0"
  store i8 %".251", i8* %"p_src0_val"
  %"src_int_val.1" = load i64, i64* %"src_int"
  %"add.1" = add i64 %"src_int_val.1", 1
  store i64 %"add.1", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".254" = inttoptr i64 %"offset1_val" to i8*
  store i8* %".254", i8** %"p_src1"
  %".256" = trunc i64 65 to i8
  %"p_src1_val" = load i8*, i8** %"p_src1"
  store i8 %".256", i8* %"p_src1_val"
  %"src_int_val.2" = load i64, i64* %"src_int"
  %"add.2" = add i64 %"src_int_val.2", 2
  store i64 %"add.2", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".259" = inttoptr i64 %"offset2_val" to i8*
  store i8* %".259", i8** %"p_src2"
  %".261" = trunc i64 65 to i8
  %"p_src2_val" = load i8*, i8** %"p_src2"
  store i8 %".261", i8* %"p_src2_val"
  %"src_int_val.3" = load i64, i64* %"src_int"
  %"add.3" = add i64 %"src_int_val.3", 3
  store i64 %"add.3", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".264" = inttoptr i64 %"offset3_val" to i8*
  store i8* %".264", i8** %"p_src3"
  %".266" = trunc i64 65 to i8
  %"p_src3_val" = load i8*, i8** %"p_src3"
  store i8 %".266", i8* %"p_src3_val"
  %"src_int_val.4" = load i64, i64* %"src_int"
  %"add.4" = add i64 %"src_int_val.4", 4
  store i64 %"add.4", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".269" = inttoptr i64 %"offset4_val" to i8*
  store i8* %".269", i8** %"p_src4"
  %".271" = trunc i64 65 to i8
  %"p_src4_val" = load i8*, i8** %"p_src4"
  store i8 %".271", i8* %"p_src4_val"
  %"src_int_val.5" = load i64, i64* %"src_int"
  %"add.5" = add i64 %"src_int_val.5", 5
  store i64 %"add.5", i64* %"offset5"
  %"offset5_val" = load i64, i64* %"offset5"
  %".274" = inttoptr i64 %"offset5_val" to i8*
  store i8* %".274", i8** %"p_src5"
  %".276" = trunc i64 32 to i8
  %"p_src5_val" = load i8*, i8** %"p_src5"
  store i8 %".276", i8* %"p_src5_val"
  %"src_int_val.6" = load i64, i64* %"src_int"
  %"add.6" = add i64 %"src_int_val.6", 6
  store i64 %"add.6", i64* %"offset6"
  %"offset6_val" = load i64, i64* %"offset6"
  %".279" = inttoptr i64 %"offset6_val" to i8*
  store i8* %".279", i8** %"p_src6"
  %".281" = trunc i64 5 to i8
  %"p_src6_val" = load i8*, i8** %"p_src6"
  store i8 %".281", i8* %"p_src6_val"
  %"src_int_val.7" = load i64, i64* %"src_int"
  %"add.7" = add i64 %"src_int_val.7", 7
  store i64 %"add.7", i64* %"offset7"
  %"offset7_val" = load i64, i64* %"offset7"
  %".284" = inttoptr i64 %"offset7_val" to i8*
  store i8* %".284", i8** %"p_src7"
  %".286" = trunc i64 0 to i8
  %"p_src7_val" = load i8*, i8** %"p_src7"
  store i8 %".286", i8* %"p_src7_val"
  %".288" = call i8* @"malloc"(i64 32)
  store i8* %".288", i8** %"dest"
  %"src_val.1" = load i8*, i8** %"src"
  %"dest_val" = load i8*, i8** %"dest"
  %".290" = call i64 @"lz4_decompress"(i8* %"src_val.1", i8* %"dest_val", i64 8, i64 32)
  store i64 %".290", i64* %"decomp_size"
  %"dest_val.1" = load i8*, i8** %"dest"
  %".292" = ptrtoint i8* %"dest_val.1" to i64
  store i64 %".292", i64* %"dest_int"
  %"dest_int_val" = load i64, i64* %"dest_int"
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  %"add.8" = add i64 %"dest_int_val", %"decomp_size_val"
  store i64 %"add.8", i64* %"offset_null"
  %"offset_null_val" = load i64, i64* %"offset_null"
  %".295" = inttoptr i64 %"offset_null_val" to i8*
  store i8* %".295", i8** %"p_null"
  %".297" = trunc i64 0 to i8
  %"p_null_val" = load i8*, i8** %"p_null"
  store i8 %".297", i8* %"p_null_val"
  %".299" = bitcast [22 x i8]* @".str.19" to i8*
  %".300" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 10, i8* %".299", i8 %".300")
  %"dest_val.2" = load i8*, i8** %"dest"
  %".302" = trunc i64 11 to i8
  call void @"print_string"(i64 23, i64 10, i8* %"dest_val.2", i8 %".302")
  %"src_val.2" = load i8*, i8** %"src"
  call void @"free"(i8* %"src_val.2")
  %"dest_val.3" = load i8*, i8** %"dest"
  call void @"free"(i8* %"dest_val.3")
  call void @"init_zram"()
  %".307" = call i8* @"malloc"(i64 4096)
  store i8* %".307", i8** %"z_page"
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
  %".313" = ptrtoint i8* %"z_page_val.1" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.9" = add i64 %".313", %"k_val.1"
  store i64 %"add.9", i64* %"off"
  %"off_val" = load i64, i64* %"off"
  %".315" = inttoptr i64 %"off_val" to i8*
  store i8* %".315", i8** %"p_byte"
  %".317" = trunc i64 67 to i8
  %"p_byte_val" = load i8*, i8** %"p_byte"
  store i8 %".317", i8* %"p_byte_val"
  %"k_val.2" = load i64, i64* %"k"
  %"add.10" = add i64 %"k_val.2", 1
  store i64 %"add.10", i64* %"k"
  br label %"while.cond.1"
while.end.1:
  %"z_page_val.2" = load i8*, i8** %"z_page"
  %".321" = call i64 @"zram_write"(i64 0, i8* %"z_page_val.2")
  store i64 %".321", i64* %"w_status"
  store i64 0, i64* %"z"
  br label %"while.cond.2"
while.cond.2:
  %"z_val" = load i64, i64* %"z"
  %"lt.2" = icmp slt i64 %"z_val", 4096
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"z_page_val.3" = load i8*, i8** %"z_page"
  %".326" = ptrtoint i8* %"z_page_val.3" to i64
  %"z_val.1" = load i64, i64* %"z"
  %"add.11" = add i64 %".326", %"z_val.1"
  store i64 %"add.11", i64* %"off"
  %"off_val.1" = load i64, i64* %"off"
  %".328" = inttoptr i64 %"off_val.1" to i8*
  store i8* %".328", i8** %"p_byte"
  %".330" = trunc i64 0 to i8
  %"p_byte_val.1" = load i8*, i8** %"p_byte"
  store i8 %".330", i8* %"p_byte_val.1"
  %"z_val.2" = load i64, i64* %"z"
  %"add.12" = add i64 %"z_val.2", 1
  store i64 %"add.12", i64* %"z"
  br label %"while.cond.2"
while.end.2:
  %"z_page_val.4" = load i8*, i8** %"z_page"
  %".334" = call i64 @"zram_read"(i64 0, i8* %"z_page_val.4")
  store i64 %".334", i64* %"r_status"
  %"p_z_val" = load i8*, i8** %"p_z"
  %".336" = load i8, i8* %"p_z_val"
  store i8 %".336", i8* %"char0"
  %"z_page_val.5" = load i8*, i8** %"z_page"
  %".338" = ptrtoint i8* %"z_page_val.5" to i64
  %"add.13" = add i64 %".338", 1
  store i64 %"add.13", i64* %"offset_c1"
  %"offset_c1_val" = load i64, i64* %"offset_c1"
  %".340" = inttoptr i64 %"offset_c1_val" to i8*
  store i8* %".340", i8** %"p_c1"
  %"p_c1_val" = load i8*, i8** %"p_c1"
  %".342" = load i8, i8* %"p_c1_val"
  store i8 %".342", i8* %"char1"
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".345" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  store i64* %".345", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  %".347" = load i64, i64* %"p_free_val"
  store i64 %".347", i64* %"free_ptr"
  %"free_ptr_val" = load i64, i64* %"free_ptr"
  %"sub" = sub i64 %"free_ptr_val", 4198400
  store i64 %"sub", i64* %"comp_size"
  %".350" = bitcast [25 x i8]* @".str.20" to i8*
  %".351" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 11, i8* %".350", i8 %".351")
  %"char0_val" = load i8, i8* %"char0"
  %".353" = zext i8 %"char0_val" to i64
  %".354" = trunc i64 10 to i8
  call void @"print_hex"(i64 26, i64 11, i64 %".353", i8 %".354")
  %"char1_val" = load i8, i8* %"char1"
  %".356" = zext i8 %"char1_val" to i64
  %".357" = trunc i64 10 to i8
  call void @"print_hex"(i64 45, i64 11, i64 %".356", i8 %".357")
  %".359" = bitcast [7 x i8]* @".str.21" to i8*
  %".360" = trunc i64 10 to i8
  call void @"print_string"(i64 64, i64 11, i8* %".359", i8 %".360")
  %"comp_size_val" = load i64, i64* %"comp_size"
  %".362" = trunc i64 10 to i8
  call void @"print_hex"(i64 70, i64 11, i64 %"comp_size_val", i8 %".362")
  %"z_page_val.6" = load i8*, i8** %"z_page"
  call void @"free"(i8* %"z_page_val.6")
  %".365" = call i8* @"malloc"(i64 64)
  store i8* %".365", i8** %"archive"
  %"archive_val" = load i8*, i8** %"archive"
  %".367" = ptrtoint i8* %"archive_val" to i64
  store i64 %".367", i64* %"arch_int"
  %"arch_int_val" = load i64, i64* %"arch_int"
  %".369" = inttoptr i64 %"arch_int_val" to i32*
  store i32* %".369", i32** %"p_arch"
  %".371" = trunc i64 1179866691 to i32
  %"p_arch_val" = load i32*, i32** %"p_arch"
  store i32 %".371", i32* %"p_arch_val"
  %"arch_int_val.1" = load i64, i64* %"arch_int"
  %"add.14" = add i64 %"arch_int_val.1", 4
  store i64 %"add.14", i64* %"arch_off4"
  %"arch_off4_val" = load i64, i64* %"arch_off4"
  %".374" = inttoptr i64 %"arch_off4_val" to i32*
  store i32* %".374", i32** %"p_off4"
  %".376" = trunc i64 1 to i32
  %"p_off4_val" = load i32*, i32** %"p_off4"
  store i32 %".376", i32* %"p_off4_val"
  %"arch_int_val.2" = load i64, i64* %"arch_int"
  %"add.15" = add i64 %"arch_int_val.2", 8
  store i64 %"add.15", i64* %"fn_addr"
  %"fn_addr_val" = load i64, i64* %"fn_addr"
  %".379" = inttoptr i64 %"fn_addr_val" to i8*
  store i8* %".379", i8** %"p_fn"
  %".381" = trunc i64 116 to i8
  %"p_fn_val" = load i8*, i8** %"p_fn"
  store i8 %".381", i8* %"p_fn_val"
  %"fn_addr_val.1" = load i64, i64* %"fn_addr"
  %"add.16" = add i64 %"fn_addr_val.1", 1
  store i64 %"add.16", i64* %"fn_off1"
  %"fn_off1_val" = load i64, i64* %"fn_off1"
  %".384" = inttoptr i64 %"fn_off1_val" to i8*
  store i8* %".384", i8** %"p_fn1"
  %".386" = trunc i64 101 to i8
  %"p_fn1_val" = load i8*, i8** %"p_fn1"
  store i8 %".386", i8* %"p_fn1_val"
  %"fn_addr_val.2" = load i64, i64* %"fn_addr"
  %"add.17" = add i64 %"fn_addr_val.2", 2
  store i64 %"add.17", i64* %"fn_off2"
  %"fn_off2_val" = load i64, i64* %"fn_off2"
  %".389" = inttoptr i64 %"fn_off2_val" to i8*
  store i8* %".389", i8** %"p_fn2"
  %".391" = trunc i64 115 to i8
  %"p_fn2_val" = load i8*, i8** %"p_fn2"
  store i8 %".391", i8* %"p_fn2_val"
  %"fn_addr_val.3" = load i64, i64* %"fn_addr"
  %"add.18" = add i64 %"fn_addr_val.3", 3
  store i64 %"add.18", i64* %"fn_off3"
  %"fn_off3_val" = load i64, i64* %"fn_off3"
  %".394" = inttoptr i64 %"fn_off3_val" to i8*
  store i8* %".394", i8** %"p_fn3"
  %".396" = trunc i64 116 to i8
  %"p_fn3_val" = load i8*, i8** %"p_fn3"
  store i8 %".396", i8* %"p_fn3_val"
  %"fn_addr_val.4" = load i64, i64* %"fn_addr"
  %"add.19" = add i64 %"fn_addr_val.4", 4
  store i64 %"add.19", i64* %"fn_off4"
  %"fn_off4_val" = load i64, i64* %"fn_off4"
  %".399" = inttoptr i64 %"fn_off4_val" to i8*
  store i8* %".399", i8** %"p_fn4"
  %".401" = trunc i64 46 to i8
  %"p_fn4_val" = load i8*, i8** %"p_fn4"
  store i8 %".401", i8* %"p_fn4_val"
  %"fn_addr_val.5" = load i64, i64* %"fn_addr"
  %"add.20" = add i64 %"fn_addr_val.5", 5
  store i64 %"add.20", i64* %"fn_off5"
  %"fn_off5_val" = load i64, i64* %"fn_off5"
  %".404" = inttoptr i64 %"fn_off5_val" to i8*
  store i8* %".404", i8** %"p_fn5"
  %".406" = trunc i64 116 to i8
  %"p_fn5_val" = load i8*, i8** %"p_fn5"
  store i8 %".406", i8* %"p_fn5_val"
  %"fn_addr_val.6" = load i64, i64* %"fn_addr"
  %"add.21" = add i64 %"fn_addr_val.6", 6
  store i64 %"add.21", i64* %"fn_off6"
  %"fn_off6_val" = load i64, i64* %"fn_off6"
  %".409" = inttoptr i64 %"fn_off6_val" to i8*
  store i8* %".409", i8** %"p_fn6"
  %".411" = trunc i64 120 to i8
  %"p_fn6_val" = load i8*, i8** %"p_fn6"
  store i8 %".411", i8* %"p_fn6_val"
  %"fn_addr_val.7" = load i64, i64* %"fn_addr"
  %"add.22" = add i64 %"fn_addr_val.7", 7
  store i64 %"add.22", i64* %"fn_off7"
  %"fn_off7_val" = load i64, i64* %"fn_off7"
  %".414" = inttoptr i64 %"fn_off7_val" to i8*
  store i8* %".414", i8** %"p_fn7"
  %".416" = trunc i64 116 to i8
  %"p_fn7_val" = load i8*, i8** %"p_fn7"
  store i8 %".416", i8* %"p_fn7_val"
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
  %".422" = inttoptr i64 %"fn_off_z_val" to i8*
  store i8* %".422", i8** %"p_fn_z"
  %".424" = trunc i64 0 to i8
  %"p_fn_z_val" = load i8*, i8** %"p_fn_z"
  store i8 %".424", i8* %"p_fn_z_val"
  %"fn_idx_val.2" = load i64, i64* %"fn_idx"
  %"add.24" = add i64 %"fn_idx_val.2", 1
  store i64 %"add.24", i64* %"fn_idx"
  br label %"while.cond.3"
while.end.3:
  %"fn_addr_val.9" = load i64, i64* %"fn_addr"
  %"add.25" = add i64 %"fn_addr_val.9", 32
  store i64 %"add.25", i64* %"ent_off"
  %"ent_off_val" = load i64, i64* %"ent_off"
  %".429" = inttoptr i64 %"ent_off_val" to i32*
  store i32* %".429", i32** %"p_ent_off"
  %".431" = trunc i64 56 to i32
  %"p_ent_off_val" = load i32*, i32** %"p_ent_off"
  store i32 %".431", i32* %"p_ent_off_val"
  %"fn_addr_val.10" = load i64, i64* %"fn_addr"
  %"add.26" = add i64 %"fn_addr_val.10", 36
  store i64 %"add.26", i64* %"ent_csz"
  %"ent_csz_val" = load i64, i64* %"ent_csz"
  %".434" = inttoptr i64 %"ent_csz_val" to i32*
  store i32* %".434", i32** %"p_ent_csz"
  %".436" = trunc i64 8 to i32
  %"p_ent_csz_val" = load i32*, i32** %"p_ent_csz"
  store i32 %".436", i32* %"p_ent_csz_val"
  %"fn_addr_val.11" = load i64, i64* %"fn_addr"
  %"add.27" = add i64 %"fn_addr_val.11", 40
  store i64 %"add.27", i64* %"ent_usz"
  %"ent_usz_val" = load i64, i64* %"ent_usz"
  %".439" = inttoptr i64 %"ent_usz_val" to i32*
  store i32* %".439", i32** %"p_ent_usz"
  %".441" = trunc i64 9 to i32
  %"p_ent_usz_val" = load i32*, i32** %"p_ent_usz"
  store i32 %".441", i32* %"p_ent_usz_val"
  %"arch_int_val.3" = load i64, i64* %"arch_int"
  %"add.28" = add i64 %"arch_int_val.3", 56
  store i64 %"add.28", i64* %"data_addr"
  %"data_addr_val" = load i64, i64* %"data_addr"
  %".444" = inttoptr i64 %"data_addr_val" to i8*
  store i8* %".444", i8** %"p_data"
  %".446" = trunc i64 80 to i8
  %"p_data_val" = load i8*, i8** %"p_data"
  store i8 %".446", i8* %"p_data_val"
  %"data_addr_val.1" = load i64, i64* %"data_addr"
  %"add.29" = add i64 %"data_addr_val.1", 1
  store i64 %"add.29", i64* %"d_off1"
  %"d_off1_val" = load i64, i64* %"d_off1"
  %".449" = inttoptr i64 %"d_off1_val" to i8*
  store i8* %".449", i8** %"p_d1"
  %".451" = trunc i64 65 to i8
  %"p_d1_val" = load i8*, i8** %"p_d1"
  store i8 %".451", i8* %"p_d1_val"
  %"data_addr_val.2" = load i64, i64* %"data_addr"
  %"add.30" = add i64 %"data_addr_val.2", 2
  store i64 %"add.30", i64* %"d_off2"
  %"d_off2_val" = load i64, i64* %"d_off2"
  %".454" = inttoptr i64 %"d_off2_val" to i8*
  store i8* %".454", i8** %"p_d2"
  %".456" = trunc i64 65 to i8
  %"p_d2_val" = load i8*, i8** %"p_d2"
  store i8 %".456", i8* %"p_d2_val"
  %"data_addr_val.3" = load i64, i64* %"data_addr"
  %"add.31" = add i64 %"data_addr_val.3", 3
  store i64 %"add.31", i64* %"d_off3"
  %"d_off3_val" = load i64, i64* %"d_off3"
  %".459" = inttoptr i64 %"d_off3_val" to i8*
  store i8* %".459", i8** %"p_d3"
  %".461" = trunc i64 65 to i8
  %"p_d3_val" = load i8*, i8** %"p_d3"
  store i8 %".461", i8* %"p_d3_val"
  %"data_addr_val.4" = load i64, i64* %"data_addr"
  %"add.32" = add i64 %"data_addr_val.4", 4
  store i64 %"add.32", i64* %"d_off4"
  %"d_off4_val" = load i64, i64* %"d_off4"
  %".464" = inttoptr i64 %"d_off4_val" to i8*
  store i8* %".464", i8** %"p_d4"
  %".466" = trunc i64 65 to i8
  %"p_d4_val" = load i8*, i8** %"p_d4"
  store i8 %".466", i8* %"p_d4_val"
  %"data_addr_val.5" = load i64, i64* %"data_addr"
  %"add.33" = add i64 %"data_addr_val.5", 5
  store i64 %"add.33", i64* %"d_off5"
  %"d_off5_val" = load i64, i64* %"d_off5"
  %".469" = inttoptr i64 %"d_off5_val" to i8*
  store i8* %".469", i8** %"p_d5"
  %".471" = trunc i64 32 to i8
  %"p_d5_val" = load i8*, i8** %"p_d5"
  store i8 %".471", i8* %"p_d5_val"
  %"data_addr_val.6" = load i64, i64* %"data_addr"
  %"add.34" = add i64 %"data_addr_val.6", 6
  store i64 %"add.34", i64* %"d_off6"
  %"d_off6_val" = load i64, i64* %"d_off6"
  %".474" = inttoptr i64 %"d_off6_val" to i8*
  store i8* %".474", i8** %"p_d6"
  %".476" = trunc i64 5 to i8
  %"p_d6_val" = load i8*, i8** %"p_d6"
  store i8 %".476", i8* %"p_d6_val"
  %"data_addr_val.7" = load i64, i64* %"data_addr"
  %"add.35" = add i64 %"data_addr_val.7", 7
  store i64 %"add.35", i64* %"d_off7"
  %"d_off7_val" = load i64, i64* %"d_off7"
  %".479" = inttoptr i64 %"d_off7_val" to i8*
  store i8* %".479", i8** %"p_d7"
  %".481" = trunc i64 0 to i8
  %"p_d7_val" = load i8*, i8** %"p_d7"
  store i8 %".481", i8* %"p_d7_val"
  %"archive_val.1" = load i8*, i8** %"archive"
  %".483" = bitcast [9 x i8]* @".str.22" to i8*
  %".484" = call i64 @"cvfs_open"(i8* %"archive_val.1", i8* %".483")
  store i64 %".484", i64* %"fd"
  %".486" = call i8* @"malloc"(i64 32)
  store i8* %".486", i8** %"out_buf"
  %"archive_val.2" = load i8*, i8** %"archive"
  %"fd_val" = load i64, i64* %"fd"
  %"out_buf_val" = load i8*, i8** %"out_buf"
  %".488" = call i64 @"cvfs_read"(i8* %"archive_val.2", i64 %"fd_val", i8* %"out_buf_val")
  store i64 %".488", i64* %"read_len"
  %"out_buf_val.1" = load i8*, i8** %"out_buf"
  %".490" = ptrtoint i8* %"out_buf_val.1" to i64
  store i64 %".490", i64* %"out_buf_int"
  %"out_buf_int_val" = load i64, i64* %"out_buf_int"
  %"read_len_val" = load i64, i64* %"read_len"
  %"add.36" = add i64 %"out_buf_int_val", %"read_len_val"
  store i64 %"add.36", i64* %"null_off"
  %"null_off_val" = load i64, i64* %"null_off"
  %".493" = inttoptr i64 %"null_off_val" to i8*
  store i8* %".493", i8** %"p_out_null"
  %".495" = trunc i64 0 to i8
  %"p_out_null_val" = load i8*, i8** %"p_out_null"
  store i8 %".495", i8* %"p_out_null_val"
  %".497" = bitcast [17 x i8]* @".str.23" to i8*
  %".498" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 12, i8* %".497", i8 %".498")
  %"out_buf_val.2" = load i8*, i8** %"out_buf"
  %".500" = trunc i64 11 to i8
  call void @"print_string"(i64 18, i64 12, i8* %"out_buf_val.2", i8 %".500")
  %"archive_val.3" = load i8*, i8** %"archive"
  call void @"free"(i8* %"archive_val.3")
  %"out_buf_val.3" = load i8*, i8** %"out_buf"
  call void @"free"(i8* %"out_buf_val.3")
  call void @"init_keyboard"()
  %".505" = call i8* @"malloc"(i64 8)
  store i8* %".505", i8** %"kbd_buf"
  %".507" = trunc i64 16 to i8
  %"kbd_buf_val" = load i8*, i8** %"kbd_buf"
  %".508" = call i64 @"scancode_to_utf8"(i8 %".507", i8* %"kbd_buf_val")
  store i64 %".508", i64* %"len1"
  %"kbd_buf_val.1" = load i8*, i8** %"kbd_buf"
  %".510" = ptrtoint i8* %"kbd_buf_val.1" to i64
  store i64 %".510", i64* %"kbd_buf_int"
  %"kbd_buf_int_val" = load i64, i64* %"kbd_buf_int"
  %"len1_val" = load i64, i64* %"len1"
  %"add.37" = add i64 %"kbd_buf_int_val", %"len1_val"
  store i64 %"add.37", i64* %"kbd_null_off1"
  %"kbd_null_off1_val" = load i64, i64* %"kbd_null_off1"
  %".513" = inttoptr i64 %"kbd_null_off1_val" to i8*
  store i8* %".513", i8** %"p_kbd_null1"
  %".515" = trunc i64 0 to i8
  %"p_kbd_null1_val" = load i8*, i8** %"p_kbd_null1"
  store i8 %".515", i8* %"p_kbd_null1_val"
  %".517" = bitcast [10 x i8]* @".str.24" to i8*
  %".518" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".517", i8 %".518")
  %"kbd_buf_val.2" = load i8*, i8** %"kbd_buf"
  %".520" = trunc i64 11 to i8
  call void @"print_string"(i64 11, i64 13, i8* %"kbd_buf_val.2", i8 %".520")
  %".522" = trunc i64 26 to i8
  %"kbd_buf_val.3" = load i8*, i8** %"kbd_buf"
  %".523" = call i64 @"scancode_to_utf8"(i8 %".522", i8* %"kbd_buf_val.3")
  store i64 %".523", i64* %"len2"
  %"kbd_buf_int_val.1" = load i64, i64* %"kbd_buf_int"
  %"len2_val" = load i64, i64* %"len2"
  %"add.38" = add i64 %"kbd_buf_int_val.1", %"len2_val"
  store i64 %"add.38", i64* %"kbd_null_off2"
  %"kbd_null_off2_val" = load i64, i64* %"kbd_null_off2"
  %".526" = inttoptr i64 %"kbd_null_off2_val" to i8*
  store i8* %".526", i8** %"p_kbd_null2"
  %".528" = trunc i64 0 to i8
  %"p_kbd_null2_val" = load i8*, i8** %"p_kbd_null2"
  store i8 %".528", i8* %"p_kbd_null2_val"
  %"kbd_buf_val.4" = load i8*, i8** %"kbd_buf"
  store i8* %"kbd_buf_val.4", i8** %"p_kbd"
  %"p_kbd_val" = load i8*, i8** %"p_kbd"
  %".531" = load i8, i8* %"p_kbd_val"
  store i8 %".531", i8* %"b0"
  %"kbd_buf_int_val.2" = load i64, i64* %"kbd_buf_int"
  %"add.39" = add i64 %"kbd_buf_int_val.2", 1
  store i64 %"add.39", i64* %"kbd_off1"
  %"kbd_off1_val" = load i64, i64* %"kbd_off1"
  %".534" = inttoptr i64 %"kbd_off1_val" to i8*
  store i8* %".534", i8** %"p_kbd1"
  %"p_kbd1_val" = load i8*, i8** %"p_kbd1"
  %".536" = load i8, i8* %"p_kbd1_val"
  store i8 %".536", i8* %"b1"
  %".538" = bitcast [21 x i8]* @".str.25" to i8*
  %".539" = trunc i64 10 to i8
  call void @"print_string"(i64 15, i64 13, i8* %".538", i8 %".539")
  %"b0_val" = load i8, i8* %"b0"
  %".541" = zext i8 %"b0_val" to i64
  %".542" = trunc i64 11 to i8
  call void @"print_hex"(i64 35, i64 13, i64 %".541", i8 %".542")
  %"b1_val" = load i8, i8* %"b1"
  %".544" = zext i8 %"b1_val" to i64
  %".545" = trunc i64 11 to i8
  call void @"print_hex"(i64 54, i64 13, i64 %".544", i8 %".545")
  %"kbd_buf_val.5" = load i8*, i8** %"kbd_buf"
  call void @"free"(i8* %"kbd_buf_val.5")
  call void @"update_cursor"(i64 2, i64 15)
  %".549" = bitcast [59 x i8]* @".str.26" to i8*
  %".550" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 15, i8* %".549", i8 %".550")
  %".552" = trunc i64 10 to i32
  store i32 %".552", i32* %"a"
  %".554" = trunc i64 0 to i32
  store i32 %".554", i32* %"b"
  %"a_val" = load i32, i32* %"a"
  %"b_val" = load i32, i32* %"b"
  %"div" = sdiv i32 %"a_val", %"b_val"
  store i32 %"div", i32* %"c"
  %".557" = bitcast [38 x i8]* @".str.27" to i8*
  %".558" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 16, i8* %".557", i8 %".558")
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