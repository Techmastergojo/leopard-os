; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"get_task_cr3"(i64 %".1")

declare i64 @"get_task_cap"(i64 %".1")

declare i64 @"get_task_state"(i64 %".1")

declare void @"map_page"(i8* %".1", i64 %".2", i64 %".3", i64 %".4")

declare void @"unmap_page"(i8* %".1", i64 %".2")

define i64 @"get_phys_addr"(i8* %"pml4_addr", i64 %"virt_addr")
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
  ret i64 0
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
  ret i64 0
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
  ret i64 0
if.merge.2:
  %"pd_entry_val.1" = load i64, i64* %"pd_entry"
  %"and.7" = and i64 %"pd_entry_val.1", 128
  %"pd_ps" = alloca i64
  store i64 %"and.7", i64* %"pd_ps"
  %"pd_ps_val" = load i64, i64* %"pd_ps"
  %"neq" = icmp ne i64 %"pd_ps_val", 0
  br i1 %"neq", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"pd_entry_val.2" = load i64, i64* %"pd_entry"
  %"shr.6" = ashr i64 %"pd_entry_val.2", 21
  %"temp_phys" = alloca i64
  store i64 %"shr.6", i64* %"temp_phys"
  %"temp_phys_val" = load i64, i64* %"temp_phys"
  %"shl.2" = shl i64 %"temp_phys_val", 21
  %"phys_base" = alloca i64
  store i64 %"shl.2", i64* %"phys_base"
  %"virt_addr_val.4" = load i64, i64* %"virt_addr.1"
  %"and.8" = and i64 %"virt_addr_val.4", 2097151
  %"offset" = alloca i64
  store i64 %"and.8", i64* %"offset"
  %"phys_base_val" = load i64, i64* %"phys_base"
  %"offset_val" = load i64, i64* %"offset"
  %"add.3" = add i64 %"phys_base_val", %"offset_val"
  ret i64 %"add.3"
if.merge.3:
  %"pd_entry_val.3" = load i64, i64* %"pd_entry"
  %"shr.7" = ashr i64 %"pd_entry_val.3", 12
  %"temp_pt_phys" = alloca i64
  store i64 %"shr.7", i64* %"temp_pt_phys"
  %"temp_pt_phys_val" = load i64, i64* %"temp_pt_phys"
  %"shl.3" = shl i64 %"temp_pt_phys_val", 12
  %"pt_addr" = alloca i64
  store i64 %"shl.3", i64* %"pt_addr"
  %"pt_idx_val" = load i64, i64* %"pt_idx"
  %"mul.3" = mul i64 %"pt_idx_val", 8
  %"pt_entry_offset" = alloca i64
  store i64 %"mul.3", i64* %"pt_entry_offset"
  %"pt_addr_val" = load i64, i64* %"pt_addr"
  %"pt_entry_offset_val" = load i64, i64* %"pt_entry_offset"
  %"add.4" = add i64 %"pt_addr_val", %"pt_entry_offset_val"
  %"pt_entry_addr" = alloca i64
  store i64 %"add.4", i64* %"pt_entry_addr"
  %"pt_entry_addr_val" = load i64, i64* %"pt_entry_addr"
  %".56" = inttoptr i64 %"pt_entry_addr_val" to i64*
  %"pt_entry_ptr" = alloca i64*
  store i64* %".56", i64** %"pt_entry_ptr"
  %"pt_entry_ptr_val" = load i64*, i64** %"pt_entry_ptr"
  %".58" = load i64, i64* %"pt_entry_ptr_val"
  %"pt_entry" = alloca i64
  store i64 %".58", i64* %"pt_entry"
  %"pt_entry_val" = load i64, i64* %"pt_entry"
  %"and.9" = and i64 %"pt_entry_val", 1
  %"pt_present" = alloca i64
  store i64 %"and.9", i64* %"pt_present"
  %"pt_present_val" = load i64, i64* %"pt_present"
  %"eq.3" = icmp eq i64 %"pt_present_val", 0
  br i1 %"eq.3", label %"if.then.4", label %"if.merge.4"
if.then.4:
  ret i64 0
if.merge.4:
  %"pt_entry_val.1" = load i64, i64* %"pt_entry"
  %"shr.8" = ashr i64 %"pt_entry_val.1", 12
  %"temp_phys.1" = alloca i64
  store i64 %"shr.8", i64* %"temp_phys.1"
  %"temp_phys_val.1" = load i64, i64* %"temp_phys.1"
  %"shl.4" = shl i64 %"temp_phys_val.1", 12
  %"phys_base.1" = alloca i64
  store i64 %"shl.4", i64* %"phys_base.1"
  %"virt_addr_val.5" = load i64, i64* %"virt_addr.1"
  %"and.10" = and i64 %"virt_addr_val.5", 4095
  %"offset.1" = alloca i64
  store i64 %"and.10", i64* %"offset.1"
  %"phys_base_val.1" = load i64, i64* %"phys_base.1"
  %"offset_val.1" = load i64, i64* %"offset.1"
  %"add.5" = add i64 %"phys_base_val.1", %"offset_val.1"
  ret i64 %"add.5"
}

define i64 @"ipc_send_small"(i64 %"sender_id", i64 %"receiver_id", i8* %"src_buf", i8* %"dest_buf", i64 %"size")
{
entry:
  %"sender_id.1" = alloca i64
  store i64 %"sender_id", i64* %"sender_id.1"
  %"receiver_id.1" = alloca i64
  store i64 %"receiver_id", i64* %"receiver_id.1"
  %"src_buf.1" = alloca i8*
  store i8* %"src_buf", i8** %"src_buf.1"
  %"dest_buf.1" = alloca i8*
  store i8* %"dest_buf", i8** %"dest_buf.1"
  %"size.1" = alloca i64
  store i64 %"size", i64* %"size.1"
  %"sender_id_val" = load i64, i64* %"sender_id.1"
  %".12" = call i64 @"get_task_cap"(i64 %"sender_id_val")
  %"cap" = alloca i64
  store i64 %".12", i64* %"cap"
  %"cap_val" = load i64, i64* %"cap"
  %"and" = and i64 %"cap_val", 4
  %"has_ipc_cap" = alloca i64
  store i64 %"and", i64* %"has_ipc_cap"
  %"has_ipc_cap_val" = load i64, i64* %"has_ipc_cap"
  %"eq" = icmp eq i64 %"has_ipc_cap_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 1
  ret i64 %"sub"
if.merge:
  %"receiver_id_val" = load i64, i64* %"receiver_id.1"
  %".17" = call i64 @"get_task_state"(i64 %"receiver_id_val")
  %"task_st" = alloca i64
  store i64 %".17", i64* %"task_st"
  %"task_st_val" = load i64, i64* %"task_st"
  %"eq.1" = icmp eq i64 %"task_st_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.1" = sub i64 0, 2
  ret i64 %"sub.1"
if.merge.1:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"src_addr" = alloca i64
  store i64 0, i64* %"src_addr"
  %".23" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".23", i8** %"p_src"
  %".25" = trunc i64 0 to i8
  %"b" = alloca i8
  store i8 %".25", i8* %"b"
  %"dest_addr" = alloca i64
  store i64 0, i64* %"dest_addr"
  %".28" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".28", i8** %"p_dest"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"size_val" = load i64, i64* %"size.1"
  %"lt" = icmp slt i64 %"i_val", %"size_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_buf_val" = load i8*, i8** %"src_buf.1"
  %".32" = ptrtoint i8* %"src_buf_val" to i64
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %".32", %"i_val.1"
  store i64 %"add", i64* %"src_addr"
  %"src_addr_val" = load i64, i64* %"src_addr"
  %".34" = inttoptr i64 %"src_addr_val" to i8*
  store i8* %".34", i8** %"p_src"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".36" = load i8, i8* %"p_src_val"
  store i8 %".36", i8* %"b"
  %"dest_buf_val" = load i8*, i8** %"dest_buf.1"
  %".38" = ptrtoint i8* %"dest_buf_val" to i64
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %".38", %"i_val.2"
  store i64 %"add.1", i64* %"dest_addr"
  %"dest_addr_val" = load i64, i64* %"dest_addr"
  %".40" = inttoptr i64 %"dest_addr_val" to i8*
  store i8* %".40", i8** %"p_dest"
  %"b_val" = load i8, i8* %"b"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %"b_val", i8* %"p_dest_val"
  %"i_val.3" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.3", 1
  store i64 %"add.2", i64* %"i"
  br label %"while.cond"
while.end:
  %"size_val.1" = load i64, i64* %"size.1"
  ret i64 %"size_val.1"
}

define i64 @"ipc_transfer_page"(i64 %"sender_id", i64 %"receiver_id", i64 %"src_virt", i64 %"dest_virt")
{
entry:
  %"sender_id.1" = alloca i64
  store i64 %"sender_id", i64* %"sender_id.1"
  %"receiver_id.1" = alloca i64
  store i64 %"receiver_id", i64* %"receiver_id.1"
  %"src_virt.1" = alloca i64
  store i64 %"src_virt", i64* %"src_virt.1"
  %"dest_virt.1" = alloca i64
  store i64 %"dest_virt", i64* %"dest_virt.1"
  %"sender_id_val" = load i64, i64* %"sender_id.1"
  %".10" = call i64 @"get_task_cap"(i64 %"sender_id_val")
  %"cap" = alloca i64
  store i64 %".10", i64* %"cap"
  %"cap_val" = load i64, i64* %"cap"
  %"and" = and i64 %"cap_val", 4
  %"has_ipc_cap" = alloca i64
  store i64 %"and", i64* %"has_ipc_cap"
  %"has_ipc_cap_val" = load i64, i64* %"has_ipc_cap"
  %"eq" = icmp eq i64 %"has_ipc_cap_val", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 1
  ret i64 %"sub"
if.merge:
  %"receiver_id_val" = load i64, i64* %"receiver_id.1"
  %".15" = call i64 @"get_task_state"(i64 %"receiver_id_val")
  %"task_st" = alloca i64
  store i64 %".15", i64* %"task_st"
  %"task_st_val" = load i64, i64* %"task_st"
  %"eq.1" = icmp eq i64 %"task_st_val", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.1" = sub i64 0, 2
  ret i64 %"sub.1"
if.merge.1:
  %"src_virt_val" = load i64, i64* %"src_virt.1"
  %"and.1" = and i64 %"src_virt_val", 4095
  %"src_align" = alloca i64
  store i64 %"and.1", i64* %"src_align"
  %"dest_virt_val" = load i64, i64* %"dest_virt.1"
  %"and.2" = and i64 %"dest_virt_val", 4095
  %"dest_align" = alloca i64
  store i64 %"and.2", i64* %"dest_align"
  %"src_align_val" = load i64, i64* %"src_align"
  %"neq" = icmp ne i64 %"src_align_val", 0
  br i1 %"neq", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %"sub.2" = sub i64 0, 3
  ret i64 %"sub.2"
if.merge.2:
  %"dest_align_val" = load i64, i64* %"dest_align"
  %"neq.1" = icmp ne i64 %"dest_align_val", 0
  br i1 %"neq.1", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"sub.3" = sub i64 0, 3
  ret i64 %"sub.3"
if.merge.3:
  %"sender_id_val.1" = load i64, i64* %"sender_id.1"
  %".25" = call i64 @"get_task_cr3"(i64 %"sender_id_val.1")
  %"sender_cr3" = alloca i64
  store i64 %".25", i64* %"sender_cr3"
  %"receiver_id_val.1" = load i64, i64* %"receiver_id.1"
  %".27" = call i64 @"get_task_cr3"(i64 %"receiver_id_val.1")
  %"receiver_cr3" = alloca i64
  store i64 %".27", i64* %"receiver_cr3"
  %"sender_cr3_val" = load i64, i64* %"sender_cr3"
  %".29" = inttoptr i64 %"sender_cr3_val" to i8*
  %"src_virt_val.1" = load i64, i64* %"src_virt.1"
  %".30" = call i64 @"get_phys_addr"(i8* %".29", i64 %"src_virt_val.1")
  %"phys_addr" = alloca i64
  store i64 %".30", i64* %"phys_addr"
  %"phys_addr_val" = load i64, i64* %"phys_addr"
  %"eq.2" = icmp eq i64 %"phys_addr_val", 0
  br i1 %"eq.2", label %"if.then.4", label %"if.merge.4"
if.then.4:
  %"sub.4" = sub i64 0, 4
  ret i64 %"sub.4"
if.merge.4:
  %"receiver_cr3_val" = load i64, i64* %"receiver_cr3"
  %".34" = inttoptr i64 %"receiver_cr3_val" to i8*
  %"dest_virt_val.1" = load i64, i64* %"dest_virt.1"
  %"phys_addr_val.1" = load i64, i64* %"phys_addr"
  call void @"map_page"(i8* %".34", i64 %"dest_virt_val.1", i64 %"phys_addr_val.1", i64 3)
  %"sender_cr3_val.1" = load i64, i64* %"sender_cr3"
  %".36" = inttoptr i64 %"sender_cr3_val.1" to i8*
  %"src_virt_val.2" = load i64, i64* %"src_virt.1"
  call void @"unmap_page"(i8* %".36", i64 %"src_virt_val.2")
  ret i64 0
}
