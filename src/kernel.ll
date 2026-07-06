; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare void @"clear_screen"(i8 %".1")

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

define void @"on_panic"(i8* %"file", i32 %"line", i8* %"reason") noreturn
{
entry:
  %"file.1" = alloca i8*
  store i8* %"file", i8** %"file.1"
  %"line.1" = alloca i32
  store i32 %"line", i32* %"line.1"
  %"reason.1" = alloca i8*
  store i8* %"reason", i8** %"reason.1"
  call void asm sideeffect "cli", ""()
  call void asm sideeffect "hlt", ""()
  unreachable
}

define void @"kernel_main"()
{
entry:
  %".2" = trunc i64 7 to i8
  call void @"clear_screen"(i8 %".2")
  %".4" = bitcast [31 x i8]* @".str.0" to i8*
  %".5" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".4", i8 %".5")
  %".7" = bitcast [36 x i8]* @".str.1" to i8*
  %".8" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".7", i8 %".8")
  %".10" = bitcast [30 x i8]* @".str.2" to i8*
  %".11" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".10", i8 %".11")
  %".13" = bitcast [39 x i8]* @".str.3" to i8*
  %".14" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".13", i8 %".14")
  br label %"while.cond"
while.cond:
  %"eq" = icmp eq i64 1, 1
  br i1 %"eq", label %"while.body", label %"while.end"
while.body:
  call void asm sideeffect "hlt", ""()
  br label %"while.cond"
while.end:
  ret void
}

@".str.0" = internal constant [31 x i8] c"LeopardOS v1.0.0 is booting...\00"
@".str.1" = internal constant [36 x i8] c"Language: OS-Lang freestanding core\00"
@".str.2" = internal constant [30 x i8] c"Base System: x86_64 Long Mode\00"
@".str.3" = internal constant [39 x i8] c"Status: Base initialized successfully!\00"