; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

define i64 @"get_block_size"(i64 %"block")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"block_val" = load i64, i64* %"block.1"
  %".4" = inttoptr i64 %"block_val" to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".6" = load i64, i64* %"p_val"
  ret i64 %".6"
}

define void @"set_block_size"(i64 %"block", i64 %"val")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"block_val" = load i64, i64* %"block.1"
  %".6" = inttoptr i64 %"block_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i8 @"get_block_free"(i64 %"block")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"block_val" = load i64, i64* %"block.1"
  %"add" = add i64 %"block_val", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".5" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".5", i8** %"p"
  %"p_val" = load i8*, i8** %"p"
  %".7" = load i8, i8* %"p_val"
  ret i8 %".7"
}

define void @"set_block_free"(i64 %"block", i8 %"val")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"val.1" = alloca i8
  store i8 %"val", i8* %"val.1"
  %"block_val" = load i64, i64* %"block.1"
  %"add" = add i64 %"block_val", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".7" = inttoptr i64 %"addr_val" to i8*
  %"p" = alloca i8*
  store i8* %".7", i8** %"p"
  %"val_val" = load i8, i8* %"val.1"
  %"p_val" = load i8*, i8** %"p"
  store i8 %"val_val", i8* %"p_val"
  ret void
}

define i8* @"get_block_next"(i64 %"block")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"block_val" = load i64, i64* %"block.1"
  %"add" = add i64 %"block_val", 16
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".5" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".5", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".7" = load i64, i64* %"p_val"
  %"next_addr" = alloca i64
  store i64 %".7", i64* %"next_addr"
  %"next_addr_val" = load i64, i64* %"next_addr"
  %".9" = inttoptr i64 %"next_addr_val" to i8*
  ret i8* %".9"
}

define void @"set_block_next"(i64 %"block", i8* %"val")
{
entry:
  %"block.1" = alloca i64
  store i64 %"block", i64* %"block.1"
  %"val.1" = alloca i8*
  store i8* %"val", i8** %"val.1"
  %"block_val" = load i64, i64* %"block.1"
  %"add" = add i64 %"block_val", 16
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".7" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".7", i64** %"p"
  %"val_val" = load i8*, i8** %"val.1"
  %".9" = ptrtoint i8* %"val_val" to i64
  %"p_val" = load i64*, i64** %"p"
  store i64 %".9", i64* %"p_val"
  ret void
}

define void @"init_allocator"()
{
entry:
  %"heap_head_storage" = alloca i64
  store i64 2093056, i64* %"heap_head_storage"
  %"heap_start" = alloca i64
  store i64 2097152, i64* %"heap_start"
  %"heap_head_storage_val" = load i64, i64* %"heap_head_storage"
  %".4" = inttoptr i64 %"heap_head_storage_val" to i64*
  %"p_head" = alloca i64*
  store i64* %".4", i64** %"p_head"
  %"heap_start_val" = load i64, i64* %"heap_start"
  %"p_head_val" = load i64*, i64** %"p_head"
  store i64 %"heap_start_val", i64* %"p_head_val"
  %"heap_start_val.1" = load i64, i64* %"heap_start"
  call void @"set_block_size"(i64 %"heap_start_val.1", i64 8388584)
  %"heap_start_val.2" = load i64, i64* %"heap_start"
  %".8" = trunc i64 1 to i8
  call void @"set_block_free"(i64 %"heap_start_val.2", i8 %".8")
  %"heap_start_val.3" = load i64, i64* %"heap_start"
  %".10" = inttoptr i64 0 to i8*
  call void @"set_block_next"(i64 %"heap_start_val.3", i8* %".10")
  ret void
}

define i8* @"malloc"(i64 %"size")
{
entry:
  %"size.1" = alloca i64
  store i64 %"size", i64* %"size.1"
  %"size_val" = load i64, i64* %"size.1"
  %"add" = add i64 %"size_val", 7
  %"temp_align" = alloca i64
  store i64 %"add", i64* %"temp_align"
  %"temp_align_val" = load i64, i64* %"temp_align"
  %"shr" = ashr i64 %"temp_align_val", 3
  %"temp_shift" = alloca i64
  store i64 %"shr", i64* %"temp_shift"
  %"temp_shift_val" = load i64, i64* %"temp_shift"
  %"shl" = shl i64 %"temp_shift_val", 3
  %"aligned_size" = alloca i64
  store i64 %"shl", i64* %"aligned_size"
  %"heap_head_storage" = alloca i64
  store i64 2093056, i64* %"heap_head_storage"
  %"heap_head_storage_val" = load i64, i64* %"heap_head_storage"
  %".8" = inttoptr i64 %"heap_head_storage_val" to i64*
  %"p_head" = alloca i64*
  store i64* %".8", i64** %"p_head"
  %"p_head_val" = load i64*, i64** %"p_head"
  %".10" = load i64, i64* %"p_head_val"
  %"current" = alloca i64
  store i64 %".10", i64* %"current"
  %"c_size" = alloca i64
  store i64 0, i64* %"c_size"
  %".13" = trunc i64 0 to i8
  %"c_free" = alloca i8
  store i8 %".13", i8* %"c_free"
  %".15" = trunc i64 0 to i8
  %"is_large_enough" = alloca i8
  store i8 %".15", i8* %"is_large_enough"
  %"split_threshold" = alloca i64
  store i64 0, i64* %"split_threshold"
  %".18" = trunc i64 0 to i8
  %"can_split" = alloca i8
  store i8 %".18", i8* %"can_split"
  %"next_block_addr" = alloca i64
  store i64 0, i64* %"next_block_addr"
  %"next_block_size" = alloca i64
  store i64 0, i64* %"next_block_size"
  %".22" = inttoptr i64 0 to i8*
  %"current_next" = alloca i8*
  store i8* %".22", i8** %"current_next"
  %"data_addr" = alloca i64
  store i64 0, i64* %"data_addr"
  br label %"while.cond"
while.cond:
  %"current_val" = load i64, i64* %"current"
  %"neq" = icmp ne i64 %"current_val", 0
  br i1 %"neq", label %"while.body", label %"while.end"
while.body:
  %"current_val.1" = load i64, i64* %"current"
  %".27" = call i64 @"get_block_size"(i64 %"current_val.1")
  store i64 %".27", i64* %"c_size"
  %"current_val.2" = load i64, i64* %"current"
  %".29" = call i8 @"get_block_free"(i64 %"current_val.2")
  store i8 %".29", i8* %"c_free"
  %"c_free_val" = load i8, i8* %"c_free"
  %".31" = trunc i64 1 to i8
  %"eq" = icmp eq i8 %"c_free_val", %".31"
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %".83" = inttoptr i64 0 to i8*
  ret i8* %".83"
if.then:
  %".33" = trunc i64 0 to i8
  store i8 %".33", i8* %"is_large_enough"
  %"c_size_val" = load i64, i64* %"c_size"
  %"aligned_size_val" = load i64, i64* %"aligned_size"
  %"gt" = icmp sgt i64 %"c_size_val", %"aligned_size_val"
  br i1 %"gt", label %"if.then.1", label %"if.merge.1"
if.merge:
  %"current_val.10" = load i64, i64* %"current"
  %".79" = call i8* @"get_block_next"(i64 %"current_val.10")
  %".80" = ptrtoint i8* %".79" to i64
  store i64 %".80", i64* %"current"
  br label %"while.cond"
if.then.1:
  %".36" = trunc i64 1 to i8
  store i8 %".36", i8* %"is_large_enough"
  br label %"if.merge.1"
if.merge.1:
  %"c_size_val.1" = load i64, i64* %"c_size"
  %"aligned_size_val.1" = load i64, i64* %"aligned_size"
  %"eq.1" = icmp eq i64 %"c_size_val.1", %"aligned_size_val.1"
  br i1 %"eq.1", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %".40" = trunc i64 1 to i8
  store i8 %".40", i8* %"is_large_enough"
  br label %"if.merge.2"
if.merge.2:
  %"is_large_enough_val" = load i8, i8* %"is_large_enough"
  %".43" = trunc i64 1 to i8
  %"eq.2" = icmp eq i8 %"is_large_enough_val", %".43"
  br i1 %"eq.2", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"aligned_size_val.2" = load i64, i64* %"aligned_size"
  %"add.1" = add i64 %"aligned_size_val.2", 32
  store i64 %"add.1", i64* %"split_threshold"
  %".46" = trunc i64 0 to i8
  store i8 %".46", i8* %"can_split"
  %"c_size_val.2" = load i64, i64* %"c_size"
  %"split_threshold_val" = load i64, i64* %"split_threshold"
  %"gt.1" = icmp sgt i64 %"c_size_val.2", %"split_threshold_val"
  br i1 %"gt.1", label %"if.then.4", label %"if.merge.4"
if.merge.3:
  br label %"if.merge"
if.then.4:
  %".49" = trunc i64 1 to i8
  store i8 %".49", i8* %"can_split"
  br label %"if.merge.4"
if.merge.4:
  %"c_size_val.3" = load i64, i64* %"c_size"
  %"split_threshold_val.1" = load i64, i64* %"split_threshold"
  %"eq.3" = icmp eq i64 %"c_size_val.3", %"split_threshold_val.1"
  br i1 %"eq.3", label %"if.then.5", label %"if.merge.5"
if.then.5:
  %".53" = trunc i64 1 to i8
  store i8 %".53", i8* %"can_split"
  br label %"if.merge.5"
if.merge.5:
  %"can_split_val" = load i8, i8* %"can_split"
  %".56" = trunc i64 1 to i8
  %"eq.4" = icmp eq i8 %"can_split_val", %".56"
  br i1 %"eq.4", label %"if.then.6", label %"if.else"
if.then.6:
  %"current_val.3" = load i64, i64* %"current"
  %"add.2" = add i64 %"current_val.3", 24
  %"aligned_size_val.3" = load i64, i64* %"aligned_size"
  %"add.3" = add i64 %"add.2", %"aligned_size_val.3"
  store i64 %"add.3", i64* %"next_block_addr"
  %"c_size_val.4" = load i64, i64* %"c_size"
  %"aligned_size_val.4" = load i64, i64* %"aligned_size"
  %"sub" = sub i64 %"c_size_val.4", %"aligned_size_val.4"
  %"sub.1" = sub i64 %"sub", 24
  store i64 %"sub.1", i64* %"next_block_size"
  %"next_block_addr_val" = load i64, i64* %"next_block_addr"
  %"next_block_size_val" = load i64, i64* %"next_block_size"
  call void @"set_block_size"(i64 %"next_block_addr_val", i64 %"next_block_size_val")
  %"next_block_addr_val.1" = load i64, i64* %"next_block_addr"
  %".61" = trunc i64 1 to i8
  call void @"set_block_free"(i64 %"next_block_addr_val.1", i8 %".61")
  %"current_val.4" = load i64, i64* %"current"
  %".63" = call i8* @"get_block_next"(i64 %"current_val.4")
  store i8* %".63", i8** %"current_next"
  %"next_block_addr_val.2" = load i64, i64* %"next_block_addr"
  %"current_next_val" = load i8*, i8** %"current_next"
  call void @"set_block_next"(i64 %"next_block_addr_val.2", i8* %"current_next_val")
  %"current_val.5" = load i64, i64* %"current"
  %"aligned_size_val.5" = load i64, i64* %"aligned_size"
  call void @"set_block_size"(i64 %"current_val.5", i64 %"aligned_size_val.5")
  %"current_val.6" = load i64, i64* %"current"
  %".67" = trunc i64 0 to i8
  call void @"set_block_free"(i64 %"current_val.6", i8 %".67")
  %"current_val.7" = load i64, i64* %"current"
  %"next_block_addr_val.3" = load i64, i64* %"next_block_addr"
  %".69" = inttoptr i64 %"next_block_addr_val.3" to i8*
  call void @"set_block_next"(i64 %"current_val.7", i8* %".69")
  br label %"if.merge.6"
if.merge.6:
  %"current_val.9" = load i64, i64* %"current"
  %"add.4" = add i64 %"current_val.9", 24
  store i64 %"add.4", i64* %"data_addr"
  %"data_addr_val" = load i64, i64* %"data_addr"
  %".76" = inttoptr i64 %"data_addr_val" to i8*
  ret i8* %".76"
if.else:
  %"current_val.8" = load i64, i64* %"current"
  %".72" = trunc i64 0 to i8
  call void @"set_block_free"(i64 %"current_val.8", i8 %".72")
  br label %"if.merge.6"
}

define void @"free"(i8* %"p_val")
{
entry:
  %"p_val.1" = alloca i8*
  store i8* %"p_val", i8** %"p_val.1"
  %"p_val_val" = load i8*, i8** %"p_val.1"
  %".4" = ptrtoint i8* %"p_val_val" to i64
  %"eq" = icmp eq i64 %".4", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  ret void
if.merge:
  %"p_val_val.1" = load i8*, i8** %"p_val.1"
  %".7" = ptrtoint i8* %"p_val_val.1" to i64
  %"sub" = sub i64 %".7", 24
  %"block_addr" = alloca i64
  store i64 %"sub", i64* %"block_addr"
  %"block_addr_val" = load i64, i64* %"block_addr"
  %".9" = trunc i64 1 to i8
  call void @"set_block_free"(i64 %"block_addr_val", i8 %".9")
  %"heap_head_storage" = alloca i64
  store i64 2093056, i64* %"heap_head_storage"
  %"heap_head_storage_val" = load i64, i64* %"heap_head_storage"
  %".12" = inttoptr i64 %"heap_head_storage_val" to i64*
  %"p_head" = alloca i64*
  store i64* %".12", i64** %"p_head"
  %"p_head_val" = load i64*, i64** %"p_head"
  %".14" = load i64, i64* %"p_head_val"
  %"current" = alloca i64
  store i64 %".14", i64* %"current"
  %".16" = trunc i64 0 to i8
  %"c_free" = alloca i8
  store i8 %".16", i8* %"c_free"
  %".18" = inttoptr i64 0 to i8*
  %"next_ptr" = alloca i8*
  store i8* %".18", i8** %"next_ptr"
  %"next_addr" = alloca i64
  store i64 0, i64* %"next_addr"
  %".21" = trunc i64 0 to i8
  %"advanced" = alloca i8
  store i8 %".21", i8* %"advanced"
  %".23" = trunc i64 0 to i8
  %"next_free" = alloca i8
  store i8 %".23", i8* %"next_free"
  %"c_size" = alloca i64
  store i64 0, i64* %"c_size"
  %"next_size" = alloca i64
  store i64 0, i64* %"next_size"
  %"merged_size" = alloca i64
  store i64 0, i64* %"merged_size"
  %".28" = inttoptr i64 0 to i8*
  %"next_next" = alloca i8*
  store i8* %".28", i8** %"next_next"
  br label %"while.cond"
while.cond:
  %"current_val" = load i64, i64* %"current"
  %"neq" = icmp ne i64 %"current_val", 0
  br i1 %"neq", label %"while.body", label %"while.end"
while.body:
  %"current_val.1" = load i64, i64* %"current"
  %".32" = call i8 @"get_block_free"(i64 %"current_val.1")
  store i8 %".32", i8* %"c_free"
  %"current_val.2" = load i64, i64* %"current"
  %".34" = call i8* @"get_block_next"(i64 %"current_val.2")
  store i8* %".34", i8** %"next_ptr"
  %"next_ptr_val" = load i8*, i8** %"next_ptr"
  %".36" = ptrtoint i8* %"next_ptr_val" to i64
  store i64 %".36", i64* %"next_addr"
  %".38" = trunc i64 0 to i8
  store i8 %".38", i8* %"advanced"
  %"c_free_val" = load i8, i8* %"c_free"
  %".40" = trunc i64 1 to i8
  %"eq.1" = icmp eq i8 %"c_free_val", %".40"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
while.end:
  ret void
if.then.1:
  %"next_addr_val" = load i64, i64* %"next_addr"
  %"neq.1" = icmp ne i64 %"next_addr_val", 0
  br i1 %"neq.1", label %"if.then.2", label %"if.merge.2"
if.merge.1:
  %"advanced_val" = load i8, i8* %"advanced"
  %".61" = trunc i64 0 to i8
  %"eq.3" = icmp eq i8 %"advanced_val", %".61"
  br i1 %"eq.3", label %"if.then.4", label %"if.merge.4"
if.then.2:
  %"next_addr_val.1" = load i64, i64* %"next_addr"
  %".43" = call i8 @"get_block_free"(i64 %"next_addr_val.1")
  store i8 %".43", i8* %"next_free"
  %"next_free_val" = load i8, i8* %"next_free"
  %".45" = trunc i64 1 to i8
  %"eq.2" = icmp eq i8 %"next_free_val", %".45"
  br i1 %"eq.2", label %"if.then.3", label %"if.merge.3"
if.merge.2:
  br label %"if.merge.1"
if.then.3:
  %"current_val.3" = load i64, i64* %"current"
  %".47" = call i64 @"get_block_size"(i64 %"current_val.3")
  store i64 %".47", i64* %"c_size"
  %"next_addr_val.2" = load i64, i64* %"next_addr"
  %".49" = call i64 @"get_block_size"(i64 %"next_addr_val.2")
  store i64 %".49", i64* %"next_size"
  %"c_size_val" = load i64, i64* %"c_size"
  %"add" = add i64 %"c_size_val", 24
  %"next_size_val" = load i64, i64* %"next_size"
  %"add.1" = add i64 %"add", %"next_size_val"
  store i64 %"add.1", i64* %"merged_size"
  %"current_val.4" = load i64, i64* %"current"
  %"merged_size_val" = load i64, i64* %"merged_size"
  call void @"set_block_size"(i64 %"current_val.4", i64 %"merged_size_val")
  %"next_addr_val.3" = load i64, i64* %"next_addr"
  %".53" = call i8* @"get_block_next"(i64 %"next_addr_val.3")
  store i8* %".53", i8** %"next_next"
  %"current_val.5" = load i64, i64* %"current"
  %"next_next_val" = load i8*, i8** %"next_next"
  call void @"set_block_next"(i64 %"current_val.5", i8* %"next_next_val")
  %".56" = trunc i64 1 to i8
  store i8 %".56", i8* %"advanced"
  br label %"if.merge.3"
if.merge.3:
  br label %"if.merge.2"
if.then.4:
  %"current_val.6" = load i64, i64* %"current"
  %".63" = call i8* @"get_block_next"(i64 %"current_val.6")
  %".64" = ptrtoint i8* %".63" to i64
  store i64 %".64", i64* %"current"
  br label %"if.merge.4"
if.merge.4:
  br label %"while.cond"
}
