; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

declare i64 @"lz4_decompress"(i8* %".1", i8* %".2", i64 %".3", i64 %".4")

define i64 @"compare_filename"(i8* %"p1", i8* %"s2")
{
entry:
  %"p1.1" = alloca i8*
  store i8* %"p1", i8** %"p1.1"
  %"s2.1" = alloca i8*
  store i8* %"s2", i8** %"s2.1"
  %"s2_val" = load i8*, i8** %"s2.1"
  %"p2" = alloca i8*
  store i8* %"s2_val", i8** %"p2"
  %"k" = alloca i64
  store i64 0, i64* %"k"
  %"match_ok" = alloca i64
  store i64 1, i64* %"match_ok"
  %"loop_ok" = alloca i64
  store i64 1, i64* %"loop_ok"
  %"p1_addr" = alloca i64
  store i64 0, i64* %"p1_addr"
  %".11" = inttoptr i64 0 to i8*
  %"p_c1" = alloca i8*
  store i8* %".11", i8** %"p_c1"
  %".13" = trunc i64 0 to i8
  %"c1" = alloca i8
  store i8 %".13", i8* %"c1"
  %"p2_addr" = alloca i64
  store i64 0, i64* %"p2_addr"
  %".16" = inttoptr i64 0 to i8*
  %"p_c2" = alloca i8*
  store i8* %".16", i8** %"p_c2"
  %".18" = trunc i64 0 to i8
  %"c2" = alloca i8
  store i8 %".18", i8* %"c2"
  br label %"while.cond"
while.cond:
  %"loop_ok_val" = load i64, i64* %"loop_ok"
  %"eq" = icmp eq i64 %"loop_ok_val", 1
  br i1 %"eq", label %"while.body", label %"while.end"
while.body:
  %"p1_val" = load i8*, i8** %"p1.1"
  %".22" = ptrtoint i8* %"p1_val" to i64
  %"k_val" = load i64, i64* %"k"
  %"add" = add i64 %".22", %"k_val"
  store i64 %"add", i64* %"p1_addr"
  %"p1_addr_val" = load i64, i64* %"p1_addr"
  %".24" = inttoptr i64 %"p1_addr_val" to i8*
  store i8* %".24", i8** %"p_c1"
  %"p_c1_val" = load i8*, i8** %"p_c1"
  %".26" = load i8, i8* %"p_c1_val"
  store i8 %".26", i8* %"c1"
  %"p2_val" = load i8*, i8** %"p2"
  %".28" = ptrtoint i8* %"p2_val" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.1" = add i64 %".28", %"k_val.1"
  store i64 %"add.1", i64* %"p2_addr"
  %"p2_addr_val" = load i64, i64* %"p2_addr"
  %".30" = inttoptr i64 %"p2_addr_val" to i8*
  store i8* %".30", i8** %"p_c2"
  %"p_c2_val" = load i8*, i8** %"p_c2"
  %".32" = load i8, i8* %"p_c2_val"
  store i8 %".32", i8* %"c2"
  %"c1_val" = load i8, i8* %"c1"
  %"c2_val" = load i8, i8* %"c2"
  %"neq" = icmp ne i8 %"c1_val", %"c2_val"
  br i1 %"neq", label %"if.then", label %"if.merge"
while.end:
  %"match_ok_val" = load i64, i64* %"match_ok"
  ret i64 %"match_ok_val"
if.then:
  store i64 0, i64* %"match_ok"
  store i64 0, i64* %"loop_ok"
  br label %"if.merge"
if.merge:
  %"c1_val.1" = load i8, i8* %"c1"
  %".38" = trunc i64 0 to i8
  %"eq.1" = icmp eq i8 %"c1_val.1", %".38"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.then.1:
  store i64 0, i64* %"loop_ok"
  br label %"if.merge.1"
if.merge.1:
  %"k_val.2" = load i64, i64* %"k"
  %"gt" = icmp sgt i64 %"k_val.2", 30
  br i1 %"gt", label %"if.then.2", label %"if.merge.2"
if.then.2:
  store i64 0, i64* %"loop_ok"
  br label %"if.merge.2"
if.merge.2:
  %"k_val.3" = load i64, i64* %"k"
  %"add.2" = add i64 %"k_val.3", 1
  store i64 %"add.2", i64* %"k"
  br label %"while.cond"
}

define i64 @"cvfs_open"(i8* %"archive_ptr", i8* %"filename")
{
entry:
  %"archive_ptr.1" = alloca i8*
  store i8* %"archive_ptr", i8** %"archive_ptr.1"
  %"filename.1" = alloca i8*
  store i8* %"filename", i8** %"filename.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %"archive_ptr_val" = load i8*, i8** %"archive_ptr.1"
  %".7" = bitcast i8* %"archive_ptr_val" to i32*
  %"p_magic" = alloca i32*
  store i32* %".7", i32** %"p_magic"
  %"p_magic_val" = load i32*, i32** %"p_magic"
  %".9" = load i32, i32* %"p_magic_val"
  %"magic" = alloca i32
  store i32 %".9", i32* %"magic"
  %"magic_val" = load i32, i32* %"magic"
  %".11" = trunc i64 1179866691 to i32
  %"neq" = icmp ne i32 %"magic_val", %".11"
  br i1 %"neq", label %"if.then", label %"if.merge"
if.then:
  %"err_val" = load i64, i64* %"err"
  ret i64 %"err_val"
if.merge:
  %"archive_ptr_val.1" = load i8*, i8** %"archive_ptr.1"
  %".14" = ptrtoint i8* %"archive_ptr_val.1" to i64
  %"archive_int" = alloca i64
  store i64 %".14", i64* %"archive_int"
  %"archive_int_val" = load i64, i64* %"archive_int"
  %"add" = add i64 %"archive_int_val", 4
  %"count_addr" = alloca i64
  store i64 %"add", i64* %"count_addr"
  %"count_addr_val" = load i64, i64* %"count_addr"
  %".17" = inttoptr i64 %"count_addr_val" to i32*
  %"p_count" = alloca i32*
  store i32* %".17", i32** %"p_count"
  %"p_count_val" = load i32*, i32** %"p_count"
  %".19" = load i32, i32* %"p_count_val"
  %"count" = alloca i32
  store i32 %".19", i32* %"count"
  %"count_val" = load i32, i32* %"count"
  %".21" = zext i32 %"count_val" to i64
  %"file_count" = alloca i64
  store i64 %".21", i64* %"file_count"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"entry_offset" = alloca i64
  store i64 0, i64* %"entry_offset"
  %"entry_addr" = alloca i64
  store i64 0, i64* %"entry_addr"
  %"match_res" = alloca i64
  store i64 0, i64* %"match_res"
  br label %"while.cond"
while.cond:
  %"i_val" = load i64, i64* %"i"
  %"file_count_val" = load i64, i64* %"file_count"
  %"lt" = icmp slt i64 %"i_val", %"file_count_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"i_val.1" = load i64, i64* %"i"
  %"mul" = mul i64 %"i_val.1", 48
  store i64 %"mul", i64* %"entry_offset"
  %"archive_int_val.1" = load i64, i64* %"archive_int"
  %"add.1" = add i64 %"archive_int_val.1", 8
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.2" = add i64 %"add.1", %"entry_offset_val"
  store i64 %"add.2", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %".31" = inttoptr i64 %"entry_addr_val" to i8*
  %"filename_val" = load i8*, i8** %"filename.1"
  %".32" = call i64 @"compare_filename"(i8* %".31", i8* %"filename_val")
  store i64 %".32", i64* %"match_res"
  %"match_res_val" = load i64, i64* %"match_res"
  %"eq" = icmp eq i64 %"match_res_val", 1
  br i1 %"eq", label %"if.then.1", label %"if.merge.1"
while.end:
  %"err_val.1" = load i64, i64* %"err"
  ret i64 %"err_val.1"
if.then.1:
  %"i_val.2" = load i64, i64* %"i"
  ret i64 %"i_val.2"
if.merge.1:
  %"i_val.3" = load i64, i64* %"i"
  %"add.3" = add i64 %"i_val.3", 1
  store i64 %"add.3", i64* %"i"
  br label %"while.cond"
}

define i64 @"cvfs_read"(i8* %"archive_ptr", i64 %"fd", i8* %"dest_buf")
{
entry:
  %"archive_ptr.1" = alloca i8*
  store i8* %"archive_ptr", i8** %"archive_ptr.1"
  %"fd.1" = alloca i64
  store i64 %"fd", i64* %"fd.1"
  %"dest_buf.1" = alloca i8*
  store i8* %"dest_buf", i8** %"dest_buf.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %"archive_ptr_val" = load i8*, i8** %"archive_ptr.1"
  %".9" = ptrtoint i8* %"archive_ptr_val" to i64
  %"archive_int" = alloca i64
  store i64 %".9", i64* %"archive_int"
  %"fd_val" = load i64, i64* %"fd.1"
  %"mul" = mul i64 %"fd_val", 48
  %"entry_offset" = alloca i64
  store i64 %"mul", i64* %"entry_offset"
  %"archive_int_val" = load i64, i64* %"archive_int"
  %"add" = add i64 %"archive_int_val", 8
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.1" = add i64 %"add", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add.1", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val", 32
  %"offset_addr" = alloca i64
  store i64 %"add.2", i64* %"offset_addr"
  %"offset_addr_val" = load i64, i64* %"offset_addr"
  %".14" = inttoptr i64 %"offset_addr_val" to i32*
  %"p_offset" = alloca i32*
  store i32* %".14", i32** %"p_offset"
  %"p_offset_val" = load i32*, i32** %"p_offset"
  %".16" = load i32, i32* %"p_offset_val"
  %"offset_val" = alloca i32
  store i32 %".16", i32* %"offset_val"
  %"offset_val_val" = load i32, i32* %"offset_val"
  %".18" = zext i32 %"offset_val_val" to i64
  %"offset" = alloca i64
  store i64 %".18", i64* %"offset"
  %"entry_addr_val.1" = load i64, i64* %"entry_addr"
  %"add.3" = add i64 %"entry_addr_val.1", 36
  %"comp_size_addr" = alloca i64
  store i64 %"add.3", i64* %"comp_size_addr"
  %"comp_size_addr_val" = load i64, i64* %"comp_size_addr"
  %".21" = inttoptr i64 %"comp_size_addr_val" to i32*
  %"p_comp_size" = alloca i32*
  store i32* %".21", i32** %"p_comp_size"
  %"p_comp_size_val" = load i32*, i32** %"p_comp_size"
  %".23" = load i32, i32* %"p_comp_size_val"
  %"comp_size_val" = alloca i32
  store i32 %".23", i32* %"comp_size_val"
  %"comp_size_val_val" = load i32, i32* %"comp_size_val"
  %".25" = zext i32 %"comp_size_val_val" to i64
  %"comp_size" = alloca i64
  store i64 %".25", i64* %"comp_size"
  %"entry_addr_val.2" = load i64, i64* %"entry_addr"
  %"add.4" = add i64 %"entry_addr_val.2", 40
  %"uncomp_size_addr" = alloca i64
  store i64 %"add.4", i64* %"uncomp_size_addr"
  %"uncomp_size_addr_val" = load i64, i64* %"uncomp_size_addr"
  %".28" = inttoptr i64 %"uncomp_size_addr_val" to i32*
  %"p_uncomp_size" = alloca i32*
  store i32* %".28", i32** %"p_uncomp_size"
  %"p_uncomp_size_val" = load i32*, i32** %"p_uncomp_size"
  %".30" = load i32, i32* %"p_uncomp_size_val"
  %"uncomp_size_val" = alloca i32
  store i32 %".30", i32* %"uncomp_size_val"
  %"uncomp_size_val_val" = load i32, i32* %"uncomp_size_val"
  %".32" = zext i32 %"uncomp_size_val_val" to i64
  %"uncomp_size" = alloca i64
  store i64 %".32", i64* %"uncomp_size"
  %"archive_int_val.1" = load i64, i64* %"archive_int"
  %"offset_val.1" = load i64, i64* %"offset"
  %"add.5" = add i64 %"archive_int_val.1", %"offset_val.1"
  %"compressed_data_addr" = alloca i64
  store i64 %"add.5", i64* %"compressed_data_addr"
  %"compressed_data_addr_val" = load i64, i64* %"compressed_data_addr"
  %".35" = inttoptr i64 %"compressed_data_addr_val" to i8*
  %"compressed_data_ptr" = alloca i8*
  store i8* %".35", i8** %"compressed_data_ptr"
  %"compressed_data_ptr_val" = load i8*, i8** %"compressed_data_ptr"
  %"dest_buf_val" = load i8*, i8** %"dest_buf.1"
  %"comp_size_val.1" = load i64, i64* %"comp_size"
  %"uncomp_size_val.1" = load i64, i64* %"uncomp_size"
  %".37" = call i64 @"lz4_decompress"(i8* %"compressed_data_ptr_val", i8* %"dest_buf_val", i64 %"comp_size_val.1", i64 %"uncomp_size_val.1")
  %"size" = alloca i64
  store i64 %".37", i64* %"size"
  %"size_val" = load i64, i64* %"size"
  %"err_val" = load i64, i64* %"err"
  %"eq" = icmp eq i64 %"size_val", %"err_val"
  br i1 %"eq", label %"if.then", label %"if.merge"
if.then:
  %"err_val.1" = load i64, i64* %"err"
  ret i64 %"err_val.1"
if.merge:
  %"size_val.1" = load i64, i64* %"size"
  ret i64 %"size_val.1"
}

define i64 @"cvfs_get_uncompressed_size"(i8* %"archive_ptr", i64 %"fd")
{
entry:
  %"archive_ptr.1" = alloca i8*
  store i8* %"archive_ptr", i8** %"archive_ptr.1"
  %"fd.1" = alloca i64
  store i64 %"fd", i64* %"fd.1"
  %"archive_ptr_val" = load i8*, i8** %"archive_ptr.1"
  %".6" = ptrtoint i8* %"archive_ptr_val" to i64
  %"archive_int" = alloca i64
  store i64 %".6", i64* %"archive_int"
  %"fd_val" = load i64, i64* %"fd.1"
  %"mul" = mul i64 %"fd_val", 48
  %"entry_offset" = alloca i64
  store i64 %"mul", i64* %"entry_offset"
  %"archive_int_val" = load i64, i64* %"archive_int"
  %"add" = add i64 %"archive_int_val", 8
  %"entry_offset_val" = load i64, i64* %"entry_offset"
  %"add.1" = add i64 %"add", %"entry_offset_val"
  %"entry_addr" = alloca i64
  store i64 %"add.1", i64* %"entry_addr"
  %"entry_addr_val" = load i64, i64* %"entry_addr"
  %"add.2" = add i64 %"entry_addr_val", 40
  %"uncomp_size_addr" = alloca i64
  store i64 %"add.2", i64* %"uncomp_size_addr"
  %"uncomp_size_addr_val" = load i64, i64* %"uncomp_size_addr"
  %".11" = inttoptr i64 %"uncomp_size_addr_val" to i32*
  %"p_uncomp_size" = alloca i32*
  store i32* %".11", i32** %"p_uncomp_size"
  %"p_uncomp_size_val" = load i32*, i32** %"p_uncomp_size"
  %".13" = load i32, i32* %"p_uncomp_size_val"
  %"uncomp_size_val" = alloca i32
  store i32 %".13", i32* %"uncomp_size_val"
  %"uncomp_size_val_val" = load i32, i32* %"uncomp_size_val"
  %".15" = zext i32 %"uncomp_size_val_val" to i64
  %"uncomp_size" = alloca i64
  store i64 %".15", i64* %"uncomp_size"
  %"uncomp_size_val.1" = load i64, i64* %"uncomp_size"
  ret i64 %"uncomp_size_val.1"
}
