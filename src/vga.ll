; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

define void @"print_char"(i64 %"col", i64 %"row", i8 %"c", i8 %"color")
{
entry:
  %"col.1" = alloca i64
  store i64 %"col", i64* %"col.1"
  %"row.1" = alloca i64
  store i64 %"row", i64* %"row.1"
  %"c.1" = alloca i8
  store i8 %"c", i8* %"c.1"
  %"color.1" = alloca i8
  store i8 %"color", i8* %"color.1"
  %"vga_base" = alloca i64
  store i64 753664, i64* %"vga_base"
  %"row_val" = load i64, i64* %"row.1"
  %"mul" = mul i64 %"row_val", 80
  %"row_offset" = alloca i64
  store i64 %"mul", i64* %"row_offset"
  %"row_offset_val" = load i64, i64* %"row_offset"
  %"col_val" = load i64, i64* %"col.1"
  %"add" = add i64 %"row_offset_val", %"col_val"
  %"total_offset" = alloca i64
  store i64 %"add", i64* %"total_offset"
  %"total_offset_val" = load i64, i64* %"total_offset"
  %"mul.1" = mul i64 %"total_offset_val", 2
  %"offset" = alloca i64
  store i64 %"mul.1", i64* %"offset"
  %"vga_base_val" = load i64, i64* %"vga_base"
  %"offset_val" = load i64, i64* %"offset"
  %"add.1" = add i64 %"vga_base_val", %"offset_val"
  %"char_addr" = alloca i64
  store i64 %"add.1", i64* %"char_addr"
  %"char_addr_val" = load i64, i64* %"char_addr"
  %"add.2" = add i64 %"char_addr_val", 1
  %"color_addr" = alloca i64
  store i64 %"add.2", i64* %"color_addr"
  %"char_addr_val.1" = load i64, i64* %"char_addr"
  %".16" = inttoptr i64 %"char_addr_val.1" to i8*
  %"char_ptr" = alloca i8*
  store i8* %".16", i8** %"char_ptr"
  %"color_addr_val" = load i64, i64* %"color_addr"
  %".18" = inttoptr i64 %"color_addr_val" to i8*
  %"color_ptr" = alloca i8*
  store i8* %".18", i8** %"color_ptr"
  %"c_val" = load i8, i8* %"c.1"
  %"char_ptr_val" = load i8*, i8** %"char_ptr"
  store i8 %"c_val", i8* %"char_ptr_val"
  %"color_val" = load i8, i8* %"color.1"
  %"color_ptr_val" = load i8*, i8** %"color_ptr"
  store i8 %"color_val", i8* %"color_ptr_val"
  ret void
}

define void @"print_string"(i64 %"col", i64 %"row", i8* %"s", i8 %"color")
{
entry:
  %"col.1" = alloca i64
  store i64 %"col", i64* %"col.1"
  %"row.1" = alloca i64
  store i64 %"row", i64* %"row.1"
  %"s.1" = alloca i8*
  store i8* %"s", i8** %"s.1"
  %"color.1" = alloca i8
  store i8 %"color", i8* %"color.1"
  %"s_val" = load i8*, i8** %"s.1"
  %"p" = alloca i8*
  store i8* %"s_val", i8** %"p"
  %"col_val" = load i64, i64* %"col.1"
  %"current_col" = alloca i64
  store i64 %"col_val", i64* %"current_col"
  %"p_val" = load i8*, i8** %"p"
  %".12" = load i8, i8* %"p_val"
  %"val" = alloca i8
  store i8 %".12", i8* %"val"
  %"next_addr" = alloca i64
  store i64 0, i64* %"next_addr"
  br label %"while.cond"
while.cond:
  %"val_val" = load i8, i8* %"val"
  %".16" = zext i8 %"val_val" to i64
  %"neq" = icmp ne i64 %".16", 0
  br i1 %"neq", label %"while.body", label %"while.end"
while.body:
  %"current_col_val" = load i64, i64* %"current_col"
  %"row_val" = load i64, i64* %"row.1"
  %"val_val.1" = load i8, i8* %"val"
  %"color_val" = load i8, i8* %"color.1"
  call void @"print_char"(i64 %"current_col_val", i64 %"row_val", i8 %"val_val.1", i8 %"color_val")
  %"p_val.1" = load i8*, i8** %"p"
  %".19" = ptrtoint i8* %"p_val.1" to i64
  %"add" = add i64 %".19", 1
  store i64 %"add", i64* %"next_addr"
  %"next_addr_val" = load i64, i64* %"next_addr"
  %".21" = inttoptr i64 %"next_addr_val" to i8*
  store i8* %".21", i8** %"p"
  %"current_col_val.1" = load i64, i64* %"current_col"
  %"add.1" = add i64 %"current_col_val.1", 1
  store i64 %"add.1", i64* %"current_col"
  %"p_val.2" = load i8*, i8** %"p"
  %".24" = load i8, i8* %"p_val.2"
  store i8 %".24", i8* %"val"
  br label %"while.cond"
while.end:
  ret void
}

define void @"clear_screen"(i8 %"color")
{
entry:
  %"color.1" = alloca i8
  store i8 %"color", i8* %"color.1"
  %"vga_base" = alloca i64
  store i64 753664, i64* %"vga_base"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"offset" = alloca i64
  store i64 0, i64* %"offset"
  %"char_addr" = alloca i64
  store i64 0, i64* %"char_addr"
  %"color_addr" = alloca i64
  store i64 0, i64* %"color_addr"
  %".9" = inttoptr i64 0 to i8*
  %"char_ptr" = alloca i8*
  store i8* %".9", i8** %"char_ptr"
  %".11" = inttoptr i64 0 to i8*
  %"color_ptr" = alloca i8*
  store i8* %".11", i8** %"color_ptr"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 2000
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.1", 2
  store i64 %"mul", i64* %"offset"
  %"vga_base_val" = load i64, i64* %"vga_base"
  %"offset_val" = load i64, i64* %"offset"
  %"add" = add i64 %"vga_base_val", %"offset_val"
  store i64 %"add", i64* %"char_addr"
  %"char_addr_val" = load i64, i64* %"char_addr"
  %"add.1" = add i64 %"char_addr_val", 1
  store i64 %"add.1", i64* %"color_addr"
  %"char_addr_val.1" = load i64, i64* %"char_addr"
  %".18" = inttoptr i64 %"char_addr_val.1" to i8*
  store i8* %".18", i8** %"char_ptr"
  %"color_addr_val" = load i64, i64* %"color_addr"
  %".20" = inttoptr i64 %"color_addr_val" to i8*
  store i8* %".20", i8** %"color_ptr"
  %"char_ptr_val" = load i8*, i8** %"char_ptr"
  %".22" = trunc i64 32 to i8
  store i8 %".22", i8* %"char_ptr_val"
  %"color_val" = load i8, i8* %"color.1"
  %"color_ptr_val" = load i8*, i8** %"color_ptr"
  store i8 %"color_val", i8* %"color_ptr_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.2", 1
  store i64 %"add.2", i64* %"i"
  br label %"while.cond"
while.end:
  ret void
}
