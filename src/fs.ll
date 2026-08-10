; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"ahci_read"(i64 %".1", i64 %".2", i8* %".3")

declare i64 @"ahci_write"(i64 %".1", i64 %".2", i8* %".3")

declare i64 @"lz4_compress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

declare i64 @"lz4_decompress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

declare i8* @"malloc"(i64 %".1")

declare void @"free"(i8* %".1")

define i64 @"get_fs_mounted"()
{
entry:
  %".2" = inttoptr i64 4198272 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_fs_mounted"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4198272 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_fs_next_free"()
{
entry:
  %".2" = inttoptr i64 4198280 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_fs_next_free"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4198280 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"get_fs_dir_count"()
{
entry:
  %".2" = inttoptr i64 4198288 to i64*
  %"p" = alloca i64*
  store i64* %".2", i64** %"p"
  %"p_val" = load i64*, i64** %"p"
  %".4" = load i64, i64* %"p_val"
  ret i64 %".4"
}

define void @"set_fs_dir_count"(i64 %"val")
{
entry:
  %"val.1" = alloca i64
  store i64 %"val", i64* %"val.1"
  %".4" = inttoptr i64 4198288 to i64*
  %"p" = alloca i64*
  store i64* %".4", i64** %"p"
  %"val_val" = load i64, i64* %"val.1"
  %"p_val" = load i64*, i64** %"p"
  store i64 %"val_val", i64* %"p_val"
  ret void
}

define i64 @"strcmp_pci"(i8* %"s1", i8* %"s2", i64 %"len")
{
entry:
  %"s1.1" = alloca i8*
  store i8* %"s1", i8** %"s1.1"
  %"s2.1" = alloca i8*
  store i8* %"s2", i8** %"s2.1"
  %"len.1" = alloca i64
  store i64 %"len", i64* %"len.1"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"matched" = alloca i64
  store i64 1, i64* %"matched"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"len_val" = load i64, i64* %"len.1"
  %"lt" = icmp slt i64 %"i_val", %"len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"s1_val" = load i8*, i8** %"s1.1"
  %".12" = ptrtoint i8* %"s1_val" to i64
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %".12", %"i_val.1"
  %"next_s1" = alloca i64
  store i64 %"add", i64* %"next_s1"
  %"s2_val" = load i8*, i8** %"s2.1"
  %".14" = ptrtoint i8* %"s2_val" to i64
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %".14", %"i_val.2"
  %"next_s2" = alloca i64
  store i64 %"add.1", i64* %"next_s2"
  %"next_s1_val" = load i64, i64* %"next_s1"
  %".16" = inttoptr i64 %"next_s1_val" to i8*
  %"p_s1" = alloca i8*
  store i8* %".16", i8** %"p_s1"
  %"next_s2_val" = load i64, i64* %"next_s2"
  %".18" = inttoptr i64 %"next_s2_val" to i8*
  %"p_s2" = alloca i8*
  store i8* %".18", i8** %"p_s2"
  %"p_s1_val" = load i8*, i8** %"p_s1"
  %".20" = load i8, i8* %"p_s1_val"
  %"b1" = alloca i8
  store i8 %".20", i8* %"b1"
  %"p_s2_val" = load i8*, i8** %"p_s2"
  %".22" = load i8, i8* %"p_s2_val"
  %"b2" = alloca i8
  store i8 %".22", i8* %"b2"
  %"b1_val" = load i8, i8* %"b1"
  %"b2_val" = load i8, i8* %"b2"
  %"neq" = icmp ne i8 %"b1_val", %"b2_val"
  br i1 %"neq", label %"if.then", label %"if.merge"
while.end:
  %"matched_val" = load i64, i64* %"matched"
  ret i64 %"matched_val"
if.then:
  store i64 0, i64* %"matched"
  %"len_val.1" = load i64, i64* %"len.1"
  store i64 %"len_val.1", i64* %"i"
  br label %"if.merge"
if.merge:
  %"b1_val.1" = load i8, i8* %"b1"
  %".28" = trunc i64 0 to i8
  %"eq" = icmp eq i8 %"b1_val.1", %".28"
  br i1 %"eq", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"len_val.2" = load i64, i64* %"len.1"
  store i64 %"len_val.2", i64* %"i"
  br label %"if.merge.1"
if.merge.1:
  %"i_val.3" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.3", 1
  store i64 %"add.2", i64* %"i"
  br label %"while.cond"
}

define void @"strcpy_pci"(i8* %"dest", i8* %"src", i64 %"max_len")
{
entry:
  %"dest.1" = alloca i8*
  store i8* %"dest", i8** %"dest.1"
  %"src.1" = alloca i8*
  store i8* %"src", i8** %"src.1"
  %"max_len.1" = alloca i64
  store i64 %"max_len", i64* %"max_len.1"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"max_len_val" = load i64, i64* %"max_len.1"
  %"lt" = icmp slt i64 %"i_val", %"max_len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_val" = load i8*, i8** %"src.1"
  %".11" = ptrtoint i8* %"src_val" to i64
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %".11", %"i_val.1"
  %"next_src" = alloca i64
  store i64 %"add", i64* %"next_src"
  %"dest_val" = load i8*, i8** %"dest.1"
  %".13" = ptrtoint i8* %"dest_val" to i64
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %".13", %"i_val.2"
  %"next_dest" = alloca i64
  store i64 %"add.1", i64* %"next_dest"
  %"next_src_val" = load i64, i64* %"next_src"
  %".15" = inttoptr i64 %"next_src_val" to i8*
  %"p_s" = alloca i8*
  store i8* %".15", i8** %"p_s"
  %"next_dest_val" = load i64, i64* %"next_dest"
  %".17" = inttoptr i64 %"next_dest_val" to i8*
  %"p_d" = alloca i8*
  store i8* %".17", i8** %"p_d"
  %"p_s_val" = load i8*, i8** %"p_s"
  %".19" = load i8, i8* %"p_s_val"
  %"b" = alloca i8
  store i8 %".19", i8* %"b"
  %"b_val" = load i8, i8* %"b"
  %"p_d_val" = load i8*, i8** %"p_d"
  store i8 %"b_val", i8* %"p_d_val"
  %"b_val.1" = load i8, i8* %"b"
  %".22" = trunc i64 0 to i8
  %"eq" = icmp eq i8 %"b_val.1", %".22"
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  ret void
if.then:
  %"max_len_val.1" = load i64, i64* %"max_len.1"
  store i64 %"max_len_val.1", i64* %"i"
  br label %"if.merge"
if.merge:
  %"i_val.3" = load i64, i64* %"i"
  %"add.2" = add i64 %"i_val.3", 1
  store i64 %"add.2", i64* %"i"
  br label %"while.cond"
}

define i64 @"format_fs"()
{
entry:
  %".2" = call i8* @"malloc"(i64 512)
  %"temp_buf" = alloca i8*
  store i8* %".2", i8** %"temp_buf"
  %"temp_buf_val" = load i8*, i8** %"temp_buf"
  %".4" = ptrtoint i8* %"temp_buf_val" to i64
  %"eq" = icmp eq i64 %".4", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  ret i64 0
if.merge:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"temp_buf_val.1" = load i8*, i8** %"temp_buf"
  %"p_b" = alloca i8*
  store i8* %"temp_buf_val.1", i8** %"p_b"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 512
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"temp_buf_val.2" = load i8*, i8** %"temp_buf"
  %".11" = ptrtoint i8* %"temp_buf_val.2" to i64
  %"i_val.1" = load i64, i64* %"i"
  %"add" = add i64 %".11", %"i_val.1"
  %"next_b" = alloca i64
  store i64 %"add", i64* %"next_b"
  %"next_b_val" = load i64, i64* %"next_b"
  %".13" = inttoptr i64 %"next_b_val" to i8*
  %"p_t" = alloca i8*
  store i8* %".13", i8** %"p_t"
  %".15" = trunc i64 0 to i8
  %"p_t_val" = load i8*, i8** %"p_t"
  store i8 %".15", i8* %"p_t_val"
  %"i_val.2" = load i64, i64* %"i"
  %"add.1" = add i64 %"i_val.2", 1
  store i64 %"add.1", i64* %"i"
  br label %"while.cond"
while.end:
  %"temp_buf_val.3" = load i8*, i8** %"temp_buf"
  %".19" = bitcast i8* %"temp_buf_val.3" to i64*
  %"p_magic" = alloca i64*
  store i64* %".19", i64** %"p_magic"
  %"p_magic_val" = load i64*, i64** %"p_magic"
  store i64 1179927628, i64* %"p_magic_val"
  %"temp_buf_val.4" = load i8*, i8** %"temp_buf"
  %".22" = ptrtoint i8* %"temp_buf_val.4" to i64
  %"add.2" = add i64 %".22", 24
  %"dircnt_addr" = alloca i64
  store i64 %"add.2", i64* %"dircnt_addr"
  %"dircnt_addr_val" = load i64, i64* %"dircnt_addr"
  %".24" = inttoptr i64 %"dircnt_addr_val" to i64*
  %"p_dircnt" = alloca i64*
  store i64* %".24", i64** %"p_dircnt"
  %"p_dircnt_val" = load i64*, i64** %"p_dircnt"
  store i64 0, i64* %"p_dircnt_val"
  %"temp_buf_val.5" = load i8*, i8** %"temp_buf"
  %".27" = ptrtoint i8* %"temp_buf_val.5" to i64
  %"add.3" = add i64 %".27", 32
  %"nxtsec_addr" = alloca i64
  store i64 %"add.3", i64* %"nxtsec_addr"
  %"nxtsec_addr_val" = load i64, i64* %"nxtsec_addr"
  %".29" = inttoptr i64 %"nxtsec_addr_val" to i64*
  %"p_nxtsec" = alloca i64*
  store i64* %".29", i64** %"p_nxtsec"
  %"p_nxtsec_val" = load i64*, i64** %"p_nxtsec"
  store i64 20, i64* %"p_nxtsec_val"
  %"temp_buf_val.6" = load i8*, i8** %"temp_buf"
  %".32" = call i64 @"ahci_write"(i64 1, i64 1, i8* %"temp_buf_val.6")
  %"p_magic_val.1" = load i64*, i64** %"p_magic"
  store i64 0, i64* %"p_magic_val.1"
  %"p_dircnt_val.1" = load i64*, i64** %"p_dircnt"
  store i64 0, i64* %"p_dircnt_val.1"
  %"p_nxtsec_val.1" = load i64*, i64** %"p_nxtsec"
  store i64 0, i64* %"p_nxtsec_val.1"
  %"sector_num" = alloca i64
  store i64 2, i64* %"sector_num"
  br label %"while.cond.1"
while.cond.1:
  %"sector_num_val" = load i64, i64* %"sector_num"
  %"lt.1" = icmp slt i64 %"sector_num_val", 10
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"sector_num_val.1" = load i64, i64* %"sector_num"
  %"temp_buf_val.7" = load i8*, i8** %"temp_buf"
  %".39" = call i64 @"ahci_write"(i64 %"sector_num_val.1", i64 1, i8* %"temp_buf_val.7")
  %"sector_num_val.2" = load i64, i64* %"sector_num"
  %"add.4" = add i64 %"sector_num_val.2", 1
  store i64 %"add.4", i64* %"sector_num"
  br label %"while.cond.1"
while.end.1:
  %"temp_buf_val.8" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.8")
  call void @"set_fs_mounted"(i64 1)
  call void @"set_fs_next_free"(i64 20)
  call void @"set_fs_dir_count"(i64 0)
  ret i64 1
}

define i64 @"mount_fs"()
{
entry:
  %".2" = call i8* @"malloc"(i64 512)
  %"temp_buf" = alloca i8*
  store i8* %".2", i8** %"temp_buf"
  %"temp_buf_val" = load i8*, i8** %"temp_buf"
  %".4" = ptrtoint i8* %"temp_buf_val" to i64
  %"eq" = icmp eq i64 %".4", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  ret i64 0
if.merge:
  %"temp_buf_val.1" = load i8*, i8** %"temp_buf"
  %".7" = call i64 @"ahci_read"(i64 1, i64 1, i8* %"temp_buf_val.1")
  %"temp_buf_val.2" = load i8*, i8** %"temp_buf"
  %".8" = bitcast i8* %"temp_buf_val.2" to i64*
  %"p_magic" = alloca i64*
  store i64* %".8", i64** %"p_magic"
  %"p_magic_val" = load i64*, i64** %"p_magic"
  %".10" = load i64, i64* %"p_magic_val"
  %"magic_val" = alloca i64
  store i64 %".10", i64* %"magic_val"
  %"magic_val_val" = load i64, i64* %"magic_val"
  %"eq.1" = icmp eq i64 %"magic_val_val", 1179927628
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"temp_buf_val.3" = load i8*, i8** %"temp_buf"
  %".13" = ptrtoint i8* %"temp_buf_val.3" to i64
  %"add" = add i64 %".13", 24
  %"dircnt_addr" = alloca i64
  store i64 %"add", i64* %"dircnt_addr"
  %"dircnt_addr_val" = load i64, i64* %"dircnt_addr"
  %".15" = inttoptr i64 %"dircnt_addr_val" to i64*
  %"p_dircnt" = alloca i64*
  store i64* %".15", i64** %"p_dircnt"
  %"p_dircnt_val" = load i64*, i64** %"p_dircnt"
  %".17" = load i64, i64* %"p_dircnt_val"
  %"dir_count" = alloca i64
  store i64 %".17", i64* %"dir_count"
  %"temp_buf_val.4" = load i8*, i8** %"temp_buf"
  %".19" = ptrtoint i8* %"temp_buf_val.4" to i64
  %"add.1" = add i64 %".19", 32
  %"nxtsec_addr" = alloca i64
  store i64 %"add.1", i64* %"nxtsec_addr"
  %"nxtsec_addr_val" = load i64, i64* %"nxtsec_addr"
  %".21" = inttoptr i64 %"nxtsec_addr_val" to i64*
  %"p_nxtsec" = alloca i64*
  store i64* %".21", i64** %"p_nxtsec"
  %"p_nxtsec_val" = load i64*, i64** %"p_nxtsec"
  %".23" = load i64, i64* %"p_nxtsec_val"
  %"next_free_sec" = alloca i64
  store i64 %".23", i64* %"next_free_sec"
  call void @"set_fs_mounted"(i64 1)
  %"next_free_sec_val" = load i64, i64* %"next_free_sec"
  call void @"set_fs_next_free"(i64 %"next_free_sec_val")
  %"dir_count_val" = load i64, i64* %"dir_count"
  call void @"set_fs_dir_count"(i64 %"dir_count_val")
  %"temp_buf_val.5" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.5")
  ret i64 1
if.merge.1:
  %"temp_buf_val.6" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.6")
  %".31" = call i64 @"format_fs"()
  ret i64 %".31"
}

define i64 @"write_file"(i8* %"filename", i8* %"src_buf", i64 %"size")
{
entry:
  %"filename.1" = alloca i8*
  store i8* %"filename", i8** %"filename.1"
  %"src_buf.1" = alloca i8*
  store i8* %"src_buf", i8** %"src_buf.1"
  %"size.1" = alloca i64
  store i64 %"size", i64* %"size.1"
  %".8" = call i64 @"get_fs_mounted"()
  %"eq" = icmp eq i64 %".8", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 10
  ret i64 %"sub"
if.merge:
  %"size_val" = load i64, i64* %"size.1"
  %"add" = add i64 %"size_val", 64
  %"dest_margin" = alloca i64
  store i64 %"add", i64* %"dest_margin"
  %"dest_margin_val" = load i64, i64* %"dest_margin"
  %".12" = call i8* @"malloc"(i64 %"dest_margin_val")
  %"comp_buf" = alloca i8*
  store i8* %".12", i8** %"comp_buf"
  %"comp_buf_val" = load i8*, i8** %"comp_buf"
  %".14" = ptrtoint i8* %"comp_buf_val" to i64
  %"eq.1" = icmp eq i64 %".14", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.1" = sub i64 0, 1
  ret i64 %"sub.1"
if.merge.1:
  %"src_buf_val" = load i8*, i8** %"src_buf.1"
  %"comp_buf_val.1" = load i8*, i8** %"comp_buf"
  %"size_val.1" = load i64, i64* %"size.1"
  %"dest_margin_val.1" = load i64, i64* %"dest_margin"
  %".17" = call i64 @"lz4_compress"(i8* %"src_buf_val", i8* %"comp_buf_val.1", i64 %"size_val.1", i64 %"dest_margin_val.1")
  %"comp_size" = alloca i64
  store i64 %".17", i64* %"comp_size"
  %"comp_size_val" = load i64, i64* %"comp_size"
  %"lt" = icmp slt i64 %"comp_size_val", 1
  br i1 %"lt", label %"if.then.2", label %"if.merge.2"
if.then.2:
  %"comp_buf_val.2" = load i8*, i8** %"comp_buf"
  call void @"free"(i8* %"comp_buf_val.2")
  %"sub.2" = sub i64 0, 2
  ret i64 %"sub.2"
if.merge.2:
  %"comp_size_val.1" = load i64, i64* %"comp_size"
  %"add.1" = add i64 %"comp_size_val.1", 511
  %"comp_align" = alloca i64
  store i64 %"add.1", i64* %"comp_align"
  %"comp_align_val" = load i64, i64* %"comp_align"
  %"div" = sdiv i64 %"comp_align_val", 512
  %"sectors_needed" = alloca i64
  store i64 %"div", i64* %"sectors_needed"
  %".24" = call i64 @"get_fs_next_free"()
  %"next_free" = alloca i64
  store i64 %".24", i64* %"next_free"
  %"next_free_val" = load i64, i64* %"next_free"
  %"sectors_needed_val" = load i64, i64* %"sectors_needed"
  %"comp_buf_val.3" = load i8*, i8** %"comp_buf"
  %".26" = call i64 @"ahci_write"(i64 %"next_free_val", i64 %"sectors_needed_val", i8* %"comp_buf_val.3")
  %"write_status" = alloca i64
  store i64 %".26", i64* %"write_status"
  %"comp_buf_val.4" = load i8*, i8** %"comp_buf"
  call void @"free"(i8* %"comp_buf_val.4")
  %"write_status_val" = load i64, i64* %"write_status"
  %"lt.1" = icmp slt i64 %"write_status_val", 1
  br i1 %"lt.1", label %"if.then.3", label %"if.merge.3"
if.then.3:
  %"sub.3" = sub i64 0, 3
  ret i64 %"sub.3"
if.merge.3:
  %".31" = call i64 @"get_fs_dir_count"()
  %"index" = alloca i64
  store i64 %".31", i64* %"index"
  %"index_val" = load i64, i64* %"index"
  %"div.1" = sdiv i64 %"index_val", 10
  %"q" = alloca i64
  store i64 %"div.1", i64* %"q"
  %"index_val.1" = load i64, i64* %"index"
  %"q_val" = load i64, i64* %"q"
  %"mul" = mul i64 %"q_val", 10
  %"sub.4" = sub i64 %"index_val.1", %"mul"
  %"rem" = alloca i64
  store i64 %"sub.4", i64* %"rem"
  %"q_val.1" = load i64, i64* %"q"
  %"add.2" = add i64 2, %"q_val.1"
  %"entry_sec" = alloca i64
  store i64 %"add.2", i64* %"entry_sec"
  %".36" = call i8* @"malloc"(i64 512)
  %"temp_buf" = alloca i8*
  store i8* %".36", i8** %"temp_buf"
  %"temp_buf_val" = load i8*, i8** %"temp_buf"
  %".38" = ptrtoint i8* %"temp_buf_val" to i64
  %"eq.2" = icmp eq i64 %".38", 0
  br i1 %"eq.2", label %"if.then.4", label %"if.merge.4"
if.then.4:
  %"sub.5" = sub i64 0, 4
  ret i64 %"sub.5"
if.merge.4:
  %"entry_sec_val" = load i64, i64* %"entry_sec"
  %"temp_buf_val.1" = load i8*, i8** %"temp_buf"
  %".41" = call i64 @"ahci_read"(i64 %"entry_sec_val", i64 1, i8* %"temp_buf_val.1")
  %"rem_val" = load i64, i64* %"rem"
  %"mul.1" = mul i64 %"rem_val", 48
  %"entry_offset" = alloca i64
  store i64 %"mul.1", i64* %"entry_offset"
  %"temp_buf_val.2" = load i8*, i8** %"temp_buf"
  %".43" = ptrtoint i8* %"temp_buf_val.2" to i64
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.3" = add i64 %".43", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add.3", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".45" = inttoptr i64 %"entry_addr_val" to i8*
  %"p_entry_name" = alloca i8*
  store i8* %".45", i8** %"p_entry_name"
  %"p_entry_name_val" = load i8*, i8** %"p_entry_name"
  %"filename_val" = load i8*, i8** %"filename.1"
  call void @"strcpy_pci"(i8* %"p_entry_name_val", i8* %"filename_val", i64 32)
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.4" = add i64 %"entry_addr_val.1", 32
  %"sec_field_addr" = alloca i64
  store i64 %"add.4", i64* %"sec_field_addr"
  %"sec_field_addr_val" = load i64, i64* %"sec_field_addr"
  %".49" = inttoptr i64 %"sec_field_addr_val" to i64*
  %"p_sec_field" = alloca i64*
  store i64* %".49", i64** %"p_sec_field"
  %"next_free_val.1" = load i64, i64* %"next_free"
  %"p_sec_field_val" = load i64*, i64** %"p_sec_field"
  store i64 %"next_free_val.1", i64* %"p_sec_field_val"
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.5" = add i64 %"entry_addr_val.2", 40
  %"uncomp_sz_addr" = alloca i64
  store i64 %"add.5", i64* %"uncomp_sz_addr"
  %"uncomp_sz_addr_val" = load i64, i64* %"uncomp_sz_addr"
  %".53" = inttoptr i64 %"uncomp_sz_addr_val" to i32*
  %"p_uncomp_sz" = alloca i32*
  store i32* %".53", i32** %"p_uncomp_sz"
  %"size_val.2" = load i64, i64* %"size.1"
  %".55" = trunc i64 %"size_val.2" to i32
  %"p_uncomp_sz_val" = load i32*, i32** %"p_uncomp_sz"
  store i32 %".55", i32* %"p_uncomp_sz_val"
  %"entry_addr_val.3" = load i64, i64* %"entry_addr"
  %"add.6" = add i64 %"entry_addr_val.3", 44
  %"comp_sz_addr" = alloca i64
  store i64 %"add.6", i64* %"comp_sz_addr"
  %"comp_sz_addr_val" = load i64, i64* %"comp_sz_addr"
  %".58" = inttoptr i64 %"comp_sz_addr_val" to i32*
  %"p_comp_sz" = alloca i32*
  store i32* %".58", i32** %"p_comp_sz"
  %"comp_size_val.2" = load i64, i64* %"comp_size"
  %".60" = trunc i64 %"comp_size_val.2" to i32
  %"p_comp_sz_val" = load i32*, i32** %"p_comp_sz"
  store i32 %".60", i32* %"p_comp_sz_val"
  %"entry_sec_val.1" = load i64, i64* %"entry_sec"
  %"temp_buf_val.3" = load i8*, i8** %"temp_buf"
  %".62" = call i64 @"ahci_write"(i64 %"entry_sec_val.1", i64 1, i8* %"temp_buf_val.3")
  %"temp_buf_val.4" = load i8*, i8** %"temp_buf"
  %".63" = call i64 @"ahci_read"(i64 1, i64 1, i8* %"temp_buf_val.4")
  %"temp_buf_val.5" = load i8*, i8** %"temp_buf"
  %".64" = ptrtoint i8* %"temp_buf_val.5" to i64
  %"add.7" = add i64 %".64", 24
  %"dircnt_addr" = alloca i64
  store i64 %"add.7", i64* %"dircnt_addr"
  %"dircnt_addr_val" = load i64, i64* %"dircnt_addr"
  %".66" = inttoptr i64 %"dircnt_addr_val" to i64*
  %"p_dircnt" = alloca i64*
  store i64* %".66", i64** %"p_dircnt"
  %"index_val.2" = load i64, i64* %"index"
  %"add.8" = add i64 %"index_val.2", 1
  %"new_dir_cnt" = alloca i64
  store i64 %"add.8", i64* %"new_dir_cnt"
  %"new_dir_cnt_val" = load i64, i64* %"new_dir_cnt"
  %"p_dircnt_val" = load i64*, i64** %"p_dircnt"
  store i64 %"new_dir_cnt_val", i64* %"p_dircnt_val"
  %"temp_buf_val.6" = load i8*, i8** %"temp_buf"
  %".70" = ptrtoint i8* %"temp_buf_val.6" to i64
  %"add.9" = add i64 %".70", 32
  %"nxtsec_addr" = alloca i64
  store i64 %"add.9", i64* %"nxtsec_addr"
  %"nxtsec_addr_val" = load i64, i64* %"nxtsec_addr"
  %".72" = inttoptr i64 %"nxtsec_addr_val" to i64*
  %"p_nxtsec" = alloca i64*
  store i64* %".72", i64** %"p_nxtsec"
  %"next_free_val.2" = load i64, i64* %"next_free"
  %"sectors_needed_val.1" = load i64, i64* %"sectors_needed"
  %"add.10" = add i64 %"next_free_val.2", %"sectors_needed_val.1"
  %"new_next_sec" = alloca i64
  store i64 %"add.10", i64* %"new_next_sec"
  %"new_next_sec_val" = load i64, i64* %"new_next_sec"
  %"p_nxtsec_val" = load i64*, i64** %"p_nxtsec"
  store i64 %"new_next_sec_val", i64* %"p_nxtsec_val"
  %"temp_buf_val.7" = load i8*, i8** %"temp_buf"
  %".76" = call i64 @"ahci_write"(i64 1, i64 1, i8* %"temp_buf_val.7")
  %"temp_buf_val.8" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.8")
  %"new_dir_cnt_val.1" = load i64, i64* %"new_dir_cnt"
  call void @"set_fs_dir_count"(i64 %"new_dir_cnt_val.1")
  %"new_next_sec_val.1" = load i64, i64* %"new_next_sec"
  call void @"set_fs_next_free"(i64 %"new_next_sec_val.1")
  %"comp_size_val.3" = load i64, i64* %"comp_size"
  ret i64 %"comp_size_val.3"
}

define i64 @"read_file"(i8* %"filename", i8* %"dest_buf")
{
entry:
  %"filename.1" = alloca i8*
  store i8* %"filename", i8** %"filename.1"
  %"dest_buf.1" = alloca i8*
  store i8* %"dest_buf", i8** %"dest_buf.1"
  %".6" = call i64 @"get_fs_mounted"()
  %"eq" = icmp eq i64 %".6", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 10
  ret i64 %"sub"
if.merge:
  %".9" = call i64 @"get_fs_dir_count"()
  %"dir_cnt" = alloca i64
  store i64 %".9", i64* %"dir_cnt"
  %".11" = call i8* @"malloc"(i64 512)
  %"temp_buf" = alloca i8*
  store i8* %".11", i8** %"temp_buf"
  %"temp_buf_val" = load i8*, i8** %"temp_buf"
  %".13" = ptrtoint i8* %"temp_buf_val" to i64
  %"eq.1" = icmp eq i64 %".13", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.1" = sub i64 0, 1
  ret i64 %"sub.1"
if.merge.1:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"found" = alloca i64
  store i64 0, i64* %"found"
  %"start_sector" = alloca i64
  store i64 0, i64* %"start_sector"
  %"size_uncompressed" = alloca i64
  store i64 0, i64* %"size_uncompressed"
  %"size_compressed" = alloca i64
  store i64 0, i64* %"size_compressed"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"dir_cnt_val" = load i64, i64* %"dir_cnt"
  %"lt" = icmp slt i64 %"i_val", %"dir_cnt_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"div" = sdiv i64 %"i_val.1", 10
  %"q" = alloca i64
  store i64 %"div", i64* %"q"
  %"i_val.2" = load i64, i64* %"i"
  %"q_val" = load i64, i64* %"q"
  %"mul" = mul i64 %"q_val", 10
  %"sub.2" = sub i64 %"i_val.2", %"mul"
  %"rem" = alloca i64
  store i64 %"sub.2", i64* %"rem"
  %"q_val.1" = load i64, i64* %"q"
  %"add" = add i64 2, %"q_val.1"
  %"entry_sec" = alloca i64
  store i64 %"add", i64* %"entry_sec"
  %"entry_sec_val" = load i64, i64* %"entry_sec"
  %"temp_buf_val.1" = load i8*, i8** %"temp_buf"
  %".26" = call i64 @"ahci_read"(i64 %"entry_sec_val", i64 1, i8* %"temp_buf_val.1")
  %"rem_val" = load i64, i64* %"rem"
  %"mul.1" = mul i64 %"rem_val", 48
  %"entry_offset" = alloca i64
  store i64 %"mul.1", i64* %"entry_offset"
  %"temp_buf_val.2" = load i8*, i8** %"temp_buf"
  %".28" = ptrtoint i8* %"temp_buf_val.2" to i64
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.1" = add i64 %".28", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add.1", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".30" = inttoptr i64 %"entry_addr_val" to i8*
  %"p_entry_name" = alloca i8*
  store i8* %".30", i8** %"p_entry_name"
  %"filename_val" = load i8*, i8** %"filename.1"
  %"p_entry_name_val" = load i8*, i8** %"p_entry_name"
  %".32" = call i64 @"strcmp_pci"(i8* %"filename_val", i8* %"p_entry_name_val", i64 32)
  %"match_status" = alloca i64
  store i64 %".32", i64* %"match_status"
  %"match_status_val" = load i64, i64* %"match_status"
  %"eq.2" = icmp eq i64 %"match_status_val", 1
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
while.end:
  %"temp_buf_val.3" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.3")
  %"found_val" = load i64, i64* %"found"
  %"eq.3" = icmp eq i64 %"found_val", 0
  br i1 %"eq.3", label %"if.then.3", label %"if.merge.3"
if.then.2:
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val.1", 32
  %"sec_field_addr" = alloca i64
  store i64 %"add.2", i64* %"sec_field_addr"
  %"sec_field_addr_val" = load i64, i64* %"sec_field_addr"
  %".36" = inttoptr i64 %"sec_field_addr_val" to i64*
  %"p_sec_field" = alloca i64*
  store i64* %".36", i64** %"p_sec_field"
  %"p_sec_field_val" = load i64*, i64** %"p_sec_field"
  %".38" = load i64, i64* %"p_sec_field_val"
  store i64 %".38", i64* %"start_sector"
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.3" = add i64 %"entry_addr_val.2", 40
  %"uncomp_sz_addr" = alloca i64
  store i64 %"add.3", i64* %"uncomp_sz_addr"
  %"uncomp_sz_addr_val" = load i64, i64* %"uncomp_sz_addr"
  %".41" = inttoptr i64 %"uncomp_sz_addr_val" to i32*
  %"p_uncomp_sz" = alloca i32*
  store i32* %".41", i32** %"p_uncomp_sz"
  %"p_uncomp_sz_val" = load i32*, i32** %"p_uncomp_sz"
  %".43" = load i32, i32* %"p_uncomp_sz_val"
  %"size_u32" = alloca i32
  store i32 %".43", i32* %"size_u32"
  %"size_u32_val" = load i32, i32* %"size_u32"
  %".45" = zext i32 %"size_u32_val" to i64
  store i64 %".45", i64* %"size_uncompressed"
  %"entry_addr_val.3" = load i64, i64* %"entry_addr"
  %"add.4" = add i64 %"entry_addr_val.3", 44
  %"comp_sz_addr" = alloca i64
  store i64 %"add.4", i64* %"comp_sz_addr"
  %"comp_sz_addr_val" = load i64, i64* %"comp_sz_addr"
  %".48" = inttoptr i64 %"comp_sz_addr_val" to i32*
  %"p_comp_sz" = alloca i32*
  store i32* %".48", i32** %"p_comp_sz"
  %"p_comp_sz_val" = load i32*, i32** %"p_comp_sz"
  %".50" = load i32, i32* %"p_comp_sz_val"
  %"comp_size_u32" = alloca i32
  store i32 %".50", i32* %"comp_size_u32"
  %"comp_size_u32_val" = load i32, i32* %"comp_size_u32"
  %".52" = zext i32 %"comp_size_u32_val" to i64
  store i64 %".52", i64* %"size_compressed"
  store i64 1, i64* %"found"
  %"dir_cnt_val.1" = load i64, i64* %"dir_cnt"
  store i64 %"dir_cnt_val.1", i64* %"i"
  br label %"if.merge.2"
if.merge.2:
  %"i_val.3" = load i64, i64* %"i"
  %"add.5" = add i64 %"i_val.3", 1
  store i64 %"add.5", i64* %"i"
  br label %"while.cond"
if.then.3:
  %"sub.3" = sub i64 0, 2
  ret i64 %"sub.3"
if.merge.3:
  %"size_compressed_val" = load i64, i64* %"size_compressed"
  %"add.6" = add i64 %"size_compressed_val", 511
  %"comp_align" = alloca i64
  store i64 %"add.6", i64* %"comp_align"
  %"comp_align_val" = load i64, i64* %"comp_align"
  %"div.1" = sdiv i64 %"comp_align_val", 512
  %"sectors_to_read" = alloca i64
  store i64 %"div.1", i64* %"sectors_to_read"
  %"sectors_to_read_val" = load i64, i64* %"sectors_to_read"
  %"mul.2" = mul i64 %"sectors_to_read_val", 512
  %"comp_alloc_size" = alloca i64
  store i64 %"mul.2", i64* %"comp_alloc_size"
  %"comp_alloc_size_val" = load i64, i64* %"comp_alloc_size"
  %".65" = call i8* @"malloc"(i64 %"comp_alloc_size_val")
  %"comp_buf" = alloca i8*
  store i8* %".65", i8** %"comp_buf"
  %"comp_buf_val" = load i8*, i8** %"comp_buf"
  %".67" = ptrtoint i8* %"comp_buf_val" to i64
  %"eq.4" = icmp eq i64 %".67", 0
  br i1 %"eq.4", label %"if.then.4", label %"if.merge.4"
if.then.4:
  %"sub.4" = sub i64 0, 3
  ret i64 %"sub.4"
if.merge.4:
  %"start_sector_val" = load i64, i64* %"start_sector"
  %"sectors_to_read_val.1" = load i64, i64* %"sectors_to_read"
  %"comp_buf_val.1" = load i8*, i8** %"comp_buf"
  %".70" = call i64 @"ahci_read"(i64 %"start_sector_val", i64 %"sectors_to_read_val.1", i8* %"comp_buf_val.1")
  %"comp_buf_val.2" = load i8*, i8** %"comp_buf"
  %"dest_buf_val" = load i8*, i8** %"dest_buf.1"
  %"size_compressed_val.1" = load i64, i64* %"size_compressed"
  %"size_uncompressed_val" = load i64, i64* %"size_uncompressed"
  %".71" = call i64 @"lz4_decompress"(i8* %"comp_buf_val.2", i8* %"dest_buf_val", i64 %"size_compressed_val.1", i64 %"size_uncompressed_val")
  %"decomp_size" = alloca i64
  store i64 %".71", i64* %"decomp_size"
  %"comp_buf_val.3" = load i8*, i8** %"comp_buf"
  call void @"free"(i8* %"comp_buf_val.3")
  %"decomp_size_val" = load i64, i64* %"decomp_size"
  ret i64 %"decomp_size_val"
}

define i64 @"get_file_by_index"(i64 %"index", i8* %"out_name")
{
entry:
  %"index.1" = alloca i64
  store i64 %"index", i64* %"index.1"
  %"out_name.1" = alloca i8*
  store i8* %"out_name", i8** %"out_name.1"
  %".6" = call i64 @"get_fs_mounted"()
  %"eq" = icmp eq i64 %".6", 0
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"sub" = sub i64 0, 10
  ret i64 %"sub"
if.merge:
  %"index_val" = load i64, i64* %"index.1"
  %"div" = sdiv i64 %"index_val", 10
  %"q" = alloca i64
  store i64 %"div", i64* %"q"
  %"index_val.1" = load i64, i64* %"index.1"
  %"q_val" = load i64, i64* %"q"
  %"mul" = mul i64 %"q_val", 10
  %"sub.1" = sub i64 %"index_val.1", %"mul"
  %"rem" = alloca i64
  store i64 %"sub.1", i64* %"rem"
  %"q_val.1" = load i64, i64* %"q"
  %"add" = add i64 2, %"q_val.1"
  %"entry_sec" = alloca i64
  store i64 %"add", i64* %"entry_sec"
  %".12" = call i8* @"malloc"(i64 512)
  %"temp_buf" = alloca i8*
  store i8* %".12", i8** %"temp_buf"
  %"temp_buf_val" = load i8*, i8** %"temp_buf"
  %".14" = ptrtoint i8* %"temp_buf_val" to i64
  %"eq.1" = icmp eq i64 %".14", 0
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  %"sub.2" = sub i64 0, 1
  ret i64 %"sub.2"
if.merge.1:
  %"entry_sec_val" = load i64, i64* %"entry_sec"
  %"temp_buf_val.1" = load i8*, i8** %"temp_buf"
  %".17" = call i64 @"ahci_read"(i64 %"entry_sec_val", i64 1, i8* %"temp_buf_val.1")
  %"rem_val" = load i64, i64* %"rem"
  %"mul.1" = mul i64 %"rem_val", 48
  %"entry_offset" = alloca i64
  store i64 %"mul.1", i64* %"entry_offset"
  %"temp_buf_val.2" = load i8*, i8** %"temp_buf"
  %".19" = ptrtoint i8* %"temp_buf_val.2" to i64
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.1" = add i64 %".19", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add.1", i64* %"entry_addr"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"lt" = icmp slt i64 %"i_val", 32
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %"i_val.1" = load i64, i64* %"i"
  %"add.2" = add i64 %"entry_addr_val", %"i_val.1"
  %"src_c_addr" = alloca i64
  store i64 %"add.2", i64* %"src_c_addr"
  %"src_c_addr_val" = load i64, i64* %"src_c_addr"
  %".25" = inttoptr i64 %"src_c_addr_val" to i8*
  %"p_src_c" = alloca i8*
  store i8* %".25", i8** %"p_src_c"
  %"out_name_val" = load i8*, i8** %"out_name.1"
  %".27" = ptrtoint i8* %"out_name_val" to i64
  %"i_val.2" = load i64, i64* %"i"
  %"add.3" = add i64 %".27", %"i_val.2"
  %"dest_c_addr" = alloca i64
  store i64 %"add.3", i64* %"dest_c_addr"
  %"dest_c_addr_val" = load i64, i64* %"dest_c_addr"
  %".29" = inttoptr i64 %"dest_c_addr_val" to i8*
  %"p_dest_c" = alloca i8*
  store i8* %".29", i8** %"p_dest_c"
  %"p_src_c_val" = load i8*, i8** %"p_src_c"
  %".31" = load i8, i8* %"p_src_c_val"
  %"p_dest_c_val" = load i8*, i8** %"p_dest_c"
  store i8 %".31", i8* %"p_dest_c_val"
  %"i_val.3" = load i64, i64* %"i"
  %"add.4" = add i64 %"i_val.3", 1
  store i64 %"add.4", i64* %"i"
  br label %"while.cond"
while.end:
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.5" = add i64 %"entry_addr_val.1", 40
  %"size_addr" = alloca i64
  store i64 %"add.5", i64* %"size_addr"
  %"size_addr_val" = load i64, i64* %"size_addr"
  %".36" = inttoptr i64 %"size_addr_val" to i32*
  %"p_size" = alloca i32*
  store i32* %".36", i32** %"p_size"
  %"p_size_val" = load i32*, i32** %"p_size"
  %".38" = load i32, i32* %"p_size_val"
  %".39" = zext i32 %".38" to i64
  %"size_val" = alloca i64
  store i64 %".39", i64* %"size_val"
  %"temp_buf_val.3" = load i8*, i8** %"temp_buf"
  call void @"free"(i8* %"temp_buf_val.3")
  %"size_val_val" = load i64, i64* %"size_val"
  ret i64 %"size_val_val"
}
