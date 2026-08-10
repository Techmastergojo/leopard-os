; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8* @"malloc"(i64 %".1")

declare void @"free"(i8* %".1")

define i64 @"get_current_task_idx"()
{
entry:
  %".2" = inttoptr i64 4198144 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_current_task_idx"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4198144 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_count"()
{
entry:
  %".2" = inttoptr i64 4198152 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_task_count"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4198152 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_addr"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"base" = alloca i64
  store i64 4198160, i64* %"base"
  %"idx_val" = load i64, i64* %"idx.1"
  %"mul" = mul i64 %"idx_val", 48
  %"offset" = alloca i64
  store i64 %"mul", i64* %"offset"
  %"base_val" = load i64, i64* %"base"
  %"offset_val" = load i64, i64* %"offset"
  %"add" = add i64 %"base_val", %"offset_val"
  %"res" = alloca i64
  store i64 %"add", i64* %"res"
  %"res_val" = load i64, i64* %"res"
  ret i64 %"res_val"
}

define i64 @"get_task_id"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"addr" = alloca i64
  store i64 %".4", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_id"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"addr" = alloca i64
  store i64 %".6", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_state"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".4", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_state"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".6", 8
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_rsp"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".4", 16
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_rsp"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".6", 16
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_cr3"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".4", 24
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_cr3"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".6", 24
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_cap"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".4", 32
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_cap"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".6", 32
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_task_stack"(i64 %"idx")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".4" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".4", 40
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".6" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".6", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".8" = load i64, i64* %"p_val"
  ret i64 %".8"
}

define void @"set_task_stack"(i64 %"idx", i64 %"val")
{
entry:
  %"idx.1" = alloca i64
  store i64 %"idx", i64* %"idx.1"
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %"idx_val" = load i64, i64* %"idx.1"
  %".6" = call i64 @"get_task_addr"(i64 %"idx_val")
  %"add" = add i64 %".6", 40
  %"addr" = alloca i64
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".8" = inttoptr i64 %"addr_val" to i64*
  %"p" = alloca i64*
  store i64* %".8", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

declare void @"switch_context"(i8* %".1", i64 %".2", i64 %".3")

declare i64 @"get_cr3"()

define void @"init_scheduler"()
{
entry:
  call void @"set_current_task_idx"(i64 0)
  call void @"set_task_count"(i64 1)
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 16
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  call void @"set_task_state"(i64 %"i_val.1", i64 0)
  %"i_val.2" = load i64, i64* %"i"
  %"add" = add i64 %"i_val.2", 1
  store i64 %"add", i64* %"i"
  br label %"while.cond"
while.end:
  call void @"set_task_id"(i64 0, i64 0)
  call void @"set_task_state"(i64 0, i64 2)
  call void @"set_task_cap"(i64 0, i64 15)
  %".13" = call i64 @"get_cr3"()
  %"cr3_val" = alloca i64
  store i64 %".13", i64* %"cr3_val"
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  call void @"set_task_cr3"(i64 0, i64 %"cr3_val_val")
  ret void
}

define i64 @"create_task"(i8* %"entry.1", i64 %"cr3", i64 %"cap")
{
entry:
  %"entry.2" = alloca i8*
  store i8* %"entry.1", i8** %"entry.2"
  %"cr3.1" = alloca i64
  store i64 %"cr3", i64* %"cr3.1"
  %"cap.1" = alloca i64
  store i64 %"cap", i64* %"cap.1"
  %"idx" = alloca i64
  store i64 1, i64* %"idx"
  %"sub" = sub i64 0, 1
  %"found_idx" = alloca i64
  store i64 %"sub", i64* %"found_idx"
  br label %"while.cond"
while.cond:
  %"idx_val" = load i64, i64* %"idx"
  %"lt" = icmp slt i64 %"idx_val", 16
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"idx_val.1" = load i64, i64* %"idx"
  %".12" = call i64 @"get_task_state"(i64 %"idx_val.1")
  %"task_st" = alloca i64
  store i64 %".12", i64* %"task_st"
  %"task_st_val" = load i64, i64* %"task_st"
  %"eq" = icmp eq i64 %"task_st_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %"found_idx_val" = load i64, i64* %"found_idx"
  %"sub.1" = sub i64 0, 1
  %"eq.1" = icmp eq i64 %"found_idx_val", %"sub.1"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then:
  %"idx_val.2" = load i64, i64* %"idx"
  store i64 %"idx_val.2", i64* %"found_idx"
  store i64 16, i64* %"idx"
  br label %"if.merge"
if.merge:
  %"idx_val.3" = load i64, i64* %"idx"
  %"add" = add i64 %"idx_val.3", 1
  store i64 %"add", i64* %"idx"
  br label %"while.cond"
if.then.1:
  %"sub.2" = sub i64 0, 1
  ret i64 %"sub.2"
if.merge.1:
  %".22" = call i8* @"malloc"(i64 4096)
  %"stack_base" = alloca i8*
  store i8* %".22", i8** %"stack_base"
  %"stack_base_val" = load i8*, i8** %"stack_base"
  %".24" = ptrtoint i8* %"stack_base_val" to i64
  %"eq.2" = icmp eq i64 %".24", 0
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %"sub.3" = sub i64 0, 1
  ret i64 %"sub.3"
if.merge.2:
  %"stack_base_val.1" = load i8*, i8** %"stack_base"
  %".27" = ptrtoint i8* %"stack_base_val.1" to i64
  %"stack_base_int" = alloca i64
  store i64 %".27", i64* %"stack_base_int"
  %"stack_base_int_val" = load i64, i64* %"stack_base_int"
  %"add.1" = add i64 %"stack_base_int_val", 4096
  %"stack_top" = alloca i64
  store i64 %"add.1", i64* %"stack_top"
  %"stack_top_val" = load i64, i64* %"stack_top"
  %"sub.4" = sub i64 %"stack_top_val", 8
  %"entry_addr" = alloca i64
  store i64 %"sub.4", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".31" = inttoptr i64 %"entry_addr_val" to i64*
  %"p_entry" = alloca i64*
  store i64* %".31", i64** %"p_entry"
  %"entry_val" = load i8*, i8** %"entry.2"
  %".33" = ptrtoint i8* %"entry_val" to i64
  %"p_entry_val" = load i64*, i64** %"p_entry"
  store i64 %".33", i64* %"p_entry_val"
  %"r" = alloca i64
  store i64 2, i64* %"r"
  br label %"while.cond.1"
while.cond.1:
  %"r_val" = load i64, i64* %"r"
  %"lt.1" = icmp slt i64 %"r_val", 17
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"stack_top_val.1" = load i64, i64* %"stack_top"
  %"r_val.1" = load i64, i64* %"r"
  %"mul" = mul i64 %"r_val.1", 8
  %"sub.5" = sub i64 %"stack_top_val.1", %"mul"
  %"reg_addr" = alloca i64
  store i64 %"sub.5", i64* %"reg_addr"
  %"reg_addr_val" = load i64, i64* %"reg_addr"
  %".39" = inttoptr i64 %"reg_addr_val" to i64*
  %"p_reg" = alloca i64*
  store i64* %".39", i64** %"p_reg"
  %"p_reg_val" = load i64*, i64** %"p_reg"
  store i64 0, i64* %"p_reg_val"
  %"r_val.2" = load i64, i64* %"r"
  %"add.2" = add i64 %"r_val.2", 1
  store i64 %"add.2", i64* %"r"
  br label %"while.cond.1"
while.end.1:
  %"stack_top_val.2" = load i64, i64* %"stack_top"
  %"sub.6" = sub i64 %"stack_top_val.2", 128
  %"task_rsp" = alloca i64
  store i64 %"sub.6", i64* %"task_rsp"
  %"found_idx_val.1" = load i64, i64* %"found_idx"
  %"found_idx_val.2" = load i64, i64* %"found_idx"
  call void @"set_task_id"(i64 %"found_idx_val.1", i64 %"found_idx_val.2")
  %"found_idx_val.3" = load i64, i64* %"found_idx"
  call void @"set_task_state"(i64 %"found_idx_val.3", i64 1)
  %"found_idx_val.4" = load i64, i64* %"found_idx"
  %"task_rsp_val" = load i64, i64* %"task_rsp"
  call void @"set_task_rsp"(i64 %"found_idx_val.4", i64 %"task_rsp_val")
  %"found_idx_val.5" = load i64, i64* %"found_idx"
  %"cr3_val" = load i64, i64* %"cr3.1"
  call void @"set_task_cr3"(i64 %"found_idx_val.5", i64 %"cr3_val")
  %"found_idx_val.6" = load i64, i64* %"found_idx"
  %"cap_val" = load i64, i64* %"cap.1"
  call void @"set_task_cap"(i64 %"found_idx_val.6", i64 %"cap_val")
  %"found_idx_val.7" = load i64, i64* %"found_idx"
  %"stack_base_int_val.1" = load i64, i64* %"stack_base_int"
  call void @"set_task_stack"(i64 %"found_idx_val.7", i64 %"stack_base_int_val.1")
  %".51" = call i64 @"get_task_count"()
  %"current_count" = alloca i64
  store i64 %".51", i64* %"current_count"
  %"current_count_val" = load i64, i64* %"current_count"
  %"add.3" = add i64 %"current_count_val", 1
  call void @"set_task_count"(i64 %"add.3")
  %"found_idx_val.8" = load i64, i64* %"found_idx"
  ret i64 %"found_idx_val.8"
}

define void @"yield_task"()
{
entry:
  %".2" = call i64 @"get_current_task_idx"()
  %"current_idx" = alloca i64
  store i64 %".2", i64* %"current_idx"
  %"current_idx_val" = load i64, i64* %"current_idx"
  %"next_idx" = alloca i64
  store i64 %"current_idx_val", i64* %"next_idx"
  %"found" = alloca i64
  store i64 0, i64* %"found"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"temp_next" = alloca i64
  store i64 0, i64* %"temp_next"
  %"task_st" = alloca i64
  store i64 0, i64* %"task_st"
  %"current_rsp_addr" = alloca i64
  store i64 0, i64* %"current_rsp_addr"
  %"next_rsp_val" = alloca i64
  store i64 0, i64* %"next_rsp_val"
  %"next_cr3_val" = alloca i64
  store i64 0, i64* %"next_cr3_val"
  %"current_state" = alloca i64
  store i64 0, i64* %"current_state"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 16
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"next_idx_val" = load i64, i64* %"next_idx"
  %"add" = add i64 %"next_idx_val", 1
  store i64 %"add", i64* %"temp_next"
  %"temp_next_val" = load i64, i64* %"temp_next"
  %"and" = and i64 %"temp_next_val", 15
  store i64 %"and", i64* %"next_idx"
  %"next_idx_val.1" = load i64, i64* %"next_idx"
  %".17" = call i64 @"get_task_state"(i64 %"next_idx_val.1")
  store i64 %".17", i64* %"task_st"
  %"task_st_val" = load i64, i64* %"task_st"
  %"eq" = icmp eq i64 %"task_st_val", 1
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %"found_val" = load i64, i64* %"found"
  %"eq.1" = icmp eq i64 %"found_val", 1
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then:
  store i64 1, i64* %"found"
  store i64 16, i64* %"i"
  br label %"if.merge"
if.merge:
  %"i_val.1" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.1", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
if.then.1:
  %"current_idx_val.1" = load i64, i64* %"current_idx"
  %".26" = call i64 @"get_task_state"(i64 %"current_idx_val.1")
  store i64 %".26", i64* %"current_state"
  %"current_state_val" = load i64, i64* %"current_state"
  %"eq.2" = icmp eq i64 %"current_state_val", 2
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
if.merge.1:
  ret void
if.then.2:
  %"current_idx_val.2" = load i64, i64* %"current_idx"
  call void @"set_task_state"(i64 %"current_idx_val.2", i64 1)
  br label %"if.merge.2"
if.merge.2:
  %"next_idx_val.2" = load i64, i64* %"next_idx"
  call void @"set_task_state"(i64 %"next_idx_val.2", i64 2)
  %"next_idx_val.3" = load i64, i64* %"next_idx"
  call void @"set_current_task_idx"(i64 %"next_idx_val.3")
  %"current_idx_val.3" = load i64, i64* %"current_idx"
  %".33" = call i64 @"get_task_addr"(i64 %"current_idx_val.3")
  %"add.2" = add i64 %".33", 16
  store i64 %"add.2", i64* %"current_rsp_addr"
  %"next_idx_val.4" = load i64, i64* %"next_idx"
  %".35" = call i64 @"get_task_rsp"(i64 %"next_idx_val.4")
  store i64 %".35", i64* %"next_rsp_val"
  %"next_idx_val.5" = load i64, i64* %"next_idx"
  %".37" = call i64 @"get_task_cr3"(i64 %"next_idx_val.5")
  store i64 %".37", i64* %"next_cr3_val"
  %"current_rsp_addr_val" = load i64, i64* %"current_rsp_addr"
  %".39" = inttoptr i64 %"current_rsp_addr_val" to i8*
  %"next_rsp_val_val" = load i64, i64* %"next_rsp_val"
  %"next_cr3_val_val" = load i64, i64* %"next_cr3_val"
  call void @"switch_context"(i8* %".39", i64 %"next_rsp_val_val", i64 %"next_cr3_val_val")
  br label %"if.merge.1"
}
