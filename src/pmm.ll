; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

define i8* @"alloc_page"()
{
entry:
  %"bitmap_base" = alloca i64
  store i64 5242880, i64* %"bitmap_base"
  %"max_pages" = alloca i64
  store i64 262144, i64* %"max_pages"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"max_pages_val" = load i64, i64* %"max_pages"
  %"lt" = icmp slt i64 %"i_val", %"max_pages_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"div" = sdiv i64 %"i_val.1", 8
  %"byte_offset" = alloca i64
  store i64 %"div", i64* %"byte_offset"
  %"i_val.2" = load i64, i64* %"i"
  %"bit_offset" = alloca i64
  store i64 %"i_val.2", i64* %"bit_offset"
  %"bitmap_base_val" = load i64, i64* %"bitmap_base"
  %"byte_offset_val" = load i64, i64* %"byte_offset"
  %"add" = add i64 %"bitmap_base_val", %"byte_offset_val"
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".10" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".10", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".12" = load i8, i8* %"p_val"
  %"val" = alloca i8
  store i8 %".12", i8* %"val"
  %"bit_offset_val" = load i64, i64* %"bit_offset"
  %"shl" = shl i64 1, %"bit_offset_val"
  %"temp_shift" = alloca i64
  store i64 %"shl", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %".15" = trunc i64 %"temp_shift_val" to i8
  %"mask" = alloca i8
  store i8 %".15", i8* %"mask"
  %"val_val" = load i8, i8* %"val"
  %".17" = zext i8 %"val_val" to i64
  %"val_int" = alloca i64
  store i64 %".17", i64* %"val_int"
  %"mask_val" = load i8, i8* %"mask"
  %".19" = zext i8 %"mask_val" to i64
  %"mask_int" = alloca i64
  store i64 %".19", i64* %"mask_int"
  %"val_int_val" = load i64, i64* %"val_int"
  %"mask_int_val" = load i64, i64* %"mask_int"
  %"and" = and i64 %"val_int_val", %"mask_int_val"
  %"res_int" = alloca i64
  store i64 %"and", i64* %"res_int"
  %"res_int_val" = load i64, i64* %"res_int"
  %".22" = trunc i64 %"res_int_val" to i8
  %"is_allocated" = alloca i8
  store i8 %".22", i8* %"is_allocated"
  %"is_allocated_val" = load i8, i8* %"is_allocated"
  %".24" = zext i8 %"is_allocated_val" to i64
  %"eq" = icmp eq i64 %".24", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %".34" = inttoptr i64 0 to i8*
  ret i8* %".34"
if.then:
  %"val_int_val.1" = load i64, i64* %"val_int"
  %"mask_int_val.1" = load i64, i64* %"mask_int"
  %"or" = or i64 %"val_int_val.1", %"mask_int_val.1"
  %"val_or_mask" = alloca i64
  store i64 %"or", i64* %"val_or_mask"
  %"val_or_mask_val" = load i64, i64* %"val_or_mask"
  %".27" = trunc i64 %"val_or_mask_val" to i8
  %"p_val.1" = load i8*, i8** %"p"
  store i8 %".27", i8* %"p_val.1"
  %"i_val.3" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.3", 4096
  %"page_addr" = alloca i64
  store i64 %"mul", i64* %"page_addr"
  %"page_addr_val" = load i64, i64* %"page_addr"
  %".30" = inttoptr i64 %"page_addr_val" to i8*
  ret i8* %".30"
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
  store i64 5242880, i64* %"bitmap_base"
  %"idx_val" = load i64, i64* %"idx"
  %"div.1" = sdiv i64 %"idx_val", 8
  %"byte_offset" = alloca i64
  store i64 %"div.1", i64* %"byte_offset"
  %"idx_val.1" = load i64, i64* %"idx"
  %"bit_offset" = alloca i64
  store i64 %"idx_val.1", i64* %"bit_offset"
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
  %"and" = and i64 %"val_int_val", %"mask_int_val"
  %"res_int" = alloca i64
  store i64 %"and", i64* %"res_int"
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
  store i64 5242880, i64* %"bitmap_base"
  %"max_pages" = alloca i64
  store i64 262144, i64* %"max_pages"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"max_pages_val" = load i64, i64* %"max_pages"
  %"div" = sdiv i64 %"max_pages_val", 8
  %"bitmap_bytes" = alloca i64
  store i64 %"div", i64* %"bitmap_bytes"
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
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".11" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".11", i8** %"p"
  %".13" = trunc i64 255 to i8
  %"p_val" = load i8*, i8** %"p"
  store i8 %".13", i8* %"p_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.2", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
while.end:
  %"mbi_addr_val" = load i8*, i8** %"mbi_addr.1"
  %".17" = bitcast i8* %"mbi_addr_val" to i32*
  %"flags_ptr" = alloca i32*
  store i32* %".17", i32** %"flags_ptr"
  %"flags_ptr_val" = load i32*, i32** %"flags_ptr"
  %".19" = load i32, i32* %"flags_ptr_val"
  %"flags" = alloca i32
  store i32 %".19", i32* %"flags"
  %"flags_val" = load i32, i32* %"flags"
  %".21" = zext i32 %"flags_val" to i64
  %"flags_int" = alloca i64
  store i64 %".21", i64* %"flags_int"
  %"flags_int_val" = load i64, i64* %"flags_int"
  %"and" = and i64 %"flags_int_val", 64
  %"flags_mmap_bit" = alloca i64
  store i64 %"and", i64* %"flags_mmap_bit"
  %"flags_mmap_bit_val" = load i64, i64* %"flags_mmap_bit"
  %".24" = trunc i64 %"flags_mmap_bit_val" to i32
  %"mmap_valid" = alloca i32
  store i32 %".24", i32* %"mmap_valid"
  %"mmap_valid_val" = load i32, i32* %"mmap_valid"
  %".26" = zext i32 %"mmap_valid_val" to i64
  %"neq" = icmp ne i64 %".26", 0
  br i1 %"neq", label %"if.then", label %"if.merge"
if.then:
  %"mbi_addr_val.1" = load i8*, i8** %"mbi_addr.1"
  %".28" = ptrtoint i8* %"mbi_addr_val.1" to i64
  %"add.2" = add i64 %".28", 44
  %"offset44" = alloca i64
  store i64 %"add.2", i64* %"offset44"
  %"offset44_val" = load i64, i64* %"offset44"
  %".30" = inttoptr i64 %"offset44_val" to i32*
  %"mmap_len_ptr" = alloca i32*
  store i32* %".30", i32** %"mmap_len_ptr"
  %"mmap_len_ptr_val" = load i32*, i32** %"mmap_len_ptr"
  %".32" = load i32, i32* %"mmap_len_ptr_val"
  %"mmap_len" = alloca i32
  store i32 %".32", i32* %"mmap_len"
  %"mbi_addr_val.2" = load i8*, i8** %"mbi_addr.1"
  %".34" = ptrtoint i8* %"mbi_addr_val.2" to i64
  %"add.3" = add i64 %".34", 48
  %"offset48" = alloca i64
  store i64 %"add.3", i64* %"offset48"
  %"offset48_val" = load i64, i64* %"offset48"
  %".36" = inttoptr i64 %"offset48_val" to i32*
  %"mmap_addr_ptr" = alloca i32*
  store i32* %".36", i32** %"mmap_addr_ptr"
  %"mmap_addr_ptr_val" = load i32*, i32** %"mmap_addr_ptr"
  %".38" = load i32, i32* %"mmap_addr_ptr_val"
  %"mmap_addr_val" = alloca i32
  store i32 %".38", i32* %"mmap_addr_val"
  %"mmap_addr_val_val" = load i32, i32* %"mmap_addr_val"
  %".40" = zext i32 %"mmap_addr_val_val" to i64
  %"current_entry" = alloca i64
  store i64 %".40", i64* %"current_entry"
  %"current_entry_val" = load i64, i64* %"current_entry"
  %"mmap_len_val" = load i32, i32* %"mmap_len"
  %".42" = zext i32 %"mmap_len_val" to i64
  %"add.4" = add i64 %"current_entry_val", %".42"
  %"end_entry" = alloca i64
  store i64 %"add.4", i64* %"end_entry"
  br label %"while.cond.1"
if.merge:
  %"page_idx" = alloca i64
  store i64 0, i64* %"page_idx"
  br label %"while.cond.3"
while.cond.1:
  %"current_entry_val.1" = load i64, i64* %"current_entry"
  %"end_entry_val" = load i64, i64* %"end_entry"
  %"lt.1" = icmp slt i64 %"current_entry_val.1", %"end_entry_val"
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"current_entry_val.2" = load i64, i64* %"current_entry"
  %".46" = inttoptr i64 %"current_entry_val.2" to i32*
  %"size_ptr" = alloca i32*
  store i32* %".46", i32** %"size_ptr"
  %"size_ptr_val" = load i32*, i32** %"size_ptr"
  %".48" = load i32, i32* %"size_ptr_val"
  %"size" = alloca i32
  store i32 %".48", i32* %"size"
  %"current_entry_val.3" = load i64, i64* %"current_entry"
  %"add.5" = add i64 %"current_entry_val.3", 20
  %"offset20" = alloca i64
  store i64 %"add.5", i64* %"offset20"
  %"offset20_val" = load i64, i64* %"offset20"
  %".51" = inttoptr i64 %"offset20_val" to i32*
  %"type_ptr" = alloca i32*
  store i32* %".51", i32** %"type_ptr"
  %"type_ptr_val" = load i32*, i32** %"type_ptr"
  %".53" = load i32, i32* %"type_ptr_val"
  %"entry_type" = alloca i32
  store i32 %".53", i32* %"entry_type"
  %"entry_type_val" = load i32, i32* %"entry_type"
  %".55" = trunc i64 1 to i32
  %"eq" = icmp eq i32 %"entry_type_val", %".55"
  br i1 %"eq", label %"if.then.1", label %"if.merge.1"
while.end.1:
  br label %"if.merge"
if.then.1:
  %"current_entry_val.4" = load i64, i64* %"current_entry"
  %"add.6" = add i64 %"current_entry_val.4", 4
  %"offset4" = alloca i64
  store i64 %"add.6", i64* %"offset4"
  %"offset4_val" = load i64, i64* %"offset4"
  %".58" = inttoptr i64 %"offset4_val" to i64*
  %"start_addr_ptr" = alloca i64*
  store i64* %".58", i64** %"start_addr_ptr"
  %"start_addr_ptr_val" = load i64*, i64** %"start_addr_ptr"
  %".60" = load i64, i64* %"start_addr_ptr_val"
  %"start_addr" = alloca i64
  store i64 %".60", i64* %"start_addr"
  %"current_entry_val.5" = load i64, i64* %"current_entry"
  %"add.7" = add i64 %"current_entry_val.5", 12
  %"offset12" = alloca i64
  store i64 %"add.7", i64* %"offset12"
  %"offset12_val" = load i64, i64* %"offset12"
  %".63" = inttoptr i64 %"offset12_val" to i64*
  %"len_ptr" = alloca i64*
  store i64* %".63", i64** %"len_ptr"
  %"len_ptr_val" = load i64*, i64** %"len_ptr"
  %".65" = load i64, i64* %"len_ptr_val"
  %"region_len" = alloca i64
  store i64 %".65", i64* %"region_len"
  %"start_addr_val" = load i64, i64* %"start_addr"
  %"div.1" = sdiv i64 %"start_addr_val", 4096
  %"page_start" = alloca i64
  store i64 %"div.1", i64* %"page_start"
  %"start_addr_val.1" = load i64, i64* %"start_addr"
  %"region_len_val" = load i64, i64* %"region_len"
  %"add.8" = add i64 %"start_addr_val.1", %"region_len_val"
  %"end_addr" = alloca i64
  store i64 %"add.8", i64* %"end_addr"
  %"end_addr_val" = load i64, i64* %"end_addr"
  %"div.2" = sdiv i64 %"end_addr_val", 4096
  %"page_end" = alloca i64
  store i64 %"div.2", i64* %"page_end"
  br label %"while.cond.2"
if.merge.1:
  %"size_val" = load i32, i32* %"size"
  %".98" = zext i32 %"size_val" to i64
  %"add.11" = add i64 %".98", 4
  %"next_offset" = alloca i64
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
  %"byte_offset" = alloca i64
  store i64 %"div.3", i64* %"byte_offset"
  %"page_start_val.3" = load i64, i64* %"page_start"
  %"bit_offset" = alloca i64
  store i64 %"page_start_val.3", i64* %"bit_offset"
  %"bitmap_base_val.1" = load i64, i64* %"bitmap_base"
  %"byte_offset_val" = load i64, i64* %"byte_offset"
  %"add.9" = add i64 %"bitmap_base_val.1", %"byte_offset_val"
  %"addr.1" = alloca i64
  store i64 %"add.9", i64* %"addr.1"
  %"addr_val.1" = load i64, i64* %"addr.1"
  %".76" = inttoptr i64 %"addr_val.1" to i8*
  %"p.1" = alloca i8*
  store i8* %".76", i8** %"p.1"
  %"p_val.1" = load i8*, i8** %"p.1"
  %".78" = load i8, i8* %"p_val.1"
  %"val" = alloca i8
  store i8 %".78", i8* %"val"
  %"bit_offset_val" = load i64, i64* %"bit_offset"
  %"shl" = shl i64 1, %"bit_offset_val"
  %"temp_shift" = alloca i64
  store i64 %"shl", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %".81" = trunc i64 %"temp_shift_val" to i8
  %"mask" = alloca i8
  store i8 %".81", i8* %"mask"
  %"val_val" = load i8, i8* %"val"
  %".83" = zext i8 %"val_val" to i64
  %"val_int" = alloca i64
  store i64 %".83", i64* %"val_int"
  %"mask_val" = load i8, i8* %"mask"
  %".85" = zext i8 %"mask_val" to i64
  %"mask_int" = alloca i64
  store i64 %".85", i64* %"mask_int"
  %"val_int_val" = load i64, i64* %"val_int"
  %"mask_int_val" = load i64, i64* %"mask_int"
  %"and.1" = and i64 %"val_int_val", %"mask_int_val"
  %"res_int" = alloca i64
  store i64 %"and.1", i64* %"res_int"
  %"res_int_val" = load i64, i64* %"res_int"
  %".88" = trunc i64 %"res_int_val" to i8
  %"is_allocated" = alloca i8
  store i8 %".88", i8* %"is_allocated"
  %"is_allocated_val" = load i8, i8* %"is_allocated"
  %".90" = zext i8 %"is_allocated_val" to i64
  %"neq.1" = icmp ne i64 %".90", 0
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
  %"p_val.2" = load i8*, i8** %"p.1"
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
  %"byte_offset.1" = alloca i64
  store i64 %"div.4", i64* %"byte_offset.1"
  %"page_idx_val.2" = load i64, i64* %"page_idx"
  %"bit_offset.1" = alloca i64
  store i64 %"page_idx_val.2", i64* %"bit_offset.1"
  %"bitmap_base_val.2" = load i64, i64* %"bitmap_base"
  %"byte_offset_val.1" = load i64, i64* %"byte_offset.1"
  %"add.13" = add i64 %"bitmap_base_val.2", %"byte_offset_val.1"
  %"addr.2" = alloca i64
  store i64 %"add.13", i64* %"addr.2"
  %"addr_val.2" = load i64, i64* %"addr.2"
  %".109" = inttoptr i64 %"addr_val.2" to i8*
  %"p.2" = alloca i8*
  store i8* %".109", i8** %"p.2"
  %"p_val.3" = load i8*, i8** %"p.2"
  %".111" = load i8, i8* %"p_val.3"
  %"val.1" = alloca i8
  store i8 %".111", i8* %"val.1"
  %"bit_offset_val.1" = load i64, i64* %"bit_offset.1"
  %"shl.1" = shl i64 1, %"bit_offset_val.1"
  %"temp_shift.1" = alloca i64
  store i64 %"shl.1", i64* %"temp_shift.1"
  %"temp_shift_val.1" = load i64, i64* %"temp_shift.1"
  %".114" = trunc i64 %"temp_shift_val.1" to i8
  %"mask.1" = alloca i8
  store i8 %".114", i8* %"mask.1"
  %"val_val.2" = load i8, i8* %"val.1"
  %".116" = zext i8 %"val_val.2" to i64
  %"val_int.1" = alloca i64
  store i64 %".116", i64* %"val_int.1"
  %"mask_val.2" = load i8, i8* %"mask.1"
  %".118" = zext i8 %"mask_val.2" to i64
  %"mask_int.1" = alloca i64
  store i64 %".118", i64* %"mask_int.1"
  %"val_int_val.1" = load i64, i64* %"val_int.1"
  %"mask_int_val.1" = load i64, i64* %"mask_int.1"
  %"or" = or i64 %"val_int_val.1", %"mask_int_val.1"
  %"val_or_mask" = alloca i64
  store i64 %"or", i64* %"val_or_mask"
  %"val_or_mask_val" = load i64, i64* %"val_or_mask"
  %".121" = trunc i64 %"val_or_mask_val" to i8
  %"p_val.4" = load i8*, i8** %"p.2"
  store i8 %".121", i8* %"p_val.4"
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
  %"byte_offset.2" = alloca i64
  store i64 %"div.5", i64* %"byte_offset.2"
  %"page_idx2_val.2" = load i64, i64* %"page_idx2"
  %"bit_offset.2" = alloca i64
  store i64 %"page_idx2_val.2", i64* %"bit_offset.2"
  %"bitmap_base_val.3" = load i64, i64* %"bitmap_base"
  %"byte_offset_val.2" = load i64, i64* %"byte_offset.2"
  %"add.15" = add i64 %"bitmap_base_val.3", %"byte_offset_val.2"
  %"addr.3" = alloca i64
  store i64 %"add.15", i64* %"addr.3"
  %"addr_val.3" = load i64, i64* %"addr.3"
  %".132" = inttoptr i64 %"addr_val.3" to i8*
  %"p.3" = alloca i8*
  store i8* %".132", i8** %"p.3"
  %"p_val.5" = load i8*, i8** %"p.3"
  %".134" = load i8, i8* %"p_val.5"
  %"val.2" = alloca i8
  store i8 %".134", i8* %"val.2"
  %"bit_offset_val.2" = load i64, i64* %"bit_offset.2"
  %"shl.2" = shl i64 1, %"bit_offset_val.2"
  %"temp_shift.2" = alloca i64
  store i64 %"shl.2", i64* %"temp_shift.2"
  %"temp_shift_val.2" = load i64, i64* %"temp_shift.2"
  %".137" = trunc i64 %"temp_shift_val.2" to i8
  %"mask.2" = alloca i8
  store i8 %".137", i8* %"mask.2"
  %"val_val.3" = load i8, i8* %"val.2"
  %".139" = zext i8 %"val_val.3" to i64
  %"val_int.2" = alloca i64
  store i64 %".139", i64* %"val_int.2"
  %"mask_val.3" = load i8, i8* %"mask.2"
  %".141" = zext i8 %"mask_val.3" to i64
  %"mask_int.2" = alloca i64
  store i64 %".141", i64* %"mask_int.2"
  %"val_int_val.2" = load i64, i64* %"val_int.2"
  %"mask_int_val.2" = load i64, i64* %"mask_int.2"
  %"or.1" = or i64 %"val_int_val.2", %"mask_int_val.2"
  %"val_or_mask.1" = alloca i64
  store i64 %"or.1", i64* %"val_or_mask.1"
  %"val_or_mask_val.1" = load i64, i64* %"val_or_mask.1"
  %".144" = trunc i64 %"val_or_mask_val.1" to i8
  %"p_val.6" = load i8*, i8** %"p.3"
  store i8 %".144", i8* %"p_val.6"
  %"page_idx2_val.3" = load i64, i64* %"page_idx2"
  %"add.16" = add i64 %"page_idx2_val.3", 1
  store i64 %"add.16", i64* %"page_idx2"
  br label %"while.cond.4"
while.end.4:
  ret void
}
