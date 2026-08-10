; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

define i8* @"alloc_page"()
{
entry:
  %"bitmap_base" = alloca i64
  store i64 11534336, i64* %"bitmap_base"
  %"max_pages" = alloca i64
  store i64 262144, i64* %"max_pages"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"byte_offset" = alloca i64
  store i64 0, i64* %"byte_offset"
  %"bit_offset" = alloca i64
  store i64 0, i64* %"bit_offset"
  %"addr" = alloca i64
  store i64 0, i64* %"addr"
  %".8" = inttoptr i64 0 to i8*
  %"p" = alloca i8*
  store i8* %".8", i8** %"p"
  %".10" = trunc i64 0 to i8
  %"val" = alloca i8
  store i8 %".10", i8* %"val"
  %"temp_shift" = alloca i64
  store i64 0, i64* %"temp_shift"
  %".13" = trunc i64 0 to i8
  %"mask" = alloca i8
  store i8 %".13", i8* %"mask"
  %"val_int" = alloca i64
  store i64 0, i64* %"val_int"
  %"mask_int" = alloca i64
  store i64 0, i64* %"mask_int"
  %"res_int" = alloca i64
  store i64 0, i64* %"res_int"
  %".18" = trunc i64 0 to i8
  %"is_allocated" = alloca i8
  store i8 %".18", i8* %"is_allocated"
  %"val_or_mask" = alloca i64
  store i64 0, i64* %"val_or_mask"
  %"page_addr" = alloca i64
  store i64 0, i64* %"page_addr"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"max_pages_val" = load i64, i64* %"max_pages"
  %"lt" = icmp slt i64 %"i_val", %"max_pages_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"div" = sdiv i64 %"i_val.1", 8
  store i64 %"div", i64* %"byte_offset"
  %"i_val.2" = load i64, i64* %"i"
  %"and" = and i64 %"i_val.2", 7
  store i64 %"and", i64* %"bit_offset"
  %"bitmap_base_val" = load i64, i64* %"bitmap_base"
  %"byte_offset_val" = load i64, i64* %"byte_offset"
  %"add" = add i64 %"bitmap_base_val", %"byte_offset_val"
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".27" = inttoptr i64 %"addr_val" to i8*
  store i8* %".27", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".29" = load i8, i8* %"p_val"
  store i8 %".29", i8* %"val"
  %"bit_offset_val" = load i64, i64* %"bit_offset"
  %"shl" = shl i64 1, %"bit_offset_val"
  store i64 %"shl", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %".32" = trunc i64 %"temp_shift_val" to i8
  store i8 %".32", i8* %"mask"
  %"val_val" = load i8, i8* %"val"
  %".34" = zext i8 %"val_val" to i64
  store i64 %".34", i64* %"val_int"
  %"mask_val" = load i8, i8* %"mask"
  %".36" = zext i8 %"mask_val" to i64
  store i64 %".36", i64* %"mask_int"
  %"val_int_val" = load i64, i64* %"val_int"
  %"mask_int_val" = load i64, i64* %"mask_int"
  %"and.1" = and i64 %"val_int_val", %"mask_int_val"
  store i64 %"and.1", i64* %"res_int"
  %"res_int_val" = load i64, i64* %"res_int"
  %".39" = trunc i64 %"res_int_val" to i8
  store i8 %".39", i8* %"is_allocated"
  %"is_allocated_val" = load i8, i8* %"is_allocated"
  %".41" = zext i8 %"is_allocated_val" to i64
  %"eq" = icmp eq i64 %".41", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %".51" = inttoptr i64 0 to i8*
  ret i8* %".51"
if.then:
  %"val_int_val.1" = load i64, i64* %"val_int"
  %"mask_int_val.1" = load i64, i64* %"mask_int"
  %"or" = or i64 %"val_int_val.1", %"mask_int_val.1"
  store i64 %"or", i64* %"val_or_mask"
  %"val_or_mask_val" = load i64, i64* %"val_or_mask"
  %".44" = trunc i64 %"val_or_mask_val" to i8
  %"p_val.1" = load i8*, i8** %"p"
  store i8 %".44", i8* %"p_val.1"
  %"i_val.3" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.3", 4096
  store i64 %"mul", i64* %"page_addr"
  %"page_addr_val" = load i64, i64* %"page_addr"
  %".47" = inttoptr i64 %"page_addr_val" to i8*
  ret i8* %".47"
if.merge:
  %"i_val.4" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.4", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
}

define void @"free_page"(i8* %"page_addr")
{
entry:
  %"page_addr.1" = alloca i8*
  store i8* %"page_addr", i8** %"page_addr.1"
  %"page_addr_val" = load i8*, i8** %"page_addr.1"
  %".4" = ptrtoint i8* %"page_addr_val" to i64
  %"addr_val" = alloca i64
  store i64 %".4", i64* %"addr_val"
  %"addr_val_val" = load i64, i64* %"addr_val"
  %"div" = sdiv i64 %"addr_val_val", 4096
  %"idx" = alloca i64
  store i64 %"div", i64* %"idx"
  %"bitmap_base" = alloca i64
  store i64 11534336, i64* %"bitmap_base"
  %"idx_val" = load i64, i64* %"idx"
  %"div.1" = sdiv i64 %"idx_val", 8
  %"byte_offset" = alloca i64
  store i64 %"div.1", i64* %"byte_offset"
  %"idx_val.1" = load i64, i64* %"idx"
  %"and" = and i64 %"idx_val.1", 7
  %"bit_offset" = alloca i64
  store i64 %"and", i64* %"bit_offset"
  %"bitmap_base_val" = load i64, i64* %"bitmap_base"
  %"byte_offset_val" = load i64, i64* %"byte_offset"
  %"add" = add i64 %"bitmap_base_val", %"byte_offset_val"
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val.1" = load i64, i64* %"addr"
  %".11" = inttoptr i64 %"addr_val.1" to i8*
  %"p" = alloca i8*
  store i8* %".11", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".13" = load i8, i8* %"p_val"
  %"val" = alloca i8
  store i8 %".13", i8* %"val"
  %"bit_offset_val" = load i64, i64* %"bit_offset"
  %"shl" = shl i64 1, %"bit_offset_val"
  %"temp_shift" = alloca i64
  store i64 %"shl", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %".16" = trunc i64 %"temp_shift_val" to i8
  %"mask" = alloca i8
  store i8 %".16", i8* %"mask"
  %"val_val" = load i8, i8* %"val"
  %".18" = zext i8 %"val_val" to i64
  %"val_int" = alloca i64
  store i64 %".18", i64* %"val_int"
  %"mask_val" = load i8, i8* %"mask"
  %".20" = zext i8 %"mask_val" to i64
  %"mask_int" = alloca i64
  store i64 %".20", i64* %"mask_int"
  %"val_int_val" = load i64, i64* %"val_int"
  %"mask_int_val" = load i64, i64* %"mask_int"
  %"and.1" = and i64 %"val_int_val", %"mask_int_val"
  %"res_int" = alloca i64
  store i64 %"and.1", i64* %"res_int"
  %"res_int_val" = load i64, i64* %"res_int"
  %".23" = trunc i64 %"res_int_val" to i8
  %"is_allocated" = alloca i8
  store i8 %".23", i8* %"is_allocated"
  %"is_allocated_val" = load i8, i8* %"is_allocated"
  %".25" = zext i8 %"is_allocated_val" to i64
  %"neq" = icmp ne i64 %".25", 0
  br i1 %"neq", label %"if.then", label %"if.merge"
if.then:
  %"val_val.1" = load i8, i8* %"val"
  %"mask_val.1" = load i8, i8* %"mask"
  %"sub" = sub i8 %"val_val.1", %"mask_val.1"
  %"p_val.1" = load i8*, i8** %"p"
  store i8 %"sub", i8* %"p_val.1"
  br label %"if.merge"
if.merge:
  ret void
}

define void @"init_pmm"(i8* %"mbi_addr")
{
entry:
  %"mbi_addr.1" = alloca i8*
  store i8* %"mbi_addr", i8** %"mbi_addr.1"
  %"bitmap_base" = alloca i64
  store i64 11534336, i64* %"bitmap_base"
  %"max_pages" = alloca i64
  store i64 262144, i64* %"max_pages"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"max_pages_val" = load i64, i64* %"max_pages"
  %"div" = sdiv i64 %"max_pages_val", 8
  %"bitmap_bytes" = alloca i64
  store i64 %"div", i64* %"bitmap_bytes"
  %"addr" = alloca i64
  store i64 0, i64* %"addr"
  %".9" = inttoptr i64 0 to i8*
  %"p" = alloca i8*
  store i8* %".9", i8** %"p"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"bitmap_bytes_val" = load i64, i64* %"bitmap_bytes"
  %"lt" = icmp slt i64 %"i_val", %"bitmap_bytes_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"bitmap_base_val" = load i64, i64* %"bitmap_base"
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %"bitmap_base_val", %"i_val.1"
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".14" = inttoptr i64 %"addr_val" to i8*
  store i8* %".14", i8** %"p"
  %".16" = trunc i64 255 to i8
  %"p_val" = load i8*, i8** %"p"
  store i8 %".16", i8* %"p_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.2", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
while.end:
  %"mbi_addr_val" = load i8*, i8** %"mbi_addr.1"
  %".20" = bitcast i8* %"mbi_addr_val" to i32*
  %"flags_ptr" = alloca i32*
  store i32* %".20", i32** %"flags_ptr"
  %"flags_ptr_val" = load i32*, i32** %"flags_ptr"
  %".22" = load i32, i32* %"flags_ptr_val"
  %"flags" = alloca i32
  store i32 %".22", i32* %"flags"
  %"flags_val" = load i32, i32* %"flags"
  %".24" = zext i32 %"flags_val" to i64
  %"flags_int" = alloca i64
  store i64 %".24", i64* %"flags_int"
  %"flags_int_val" = load i64, i64* %"flags_int"
  %"and" = and i64 %"flags_int_val", 64
  %"flags_mmap_bit" = alloca i64
  store i64 %"and", i64* %"flags_mmap_bit"
  %"flags_mmap_bit_val" = load i64, i64* %"flags_mmap_bit"
  %".27" = trunc i64 %"flags_mmap_bit_val" to i32
  %"mmap_valid" = alloca i32
  store i32 %".27", i32* %"mmap_valid"
  %"offset44" = alloca i64
  store i64 0, i64* %"offset44"
  %".30" = inttoptr i64 0 to i32*
  %"mmap_len_ptr" = alloca i32*
  store i32* %".30", i32** %"mmap_len_ptr"
  %".32" = trunc i64 0 to i32
  %"mmap_len" = alloca i32
  store i32 %".32", i32* %"mmap_len"
  %"offset48" = alloca i64
  store i64 0, i64* %"offset48"
  %".35" = inttoptr i64 0 to i32*
  %"mmap_addr_ptr" = alloca i32*
  store i32* %".35", i32** %"mmap_addr_ptr"
  %".37" = trunc i64 0 to i32
  %"mmap_addr_val" = alloca i32
  store i32 %".37", i32* %"mmap_addr_val"
  %"current_entry" = alloca i64
  store i64 0, i64* %"current_entry"
  %"end_entry" = alloca i64
  store i64 0, i64* %"end_entry"
  %".41" = inttoptr i64 0 to i32*
  %"size_ptr" = alloca i32*
  store i32* %".41", i32** %"size_ptr"
  %".43" = trunc i64 0 to i32
  %"size" = alloca i32
  store i32 %".43", i32* %"size"
  %"offset20" = alloca i64
  store i64 0, i64* %"offset20"
  %".46" = inttoptr i64 0 to i32*
  %"type_ptr" = alloca i32*
  store i32* %".46", i32** %"type_ptr"
  %".48" = trunc i64 0 to i32
  %"entry_type" = alloca i32
  store i32 %".48", i32* %"entry_type"
  %"offset4" = alloca i64
  store i64 0, i64* %"offset4"
  %".51" = inttoptr i64 0 to i64*
  %"start_addr_ptr" = alloca i64*
  store i64* %".51", i64** %"start_addr_ptr"
  %"start_addr" = alloca i64
  store i64 0, i64* %"start_addr"
  %"offset12" = alloca i64
  store i64 0, i64* %"offset12"
  %".55" = inttoptr i64 0 to i64*
  %"len_ptr" = alloca i64*
  store i64* %".55", i64** %"len_ptr"
  %"region_len" = alloca i64
  store i64 0, i64* %"region_len"
  %"page_start" = alloca i64
  store i64 0, i64* %"page_start"
  %"end_addr" = alloca i64
  store i64 0, i64* %"end_addr"
  %"page_end" = alloca i64
  store i64 0, i64* %"page_end"
  %"byte_offset" = alloca i64
  store i64 0, i64* %"byte_offset"
  %"bit_offset" = alloca i64
  store i64 0, i64* %"bit_offset"
  %".63" = trunc i64 0 to i8
  %"val" = alloca i8
  store i8 %".63", i8* %"val"
  %"temp_shift" = alloca i64
  store i64 0, i64* %"temp_shift"
  %".66" = trunc i64 0 to i8
  %"mask" = alloca i8
  store i8 %".66", i8* %"mask"
  %"val_int" = alloca i64
  store i64 0, i64* %"val_int"
  %"mask_int" = alloca i64
  store i64 0, i64* %"mask_int"
  %"res_int" = alloca i64
  store i64 0, i64* %"res_int"
  %".71" = trunc i64 0 to i8
  %"is_allocated" = alloca i8
  store i8 %".71", i8* %"is_allocated"
  %"next_offset" = alloca i64
  store i64 0, i64* %"next_offset"
  %"mmap_valid_val" = load i32, i32* %"mmap_valid"
  %".74" = zext i32 %"mmap_valid_val" to i64
  %"neq" = icmp ne i64 %".74", 0
  br i1 %"neq", label %"if.then", label %"if.merge"
if.then:
  %"mbi_addr_val.1" = load i8*, i8** %"mbi_addr.1"
  %".76" = ptrtoint i8* %"mbi_addr_val.1" to i64
  %"add.2" = add i64 %".76", 44
  store i64 %"add.2", i64* %"offset44"
  %"offset44_val" = load i64, i64* %"offset44"
  %".78" = inttoptr i64 %"offset44_val" to i32*
  store i32* %".78", i32** %"mmap_len_ptr"
  %"mmap_len_ptr_val" = load i32*, i32** %"mmap_len_ptr"
  %".80" = load i32, i32* %"mmap_len_ptr_val"
  store i32 %".80", i32* %"mmap_len"
  %"mbi_addr_val.2" = load i8*, i8** %"mbi_addr.1"
  %".82" = ptrtoint i8* %"mbi_addr_val.2" to i64
  %"add.3" = add i64 %".82", 48
  store i64 %"add.3", i64* %"offset48"
  %"offset48_val" = load i64, i64* %"offset48"
  %".84" = inttoptr i64 %"offset48_val" to i32*
  store i32* %".84", i32** %"mmap_addr_ptr"
  %"mmap_addr_ptr_val" = load i32*, i32** %"mmap_addr_ptr"
  %".86" = load i32, i32* %"mmap_addr_ptr_val"
  store i32 %".86", i32* %"mmap_addr_val"
  %"mmap_addr_val_val" = load i32, i32* %"mmap_addr_val"
  %".88" = zext i32 %"mmap_addr_val_val" to i64
  store i64 %".88", i64* %"current_entry"
  %"current_entry_val" = load i64, i64* %"current_entry"
  %"mmap_len_val" = load i32, i32* %"mmap_len"
  %".90" = zext i32 %"mmap_len_val" to i64
  %"add.4" = add i64 %"current_entry_val", %".90"
  store i64 %"add.4", i64* %"end_entry"
  br label %"while.cond.1"
if.merge:
  %"page_idx" = alloca i64
  store i64 0, i64* %"page_idx"
  %"val_or_mask" = alloca i64
  store i64 0, i64* %"val_or_mask"
  br label %"while.cond.3"
while.cond.1:
  %"current_entry_val.1" = load i64, i64* %"current_entry"
  %"end_entry_val" = load i64, i64* %"end_entry"
  %"lt.1" = icmp slt i64 %"current_entry_val.1", %"end_entry_val"
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"current_entry_val.2" = load i64, i64* %"current_entry"
  %".94" = inttoptr i64 %"current_entry_val.2" to i32*
  store i32* %".94", i32** %"size_ptr"
  %"size_ptr_val" = load i32*, i32** %"size_ptr"
  %".96" = load i32, i32* %"size_ptr_val"
  store i32 %".96", i32* %"size"
  %"current_entry_val.3" = load i64, i64* %"current_entry"
  %"add.5" = add i64 %"current_entry_val.3", 20
  store i64 %"add.5", i64* %"offset20"
  %"offset20_val" = load i64, i64* %"offset20"
  %".99" = inttoptr i64 %"offset20_val" to i32*
  store i32* %".99", i32** %"type_ptr"
  %"type_ptr_val" = load i32*, i32** %"type_ptr"
  %".101" = load i32, i32* %"type_ptr_val"
  store i32 %".101", i32* %"entry_type"
  %"entry_type_val" = load i32, i32* %"entry_type"
  %".103" = trunc i64 1 to i32
  %"eq" = icmp eq i32 %"entry_type_val", %".103"
  br i1 %"eq", label %"if.then.1", label %"if.merge.1"
while.end.1:
  br label %"if.merge"
if.then.1:
  %"current_entry_val.4" = load i64, i64* %"current_entry"
  %"add.6" = add i64 %"current_entry_val.4", 4
  store i64 %"add.6", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".106" = inttoptr i64 %"offset4_val" to i64*
  store i64* %".106", i64** %"start_addr_ptr"
  %"start_addr_ptr_val" = load i64*, i64** %"start_addr_ptr"
  %".108" = load i64, i64* %"start_addr_ptr_val"
  store i64 %".108", i64* %"start_addr"
  %"current_entry_val.5" = load i64, i64* %"current_entry"
  %"add.7" = add i64 %"current_entry_val.5", 12
  store i64 %"add.7", i64* %"offset12"
  %"offset12_val" = load i64, i64* %"offset12"
  %".111" = inttoptr i64 %"offset12_val" to i64*
  store i64* %".111", i64** %"len_ptr"
  %"len_ptr_val" = load i64*, i64** %"len_ptr"
  %".113" = load i64, i64* %"len_ptr_val"
  store i64 %".113", i64* %"region_len"
  %"start_addr_val" = load i64, i64* %"start_addr"
  %"div.1" = sdiv i64 %"start_addr_val", 4096
  store i64 %"div.1", i64* %"page_start"
  %"start_addr_val.1" = load i64, i64* %"start_addr"
  %"region_len_val" = load i64, i64* %"region_len"
  %"add.8" = add i64 %"start_addr_val.1", %"region_len_val"
  store i64 %"add.8", i64* %"end_addr"
  %"end_addr_val" = load i64, i64* %"end_addr"
  %"div.2" = sdiv i64 %"end_addr_val", 4096
  store i64 %"div.2", i64* %"page_end"
  br label %"while.cond.2"
if.merge.1:
  %"size_val" = load i32, i32* %"size"
  %".146" = zext i32 %"size_val" to i64
  %"add.11" = add i64 %".146", 4
  store i64 %"add.11", i64* %"next_offset"
  %"current_entry_val.6" = load i64, i64* %"current_entry"
  %"next_offset_val" = load i64, i64* %"next_offset"
  %"add.12" = add i64 %"current_entry_val.6", %"next_offset_val"
  store i64 %"add.12", i64* %"current_entry"
  br label %"while.cond.1"
while.cond.2:
  %"page_start_val" = load i64, i64* %"page_start"
  %"page_end_val" = load i64, i64* %"page_end"
  %"lt.2" = icmp slt i64 %"page_start_val", %"page_end_val"
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"page_start_val.1" = load i64, i64* %"page_start"
  %"max_pages_val.1" = load i64, i64* %"max_pages"
  %"lt.3" = icmp slt i64 %"page_start_val.1", %"max_pages_val.1"
  br i1 %"lt.3", label %"if.then.2", label %"if.merge.2"
while.end.2:
  br label %"if.merge.1"
if.then.2:
  %"page_start_val.2" = load i64, i64* %"page_start"
  %"div.3" = sdiv i64 %"page_start_val.2", 8
  store i64 %"div.3", i64* %"byte_offset"
  %"page_start_val.3" = load i64, i64* %"page_start"
  %"and.1" = and i64 %"page_start_val.3", 7
  store i64 %"and.1", i64* %"bit_offset"
  %"bitmap_base_val.1" = load i64, i64* %"bitmap_base"
  %"byte_offset_val" = load i64, i64* %"byte_offset"
  %"add.9" = add i64 %"bitmap_base_val.1", %"byte_offset_val"
  store i64 %"add.9", i64* %"addr"
  %"addr_val.1" = load i64, i64* %"addr"
  %".124" = inttoptr i64 %"addr_val.1" to i8*
  store i8* %".124", i8** %"p"
  %"p_val.1" = load i8*, i8** %"p"
  %".126" = load i8, i8* %"p_val.1"
  store i8 %".126", i8* %"val"
  %"bit_offset_val" = load i64, i64* %"bit_offset"
  %"shl" = shl i64 1, %"bit_offset_val"
  store i64 %"shl", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %".129" = trunc i64 %"temp_shift_val" to i8
  store i8 %".129", i8* %"mask"
  %"val_val" = load i8, i8* %"val"
  %".131" = zext i8 %"val_val" to i64
  store i64 %".131", i64* %"val_int"
  %"mask_val" = load i8, i8* %"mask"
  %".133" = zext i8 %"mask_val" to i64
  store i64 %".133", i64* %"mask_int"
  %"val_int_val" = load i64, i64* %"val_int"
  %"mask_int_val" = load i64, i64* %"mask_int"
  %"and.2" = and i64 %"val_int_val", %"mask_int_val"
  store i64 %"and.2", i64* %"res_int"
  %"res_int_val" = load i64, i64* %"res_int"
  %".136" = trunc i64 %"res_int_val" to i8
  store i8 %".136", i8* %"is_allocated"
  %"is_allocated_val" = load i8, i8* %"is_allocated"
  %".138" = zext i8 %"is_allocated_val" to i64
  %"neq.1" = icmp ne i64 %".138", 0
  br i1 %"neq.1", label %"if.then.3", label %"if.merge.3"
if.merge.2:
  %"page_start_val.4" = load i64, i64* %"page_start"
  %"add.10" = add i64 %"page_start_val.4", 1
  store i64 %"add.10", i64* %"page_start"
  br label %"while.cond.2"
if.then.3:
  %"val_val.1" = load i8, i8* %"val"
  %"mask_val.1" = load i8, i8* %"mask"
  %"sub" = sub i8 %"val_val.1", %"mask_val.1"
  %"p_val.2" = load i8*, i8** %"p"
  store i8 %"sub", i8* %"p_val.2"
  br label %"if.merge.3"
if.merge.3:
  br label %"if.merge.2"
while.cond.3:
  %"page_idx_val" = load i64, i64* %"page_idx"
  %"lt.4" = icmp slt i64 %"page_idx_val", 256
  br i1 %"lt.4", label %"while.body.3", label %"while.end.3"
while.body.3:
  %"page_idx_val.1" = load i64, i64* %"page_idx"
  %"div.4" = sdiv i64 %"page_idx_val.1", 8
  store i64 %"div.4", i64* %"byte_offset"
  %"page_idx_val.2" = load i64, i64* %"page_idx"
  %"and.3" = and i64 %"page_idx_val.2", 7
  store i64 %"and.3", i64* %"bit_offset"
  %"bitmap_base_val.2" = load i64, i64* %"bitmap_base"
  %"byte_offset_val.1" = load i64, i64* %"byte_offset"
  %"add.13" = add i64 %"bitmap_base_val.2", %"byte_offset_val.1"
  store i64 %"add.13", i64* %"addr"
  %"addr_val.2" = load i64, i64* %"addr"
  %".158" = inttoptr i64 %"addr_val.2" to i8*
  store i8* %".158", i8** %"p"
  %"p_val.3" = load i8*, i8** %"p"
  %".160" = load i8, i8* %"p_val.3"
  store i8 %".160", i8* %"val"
  %"bit_offset_val.1" = load i64, i64* %"bit_offset"
  %"shl.1" = shl i64 1, %"bit_offset_val.1"
  store i64 %"shl.1", i64* %"temp_shift"
  %"temp_shift_val.1" = load i64, i64* %"temp_shift"
  %".163" = trunc i64 %"temp_shift_val.1" to i8
  store i8 %".163", i8* %"mask"
  %"val_val.2" = load i8, i8* %"val"
  %".165" = zext i8 %"val_val.2" to i64
  store i64 %".165", i64* %"val_int"
  %"mask_val.2" = load i8, i8* %"mask"
  %".167" = zext i8 %"mask_val.2" to i64
  store i64 %".167", i64* %"mask_int"
  %"val_int_val.1" = load i64, i64* %"val_int"
  %"mask_int_val.1" = load i64, i64* %"mask_int"
  %"or" = or i64 %"val_int_val.1", %"mask_int_val.1"
  store i64 %"or", i64* %"val_or_mask"
  %"val_or_mask_val" = load i64, i64* %"val_or_mask"
  %".170" = trunc i64 %"val_or_mask_val" to i8
  %"p_val.4" = load i8*, i8** %"p"
  store i8 %".170", i8* %"p_val.4"
  %"page_idx_val.3" = load i64, i64* %"page_idx"
  %"add.14" = add i64 %"page_idx_val.3", 1
  store i64 %"add.14", i64* %"page_idx"
  br label %"while.cond.3"
while.end.3:
  %"k_page_end" = alloca i64
  store i64 1312, i64* %"k_page_end"
  %"page_idx2" = alloca i64
  store i64 256, i64* %"page_idx2"
  br label %"while.cond.4"
while.cond.4:
  %"page_idx2_val" = load i64, i64* %"page_idx2"
  %"k_page_end_val" = load i64, i64* %"k_page_end"
  %"lt.5" = icmp slt i64 %"page_idx2_val", %"k_page_end_val"
  br i1 %"lt.5", label %"while.body.4", label %"while.end.4"
while.body.4:
  %"page_idx2_val.1" = load i64, i64* %"page_idx2"
  %"div.5" = sdiv i64 %"page_idx2_val.1", 8
  store i64 %"div.5", i64* %"byte_offset"
  %"page_idx2_val.2" = load i64, i64* %"page_idx2"
  %"and.4" = and i64 %"page_idx2_val.2", 7
  store i64 %"and.4", i64* %"bit_offset"
  %"bitmap_base_val.3" = load i64, i64* %"bitmap_base"
  %"byte_offset_val.2" = load i64, i64* %"byte_offset"
  %"add.15" = add i64 %"bitmap_base_val.3", %"byte_offset_val.2"
  store i64 %"add.15", i64* %"addr"
  %"addr_val.3" = load i64, i64* %"addr"
  %".181" = inttoptr i64 %"addr_val.3" to i8*
  store i8* %".181", i8** %"p"
  %"p_val.5" = load i8*, i8** %"p"
  %".183" = load i8, i8* %"p_val.5"
  store i8 %".183", i8* %"val"
  %"bit_offset_val.2" = load i64, i64* %"bit_offset"
  %"shl.2" = shl i64 1, %"bit_offset_val.2"
  store i64 %"shl.2", i64* %"temp_shift"
  %"temp_shift_val.2" = load i64, i64* %"temp_shift"
  %".186" = trunc i64 %"temp_shift_val.2" to i8
  store i8 %".186", i8* %"mask"
  %"val_val.3" = load i8, i8* %"val"
  %".188" = zext i8 %"val_val.3" to i64
  store i64 %".188", i64* %"val_int"
  %"mask_val.3" = load i8, i8* %"mask"
  %".190" = zext i8 %"mask_val.3" to i64
  store i64 %".190", i64* %"mask_int"
  %"val_int_val.2" = load i64, i64* %"val_int"
  %"mask_int_val.2" = load i64, i64* %"mask_int"
  %"or.1" = or i64 %"val_int_val.2", %"mask_int_val.2"
  store i64 %"or.1", i64* %"val_or_mask"
  %"val_or_mask_val.1" = load i64, i64* %"val_or_mask"
  %".193" = trunc i64 %"val_or_mask_val.1" to i8
  %"p_val.6" = load i8*, i8** %"p"
  store i8 %".193", i8* %"p_val.6"
  %"page_idx2_val.3" = load i64, i64* %"page_idx2"
  %"add.16" = add i64 %"page_idx2_val.3", 1
  store i64 %"add.16", i64* %"page_idx2"
  br label %"while.cond.4"
while.end.4:
  ret void
}
