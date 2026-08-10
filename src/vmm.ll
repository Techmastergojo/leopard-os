; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i8* @"alloc_page"()

declare void @"free_page"(i8* %".1")

define void @"zero_page"(i8* %"page_ptr")
{
entry:
  %"page_ptr.1" = alloca i8*
  store i8* %"page_ptr", i8** %"page_ptr.1"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"offset" = alloca i64
  store i64 0, i64* %"offset"
  %"addr" = alloca i64
  store i64 0, i64* %"addr"
  %".7" = inttoptr i64 0 to i64*
  %"p_entry" = alloca i64*
  store i64* %".7", i64** %"p_entry"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 512
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.1", 8
  store i64 %"mul", i64* %"offset"
  %"page_ptr_val" = load i8*, i8** %"page_ptr.1"
  %".12" = ptrtoint i8* %"page_ptr_val" to i64
  %"offset_val" = load i64, i64* %"offset"
  %"add" = add i64 %".12", %"offset_val"
  store i64 %"add", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".14" = inttoptr i64 %"addr_val" to i64*
  store i64* %".14", i64** %"p_entry"
  %"p_entry_val" = load i64*, i64** %"p_entry"
  store i64 0, i64* %"p_entry_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.2", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
while.end:
  ret void
}

define void @"map_page"(i8* %"pml4_addr", i64 %"virt_addr", i64 %"phys_addr", i64 %"flags")
{
entry:
  %"pml4_addr.1" = alloca i8*
  store i8* %"pml4_addr", i8** %"pml4_addr.1"
  %"virt_addr.1" = alloca i64
  store i64 %"virt_addr", i64* %"virt_addr.1"
  %"phys_addr.1" = alloca i64
  store i64 %"phys_addr", i64* %"phys_addr.1"
  %"flags.1" = alloca i64
  store i64 %"flags", i64* %"flags.1"
  %"virt_addr_val" = load i64, i64* %"virt_addr.1"
  %"shr" = ashr i64 %"virt_addr_val", 39
  %"temp_pml4" = alloca i64
  store i64 %"shr", i64* %"temp_pml4"
  %"temp_pml4_val" = load i64, i64* %"temp_pml4"
  %"and" = and i64 %"temp_pml4_val", 511
  %"pml4_idx" = alloca i64
  store i64 %"and", i64* %"pml4_idx"
  %"virt_addr_val.1" = load i64, i64* %"virt_addr.1"
  %"shr.1" = ashr i64 %"virt_addr_val.1", 30
  %"temp_pdpt" = alloca i64
  store i64 %"shr.1", i64* %"temp_pdpt"
  %"temp_pdpt_val" = load i64, i64* %"temp_pdpt"
  %"and.1" = and i64 %"temp_pdpt_val", 511
  %"pdpt_idx" = alloca i64
  store i64 %"and.1", i64* %"pdpt_idx"
  %"virt_addr_val.2" = load i64, i64* %"virt_addr.1"
  %"shr.2" = ashr i64 %"virt_addr_val.2", 21
  %"temp_pd" = alloca i64
  store i64 %"shr.2", i64* %"temp_pd"
  %"temp_pd_val" = load i64, i64* %"temp_pd"
  %"and.2" = and i64 %"temp_pd_val", 511
  %"pd_idx" = alloca i64
  store i64 %"and.2", i64* %"pd_idx"
  %"virt_addr_val.3" = load i64, i64* %"virt_addr.1"
  %"shr.3" = ashr i64 %"virt_addr_val.3", 12
  %"temp_pt" = alloca i64
  store i64 %"shr.3", i64* %"temp_pt"
  %"temp_pt_val" = load i64, i64* %"temp_pt"
  %"and.3" = and i64 %"temp_pt_val", 511
  %"pt_idx" = alloca i64
  store i64 %"and.3", i64* %"pt_idx"
  %"pml4_idx_val" = load i64, i64* %"pml4_idx"
  %"mul" = mul i64 %"pml4_idx_val", 8
  %"pml4_entry_offset" = alloca i64
  store i64 %"mul", i64* %"pml4_entry_offset"
  %"pml4_addr_val" = load i8*, i8** %"pml4_addr.1"
  %".19" = ptrtoint i8* %"pml4_addr_val" to i64
  %"pml4_entry_offset_val" = load i64, i64* %"pml4_entry_offset"
  %"add" = add i64 %".19", %"pml4_entry_offset_val"
  %"pml4_entry_addr" = alloca i64
  store i64 %"add", i64* %"pml4_entry_addr"
  %"pml4_entry_addr_val" = load i64, i64* %"pml4_entry_addr"
  %".21" = inttoptr i64 %"pml4_entry_addr_val" to i64*
  %"pml4_entry_ptr" = alloca i64*
  store i64* %".21", i64** %"pml4_entry_ptr"
  %"pml4_entry_ptr_val" = load i64*, i64** %"pml4_entry_ptr"
  %".23" = load i64, i64* %"pml4_entry_ptr_val"
  %"pml4_entry" = alloca i64
  store i64 %".23", i64* %"pml4_entry"
  %"pdpt_addr" = alloca i64
  store i64 0, i64* %"pdpt_addr"
  %"pml4_entry_val" = load i64, i64* %"pml4_entry"
  %"and.4" = and i64 %"pml4_entry_val", 1
  %"pml4_present" = alloca i64
  store i64 %"and.4", i64* %"pml4_present"
  %"pml4_present_val" = load i64, i64* %"pml4_present"
  %"eq" = icmp eq i64 %"pml4_present_val", 0
  br i1 %"eq", label %"if.then", label %"if.else"
if.then:
  %".28" = call i8* @"alloc_page"()
  %"new_page" = alloca i8*
  store i8* %".28", i8** %"new_page"
  %"new_page_val" = load i8*, i8** %"new_page"
  call void @"zero_page"(i8* %"new_page_val")
  %"new_page_val.1" = load i8*, i8** %"new_page"
  %".31" = ptrtoint i8* %"new_page_val.1" to i64
  %"new_page_int" = alloca i64
  store i64 %".31", i64* %"new_page_int"
  %"new_page_int_val" = load i64, i64* %"new_page_int"
  %"or" = or i64 %"new_page_int_val", 3
  %"entry_val" = alloca i64
  store i64 %"or", i64* %"entry_val"
  %"entry_val_val" = load i64, i64* %"entry_val"
  %"pml4_entry_ptr_val.1" = load i64*, i64** %"pml4_entry_ptr"
  store i64 %"entry_val_val", i64* %"pml4_entry_ptr_val.1"
  %"new_page_int_val.1" = load i64, i64* %"new_page_int"
  store i64 %"new_page_int_val.1", i64* %"pdpt_addr"
  br label %"if.merge"
if.merge:
  %"pdpt_idx_val" = load i64, i64* %"pdpt_idx"
  %"mul.1" = mul i64 %"pdpt_idx_val", 8
  %"pdpt_entry_offset" = alloca i64
  store i64 %"mul.1", i64* %"pdpt_entry_offset"
  %"pdpt_addr_val" = load i64, i64* %"pdpt_addr"
  %"pdpt_entry_offset_val" = load i64, i64* %"pdpt_entry_offset"
  %"add.1" = add i64 %"pdpt_addr_val", %"pdpt_entry_offset_val"
  %"pdpt_entry_addr" = alloca i64
  store i64 %"add.1", i64* %"pdpt_entry_addr"
  %"pdpt_entry_addr_val" = load i64, i64* %"pdpt_entry_addr"
  %".42" = inttoptr i64 %"pdpt_entry_addr_val" to i64*
  %"pdpt_entry_ptr" = alloca i64*
  store i64* %".42", i64** %"pdpt_entry_ptr"
  %"pdpt_entry_ptr_val" = load i64*, i64** %"pdpt_entry_ptr"
  %".44" = load i64, i64* %"pdpt_entry_ptr_val"
  %"pdpt_entry" = alloca i64
  store i64 %".44", i64* %"pdpt_entry"
  %"pd_addr" = alloca i64
  store i64 0, i64* %"pd_addr"
  %"pdpt_entry_val" = load i64, i64* %"pdpt_entry"
  %"and.5" = and i64 %"pdpt_entry_val", 1
  %"pdpt_present" = alloca i64
  store i64 %"and.5", i64* %"pdpt_present"
  %"pdpt_present_val" = load i64, i64* %"pdpt_present"
  %"eq.1" = icmp eq i64 %"pdpt_present_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.else.1"
if.else:
  %"pml4_entry_val.1" = load i64, i64* %"pml4_entry"
  %"shr.4" = ashr i64 %"pml4_entry_val.1", 12
  %"temp_pdpt_phys" = alloca i64
  store i64 %"shr.4", i64* %"temp_pdpt_phys"
  %"temp_pdpt_phys_val" = load i64, i64* %"temp_pdpt_phys"
  %"shl" = shl i64 %"temp_pdpt_phys_val", 12
  store i64 %"shl", i64* %"pdpt_addr"
  br label %"if.merge"
if.then.1:
  %".49" = call i8* @"alloc_page"()
  %"new_page.1" = alloca i8*
  store i8* %".49", i8** %"new_page.1"
  %"new_page_val.2" = load i8*, i8** %"new_page.1"
  call void @"zero_page"(i8* %"new_page_val.2")
  %"new_page_val.3" = load i8*, i8** %"new_page.1"
  %".52" = ptrtoint i8* %"new_page_val.3" to i64
  %"new_page_int.1" = alloca i64
  store i64 %".52", i64* %"new_page_int.1"
  %"new_page_int_val.2" = load i64, i64* %"new_page_int.1"
  %"or.1" = or i64 %"new_page_int_val.2", 3
  %"entry_val.1" = alloca i64
  store i64 %"or.1", i64* %"entry_val.1"
  %"entry_val_val.1" = load i64, i64* %"entry_val.1"
  %"pdpt_entry_ptr_val.1" = load i64*, i64** %"pdpt_entry_ptr"
  store i64 %"entry_val_val.1", i64* %"pdpt_entry_ptr_val.1"
  %"new_page_int_val.3" = load i64, i64* %"new_page_int.1"
  store i64 %"new_page_int_val.3", i64* %"pd_addr"
  br label %"if.merge.1"
if.merge.1:
  %"pd_idx_val" = load i64, i64* %"pd_idx"
  %"mul.2" = mul i64 %"pd_idx_val", 8
  %"pd_entry_offset" = alloca i64
  store i64 %"mul.2", i64* %"pd_entry_offset"
  %"pd_addr_val" = load i64, i64* %"pd_addr"
  %"pd_entry_offset_val" = load i64, i64* %"pd_entry_offset"
  %"add.2" = add i64 %"pd_addr_val", %"pd_entry_offset_val"
  %"pd_entry_addr" = alloca i64
  store i64 %"add.2", i64* %"pd_entry_addr"
  %"pd_entry_addr_val" = load i64, i64* %"pd_entry_addr"
  %".63" = inttoptr i64 %"pd_entry_addr_val" to i64*
  %"pd_entry_ptr" = alloca i64*
  store i64* %".63", i64** %"pd_entry_ptr"
  %"pd_entry_ptr_val" = load i64*, i64** %"pd_entry_ptr"
  %".65" = load i64, i64* %"pd_entry_ptr_val"
  %"pd_entry" = alloca i64
  store i64 %".65", i64* %"pd_entry"
  %"pt_addr" = alloca i64
  store i64 0, i64* %"pt_addr"
  %"pd_entry_val" = load i64, i64* %"pd_entry"
  %"and.6" = and i64 %"pd_entry_val", 1
  %"pd_present" = alloca i64
  store i64 %"and.6", i64* %"pd_present"
  %"pd_present_val" = load i64, i64* %"pd_present"
  %"eq.2" = icmp eq i64 %"pd_present_val", 0
  br i1 %"eq.2", label %"if.then.2", label %"if.else.2"
if.else.1:
  %"pdpt_entry_val.1" = load i64, i64* %"pdpt_entry"
  %"shr.5" = ashr i64 %"pdpt_entry_val.1", 12
  %"temp_pd_phys" = alloca i64
  store i64 %"shr.5", i64* %"temp_pd_phys"
  %"temp_pd_phys_val" = load i64, i64* %"temp_pd_phys"
  %"shl.1" = shl i64 %"temp_pd_phys_val", 12
  store i64 %"shl.1", i64* %"pd_addr"
  br label %"if.merge.1"
if.then.2:
  %".70" = call i8* @"alloc_page"()
  %"new_page.2" = alloca i8*
  store i8* %".70", i8** %"new_page.2"
  %"new_page_val.4" = load i8*, i8** %"new_page.2"
  call void @"zero_page"(i8* %"new_page_val.4")
  %"new_page_val.5" = load i8*, i8** %"new_page.2"
  %".73" = ptrtoint i8* %"new_page_val.5" to i64
  %"new_page_int.2" = alloca i64
  store i64 %".73", i64* %"new_page_int.2"
  %"new_page_int_val.4" = load i64, i64* %"new_page_int.2"
  %"or.2" = or i64 %"new_page_int_val.4", 3
  %"entry_val.2" = alloca i64
  store i64 %"or.2", i64* %"entry_val.2"
  %"entry_val_val.2" = load i64, i64* %"entry_val.2"
  %"pd_entry_ptr_val.1" = load i64*, i64** %"pd_entry_ptr"
  store i64 %"entry_val_val.2", i64* %"pd_entry_ptr_val.1"
  %"new_page_int_val.5" = load i64, i64* %"new_page_int.2"
  store i64 %"new_page_int_val.5", i64* %"pt_addr"
  br label %"if.merge.2"
if.merge.2:
  %"pt_idx_val" = load i64, i64* %"pt_idx"
  %"mul.3" = mul i64 %"pt_idx_val", 8
  %"pt_entry_offset" = alloca i64
  store i64 %"mul.3", i64* %"pt_entry_offset"
  %"pt_addr_val" = load i64, i64* %"pt_addr"
  %"pt_entry_offset_val" = load i64, i64* %"pt_entry_offset"
  %"add.3" = add i64 %"pt_addr_val", %"pt_entry_offset_val"
  %"pt_entry_addr" = alloca i64
  store i64 %"add.3", i64* %"pt_entry_addr"
  %"pt_entry_addr_val" = load i64, i64* %"pt_entry_addr"
  %".84" = inttoptr i64 %"pt_entry_addr_val" to i64*
  %"pt_entry_ptr" = alloca i64*
  store i64* %".84", i64** %"pt_entry_ptr"
  %"phys_addr_val" = load i64, i64* %"phys_addr.1"
  %"flags_val" = load i64, i64* %"flags.1"
  %"or.3" = or i64 %"phys_addr_val", %"flags_val"
  %"entry_val.3" = alloca i64
  store i64 %"or.3", i64* %"entry_val.3"
  %"entry_val_val.3" = load i64, i64* %"entry_val.3"
  %"pt_entry_ptr_val" = load i64*, i64** %"pt_entry_ptr"
  store i64 %"entry_val_val.3", i64* %"pt_entry_ptr_val"
  %"virt_addr_val.4" = load i64, i64* %"virt_addr.1"
  call void asm sideeffect "invlpg ($0)", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 %"virt_addr_val.4")
  ret void
if.else.2:
  %"pd_entry_val.1" = load i64, i64* %"pd_entry"
  %"shr.6" = ashr i64 %"pd_entry_val.1", 12
  %"temp_pt_phys" = alloca i64
  store i64 %"shr.6", i64* %"temp_pt_phys"
  %"temp_pt_phys_val" = load i64, i64* %"temp_pt_phys"
  %"shl.2" = shl i64 %"temp_pt_phys_val", 12
  store i64 %"shl.2", i64* %"pt_addr"
  br label %"if.merge.2"
}

define void @"unmap_page"(i8* %"pml4_addr", i64 %"virt_addr")
{
entry:
  %"pml4_addr.1" = alloca i8*
  store i8* %"pml4_addr", i8** %"pml4_addr.1"
  %"virt_addr.1" = alloca i64
  store i64 %"virt_addr", i64* %"virt_addr.1"
  %"virt_addr_val" = load i64, i64* %"virt_addr.1"
  %"shr" = ashr i64 %"virt_addr_val", 39
  %"temp_pml4" = alloca i64
  store i64 %"shr", i64* %"temp_pml4"
  %"temp_pml4_val" = load i64, i64* %"temp_pml4"
  %"and" = and i64 %"temp_pml4_val", 511
  %"pml4_idx" = alloca i64
  store i64 %"and", i64* %"pml4_idx"
  %"virt_addr_val.1" = load i64, i64* %"virt_addr.1"
  %"shr.1" = ashr i64 %"virt_addr_val.1", 30
  %"temp_pdpt" = alloca i64
  store i64 %"shr.1", i64* %"temp_pdpt"
  %"temp_pdpt_val" = load i64, i64* %"temp_pdpt"
  %"and.1" = and i64 %"temp_pdpt_val", 511
  %"pdpt_idx" = alloca i64
  store i64 %"and.1", i64* %"pdpt_idx"
  %"virt_addr_val.2" = load i64, i64* %"virt_addr.1"
  %"shr.2" = ashr i64 %"virt_addr_val.2", 21
  %"temp_pd" = alloca i64
  store i64 %"shr.2", i64* %"temp_pd"
  %"temp_pd_val" = load i64, i64* %"temp_pd"
  %"and.2" = and i64 %"temp_pd_val", 511
  %"pd_idx" = alloca i64
  store i64 %"and.2", i64* %"pd_idx"
  %"virt_addr_val.3" = load i64, i64* %"virt_addr.1"
  %"shr.3" = ashr i64 %"virt_addr_val.3", 12
  %"temp_pt" = alloca i64
  store i64 %"shr.3", i64* %"temp_pt"
  %"temp_pt_val" = load i64, i64* %"temp_pt"
  %"and.3" = and i64 %"temp_pt_val", 511
  %"pt_idx" = alloca i64
  store i64 %"and.3", i64* %"pt_idx"
  %"pml4_idx_val" = load i64, i64* %"pml4_idx"
  %"mul" = mul i64 %"pml4_idx_val", 8
  %"pml4_entry_offset" = alloca i64
  store i64 %"mul", i64* %"pml4_entry_offset"
  %"pml4_addr_val" = load i8*, i8** %"pml4_addr.1"
  %".15" = ptrtoint i8* %"pml4_addr_val" to i64
  %"pml4_entry_offset_val" = load i64, i64* %"pml4_entry_offset"
  %"add" = add i64 %".15", %"pml4_entry_offset_val"
  %"pml4_entry_addr" = alloca i64
  store i64 %"add", i64* %"pml4_entry_addr"
  %"pml4_entry_addr_val" = load i64, i64* %"pml4_entry_addr"
  %".17" = inttoptr i64 %"pml4_entry_addr_val" to i64*
  %"pml4_entry_ptr" = alloca i64*
  store i64* %".17", i64** %"pml4_entry_ptr"
  %"pml4_entry_ptr_val" = load i64*, i64** %"pml4_entry_ptr"
  %".19" = load i64, i64* %"pml4_entry_ptr_val"
  %"pml4_entry" = alloca i64
  store i64 %".19", i64* %"pml4_entry"
  %"pml4_entry_val" = load i64, i64* %"pml4_entry"
  %"and.4" = and i64 %"pml4_entry_val", 1
  %"pml4_present" = alloca i64
  store i64 %"and.4", i64* %"pml4_present"
  %"pml4_present_val" = load i64, i64* %"pml4_present"
  %"eq" = icmp eq i64 %"pml4_present_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  ret void
if.merge:
  %"pml4_entry_val.1" = load i64, i64* %"pml4_entry"
  %"shr.4" = ashr i64 %"pml4_entry_val.1", 12
  %"temp_pdpt_phys" = alloca i64
  store i64 %"shr.4", i64* %"temp_pdpt_phys"
  %"temp_pdpt_phys_val" = load i64, i64* %"temp_pdpt_phys"
  %"shl" = shl i64 %"temp_pdpt_phys_val", 12
  %"pdpt_addr" = alloca i64
  store i64 %"shl", i64* %"pdpt_addr"
  %"pdpt_idx_val" = load i64, i64* %"pdpt_idx"
  %"mul.1" = mul i64 %"pdpt_idx_val", 8
  %"pdpt_entry_offset" = alloca i64
  store i64 %"mul.1", i64* %"pdpt_entry_offset"
  %"pdpt_addr_val" = load i64, i64* %"pdpt_addr"
  %"pdpt_entry_offset_val" = load i64, i64* %"pdpt_entry_offset"
  %"add.1" = add i64 %"pdpt_addr_val", %"pdpt_entry_offset_val"
  %"pdpt_entry_addr" = alloca i64
  store i64 %"add.1", i64* %"pdpt_entry_addr"
  %"pdpt_entry_addr_val" = load i64, i64* %"pdpt_entry_addr"
  %".28" = inttoptr i64 %"pdpt_entry_addr_val" to i64*
  %"pdpt_entry_ptr" = alloca i64*
  store i64* %".28", i64** %"pdpt_entry_ptr"
  %"pdpt_entry_ptr_val" = load i64*, i64** %"pdpt_entry_ptr"
  %".30" = load i64, i64* %"pdpt_entry_ptr_val"
  %"pdpt_entry" = alloca i64
  store i64 %".30", i64* %"pdpt_entry"
  %"pdpt_entry_val" = load i64, i64* %"pdpt_entry"
  %"and.5" = and i64 %"pdpt_entry_val", 1
  %"pdpt_present" = alloca i64
  store i64 %"and.5", i64* %"pdpt_present"
  %"pdpt_present_val" = load i64, i64* %"pdpt_present"
  %"eq.1" = icmp eq i64 %"pdpt_present_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  ret void
if.merge.1:
  %"pdpt_entry_val.1" = load i64, i64* %"pdpt_entry"
  %"shr.5" = ashr i64 %"pdpt_entry_val.1", 12
  %"temp_pd_phys" = alloca i64
  store i64 %"shr.5", i64* %"temp_pd_phys"
  %"temp_pd_phys_val" = load i64, i64* %"temp_pd_phys"
  %"shl.1" = shl i64 %"temp_pd_phys_val", 12
  %"pd_addr" = alloca i64
  store i64 %"shl.1", i64* %"pd_addr"
  %"pd_idx_val" = load i64, i64* %"pd_idx"
  %"mul.2" = mul i64 %"pd_idx_val", 8
  %"pd_entry_offset" = alloca i64
  store i64 %"mul.2", i64* %"pd_entry_offset"
  %"pd_addr_val" = load i64, i64* %"pd_addr"
  %"pd_entry_offset_val" = load i64, i64* %"pd_entry_offset"
  %"add.2" = add i64 %"pd_addr_val", %"pd_entry_offset_val"
  %"pd_entry_addr" = alloca i64
  store i64 %"add.2", i64* %"pd_entry_addr"
  %"pd_entry_addr_val" = load i64, i64* %"pd_entry_addr"
  %".39" = inttoptr i64 %"pd_entry_addr_val" to i64*
  %"pd_entry_ptr" = alloca i64*
  store i64* %".39", i64** %"pd_entry_ptr"
  %"pd_entry_ptr_val" = load i64*, i64** %"pd_entry_ptr"
  %".41" = load i64, i64* %"pd_entry_ptr_val"
  %"pd_entry" = alloca i64
  store i64 %".41", i64* %"pd_entry"
  %"pd_entry_val" = load i64, i64* %"pd_entry"
  %"and.6" = and i64 %"pd_entry_val", 1
  %"pd_present" = alloca i64
  store i64 %"and.6", i64* %"pd_present"
  %"pd_present_val" = load i64, i64* %"pd_present"
  %"eq.2" = icmp eq i64 %"pd_present_val", 0
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
if.then.2:
  ret void
if.merge.2:
  %"pd_entry_val.1" = load i64, i64* %"pd_entry"
  %"shr.6" = ashr i64 %"pd_entry_val.1", 12
  %"temp_pt_phys" = alloca i64
  store i64 %"shr.6", i64* %"temp_pt_phys"
  %"temp_pt_phys_val" = load i64, i64* %"temp_pt_phys"
  %"shl.2" = shl i64 %"temp_pt_phys_val", 12
  %"pt_addr" = alloca i64
  store i64 %"shl.2", i64* %"pt_addr"
  %"pt_idx_val" = load i64, i64* %"pt_idx"
  %"mul.3" = mul i64 %"pt_idx_val", 8
  %"pt_entry_offset" = alloca i64
  store i64 %"mul.3", i64* %"pt_entry_offset"
  %"pt_addr_val" = load i64, i64* %"pt_addr"
  %"pt_entry_offset_val" = load i64, i64* %"pt_entry_offset"
  %"add.3" = add i64 %"pt_addr_val", %"pt_entry_offset_val"
  %"pt_entry_addr" = alloca i64
  store i64 %"add.3", i64* %"pt_entry_addr"
  %"pt_entry_addr_val" = load i64, i64* %"pt_entry_addr"
  %".50" = inttoptr i64 %"pt_entry_addr_val" to i64*
  %"pt_entry_ptr" = alloca i64*
  store i64* %".50", i64** %"pt_entry_ptr"
  %"pt_entry_ptr_val" = load i64*, i64** %"pt_entry_ptr"
  store i64 0, i64* %"pt_entry_ptr_val"
  %"virt_addr_val.4" = load i64, i64* %"virt_addr.1"
  call void asm sideeffect "invlpg ($0)", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 %"virt_addr_val.4")
  ret void
}

define void @"switch_pml4"(i8* %"pml4_addr")
{
entry:
  %"pml4_addr.1" = alloca i8*
  store i8* %"pml4_addr", i8** %"pml4_addr.1"
  %"pml4_addr_val" = load i8*, i8** %"pml4_addr.1"
  %".4" = ptrtoint i8* %"pml4_addr_val" to i64
  %"addr_val" = alloca i64
  store i64 %".4", i64* %"addr_val"
  %"addr_val_val" = load i64, i64* %"addr_val"
  call void asm sideeffect "mov $0, %cr3", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(i64 %"addr_val_val")
  ret void
}
