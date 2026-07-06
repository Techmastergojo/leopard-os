; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare void @"clear_screen"(i8 %".1")

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

declare void @"init_idt"()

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
  call void @"print_string"(i64 2, i64 8, i8* %".8", i8 %".9")
  %".11" = bitcast [15 x i8]* @".str.1" to i8*
  %".12" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 9, i8* %".11", i8 %".12")
  call void asm sideeffect "cli", ""()
  call void asm sideeffect "hlt", ""()
  unreachable
}

@".str.0" = internal constant [39 x i8] c"KERNEL PANIC!!! Exception Intercepted!\00"
@".str.1" = internal constant [15 x i8] c"System halted.\00"
define void @"kernel_main"()
{
entry:
  %".2" = trunc i64 7 to i8
  call void @"clear_screen"(i8 %".2")
  %".4" = bitcast [31 x i8]* @".str.2" to i8*
  %".5" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 2, i8* %".4", i8 %".5")
  %".7" = bitcast [36 x i8]* @".str.3" to i8*
  %".8" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 3, i8* %".7", i8 %".8")
  %".10" = bitcast [39 x i8]* @".str.4" to i8*
  %".11" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 4, i8* %".10", i8 %".11")
  call void @"init_idt"()
  %".14" = bitcast [33 x i8]* @".str.5" to i8*
  %".15" = trunc i64 10 to i8
  call void @"print_string"(i64 2, i64 5, i8* %".14", i8 %".15")
  %".17" = bitcast [48 x i8]* @".str.6" to i8*
  %".18" = trunc i64 14 to i8
  call void @"print_string"(i64 2, i64 6, i8* %".17", i8 %".18")
  %".20" = trunc i64 10 to i32
  %"a" = alloca i32
  store i32 %".20", i32* %"a"
  %".22" = trunc i64 0 to i32
  %"b" = alloca i32
  store i32 %".22", i32* %"b"
  %"a_val" = load i32, i32* %"a"
  %"b_val" = load i32, i32* %"b"
  %"div" = sdiv i32 %"a_val", %"b_val"
  %"c" = alloca i32
  store i32 %"div", i32* %"c"
  %".25" = bitcast [59 x i8]* @".str.7" to i8*
  %".26" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 7, i8* %".25", i8 %".26")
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

@".str.2" = internal constant [31 x i8] c"LeopardOS v1.0.0 is booting...\00"
@".str.3" = internal constant [36 x i8] c"Language: OS-Lang freestanding core\00"
@".str.4" = internal constant [39 x i8] c"Status: Base initialized successfully!\00"
@".str.5" = internal constant [33 x i8] c"Status: IDT loaded successfully!\00"
@".str.6" = internal constant [48 x i8] c"Testing exception: triggering Divide-by-Zero...\00"
@".str.7" = internal constant [59 x i8] c"Error: Divide-by-Zero test failed (reached post-division)!\00"