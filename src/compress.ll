; ModuleID = "os_module"
target triple = "i386-unknown-none-elf"
target datalayout = ""

define i64 @"lz4_decompress"(i8* %"src", i8* %"dest", i64 %"src_len", i64 %"dest_len")
{
entry:
  %"src.1" = alloca i8*
  store i8* %"src", i8** %"src.1"
  %"dest.1" = alloca i8*
  store i8* %"dest", i8** %"dest.1"
  %"src_len.1" = alloca i64
  store i64 %"src_len", i64* %"src_len.1"
  %"dest_len.1" = alloca i64
  store i64 %"dest_len", i64* %"dest_len.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %"src_idx" = alloca i64
  store i64 0, i64* %"src_idx"
  %"dest_idx" = alloca i64
  store i64 0, i64* %"dest_idx"
  br label %"while.cond"
while.cond:
  %"src_idx_val" = load i64, i64* %"src_idx"
  %"src_len_val" = load i64, i64* %"src_len.1"
  %"lt" = icmp slt i64 %"src_idx_val", %"src_len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_val" = load i8*, i8** %"src.1"
  %".15" = ptrtoint i8* %"src_val" to i64
  %"src_idx_val.1" = load i64, i64* %"src_idx"
  %"add" = add i64 %".15", %"src_idx_val.1"
  %"token_addr" = alloca i64
  store i64 %"add", i64* %"token_addr"
  %"token_addr_val" = load i64, i64* %"token_addr"
  %".17" = inttoptr i64 %"token_addr_val" to i8*
  %"p_token" = alloca i8*
  store i8* %".17", i8** %"p_token"
  %"p_token_val" = load i8*, i8** %"p_token"
  %".19" = load i8, i8* %"p_token_val"
  %"token" = alloca i8
  store i8 %".19", i8* %"token"
  %"src_idx_val.2" = load i64, i64* %"src_idx"
  %"add.1" = add i64 %"src_idx_val.2", 1
  store i64 %"add.1", i64* %"src_idx"
  %"token_val" = load i8, i8* %"token"
  %".22" = zext i8 %"token_val" to i64
  %"token_int" = alloca i64
  store i64 %".22", i64* %"token_int"
  %"token_int_val" = load i64, i64* %"token_int"
  %"shr" = ashr i64 %"token_int_val", 4
  %"lit_len_nibble" = alloca i64
  store i64 %"shr", i64* %"lit_len_nibble"
  %"lit_len_nibble_val" = load i64, i64* %"lit_len_nibble"
  %"lit_len" = alloca i64
  store i64 %"lit_len_nibble_val", i64* %"lit_len"
  %"lit_len_nibble_val.1" = load i64, i64* %"lit_len_nibble"
  %"eq" = icmp eq i64 %"lit_len_nibble_val.1", 15
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %"dest_idx_val.9" = load i64, i64* %"dest_idx"
  ret i64 %"dest_idx_val.9"
if.then:
  %".27" = trunc i64 255 to i8
  %"more" = alloca i8
  store i8 %".27", i8* %"more"
  br label %"while.cond.1"
if.merge:
  %"i" = alloca i64
  store i64 0, i64* %"i"
  br label %"while.cond.2"
while.cond.1:
  %"more_val" = load i8, i8* %"more"
  %".30" = trunc i64 255 to i8
  %"eq.1" = icmp eq i8 %"more_val", %".30"
  br i1 %"eq.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"src_idx_val.3" = load i64, i64* %"src_idx"
  %"src_len_val.1" = load i64, i64* %"src_len.1"
  %"lt.1" = icmp slt i64 %"src_idx_val.3", %"src_len_val.1"
  br i1 %"lt.1", label %"if.then.1", label %"if.else"
while.end.1:
  br label %"if.merge"
if.then.1:
  %"src_val.1" = load i8*, i8** %"src.1"
  %".33" = ptrtoint i8* %"src_val.1" to i64
  %"src_idx_val.4" = load i64, i64* %"src_idx"
  %"add.2" = add i64 %".33", %"src_idx_val.4"
  %"addr" = alloca i64
  store i64 %"add.2", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".35" = inttoptr i64 %"addr_val" to i8*
  %"p_more" = alloca i8*
  store i8* %".35", i8** %"p_more"
  %"p_more_val" = load i8*, i8** %"p_more"
  %".37" = load i8, i8* %"p_more_val"
  store i8 %".37", i8* %"more"
  %"src_idx_val.5" = load i64, i64* %"src_idx"
  %"add.3" = add i64 %"src_idx_val.5", 1
  store i64 %"add.3", i64* %"src_idx"
  %"more_val.1" = load i8, i8* %"more"
  %".40" = zext i8 %"more_val.1" to i64
  %"more_int" = alloca i64
  store i64 %".40", i64* %"more_int"
  %"lit_len_val" = load i64, i64* %"lit_len"
  %"more_int_val" = load i64, i64* %"more_int"
  %"add.4" = add i64 %"lit_len_val", %"more_int_val"
  store i64 %"add.4", i64* %"lit_len"
  br label %"if.merge.1"
if.merge.1:
  br label %"while.cond.1"
if.else:
  %"err_val" = load i64, i64* %"err"
  ret i64 %"err_val"
while.cond.2:
  %"i_val" = load i64, i64* %"i"
  %"lit_len_val.1" = load i64, i64* %"lit_len"
  %"lt.2" = icmp slt i64 %"i_val", %"lit_len_val.1"
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"src_idx_val.6" = load i64, i64* %"src_idx"
  %"src_len_val.2" = load i64, i64* %"src_len.1"
  %"lt.3" = icmp slt i64 %"src_idx_val.6", %"src_len_val.2"
  br i1 %"lt.3", label %"if.then.2", label %"if.else.1"
while.end.2:
  %"src_idx_val.9" = load i64, i64* %"src_idx"
  %"src_len_val.3" = load i64, i64* %"src_len.1"
  %"eq.2" = icmp eq i64 %"src_idx_val.9", %"src_len_val.3"
  br i1 %"eq.2", label %"if.then.4", label %"if.merge.4"
if.then.2:
  %"dest_idx_val" = load i64, i64* %"dest_idx"
  %"dest_len_val" = load i64, i64* %"dest_len.1"
  %"lt.4" = icmp slt i64 %"dest_idx_val", %"dest_len_val"
  br i1 %"lt.4", label %"if.then.3", label %"if.else.2"
if.merge.2:
  %"i_val.1" = load i64, i64* %"i"
  %"add.9" = add i64 %"i_val.1", 1
  store i64 %"add.9", i64* %"i"
  br label %"while.cond.2"
if.else.1:
  %"err_val.2" = load i64, i64* %"err"
  ret i64 %"err_val.2"
if.then.3:
  %"src_val.2" = load i8*, i8** %"src.1"
  %".52" = ptrtoint i8* %"src_val.2" to i64
  %"src_idx_val.7" = load i64, i64* %"src_idx"
  %"add.5" = add i64 %".52", %"src_idx_val.7"
  %"src_addr" = alloca i64
  store i64 %"add.5", i64* %"src_addr"
  %"dest_val" = load i8*, i8** %"dest.1"
  %".54" = ptrtoint i8* %"dest_val" to i64
  %"dest_idx_val.1" = load i64, i64* %"dest_idx"
  %"add.6" = add i64 %".54", %"dest_idx_val.1"
  %"dest_addr" = alloca i64
  store i64 %"add.6", i64* %"dest_addr"
  %"src_addr_val" = load i64, i64* %"src_addr"
  %".56" = inttoptr i64 %"src_addr_val" to i8*
  %"p_src" = alloca i8*
  store i8* %".56", i8** %"p_src"
  %"dest_addr_val" = load i64, i64* %"dest_addr"
  %".58" = inttoptr i64 %"dest_addr_val" to i8*
  %"p_dest" = alloca i8*
  store i8* %".58", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".60" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".60", i8* %"p_dest_val"
  %"src_idx_val.8" = load i64, i64* %"src_idx"
  %"add.7" = add i64 %"src_idx_val.8", 1
  store i64 %"add.7", i64* %"src_idx"
  %"dest_idx_val.2" = load i64, i64* %"dest_idx"
  %"add.8" = add i64 %"dest_idx_val.2", 1
  store i64 %"add.8", i64* %"dest_idx"
  br label %"if.merge.3"
if.merge.3:
  br label %"if.merge.2"
if.else.2:
  %"err_val.1" = load i64, i64* %"err"
  ret i64 %"err_val.1"
if.then.4:
  %"dest_idx_val.3" = load i64, i64* %"dest_idx"
  ret i64 %"dest_idx_val.3"
if.merge.4:
  %"src_idx_val.10" = load i64, i64* %"src_idx"
  %"add.10" = add i64 %"src_idx_val.10", 2
  %"next_src_idx_2" = alloca i64
  store i64 %"add.10", i64* %"next_src_idx_2"
  %"next_src_idx_2_val" = load i64, i64* %"next_src_idx_2"
  %"src_len_val.4" = load i64, i64* %"src_len.1"
  %"gt" = icmp sgt i64 %"next_src_idx_2_val", %"src_len_val.4"
  br i1 %"gt", label %"if.then.5", label %"if.merge.5"
if.then.5:
  %"err_val.3" = load i64, i64* %"err"
  ret i64 %"err_val.3"
if.merge.5:
  %"src_val.3" = load i8*, i8** %"src.1"
  %".75" = ptrtoint i8* %"src_val.3" to i64
  %"src_idx_val.11" = load i64, i64* %"src_idx"
  %"add.11" = add i64 %".75", %"src_idx_val.11"
  %"offset_addr_low" = alloca i64
  store i64 %"add.11", i64* %"offset_addr_low"
  %"offset_addr_low_val" = load i64, i64* %"offset_addr_low"
  %".77" = inttoptr i64 %"offset_addr_low_val" to i8*
  %"p_offset_low" = alloca i8*
  store i8* %".77", i8** %"p_offset_low"
  %"p_offset_low_val" = load i8*, i8** %"p_offset_low"
  %".79" = load i8, i8* %"p_offset_low_val"
  %"offset_low" = alloca i8
  store i8 %".79", i8* %"offset_low"
  %"src_val.4" = load i8*, i8** %"src.1"
  %".81" = ptrtoint i8* %"src_val.4" to i64
  %"src_idx_val.12" = load i64, i64* %"src_idx"
  %"add.12" = add i64 %".81", %"src_idx_val.12"
  %"add.13" = add i64 %"add.12", 1
  %"offset_addr_high" = alloca i64
  store i64 %"add.13", i64* %"offset_addr_high"
  %"offset_addr_high_val" = load i64, i64* %"offset_addr_high"
  %".83" = inttoptr i64 %"offset_addr_high_val" to i8*
  %"p_offset_high" = alloca i8*
  store i8* %".83", i8** %"p_offset_high"
  %"p_offset_high_val" = load i8*, i8** %"p_offset_high"
  %".85" = load i8, i8* %"p_offset_high_val"
  %"offset_high" = alloca i8
  store i8 %".85", i8* %"offset_high"
  %"src_idx_val.13" = load i64, i64* %"src_idx"
  %"add.14" = add i64 %"src_idx_val.13", 2
  store i64 %"add.14", i64* %"src_idx"
  %"offset_low_val" = load i8, i8* %"offset_low"
  %".88" = zext i8 %"offset_low_val" to i64
  %"offset_low_int" = alloca i64
  store i64 %".88", i64* %"offset_low_int"
  %"offset_high_val" = load i8, i8* %"offset_high"
  %".90" = zext i8 %"offset_high_val" to i64
  %"offset_high_int" = alloca i64
  store i64 %".90", i64* %"offset_high_int"
  %"offset_high_int_val" = load i64, i64* %"offset_high_int"
  %"shl" = shl i64 %"offset_high_int_val", 8
  %"offset_high_shift" = alloca i64
  store i64 %"shl", i64* %"offset_high_shift"
  %"offset_low_int_val" = load i64, i64* %"offset_low_int"
  %"offset_high_shift_val" = load i64, i64* %"offset_high_shift"
  %"or" = or i64 %"offset_low_int_val", %"offset_high_shift_val"
  %"offset" = alloca i64
  store i64 %"or", i64* %"offset"
  %"offset_val" = load i64, i64* %"offset"
  %"eq.3" = icmp eq i64 %"offset_val", 0
  br i1 %"eq.3", label %"if.then.6", label %"if.merge.6"
if.then.6:
  %"err_val.4" = load i64, i64* %"err"
  ret i64 %"err_val.4"
if.merge.6:
  %"token_int_val.1" = load i64, i64* %"token_int"
  %"and" = and i64 %"token_int_val.1", 15
  %"match_len_nibble" = alloca i64
  store i64 %"and", i64* %"match_len_nibble"
  %"match_len_nibble_val" = load i64, i64* %"match_len_nibble"
  %"match_len" = alloca i64
  store i64 %"match_len_nibble_val", i64* %"match_len"
  %"match_len_nibble_val.1" = load i64, i64* %"match_len_nibble"
  %"eq.4" = icmp eq i64 %"match_len_nibble_val.1", 15
  br i1 %"eq.4", label %"if.then.7", label %"if.merge.7"
if.then.7:
  %".99" = trunc i64 255 to i8
  %"more_match" = alloca i8
  store i8 %".99", i8* %"more_match"
  br label %"while.cond.3"
if.merge.7:
  %"match_len_val.1" = load i64, i64* %"match_len"
  %"add.18" = add i64 %"match_len_val.1", 4
  %"full_match_len" = alloca i64
  store i64 %"add.18", i64* %"full_match_len"
  %"offset_val.1" = load i64, i64* %"offset"
  %"dest_idx_val.4" = load i64, i64* %"dest_idx"
  %"gt.1" = icmp sgt i64 %"offset_val.1", %"dest_idx_val.4"
  br i1 %"gt.1", label %"if.then.9", label %"if.merge.9"
while.cond.3:
  %"more_match_val" = load i8, i8* %"more_match"
  %".102" = trunc i64 255 to i8
  %"eq.5" = icmp eq i8 %"more_match_val", %".102"
  br i1 %"eq.5", label %"while.body.3", label %"while.end.3"
while.body.3:
  %"src_idx_val.14" = load i64, i64* %"src_idx"
  %"src_len_val.5" = load i64, i64* %"src_len.1"
  %"lt.5" = icmp slt i64 %"src_idx_val.14", %"src_len_val.5"
  br i1 %"lt.5", label %"if.then.8", label %"if.else.3"
while.end.3:
  br label %"if.merge.7"
if.then.8:
  %"src_val.5" = load i8*, i8** %"src.1"
  %".105" = ptrtoint i8* %"src_val.5" to i64
  %"src_idx_val.15" = load i64, i64* %"src_idx"
  %"add.15" = add i64 %".105", %"src_idx_val.15"
  %"addr.1" = alloca i64
  store i64 %"add.15", i64* %"addr.1"
  %"addr_val.1" = load i64, i64* %"addr.1"
  %".107" = inttoptr i64 %"addr_val.1" to i8*
  %"p_more.1" = alloca i8*
  store i8* %".107", i8** %"p_more.1"
  %"p_more_val.1" = load i8*, i8** %"p_more.1"
  %".109" = load i8, i8* %"p_more_val.1"
  store i8 %".109", i8* %"more_match"
  %"src_idx_val.16" = load i64, i64* %"src_idx"
  %"add.16" = add i64 %"src_idx_val.16", 1
  store i64 %"add.16", i64* %"src_idx"
  %"more_match_val.1" = load i8, i8* %"more_match"
  %".112" = zext i8 %"more_match_val.1" to i64
  %"more_match_int" = alloca i64
  store i64 %".112", i64* %"more_match_int"
  %"match_len_val" = load i64, i64* %"match_len"
  %"more_match_int_val" = load i64, i64* %"more_match_int"
  %"add.17" = add i64 %"match_len_val", %"more_match_int_val"
  store i64 %"add.17", i64* %"match_len"
  br label %"if.merge.8"
if.merge.8:
  br label %"while.cond.3"
if.else.3:
  %"err_val.5" = load i64, i64* %"err"
  ret i64 %"err_val.5"
if.then.9:
  %"err_val.6" = load i64, i64* %"err"
  ret i64 %"err_val.6"
if.merge.9:
  %"j" = alloca i64
  store i64 0, i64* %"j"
  br label %"while.cond.4"
while.cond.4:
  %"j_val" = load i64, i64* %"j"
  %"full_match_len_val" = load i64, i64* %"full_match_len"
  %"lt.6" = icmp slt i64 %"j_val", %"full_match_len_val"
  br i1 %"lt.6", label %"while.body.4", label %"while.end.4"
while.body.4:
  %"dest_idx_val.5" = load i64, i64* %"dest_idx"
  %"dest_len_val.1" = load i64, i64* %"dest_len.1"
  %"lt.7" = icmp slt i64 %"dest_idx_val.5", %"dest_len_val.1"
  br i1 %"lt.7", label %"if.then.10", label %"if.else.4"
while.end.4:
  br label %"while.cond"
if.then.10:
  %"dest_val.1" = load i8*, i8** %"dest.1"
  %".126" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_idx_val.6" = load i64, i64* %"dest_idx"
  %"add.19" = add i64 %".126", %"dest_idx_val.6"
  %"offset_val.2" = load i64, i64* %"offset"
  %"sub.1" = sub i64 %"add.19", %"offset_val.2"
  %"match_src_addr" = alloca i64
  store i64 %"sub.1", i64* %"match_src_addr"
  %"dest_val.2" = load i8*, i8** %"dest.1"
  %".128" = ptrtoint i8* %"dest_val.2" to i64
  %"dest_idx_val.7" = load i64, i64* %"dest_idx"
  %"add.20" = add i64 %".128", %"dest_idx_val.7"
  %"match_dest_addr" = alloca i64
  store i64 %"add.20", i64* %"match_dest_addr"
  %"match_src_addr_val" = load i64, i64* %"match_src_addr"
  %".130" = inttoptr i64 %"match_src_addr_val" to i8*
  %"p_match_src" = alloca i8*
  store i8* %".130", i8** %"p_match_src"
  %"match_dest_addr_val" = load i64, i64* %"match_dest_addr"
  %".132" = inttoptr i64 %"match_dest_addr_val" to i8*
  %"p_match_dest" = alloca i8*
  store i8* %".132", i8** %"p_match_dest"
  %"p_match_src_val" = load i8*, i8** %"p_match_src"
  %".134" = load i8, i8* %"p_match_src_val"
  %"p_match_dest_val" = load i8*, i8** %"p_match_dest"
  store i8 %".134", i8* %"p_match_dest_val"
  %"dest_idx_val.8" = load i64, i64* %"dest_idx"
  %"add.21" = add i64 %"dest_idx_val.8", 1
  store i64 %"add.21", i64* %"dest_idx"
  br label %"if.merge.10"
if.merge.10:
  %"j_val.1" = load i64, i64* %"j"
  %"add.22" = add i64 %"j_val.1", 1
  store i64 %"add.22", i64* %"j"
  br label %"while.cond.4"
if.else.4:
  %"err_val.7" = load i64, i64* %"err"
  ret i64 %"err_val.7"
}

define i64 @"lz4_compress"(i8* %"src", i8* %"dest", i64 %"src_len", i64 %"dest_len")
{
entry:
  %"src.1" = alloca i8*
  store i8* %"src", i8** %"src.1"
  %"dest.1" = alloca i8*
  store i8* %"dest", i8** %"dest.1"
  %"src_len.1" = alloca i64
  store i64 %"src_len", i64* %"src_len.1"
  %"dest_len.1" = alloca i64
  store i64 %"dest_len", i64* %"dest_len.1"
  %"sub" = sub i64 0, 1
  %"err" = alloca i64
  store i64 %"sub", i64* %"err"
  %"src_idx" = alloca i64
  store i64 0, i64* %"src_idx"
  %"dest_idx" = alloca i64
  store i64 0, i64* %"dest_idx"
  %"dest_len_val" = load i64, i64* %"dest_len.1"
  %"sub.1" = sub i64 %"dest_len_val", 1
  %"dest_limit" = alloca i64
  store i64 %"sub.1", i64* %"dest_limit"
  br label %"while.cond"
while.cond:
  %"src_idx_val" = load i64, i64* %"src_idx"
  %"src_len_val" = load i64, i64* %"src_len.1"
  %"lt" = icmp slt i64 %"src_idx_val", %"src_len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_len_val.1" = load i64, i64* %"src_len.1"
  %"next_run" = alloca i64
  store i64 %"src_len_val.1", i64* %"next_run"
  %"src_idx_val.1" = load i64, i64* %"src_idx"
  %"add" = add i64 %"src_idx_val.1", 3
  %"k" = alloca i64
  store i64 %"add", i64* %"k"
  %".18" = trunc i64 0 to i8
  %"found_run" = alloca i8
  store i8 %".18", i8* %"found_run"
  br label %"while.cond.1"
while.end:
  %"dest_idx_val.18" = load i64, i64* %"dest_idx"
  ret i64 %"dest_idx_val.18"
while.cond.1:
  %"k_val" = load i64, i64* %"k"
  %"src_len_val.2" = load i64, i64* %"src_len.1"
  %"lt.1" = icmp slt i64 %"k_val", %"src_len_val.2"
  br i1 %"lt.1", label %"while.body.1", label %"while.end.1"
while.body.1:
  %"src_val" = load i8*, i8** %"src.1"
  %".22" = ptrtoint i8* %"src_val" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.1" = add i64 %".22", %"k_val.1"
  %"addr_k" = alloca i64
  store i64 %"add.1", i64* %"addr_k"
  %"addr_k_val" = load i64, i64* %"addr_k"
  %".24" = inttoptr i64 %"addr_k_val" to i8*
  %"val0_ptr" = alloca i8*
  store i8* %".24", i8** %"val0_ptr"
  %"val0_ptr_val" = load i8*, i8** %"val0_ptr"
  %".26" = load i8, i8* %"val0_ptr_val"
  %"val0" = alloca i8
  store i8 %".26", i8* %"val0"
  %"addr_k_val.1" = load i64, i64* %"addr_k"
  %"sub.2" = sub i64 %"addr_k_val.1", 1
  %"offset1" = alloca i64
  store i64 %"sub.2", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".29" = inttoptr i64 %"offset1_val" to i8*
  %"val1_ptr" = alloca i8*
  store i8* %".29", i8** %"val1_ptr"
  %"val1_ptr_val" = load i8*, i8** %"val1_ptr"
  %".31" = load i8, i8* %"val1_ptr_val"
  %"val1" = alloca i8
  store i8 %".31", i8* %"val1"
  %"addr_k_val.2" = load i64, i64* %"addr_k"
  %"sub.3" = sub i64 %"addr_k_val.2", 2
  %"offset2" = alloca i64
  store i64 %"sub.3", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".34" = inttoptr i64 %"offset2_val" to i8*
  %"val2_ptr" = alloca i8*
  store i8* %".34", i8** %"val2_ptr"
  %"val2_ptr_val" = load i8*, i8** %"val2_ptr"
  %".36" = load i8, i8* %"val2_ptr_val"
  %"val2" = alloca i8
  store i8 %".36", i8* %"val2"
  %"addr_k_val.3" = load i64, i64* %"addr_k"
  %"sub.4" = sub i64 %"addr_k_val.3", 3
  %"offset3" = alloca i64
  store i64 %"sub.4", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".39" = inttoptr i64 %"offset3_val" to i8*
  %"val3_ptr" = alloca i8*
  store i8* %".39", i8** %"val3_ptr"
  %"val3_ptr_val" = load i8*, i8** %"val3_ptr"
  %".41" = load i8, i8* %"val3_ptr_val"
  %"val3" = alloca i8
  store i8 %".41", i8* %"val3"
  %"val0_val" = load i8, i8* %"val0"
  %"val1_val" = load i8, i8* %"val1"
  %"eq" = icmp eq i8 %"val0_val", %"val1_val"
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end.1:
  %"next_run_val" = load i64, i64* %"next_run"
  %"src_idx_val.2" = load i64, i64* %"src_idx"
  %"sub.6" = sub i64 %"next_run_val", %"src_idx_val.2"
  %"lit_len" = alloca i64
  store i64 %"sub.6", i64* %"lit_len"
  %"run_len" = alloca i64
  store i64 0, i64* %"run_len"
  %"found_run_val" = load i8, i8* %"found_run"
  %".57" = trunc i64 1 to i8
  %"eq.3" = icmp eq i8 %"found_run_val", %".57"
  br i1 %"eq.3", label %"if.then.3", label %"if.merge.3"
if.then:
  %"val1_val.1" = load i8, i8* %"val1"
  %"val2_val" = load i8, i8* %"val2"
  %"eq.1" = icmp eq i8 %"val1_val.1", %"val2_val"
  br i1 %"eq.1", label %"if.then.1", label %"if.merge.1"
if.merge:
  %"k_val.3" = load i64, i64* %"k"
  %"add.2" = add i64 %"k_val.3", 1
  store i64 %"add.2", i64* %"k"
  br label %"while.cond.1"
if.then.1:
  %"val2_val.1" = load i8, i8* %"val2"
  %"val3_val" = load i8, i8* %"val3"
  %"eq.2" = icmp eq i8 %"val2_val.1", %"val3_val"
  br i1 %"eq.2", label %"if.then.2", label %"if.merge.2"
if.merge.1:
  br label %"if.merge"
if.then.2:
  %"k_val.2" = load i64, i64* %"k"
  %"sub.5" = sub i64 %"k_val.2", 3
  store i64 %"sub.5", i64* %"next_run"
  %".47" = trunc i64 1 to i8
  store i8 %".47", i8* %"found_run"
  %"src_len_val.3" = load i64, i64* %"src_len.1"
  store i64 %"src_len_val.3", i64* %"k"
  br label %"if.merge.2"
if.merge.2:
  br label %"if.merge.1"
if.then.3:
  %"src_val.1" = load i8*, i8** %"src.1"
  %".59" = ptrtoint i8* %"src_val.1" to i64
  %"next_run_val.1" = load i64, i64* %"next_run"
  %"add.3" = add i64 %".59", %"next_run_val.1"
  %"start_addr" = alloca i64
  store i64 %"add.3", i64* %"start_addr"
  %"start_addr_val" = load i64, i64* %"start_addr"
  %".61" = inttoptr i64 %"start_addr_val" to i8*
  %"start_val_ptr" = alloca i8*
  store i8* %".61", i8** %"start_val_ptr"
  %"start_val_ptr_val" = load i8*, i8** %"start_val_ptr"
  %".63" = load i8, i8* %"start_val_ptr_val"
  %"start_val" = alloca i8
  store i8 %".63", i8* %"start_val"
  %"next_run_val.2" = load i64, i64* %"next_run"
  %"r" = alloca i64
  store i64 %"next_run_val.2", i64* %"r"
  %".66" = trunc i64 1 to i8
  %"matched" = alloca i8
  store i8 %".66", i8* %"matched"
  br label %"while.cond.2"
if.merge.3:
  %"lit_len_val" = load i64, i64* %"lit_len"
  %"token_lit" = alloca i64
  store i64 %"lit_len_val", i64* %"token_lit"
  %"lit_len_val.1" = load i64, i64* %"lit_len"
  %"gt" = icmp sgt i64 %"lit_len_val.1", 14
  br i1 %"gt", label %"if.then.6", label %"if.merge.6"
while.cond.2:
  %"r_val" = load i64, i64* %"r"
  %"src_len_val.4" = load i64, i64* %"src_len.1"
  %"lt.2" = icmp slt i64 %"r_val", %"src_len_val.4"
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"matched_val" = load i8, i8* %"matched"
  %".70" = trunc i64 1 to i8
  %"eq.4" = icmp eq i8 %"matched_val", %".70"
  br i1 %"eq.4", label %"if.then.4", label %"if.merge.4"
while.end.2:
  br label %"if.merge.3"
if.then.4:
  %"src_val.2" = load i8*, i8** %"src.1"
  %".72" = ptrtoint i8* %"src_val.2" to i64
  %"r_val.1" = load i64, i64* %"r"
  %"add.4" = add i64 %".72", %"r_val.1"
  %"r_addr" = alloca i64
  store i64 %"add.4", i64* %"r_addr"
  %"r_addr_val" = load i64, i64* %"r_addr"
  %".74" = inttoptr i64 %"r_addr_val" to i8*
  %"r_val_ptr" = alloca i8*
  store i8* %".74", i8** %"r_val_ptr"
  %"r_val_ptr_val" = load i8*, i8** %"r_val_ptr"
  %".76" = load i8, i8* %"r_val_ptr_val"
  %"r_val.2" = alloca i8
  store i8 %".76", i8* %"r_val.2"
  %"r_val_val" = load i8, i8* %"r_val.2"
  %"start_val_val" = load i8, i8* %"start_val"
  %"eq.5" = icmp eq i8 %"r_val_val", %"start_val_val"
  br i1 %"eq.5", label %"if.then.5", label %"if.else"
if.merge.4:
  %"r_val.3" = load i64, i64* %"r"
  %"add.6" = add i64 %"r_val.3", 1
  store i64 %"add.6", i64* %"r"
  br label %"while.cond.2"
if.then.5:
  %"run_len_val" = load i64, i64* %"run_len"
  %"add.5" = add i64 %"run_len_val", 1
  store i64 %"add.5", i64* %"run_len"
  br label %"if.merge.5"
if.merge.5:
  br label %"if.merge.4"
if.else:
  %".81" = trunc i64 0 to i8
  store i8 %".81", i8* %"matched"
  br label %"if.merge.5"
if.then.6:
  store i64 15, i64* %"token_lit"
  br label %"if.merge.6"
if.merge.6:
  %"token_match" = alloca i64
  store i64 0, i64* %"token_match"
  %"found_run_val.1" = load i8, i8* %"found_run"
  %".93" = trunc i64 1 to i8
  %"eq.6" = icmp eq i8 %"found_run_val.1", %".93"
  br i1 %"eq.6", label %"if.then.7", label %"if.merge.7"
if.then.7:
  %"run_len_val.1" = load i64, i64* %"run_len"
  %"sub.7" = sub i64 %"run_len_val.1", 4
  %"temp_match_len" = alloca i64
  store i64 %"sub.7", i64* %"temp_match_len"
  %"temp_match_len_val" = load i64, i64* %"temp_match_len"
  store i64 %"temp_match_len_val", i64* %"token_match"
  %"temp_match_len_val.1" = load i64, i64* %"temp_match_len"
  %"gt.1" = icmp sgt i64 %"temp_match_len_val.1", 14
  br i1 %"gt.1", label %"if.then.8", label %"if.merge.8"
if.merge.7:
  %"dest_idx_val" = load i64, i64* %"dest_idx"
  %"dest_limit_val" = load i64, i64* %"dest_limit"
  %"gt.2" = icmp sgt i64 %"dest_idx_val", %"dest_limit_val"
  br i1 %"gt.2", label %"if.then.9", label %"if.merge.9"
if.then.8:
  store i64 15, i64* %"token_match"
  br label %"if.merge.8"
if.merge.8:
  br label %"if.merge.7"
if.then.9:
  %"err_val" = load i64, i64* %"err"
  ret i64 %"err_val"
if.merge.9:
  %"dest_val" = load i8*, i8** %"dest.1"
  %".103" = ptrtoint i8* %"dest_val" to i64
  %"dest_idx_val.1" = load i64, i64* %"dest_idx"
  %"add.7" = add i64 %".103", %"dest_idx_val.1"
  %"token_dest_addr" = alloca i64
  store i64 %"add.7", i64* %"token_dest_addr"
  %"token_dest_addr_val" = load i64, i64* %"token_dest_addr"
  %".105" = inttoptr i64 %"token_dest_addr_val" to i8*
  %"p_token_dest" = alloca i8*
  store i8* %".105", i8** %"p_token_dest"
  %"token_lit_val" = load i64, i64* %"token_lit"
  %"shl" = shl i64 %"token_lit_val", 4
  %"token_lit_shift" = alloca i64
  store i64 %"shl", i64* %"token_lit_shift"
  %"token_lit_shift_val" = load i64, i64* %"token_lit_shift"
  %"token_match_val" = load i64, i64* %"token_match"
  %"or" = or i64 %"token_lit_shift_val", %"token_match_val"
  %"token_val" = alloca i64
  store i64 %"or", i64* %"token_val"
  %"token_val_val" = load i64, i64* %"token_val"
  %".109" = trunc i64 %"token_val_val" to i8
  %"p_token_dest_val" = load i8*, i8** %"p_token_dest"
  store i8 %".109", i8* %"p_token_dest_val"
  %"dest_idx_val.2" = load i64, i64* %"dest_idx"
  %"add.8" = add i64 %"dest_idx_val.2", 1
  store i64 %"add.8", i64* %"dest_idx"
  %"lit_len_val.2" = load i64, i64* %"lit_len"
  %"gt.3" = icmp sgt i64 %"lit_len_val.2", 14
  br i1 %"gt.3", label %"if.then.10", label %"if.merge.10"
if.then.10:
  %"lit_len_val.3" = load i64, i64* %"lit_len"
  %"sub.8" = sub i64 %"lit_len_val.3", 15
  %"remaining_lit" = alloca i64
  store i64 %"sub.8", i64* %"remaining_lit"
  %".114" = trunc i64 1 to i8
  %"loop_lit" = alloca i8
  store i8 %".114", i8* %"loop_lit"
  br label %"while.cond.3"
if.merge.10:
  %"l" = alloca i64
  store i64 0, i64* %"l"
  br label %"while.cond.4"
while.cond.3:
  %"loop_lit_val" = load i8, i8* %"loop_lit"
  %".117" = trunc i64 1 to i8
  %"eq.7" = icmp eq i8 %"loop_lit_val", %".117"
  br i1 %"eq.7", label %"while.body.3", label %"while.end.3"
while.body.3:
  %"dest_idx_val.3" = load i64, i64* %"dest_idx"
  %"dest_limit_val.1" = load i64, i64* %"dest_limit"
  %"gt.4" = icmp sgt i64 %"dest_idx_val.3", %"dest_limit_val.1"
  br i1 %"gt.4", label %"if.then.11", label %"if.merge.11"
while.end.3:
  br label %"if.merge.10"
if.then.11:
  %"err_val.1" = load i64, i64* %"err"
  ret i64 %"err_val.1"
if.merge.11:
  %"dest_val.1" = load i8*, i8** %"dest.1"
  %".121" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_idx_val.4" = load i64, i64* %"dest_idx"
  %"add.9" = add i64 %".121", %"dest_idx_val.4"
  %"rem_dest_addr" = alloca i64
  store i64 %"add.9", i64* %"rem_dest_addr"
  %"rem_dest_addr_val" = load i64, i64* %"rem_dest_addr"
  %".123" = inttoptr i64 %"rem_dest_addr_val" to i8*
  %"p_rem_dest" = alloca i8*
  store i8* %".123", i8** %"p_rem_dest"
  %"remaining_lit_val" = load i64, i64* %"remaining_lit"
  %"gt.5" = icmp sgt i64 %"remaining_lit_val", 254
  br i1 %"gt.5", label %"if.then.12", label %"if.else.1"
if.then.12:
  %".126" = trunc i64 255 to i8
  %"p_rem_dest_val" = load i8*, i8** %"p_rem_dest"
  store i8 %".126", i8* %"p_rem_dest_val"
  %"dest_idx_val.5" = load i64, i64* %"dest_idx"
  %"add.10" = add i64 %"dest_idx_val.5", 1
  store i64 %"add.10", i64* %"dest_idx"
  %"remaining_lit_val.1" = load i64, i64* %"remaining_lit"
  %"sub.9" = sub i64 %"remaining_lit_val.1", 255
  store i64 %"sub.9", i64* %"remaining_lit"
  br label %"if.merge.12"
if.merge.12:
  br label %"while.cond.3"
if.else.1:
  %"remaining_lit_val.2" = load i64, i64* %"remaining_lit"
  %".131" = trunc i64 %"remaining_lit_val.2" to i8
  %"p_rem_dest_val.1" = load i8*, i8** %"p_rem_dest"
  store i8 %".131", i8* %"p_rem_dest_val.1"
  %"dest_idx_val.6" = load i64, i64* %"dest_idx"
  %"add.11" = add i64 %"dest_idx_val.6", 1
  store i64 %"add.11", i64* %"dest_idx"
  %".134" = trunc i64 0 to i8
  store i8 %".134", i8* %"loop_lit"
  br label %"if.merge.12"
while.cond.4:
  %"l_val" = load i64, i64* %"l"
  %"lit_len_val.4" = load i64, i64* %"lit_len"
  %"lt.3" = icmp slt i64 %"l_val", %"lit_len_val.4"
  br i1 %"lt.3", label %"while.body.4", label %"while.end.4"
while.body.4:
  %"dest_idx_val.7" = load i64, i64* %"dest_idx"
  %"dest_limit_val.2" = load i64, i64* %"dest_limit"
  %"gt.6" = icmp sgt i64 %"dest_idx_val.7", %"dest_limit_val.2"
  br i1 %"gt.6", label %"if.then.13", label %"if.merge.13"
while.end.4:
  %"found_run_val.2" = load i8, i8* %"found_run"
  %".157" = trunc i64 1 to i8
  %"eq.8" = icmp eq i8 %"found_run_val.2", %".157"
  br i1 %"eq.8", label %"if.then.14", label %"if.else.2"
if.then.13:
  %"err_val.2" = load i64, i64* %"err"
  ret i64 %"err_val.2"
if.merge.13:
  %"src_val.3" = load i8*, i8** %"src.1"
  %".144" = ptrtoint i8* %"src_val.3" to i64
  %"src_idx_val.3" = load i64, i64* %"src_idx"
  %"add.12" = add i64 %".144", %"src_idx_val.3"
  %"l_val.1" = load i64, i64* %"l"
  %"add.13" = add i64 %"add.12", %"l_val.1"
  %"lit_src_addr" = alloca i64
  store i64 %"add.13", i64* %"lit_src_addr"
  %"dest_val.2" = load i8*, i8** %"dest.1"
  %".146" = ptrtoint i8* %"dest_val.2" to i64
  %"dest_idx_val.8" = load i64, i64* %"dest_idx"
  %"add.14" = add i64 %".146", %"dest_idx_val.8"
  %"lit_dest_addr" = alloca i64
  store i64 %"add.14", i64* %"lit_dest_addr"
  %"lit_src_addr_val" = load i64, i64* %"lit_src_addr"
  %".148" = inttoptr i64 %"lit_src_addr_val" to i8*
  %"p_lit_src" = alloca i8*
  store i8* %".148", i8** %"p_lit_src"
  %"lit_dest_addr_val" = load i64, i64* %"lit_dest_addr"
  %".150" = inttoptr i64 %"lit_dest_addr_val" to i8*
  %"p_lit_dest" = alloca i8*
  store i8* %".150", i8** %"p_lit_dest"
  %"p_lit_src_val" = load i8*, i8** %"p_lit_src"
  %".152" = load i8, i8* %"p_lit_src_val"
  %"p_lit_dest_val" = load i8*, i8** %"p_lit_dest"
  store i8 %".152", i8* %"p_lit_dest_val"
  %"dest_idx_val.9" = load i64, i64* %"dest_idx"
  %"add.15" = add i64 %"dest_idx_val.9", 1
  store i64 %"add.15", i64* %"dest_idx"
  %"l_val.2" = load i64, i64* %"l"
  %"add.16" = add i64 %"l_val.2", 1
  store i64 %"add.16", i64* %"l"
  br label %"while.cond.4"
if.then.14:
  %"dest_idx_val.10" = load i64, i64* %"dest_idx"
  %"add.17" = add i64 %"dest_idx_val.10", 2
  %"next_dest_idx_2" = alloca i64
  store i64 %"add.17", i64* %"next_dest_idx_2"
  %"next_dest_idx_2_val" = load i64, i64* %"next_dest_idx_2"
  %"dest_len_val.1" = load i64, i64* %"dest_len.1"
  %"gt.7" = icmp sgt i64 %"next_dest_idx_2_val", %"dest_len_val.1"
  br i1 %"gt.7", label %"if.then.15", label %"if.merge.15"
if.merge.14:
  br label %"while.cond"
if.else.2:
  %"src_idx_val.5" = load i64, i64* %"src_idx"
  %"lit_len_val.6" = load i64, i64* %"lit_len"
  %"add.27" = add i64 %"src_idx_val.5", %"lit_len_val.6"
  store i64 %"add.27", i64* %"src_idx"
  br label %"if.merge.14"
if.then.15:
  %"err_val.3" = load i64, i64* %"err"
  ret i64 %"err_val.3"
if.merge.15:
  %"dest_val.3" = load i8*, i8** %"dest.1"
  %".162" = ptrtoint i8* %"dest_val.3" to i64
  %"dest_idx_val.11" = load i64, i64* %"dest_idx"
  %"add.18" = add i64 %".162", %"dest_idx_val.11"
  %"offset_low_addr" = alloca i64
  store i64 %"add.18", i64* %"offset_low_addr"
  %"offset_low_addr_val" = load i64, i64* %"offset_low_addr"
  %".164" = inttoptr i64 %"offset_low_addr_val" to i8*
  %"p_offset_low" = alloca i8*
  store i8* %".164", i8** %"p_offset_low"
  %".166" = trunc i64 1 to i8
  %"p_offset_low_val" = load i8*, i8** %"p_offset_low"
  store i8 %".166", i8* %"p_offset_low_val"
  %"dest_val.4" = load i8*, i8** %"dest.1"
  %".168" = ptrtoint i8* %"dest_val.4" to i64
  %"dest_idx_val.12" = load i64, i64* %"dest_idx"
  %"add.19" = add i64 %".168", %"dest_idx_val.12"
  %"add.20" = add i64 %"add.19", 1
  %"offset_high_addr" = alloca i64
  store i64 %"add.20", i64* %"offset_high_addr"
  %"offset_high_addr_val" = load i64, i64* %"offset_high_addr"
  %".170" = inttoptr i64 %"offset_high_addr_val" to i8*
  %"p_offset_high" = alloca i8*
  store i8* %".170", i8** %"p_offset_high"
  %".172" = trunc i64 0 to i8
  %"p_offset_high_val" = load i8*, i8** %"p_offset_high"
  store i8 %".172", i8* %"p_offset_high_val"
  %"dest_idx_val.13" = load i64, i64* %"dest_idx"
  %"add.21" = add i64 %"dest_idx_val.13", 2
  store i64 %"add.21", i64* %"dest_idx"
  %"run_len_val.2" = load i64, i64* %"run_len"
  %"sub.10" = sub i64 %"run_len_val.2", 4
  %"match_len_val" = alloca i64
  store i64 %"sub.10", i64* %"match_len_val"
  %"match_len_val_val" = load i64, i64* %"match_len_val"
  %"gt.8" = icmp sgt i64 %"match_len_val_val", 14
  br i1 %"gt.8", label %"if.then.16", label %"if.merge.16"
if.then.16:
  %"match_len_val_val.1" = load i64, i64* %"match_len_val"
  %"sub.11" = sub i64 %"match_len_val_val.1", 15
  %"remaining_match" = alloca i64
  store i64 %"sub.11", i64* %"remaining_match"
  %".178" = trunc i64 1 to i8
  %"loop_match" = alloca i8
  store i8 %".178", i8* %"loop_match"
  br label %"while.cond.5"
if.merge.16:
  %"src_idx_val.4" = load i64, i64* %"src_idx"
  %"lit_len_val.5" = load i64, i64* %"lit_len"
  %"add.25" = add i64 %"src_idx_val.4", %"lit_len_val.5"
  %"run_len_val.3" = load i64, i64* %"run_len"
  %"add.26" = add i64 %"add.25", %"run_len_val.3"
  store i64 %"add.26", i64* %"src_idx"
  br label %"if.merge.14"
while.cond.5:
  %"loop_match_val" = load i8, i8* %"loop_match"
  %".181" = trunc i64 1 to i8
  %"eq.9" = icmp eq i8 %"loop_match_val", %".181"
  br i1 %"eq.9", label %"while.body.5", label %"while.end.5"
while.body.5:
  %"dest_idx_val.14" = load i64, i64* %"dest_idx"
  %"dest_limit_val.3" = load i64, i64* %"dest_limit"
  %"gt.9" = icmp sgt i64 %"dest_idx_val.14", %"dest_limit_val.3"
  br i1 %"gt.9", label %"if.then.17", label %"if.merge.17"
while.end.5:
  br label %"if.merge.16"
if.then.17:
  %"err_val.4" = load i64, i64* %"err"
  ret i64 %"err_val.4"
if.merge.17:
  %"dest_val.5" = load i8*, i8** %"dest.1"
  %".185" = ptrtoint i8* %"dest_val.5" to i64
  %"dest_idx_val.15" = load i64, i64* %"dest_idx"
  %"add.22" = add i64 %".185", %"dest_idx_val.15"
  %"rem_dest_addr.1" = alloca i64
  store i64 %"add.22", i64* %"rem_dest_addr.1"
  %"rem_dest_addr_val.1" = load i64, i64* %"rem_dest_addr.1"
  %".187" = inttoptr i64 %"rem_dest_addr_val.1" to i8*
  %"p_rem_dest.1" = alloca i8*
  store i8* %".187", i8** %"p_rem_dest.1"
  %"remaining_match_val" = load i64, i64* %"remaining_match"
  %"gt.10" = icmp sgt i64 %"remaining_match_val", 254
  br i1 %"gt.10", label %"if.then.18", label %"if.else.3"
if.then.18:
  %".190" = trunc i64 255 to i8
  %"p_rem_dest_val.2" = load i8*, i8** %"p_rem_dest.1"
  store i8 %".190", i8* %"p_rem_dest_val.2"
  %"dest_idx_val.16" = load i64, i64* %"dest_idx"
  %"add.23" = add i64 %"dest_idx_val.16", 1
  store i64 %"add.23", i64* %"dest_idx"
  %"remaining_match_val.1" = load i64, i64* %"remaining_match"
  %"sub.12" = sub i64 %"remaining_match_val.1", 255
  store i64 %"sub.12", i64* %"remaining_match"
  br label %"if.merge.18"
if.merge.18:
  br label %"while.cond.5"
if.else.3:
  %"remaining_match_val.2" = load i64, i64* %"remaining_match"
  %".195" = trunc i64 %"remaining_match_val.2" to i8
  %"p_rem_dest_val.3" = load i8*, i8** %"p_rem_dest.1"
  store i8 %".195", i8* %"p_rem_dest_val.3"
  %"dest_idx_val.17" = load i64, i64* %"dest_idx"
  %"add.24" = add i64 %"dest_idx_val.17", 1
  store i64 %"add.24", i64* %"dest_idx"
  %".198" = trunc i64 0 to i8
  store i8 %".198", i8* %"loop_match"
  br label %"if.merge.18"
}
