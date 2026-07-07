; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8* @"malloc"(i64 %".1")

declare void @"free"(i8* %".1")

declare i64 @"lz4_compress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

declare i64 @"lz4_decompress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

define i64 @"get_slot_addr"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"slot_base" = alloca i64
  store i64 4194304, i64* %"slot_base"
  %"idx_val" = load i64, i64* %"idx.1"
  %"mul" = mul i64 %"idx_val", 32
  %"offset" = alloca i64
  store i64 %"mul", i64* %"offset"
  %"slot_base_val" = load i64, i64* %"slot_base"
  %"offset_val" = load i64, i64* %"offset"
  %"add" = add i64 %"slot_base_val", %"offset_val"
  %"res" = alloca i64
  store i64 %"add", i64* %"res"
  %"res_val" = load i64, i64* %"res"
  ret i64 %"res_val"
}

define i8* @"get_slot_comp_addr"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"addr" = alloca i64
  store i64 %".4", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  %"res" = alloca i64
  store i64 %".8", i64* %"res"
  %"res_val" = load i64, i64* %"res"
  %".10" = inttoptr i64 %"res_val" to i8*
  ret i8* %".10"
}

define void @"set_slot_comp_addr"(i64 %"idx", i8* %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i8*
  store i8* %"val", i8** %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"addr" = alloca i64
  store i64 %".6", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i8*, i8** %"val.1"
  %".10" = ptrtoint i8* %"val_val" to i64
  %"p_val" = load i64*, i64** %"p"
  store i64 %".10", i64* %"p_val"
  ret void
}

define i64 @"get_slot_comp_size"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"base_addr" = alloca i64
  store i64 %".4", i64* %"base_addr"
  %"base_addr_val" = load i64, i64* %"base_addr"
  %"add" = add i64 %"base_addr_val", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".7" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".7", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".9" = load i64, i64* %"p_val"
  ret i64 %".9"
}

define void @"set_slot_comp_size"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"base_addr" = alloca i64
  store i64 %".6", i64* %"base_addr"
  %"base_addr_val" = load i64, i64* %"base_addr"
  %"add" = add i64 %"base_addr_val", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".9" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".9", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i8 @"get_slot_active"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"base_addr" = alloca i64
  store i64 %".4", i64* %"base_addr"
  %"base_addr_val" = load i64, i64* %"base_addr"
  %"add" = add i64 %"base_addr_val", 24
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".7" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".7", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".9" = load i8, i8* %"p_val"
  ret i8 %".9"
}

define void @"set_slot_active"(i64 %"idx", i8 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i8
  store i8 %"val", i8* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_slot_addr"(i64 %"idx_val")
  %"base_addr" = alloca i64
  store i64 %".6", i64* %"base_addr"
  %"base_addr_val" = load i64, i64* %"base_addr"
  %"add" = add i64 %"base_addr_val", 24
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".9" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".9", i8** %"p"
  %"val_val" = load i8, i8* %"val.1"
  %"p_val" = load i8*, i8** %"p"
  store i8 %"val_val", i8* %"p_val"
  ret void
}

define void @"init_zram"()
{
entry:
  %"zram_free_ptr_storage" = alloca i64
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".3" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  %"p_free" = alloca i64*
  store i64* %".3", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  store i64 4198400, i64* %"p_free_val"
  %"idx" = alloca i64
  store i64 0, i64* %"idx"
  br label %"while.cond"
while.cond:
  %"idx_val" = load i64, i64* %"idx"
  %"lt" = icmp slt i64 %"idx_val", 128
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"idx_val.1" = load i64, i64* %"idx"
  %".9" = trunc i64 0 to i8
  call void @"set_slot_active"(i64 %"idx_val.1", i8 %".9")
  %"idx_val.2" = load i64, i64* %"idx"
  %"add" = add i64 %"idx_val.2", 1
  store i64 %"add", i64* %"idx"
  br label %"while.cond"
while.end:
  ret void
}

define i64 @"zram_write"(i64 %"idx", i8* %"page_data")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"page_data.1" = alloca i8*
  store i8* %"page_data", i8** %"page_data.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %".7" = call i8* @"malloc"(i64 4096)
  %"dest_buf" = alloca i8*
  store i8* %".7", i8** %"dest_buf"
  %"dest_buf_val" = load i8*, i8** %"dest_buf"
  %".9" = ptrtoint i8* %"dest_buf_val" to i64
  %"eq" = icmp eq i64 %".9", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"err_val" = load i64, i64* %"err"
  ret i64 %"err_val"
if.merge:
  %"page_data_val" = load i8*, i8** %"page_data.1"
  %"dest_buf_val.1" = load i8*, i8** %"dest_buf"
  %".12" = call i64 @"lz4_compress"(i8* %"page_data_val", i8* %"dest_buf_val.1", i64 4096, i64 4096)
  %"comp_size" = alloca i64
  store i64 %".12", i64* %"comp_size"
  %"comp_size_val" = load i64, i64* %"comp_size"
  %"err_val.1" = load i64, i64* %"err"
  %"eq.1" = icmp eq i64 %"comp_size_val", %"err_val.1"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"dest_buf_val.2" = load i8*, i8** %"dest_buf"
  call void @"free"(i8* %"dest_buf_val.2")
  %"err_val.2" = load i64, i64* %"err"
  ret i64 %"err_val.2"
if.merge.1:
  %"zram_free_ptr_storage" = alloca i64
  store i64 4198384, i64* %"zram_free_ptr_storage"
  %"zram_free_ptr_storage_val" = load i64, i64* %"zram_free_ptr_storage"
  %".18" = inttoptr i64 %"zram_free_ptr_storage_val" to i64*
  %"p_free" = alloca i64*
  store i64* %".18", i64** %"p_free"
  %"p_free_val" = load i64*, i64** %"p_free"
  %".20" = load i64, i64* %"p_free_val"
  %"current_free" = alloca i64
  store i64 %".20", i64* %"current_free"
  %"current_free_val" = load i64, i64* %"current_free"
  %"comp_size_val.1" = load i64, i64* %"comp_size"
  %"add" = add i64 %"current_free_val", %"comp_size_val.1"
  %"next_free" = alloca i64
  store i64 %"add", i64* %"next_free"
  %"next_free_val" = load i64, i64* %"next_free"
  %"gt" = icmp sgt i64 %"next_free_val", 6291456
  br i1 %"gt", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %"dest_buf_val.3" = load i8*, i8** %"dest_buf"
  call void @"free"(i8* %"dest_buf_val.3")
  %"err_val.3" = load i64, i64* %"err"
  ret i64 %"err_val.3"
if.merge.2:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"src_byte_addr" = alloca i64
  store i64 0, i64* %"src_byte_addr"
  %".28" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".28", i8** %"p_src"
  %"dest_byte_addr" = alloca i64
  store i64 0, i64* %"dest_byte_addr"
  %".31" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".31", i8** %"p_dest"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"comp_size_val.2" = load i64, i64* %"comp_size"
  %"lt" = icmp slt i64 %"i_val", %"comp_size_val.2"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"dest_buf_val.4" = load i8*, i8** %"dest_buf"
  %".35" = ptrtoint i8* %"dest_buf_val.4" to i64
  %"i_val.1" = load i64, i64* %"i"
  %"add.1" = add i64 %".35", %"i_val.1"
  store i64 %"add.1", i64* %"src_byte_addr"
  %"src_byte_addr_val" = load i64, i64* %"src_byte_addr"
  %".37" = inttoptr i64 %"src_byte_addr_val" to i8*
  store i8* %".37", i8** %"p_src"
  %"current_free_val.1" = load i64, i64* %"current_free"
  %"i_val.2" = load i64, i64* %"i"
  %"add.2" = add i64 %"current_free_val.1", %"i_val.2"
  store i64 %"add.2", i64* %"dest_byte_addr"
  %"dest_byte_addr_val" = load i64, i64* %"dest_byte_addr"
  %".40" = inttoptr i64 %"dest_byte_addr_val" to i8*
  store i8* %".40", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".42" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".42", i8* %"p_dest_val"
  %"i_val.3" = load i64, i64* %"i"
  %"add.3" = add i64 %"i_val.3", 1
  store i64 %"add.3", i64* %"i"
  br label %"while.cond"
while.end:
  %"idx_val" = load i64, i64* %"idx.1"
  %"current_free_val.2" = load i64, i64* %"current_free"
  %".46" = inttoptr i64 %"current_free_val.2" to i8*
  call void @"set_slot_comp_addr"(i64 %"idx_val", i8* %".46")
  %"idx_val.1" = load i64, i64* %"idx.1"
  %"comp_size_val.3" = load i64, i64* %"comp_size"
  call void @"set_slot_comp_size"(i64 %"idx_val.1", i64 %"comp_size_val.3")
  %"idx_val.2" = load i64, i64* %"idx.1"
  %".49" = trunc i64 1 to i8
  call void @"set_slot_active"(i64 %"idx_val.2", i8 %".49")
  %"next_free_val.1" = load i64, i64* %"next_free"
  %"p_free_val.1" = load i64*, i64** %"p_free"
  store i64 %"next_free_val.1", i64* %"p_free_val.1"
  %"dest_buf_val.5" = load i8*, i8** %"dest_buf"
  call void @"free"(i8* %"dest_buf_val.5")
  ret i64 1
}

define i64 @"zram_read"(i64 %"idx", i8* %"page_data_dest")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"page_data_dest.1" = alloca i8*
  store i8* %"page_data_dest", i8** %"page_data_dest.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %"idx_val" = load i64, i64* %"idx.1"
  %".7" = call i8 @"get_slot_active"(i64 %"idx_val")
  %"active" = alloca i8
  store i8 %".7", i8* %"active"
  %"active_val" = load i8, i8* %"active"
  %".9" = trunc i64 0 to i8
  %"eq" = icmp eq i8 %"active_val", %".9"
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"err_val" = load i64, i64* %"err"
  ret i64 %"err_val"
if.merge:
  %"idx_val.1" = load i64, i64* %"idx.1"
  %".12" = call i8* @"get_slot_comp_addr"(i64 %"idx_val.1")
  %"comp_addr" = alloca i8*
  store i8* %".12", i8** %"comp_addr"
  %"idx_val.2" = load i64, i64* %"idx.1"
  %".14" = call i64 @"get_slot_comp_size"(i64 %"idx_val.2")
  %"comp_size" = alloca i64
  store i64 %".14", i64* %"comp_size"
  %"comp_addr_val" = load i8*, i8** %"comp_addr"
  %"page_data_dest_val" = load i8*, i8** %"page_data_dest.1"
  %"comp_size_val" = load i64, i64* %"comp_size"
  %".16" = call i64 @"lz4_decompress"(i8* %"comp_addr_val", i8* %"page_data_dest_val", i64 %"comp_size_val", i64 4096)
  %"decomp_size" = alloca i64
  store i64 %".16", i64* %"decomp_size"
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  %"err_val.1" = load i64, i64* %"err"
  %"eq.1" = icmp eq i64 %"decomp_size_val", %"err_val.1"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"err_val.2" = load i64, i64* %"err"
  ret i64 %"err_val.2"
if.merge.1:
  ret i64 1
}
