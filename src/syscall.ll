; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"get_current_task_idx"()

declare i64 @"get_task_cap"(i64 %".1")

declare void @"set_task_state"(i64 %".1", i64 %".2")

declare void @"yield_task"()

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

define i64 @"syscall_handler"(i64 %"num", i64 %"arg1", i64 %"arg2")
{
entry:
  %"num.1" = alloca i64
  store i64 %"num", i64* %"num.1"
  %"arg1.1" = alloca i64
  store i64 %"arg1", i64* %"arg1.1"
  %"arg2.1" = alloca i64
  store i64 %"arg2", i64* %"arg2.1"
  %".8" = call i64 @"get_current_task_idx"()
  %"idx" = alloca i64
  store i64 %".8", i64* %"idx"
  %"idx_val" = load i64, i64* %"idx"
  %".10" = call i64 @"get_task_cap"(i64 %"idx_val")
  %"cap" = alloca i64
  store i64 %".10", i64* %"cap"
  %"num_val" = load i64, i64* %"num.1"
  %"eq" = icmp eq i64 %"num_val", 1
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"cap_val" = load i64, i64* %"cap"
  %"and" = and i64 %"cap_val", 1
  %"cap_write" = alloca i64
  store i64 %"and", i64* %"cap_write"
  %"cap_write_val" = load i64, i64* %"cap_write"
  %"neq" = icmp ne i64 %"cap_write_val", 1
  br i1 %"neq", label %"if.then.1", label %"if.merge.1"
if.merge:
  %"num_val.1" = load i64, i64* %"num.1"
  %"eq.1" = icmp eq i64 %"num_val.1", 2
  br i1 %"eq.1", label %"if.then.2", label %"if.merge.2"
if.then.1:
  %".15" = bitcast [64 x i8]* @".str.0" to i8*
  %".16" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 15, i8* %".15", i8 %".16")
  %"idx_val.1" = load i64, i64* %"idx"
  call void @"set_task_state"(i64 %"idx_val.1", i64 0)
  call void @"yield_task"()
  %"sub" = sub i64 0, 1
  ret i64 %"sub"
if.merge.1:
  %"arg1_val" = load i64, i64* %"arg1.1"
  %".21" = inttoptr i64 %"arg1_val" to i8*
  %"s_ptr" = alloca i8*
  store i8* %".21", i8** %"s_ptr"
  %"s_ptr_val" = load i8*, i8** %"s_ptr"
  %".23" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 14, i8* %"s_ptr_val", i8 %".23")
  ret i64 1
if.then.2:
  call void @"yield_task"()
  ret i64 0
if.merge.2:
  %"num_val.2" = load i64, i64* %"num.1"
  %"eq.2" = icmp eq i64 %"num_val.2", 3
  br i1 %"eq.2", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"idx_val.2" = load i64, i64* %"idx"
  call void @"set_task_state"(i64 %"idx_val.2", i64 0)
  call void @"yield_task"()
  ret i64 0
if.merge.3:
  %"sub.1" = sub i64 0, 2
  ret i64 %"sub.1"
}

@".str.0" = internal constant [64 x i8] c"Security Violation: Task attempted sys_print without CAP_WRITE!\00"