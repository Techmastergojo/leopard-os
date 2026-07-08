; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"get_cr3"()

declare i8* @"alloc_page"()

declare void @"map_page"(i8* %".1", i64 %".2", i64 %".3", i64 %".4")

declare i64 @"create_task"(i8* %".1", i64 %".2", i64 %".3")

declare void @"print_string"(i64 %".1", i64 %".2", i8* %".3", i8 %".4")

define i64 @"elf_load_and_spawn"(i8* %"elf_ptr", i64 %"size", i64 %"cap_token")
{
entry:
  %"elf_ptr.1" = alloca i8*
  store i8* %"elf_ptr", i8** %"elf_ptr.1"
  %"size.1" = alloca i64
  store i64 %"size", i64* %"size.1"
  %"cap_token.1" = alloca i64
  store i64 %"cap_token", i64* %"cap_token.1"
  %"magic" = alloca i64
  store i64 0, i64* %"magic"
  %"class_addr" = alloca i64
  store i64 0, i64* %"class_addr"
  %".10" = inttoptr i64 0 to i8*
  %"p_class" = alloca i8*
  store i8* %".10", i8** %"p_class"
  %".12" = trunc i64 0 to i8
  %"class_val" = alloca i8
  store i8 %".12", i8* %"class_val"
  %"entry_addr" = alloca i64
  store i64 0, i64* %"entry_addr"
  %".15" = inttoptr i64 0 to i64*
  %"p_entry" = alloca i64*
  store i64* %".15", i64** %"p_entry"
  %"entry_point" = alloca i64
  store i64 0, i64* %"entry_point"
  %"ph_off_addr" = alloca i64
  store i64 0, i64* %"ph_off_addr"
  %".19" = inttoptr i64 0 to i64*
  %"p_phoff" = alloca i64*
  store i64* %".19", i64** %"p_phoff"
  %"ph_offset" = alloca i64
  store i64 0, i64* %"ph_offset"
  %"ph_num_addr" = alloca i64
  store i64 0, i64* %"ph_num_addr"
  %".23" = inttoptr i64 0 to i16*
  %"p_phnum" = alloca i16*
  store i16* %".23", i16** %"p_phnum"
  %"ph_num" = alloca i64
  store i64 0, i64* %"ph_num"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"cr3_val" = alloca i64
  store i64 0, i64* %"cr3_val"
  %"ph_addr" = alloca i64
  store i64 0, i64* %"ph_addr"
  %"next_ph" = alloca i64
  store i64 0, i64* %"next_ph"
  %".30" = inttoptr i64 0 to i32*
  %"p_type" = alloca i32*
  store i32* %".30", i32** %"p_type"
  %"type_field" = alloca i64
  store i64 0, i64* %"type_field"
  %"offset_addr" = alloca i64
  store i64 0, i64* %"offset_addr"
  %".34" = inttoptr i64 0 to i64*
  %"p_offset" = alloca i64*
  store i64* %".34", i64** %"p_offset"
  %"offset" = alloca i64
  store i64 0, i64* %"offset"
  %"vaddr_addr" = alloca i64
  store i64 0, i64* %"vaddr_addr"
  %".38" = inttoptr i64 0 to i64*
  %"p_vaddr" = alloca i64*
  store i64* %".38", i64** %"p_vaddr"
  %"vaddr" = alloca i64
  store i64 0, i64* %"vaddr"
  %"filesz_addr" = alloca i64
  store i64 0, i64* %"filesz_addr"
  %".42" = inttoptr i64 0 to i64*
  %"p_filesz" = alloca i64*
  store i64* %".42", i64** %"p_filesz"
  %"filesz" = alloca i64
  store i64 0, i64* %"filesz"
  %"memsz_addr" = alloca i64
  store i64 0, i64* %"memsz_addr"
  %".46" = inttoptr i64 0 to i64*
  %"p_memsz" = alloca i64*
  store i64* %".46", i64** %"p_memsz"
  %"memsz" = alloca i64
  store i64 0, i64* %"memsz"
  %"mem_align" = alloca i64
  store i64 0, i64* %"mem_align"
  %"num_pages" = alloca i64
  store i64 0, i64* %"num_pages"
  %"page_idx" = alloca i64
  store i64 0, i64* %"page_idx"
  %".52" = inttoptr i64 0 to i8*
  %"phys_page" = alloca i8*
  store i8* %".52", i8** %"phys_page"
  %"phys_addr" = alloca i64
  store i64 0, i64* %"phys_addr"
  %"cur_vaddr" = alloca i64
  store i64 0, i64* %"cur_vaddr"
  %"cur_file_offset" = alloca i64
  store i64 0, i64* %"cur_file_offset"
  %"copy_len" = alloca i64
  store i64 0, i64* %"copy_len"
  %"k" = alloca i64
  store i64 0, i64* %"k"
  %"src_byte_addr" = alloca i64
  store i64 0, i64* %"src_byte_addr"
  %"src_page_addr" = alloca i64
  store i64 0, i64* %"src_page_addr"
  %"final_src" = alloca i64
  store i64 0, i64* %"final_src"
  %".62" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".62", i8** %"p_src"
  %"dest_page_addr" = alloca i64
  store i64 0, i64* %"dest_page_addr"
  %".65" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".65", i8** %"p_dest"
  %"z" = alloca i64
  store i64 0, i64* %"z"
  %"dest_page_addr2" = alloca i64
  store i64 0, i64* %"dest_page_addr2"
  %".69" = inttoptr i64 0 to i8*
  %"p_dest2" = alloca i8*
  store i8* %".69", i8** %"p_dest2"
  %"task_id" = alloca i64
  store i64 0, i64* %"task_id"
  %"elf_ptr_val" = load i8*, i8** %"elf_ptr.1"
  %".72" = bitcast i8* %"elf_ptr_val" to i32*
  %"p_magic" = alloca i32*
  store i32* %".72", i32** %"p_magic"
  %"p_magic_val" = load i32*, i32** %"p_magic"
  %".74" = load i32, i32* %"p_magic_val"
  %".75" = zext i32 %".74" to i64
  store i64 %".75", i64* %"magic"
  %"magic_val" = load i64, i64* %"magic"
  %"neq" = icmp ne i64 %"magic_val", 1179403647
  br i1 %"neq", label %"if.then", label %"if.merge"
if.then:
  %".78" = bitcast [33 x i8]* @".str.0" to i8*
  %".79" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".78", i8 %".79")
  %"sub" = sub i64 0, 1
  ret i64 %"sub"
if.merge:
  %"elf_ptr_val.1" = load i8*, i8** %"elf_ptr.1"
  %".82" = ptrtoint i8* %"elf_ptr_val.1" to i64
  %"add" = add i64 %".82", 4
  store i64 %"add", i64* %"class_addr"
  %"class_addr_val" = load i64, i64* %"class_addr"
  %".84" = inttoptr i64 %"class_addr_val" to i8*
  store i8* %".84", i8** %"p_class"
  %"p_class_val" = load i8*, i8** %"p_class"
  %".86" = load i8, i8* %"p_class_val"
  store i8 %".86", i8* %"class_val"
  %"class_val_val" = load i8, i8* %"class_val"
  %".88" = trunc i64 2 to i8
  %"neq.1" = icmp ne i8 %"class_val_val", %".88"
  br i1 %"neq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %".90" = bitcast [32 x i8]* @".str.1" to i8*
  %".91" = trunc i64 12 to i8
  call void @"print_string"(i64 2, i64 13, i8* %".90", i8 %".91")
  %"sub.1" = sub i64 0, 2
  ret i64 %"sub.1"
if.merge.1:
  %"elf_ptr_val.2" = load i8*, i8** %"elf_ptr.1"
  %".94" = ptrtoint i8* %"elf_ptr_val.2" to i64
  %"add.1" = add i64 %".94", 24
  store i64 %"add.1", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".96" = inttoptr i64 %"entry_addr_val" to i64*
  store i64* %".96", i64** %"p_entry"
  %"p_entry_val" = load i64*, i64** %"p_entry"
  %".98" = load i64, i64* %"p_entry_val"
  store i64 %".98", i64* %"entry_point"
  %"elf_ptr_val.3" = load i8*, i8** %"elf_ptr.1"
  %".100" = ptrtoint i8* %"elf_ptr_val.3" to i64
  %"add.2" = add i64 %".100", 32
  store i64 %"add.2", i64* %"ph_off_addr"
  %"ph_off_addr_val" = load i64, i64* %"ph_off_addr"
  %".102" = inttoptr i64 %"ph_off_addr_val" to i64*
  store i64* %".102", i64** %"p_phoff"
  %"p_phoff_val" = load i64*, i64** %"p_phoff"
  %".104" = load i64, i64* %"p_phoff_val"
  store i64 %".104", i64* %"ph_offset"
  %"elf_ptr_val.4" = load i8*, i8** %"elf_ptr.1"
  %".106" = ptrtoint i8* %"elf_ptr_val.4" to i64
  %"add.3" = add i64 %".106", 56
  store i64 %"add.3", i64* %"ph_num_addr"
  %"ph_num_addr_val" = load i64, i64* %"ph_num_addr"
  %".108" = inttoptr i64 %"ph_num_addr_val" to i16*
  store i16* %".108", i16** %"p_phnum"
  %"p_phnum_val" = load i16*, i16** %"p_phnum"
  %".110" = load i16, i16* %"p_phnum_val"
  %".111" = zext i16 %".110" to i64
  store i64 %".111", i64* %"ph_num"
  %".113" = call i64 @"get_cr3"()
  store i64 %".113", i64* %"cr3_val"
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"ph_num_val" = load i64, i64* %"ph_num"
  %"lt" = icmp slt i64 %"i_val", %"ph_num_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"elf_ptr_val.5" = load i8*, i8** %"elf_ptr.1"
  %".118" = ptrtoint i8* %"elf_ptr_val.5" to i64
  %"ph_offset_val" = load i64, i64* %"ph_offset"
  %"add.4" = add i64 %".118", %"ph_offset_val"
  store i64 %"add.4", i64* %"ph_addr"
  %"ph_addr_val" = load i64, i64* %"ph_addr"
  %"i_val.1" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.1", 56
  %"add.5" = add i64 %"ph_addr_val", %"mul"
  store i64 %"add.5", i64* %"next_ph"
  %"next_ph_val" = load i64, i64* %"next_ph"
  %".121" = inttoptr i64 %"next_ph_val" to i32*
  store i32* %".121", i32** %"p_type"
  %"p_type_val" = load i32*, i32** %"p_type"
  %".123" = load i32, i32* %"p_type_val"
  %".124" = zext i32 %".123" to i64
  store i64 %".124", i64* %"type_field"
  %"type_field_val" = load i64, i64* %"type_field"
  %"eq" = icmp eq i64 %"type_field_val", 1
  br i1 %"eq", label %"if.then.2", label %"if.merge.2"
while.end:
  %"entry_point_val" = load i64, i64* %"entry_point"
  %".198" = inttoptr i64 %"entry_point_val" to i8*
  %"cr3_val_val.1" = load i64, i64* %"cr3_val"
  %"cap_token_val" = load i64, i64* %"cap_token.1"
  %".199" = call i64 @"create_task"(i8* %".198", i64 %"cr3_val_val.1", i64 %"cap_token_val")
  store i64 %".199", i64* %"task_id"
  %"task_id_val" = load i64, i64* %"task_id"
  ret i64 %"task_id_val"
if.then.2:
  %"next_ph_val.1" = load i64, i64* %"next_ph"
  %"add.6" = add i64 %"next_ph_val.1", 8
  store i64 %"add.6", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".128" = inttoptr i64 %"offset_addr_val" to i64*
  store i64* %".128", i64** %"p_offset"
  %"p_offset_val" = load i64*, i64** %"p_offset"
  %".130" = load i64, i64* %"p_offset_val"
  store i64 %".130", i64* %"offset"
  %"next_ph_val.2" = load i64, i64* %"next_ph"
  %"add.7" = add i64 %"next_ph_val.2", 16
  store i64 %"add.7", i64* %"vaddr_addr"
  %"vaddr_addr_val" = load i64, i64* %"vaddr_addr"
  %".133" = inttoptr i64 %"vaddr_addr_val" to i64*
  store i64* %".133", i64** %"p_vaddr"
  %"p_vaddr_val" = load i64*, i64** %"p_vaddr"
  %".135" = load i64, i64* %"p_vaddr_val"
  store i64 %".135", i64* %"vaddr"
  %"next_ph_val.3" = load i64, i64* %"next_ph"
  %"add.8" = add i64 %"next_ph_val.3", 32
  store i64 %"add.8", i64* %"filesz_addr"
  %"filesz_addr_val" = load i64, i64* %"filesz_addr"
  %".138" = inttoptr i64 %"filesz_addr_val" to i64*
  store i64* %".138", i64** %"p_filesz"
  %"p_filesz_val" = load i64*, i64** %"p_filesz"
  %".140" = load i64, i64* %"p_filesz_val"
  store i64 %".140", i64* %"filesz"
  %"next_ph_val.4" = load i64, i64* %"next_ph"
  %"add.9" = add i64 %"next_ph_val.4", 40
  store i64 %"add.9", i64* %"memsz_addr"
  %"memsz_addr_val" = load i64, i64* %"memsz_addr"
  %".143" = inttoptr i64 %"memsz_addr_val" to i64*
  store i64* %".143", i64** %"p_memsz"
  %"p_memsz_val" = load i64*, i64** %"p_memsz"
  %".145" = load i64, i64* %"p_memsz_val"
  store i64 %".145", i64* %"memsz"
  %"memsz_val" = load i64, i64* %"memsz"
  %"add.10" = add i64 %"memsz_val", 4095
  store i64 %"add.10", i64* %"mem_align"
  %"mem_align_val" = load i64, i64* %"mem_align"
  %"div" = sdiv i64 %"mem_align_val", 4096
  store i64 %"div", i64* %"num_pages"
  store i64 0, i64* %"page_idx"
  br label %"while.cond.1"
if.merge.2:
  %"i_val.2" = load i64, i64* %"i"
  %"add.20" = add i64 %"i_val.2", 1
  store i64 %"add.20", i64* %"i"
  br label %"while.cond"
while.cond.1:
  %"page_idx_val" = load i64, i64* %"page_idx"
  %"num_pages_val" = load i64, i64* %"num_pages"
  %"lt.1" = icmp slt i64 %"page_idx_val", %"num_pages_val"
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %".152" = call i8* @"alloc_page"()
  store i8* %".152", i8** %"phys_page"
  %"phys_page_val" = load i8*, i8** %"phys_page"
  %".154" = ptrtoint i8* %"phys_page_val" to i64
  store i64 %".154", i64* %"phys_addr"
  %"vaddr_val" = load i64, i64* %"vaddr"
  %"page_idx_val.1" = load i64, i64* %"page_idx"
  %"mul.1" = mul i64 %"page_idx_val.1", 4096
  %"add.11" = add i64 %"vaddr_val", %"mul.1"
  store i64 %"add.11", i64* %"cur_vaddr"
  %"cr3_val_val" = load i64, i64* %"cr3_val"
  %".157" = inttoptr i64 %"cr3_val_val" to i8*
  %"cur_vaddr_val" = load i64, i64* %"cur_vaddr"
  %"phys_addr_val" = load i64, i64* %"phys_addr"
  call void @"map_page"(i8* %".157", i64 %"cur_vaddr_val", i64 %"phys_addr_val", i64 7)
  %"page_idx_val.2" = load i64, i64* %"page_idx"
  %"mul.2" = mul i64 %"page_idx_val.2", 4096
  store i64 %"mul.2", i64* %"cur_file_offset"
  store i64 0, i64* %"copy_len"
  %"cur_file_offset_val" = load i64, i64* %"cur_file_offset"
  %"filesz_val" = load i64, i64* %"filesz"
  %"lt.2" = icmp slt i64 %"cur_file_offset_val", %"filesz_val"
  br i1 %"lt.2", label %"if.then.3", label %"if.merge.3"
while.end.1:
  br label %"if.merge.2"
if.then.3:
  %"filesz_val.1" = load i64, i64* %"filesz"
  %"cur_file_offset_val.1" = load i64, i64* %"cur_file_offset"
  %"sub.2" = sub i64 %"filesz_val.1", %"cur_file_offset_val.1"
  store i64 %"sub.2", i64* %"copy_len"
  %"copy_len_val" = load i64, i64* %"copy_len"
  %"gt" = icmp sgt i64 %"copy_len_val", 4096
  br i1 %"gt", label %"if.then.4", label %"if.merge.4"
if.merge.3:
  store i64 0, i64* %"k"
  br label %"while.cond.2"
if.then.4:
  store i64 4096, i64* %"copy_len"
  br label %"if.merge.4"
if.merge.4:
  br label %"if.merge.3"
while.cond.2:
  %"k_val" = load i64, i64* %"k"
  %"copy_len_val.1" = load i64, i64* %"copy_len"
  %"lt.3" = icmp slt i64 %"k_val", %"copy_len_val.1"
  br i1 %"lt.3", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"elf_ptr_val.6" = load i8*, i8** %"elf_ptr.1"
  %".170" = ptrtoint i8* %"elf_ptr_val.6" to i64
  %"offset_val" = load i64, i64* %"offset"
  %"add.12" = add i64 %".170", %"offset_val"
  store i64 %"add.12", i64* %"src_byte_addr"
  %"src_byte_addr_val" = load i64, i64* %"src_byte_addr"
  %"cur_file_offset_val.2" = load i64, i64* %"cur_file_offset"
  %"add.13" = add i64 %"src_byte_addr_val", %"cur_file_offset_val.2"
  store i64 %"add.13", i64* %"src_page_addr"
  %"src_page_addr_val" = load i64, i64* %"src_page_addr"
  %"k_val.1" = load i64, i64* %"k"
  %"add.14" = add i64 %"src_page_addr_val", %"k_val.1"
  store i64 %"add.14", i64* %"final_src"
  %"final_src_val" = load i64, i64* %"final_src"
  %".174" = inttoptr i64 %"final_src_val" to i8*
  store i8* %".174", i8** %"p_src"
  %"phys_addr_val.1" = load i64, i64* %"phys_addr"
  %"k_val.2" = load i64, i64* %"k"
  %"add.15" = add i64 %"phys_addr_val.1", %"k_val.2"
  store i64 %"add.15", i64* %"dest_page_addr"
  %"dest_page_addr_val" = load i64, i64* %"dest_page_addr"
  %".177" = inttoptr i64 %"dest_page_addr_val" to i8*
  store i8* %".177", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".179" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".179", i8* %"p_dest_val"
  %"k_val.3" = load i64, i64* %"k"
  %"add.16" = add i64 %"k_val.3", 1
  store i64 %"add.16", i64* %"k"
  br label %"while.cond.2"
while.end.2:
  %"copy_len_val.2" = load i64, i64* %"copy_len"
  store i64 %"copy_len_val.2", i64* %"z"
  br label %"while.cond.3"
while.cond.3:
  %"z_val" = load i64, i64* %"z"
  %"lt.4" = icmp slt i64 %"z_val", 4096
  br i1 %"lt.4", label %"while.body.3", label %"while.end.3"
while.body.3:
  %"phys_addr_val.2" = load i64, i64* %"phys_addr"
  %"z_val.1" = load i64, i64* %"z"
  %"add.17" = add i64 %"phys_addr_val.2", %"z_val.1"
  store i64 %"add.17", i64* %"dest_page_addr2"
  %"dest_page_addr2_val" = load i64, i64* %"dest_page_addr2"
  %".187" = inttoptr i64 %"dest_page_addr2_val" to i8*
  store i8* %".187", i8** %"p_dest2"
  %".189" = trunc i64 0 to i8
  %"p_dest2_val" = load i8*, i8** %"p_dest2"
  store i8 %".189", i8* %"p_dest2_val"
  %"z_val.2" = load i64, i64* %"z"
  %"add.18" = add i64 %"z_val.2", 1
  store i64 %"add.18", i64* %"z"
  br label %"while.cond.3"
while.end.3:
  %"page_idx_val.3" = load i64, i64* %"page_idx"
  %"add.19" = add i64 %"page_idx_val.3", 1
  store i64 %"add.19", i64* %"page_idx"
  br label %"while.cond.1"
}

@".str.0" = internal constant [33 x i8] c"ELF Error: Invalid magic number!\00"
@".str.1" = internal constant [32 x i8] c"ELF Error: Not a 64-bit binary!\00"