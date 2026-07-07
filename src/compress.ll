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
  %"token_addr" = alloca i64
  store i64 0, i64* %"token_addr"
  %".14" = inttoptr i64 0 to i8*
  %"p_token" = alloca i8*
  store i8* %".14", i8** %"p_token"
  %".16" = trunc i64 0 to i8
  %"token" = alloca i8
  store i8 %".16", i8* %"token"
  %"token_int" = alloca i64
  store i64 0, i64* %"token_int"
  %"lit_len_nibble" = alloca i64
  store i64 0, i64* %"lit_len_nibble"
  %"lit_len" = alloca i64
  store i64 0, i64* %"lit_len"
  %".21" = trunc i64 0 to i8
  %"more" = alloca i8
  store i8 %".21", i8* %"more"
  %"addr" = alloca i64
  store i64 0, i64* %"addr"
  %".24" = inttoptr i64 0 to i8*
  %"p_more" = alloca i8*
  store i8* %".24", i8** %"p_more"
  %"more_int" = alloca i64
  store i64 0, i64* %"more_int"
  %"i" = alloca i64
  store i64 0, i64* %"i"
  %"src_addr" = alloca i64
  store i64 0, i64* %"src_addr"
  %"dest_addr" = alloca i64
  store i64 0, i64* %"dest_addr"
  %".30" = inttoptr i64 0 to i8*
  %"p_src" = alloca i8*
  store i8* %".30", i8** %"p_src"
  %".32" = inttoptr i64 0 to i8*
  %"p_dest" = alloca i8*
  store i8* %".32", i8** %"p_dest"
  %"next_src_idx_2" = alloca i64
  store i64 0, i64* %"next_src_idx_2"
  %"offset_addr_low" = alloca i64
  store i64 0, i64* %"offset_addr_low"
  %".36" = inttoptr i64 0 to i8*
  %"p_offset_low" = alloca i8*
  store i8* %".36", i8** %"p_offset_low"
  %".38" = trunc i64 0 to i8
  %"offset_low" = alloca i8
  store i8 %".38", i8* %"offset_low"
  %"offset_addr_high" = alloca i64
  store i64 0, i64* %"offset_addr_high"
  %".41" = inttoptr i64 0 to i8*
  %"p_offset_high" = alloca i8*
  store i8* %".41", i8** %"p_offset_high"
  %".43" = trunc i64 0 to i8
  %"offset_high" = alloca i8
  store i8 %".43", i8* %"offset_high"
  %"offset_low_int" = alloca i64
  store i64 0, i64* %"offset_low_int"
  %"offset_high_int" = alloca i64
  store i64 0, i64* %"offset_high_int"
  %"offset_high_shift" = alloca i64
  store i64 0, i64* %"offset_high_shift"
  %"offset" = alloca i64
  store i64 0, i64* %"offset"
  %"match_len_nibble" = alloca i64
  store i64 0, i64* %"match_len_nibble"
  %"match_len" = alloca i64
  store i64 0, i64* %"match_len"
  %".51" = trunc i64 0 to i8
  %"more_match" = alloca i8
  store i8 %".51", i8* %"more_match"
  %"more_match_int" = alloca i64
  store i64 0, i64* %"more_match_int"
  %"full_match_len" = alloca i64
  store i64 0, i64* %"full_match_len"
  %"j" = alloca i64
  store i64 0, i64* %"j"
  %"match_src_addr" = alloca i64
  store i64 0, i64* %"match_src_addr"
  %"match_dest_addr" = alloca i64
  store i64 0, i64* %"match_dest_addr"
  %".58" = inttoptr i64 0 to i8*
  %"p_match_src" = alloca i8*
  store i8* %".58", i8** %"p_match_src"
  %".60" = inttoptr i64 0 to i8*
  %"p_match_dest" = alloca i8*
  store i8* %".60", i8** %"p_match_dest"
  br label %"while.cond"
while.cond:
  %"src_idx_val" = load i64, i64* %"src_idx"
  %"src_len_val" = load i64, i64* %"src_len.1"
  %"lt" = icmp slt i64 %"src_idx_val", %"src_len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_val" = load i8*, i8** %"src.1"
  %".64" = ptrtoint i8* %"src_val" to i64
  %"src_idx_val.1" = load i64, i64* %"src_idx"
  %"add" = add i64 %".64", %"src_idx_val.1"
  store i64 %"add", i64* %"token_addr"
  %"token_addr_val" = load i64, i64* %"token_addr"
  %".66" = inttoptr i64 %"token_addr_val" to i8*
  store i8* %".66", i8** %"p_token"
  %"p_token_val" = load i8*, i8** %"p_token"
  %".68" = load i8, i8* %"p_token_val"
  store i8 %".68", i8* %"token"
  %"src_idx_val.2" = load i64, i64* %"src_idx"
  %"add.1" = add i64 %"src_idx_val.2", 1
  store i64 %"add.1", i64* %"src_idx"
  %"token_val" = load i8, i8* %"token"
  %".71" = zext i8 %"token_val" to i64
  store i64 %".71", i64* %"token_int"
  %"token_int_val" = load i64, i64* %"token_int"
  %"shr" = ashr i64 %"token_int_val", 4
  store i64 %"shr", i64* %"lit_len_nibble"
  %"lit_len_nibble_val" = load i64, i64* %"lit_len_nibble"
  store i64 %"lit_len_nibble_val", i64* %"lit_len"
  %"lit_len_nibble_val.1" = load i64, i64* %"lit_len_nibble"
  %"eq" = icmp eq i64 %"lit_len_nibble_val.1", 15
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end:
  %"dest_idx_val.9" = load i64, i64* %"dest_idx"
  ret i64 %"dest_idx_val.9"
if.then:
  %".76" = trunc i64 255 to i8
  store i8 %".76", i8* %"more"
  br label %"while.cond.1"
if.merge:
  store i64 0, i64* %"i"
  br label %"while.cond.2"
while.cond.1:
  %"more_val" = load i8, i8* %"more"
  %".79" = trunc i64 255 to i8
  %"eq.1" = icmp eq i8 %"more_val", %".79"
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
  %".82" = ptrtoint i8* %"src_val.1" to i64
  %"src_idx_val.4" = load i64, i64* %"src_idx"
  %"add.2" = add i64 %".82", %"src_idx_val.4"
  store i64 %"add.2", i64* %"addr"
  %"addr_val" = load i64, i64* %"addr"
  %".84" = inttoptr i64 %"addr_val" to i8*
  store i8* %".84", i8** %"p_more"
  %"p_more_val" = load i8*, i8** %"p_more"
  %".86" = load i8, i8* %"p_more_val"
  store i8 %".86", i8* %"more"
  %"src_idx_val.5" = load i64, i64* %"src_idx"
  %"add.3" = add i64 %"src_idx_val.5", 1
  store i64 %"add.3", i64* %"src_idx"
  %"more_val.1" = load i8, i8* %"more"
  %".89" = zext i8 %"more_val.1" to i64
  store i64 %".89", i64* %"more_int"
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
  %".101" = ptrtoint i8* %"src_val.2" to i64
  %"src_idx_val.7" = load i64, i64* %"src_idx"
  %"add.5" = add i64 %".101", %"src_idx_val.7"
  store i64 %"add.5", i64* %"src_addr"
  %"dest_val" = load i8*, i8** %"dest.1"
  %".103" = ptrtoint i8* %"dest_val" to i64
  %"dest_idx_val.1" = load i64, i64* %"dest_idx"
  %"add.6" = add i64 %".103", %"dest_idx_val.1"
  store i64 %"add.6", i64* %"dest_addr"
  %"src_addr_val" = load i64, i64* %"src_addr"
  %".105" = inttoptr i64 %"src_addr_val" to i8*
  store i8* %".105", i8** %"p_src"
  %"dest_addr_val" = load i64, i64* %"dest_addr"
  %".107" = inttoptr i64 %"dest_addr_val" to i8*
  store i8* %".107", i8** %"p_dest"
  %"p_src_val" = load i8*, i8** %"p_src"
  %".109" = load i8, i8* %"p_src_val"
  %"p_dest_val" = load i8*, i8** %"p_dest"
  store i8 %".109", i8* %"p_dest_val"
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
  %".124" = ptrtoint i8* %"src_val.3" to i64
  %"src_idx_val.11" = load i64, i64* %"src_idx"
  %"add.11" = add i64 %".124", %"src_idx_val.11"
  store i64 %"add.11", i64* %"offset_addr_low"
  %"offset_addr_low_val" = load i64, i64* %"offset_addr_low"
  %".126" = inttoptr i64 %"offset_addr_low_val" to i8*
  store i8* %".126", i8** %"p_offset_low"
  %"p_offset_low_val" = load i8*, i8** %"p_offset_low"
  %".128" = load i8, i8* %"p_offset_low_val"
  store i8 %".128", i8* %"offset_low"
  %"src_val.4" = load i8*, i8** %"src.1"
  %".130" = ptrtoint i8* %"src_val.4" to i64
  %"src_idx_val.12" = load i64, i64* %"src_idx"
  %"add.12" = add i64 %".130", %"src_idx_val.12"
  %"add.13" = add i64 %"add.12", 1
  store i64 %"add.13", i64* %"offset_addr_high"
  %"offset_addr_high_val" = load i64, i64* %"offset_addr_high"
  %".132" = inttoptr i64 %"offset_addr_high_val" to i8*
  store i8* %".132", i8** %"p_offset_high"
  %"p_offset_high_val" = load i8*, i8** %"p_offset_high"
  %".134" = load i8, i8* %"p_offset_high_val"
  store i8 %".134", i8* %"offset_high"
  %"src_idx_val.13" = load i64, i64* %"src_idx"
  %"add.14" = add i64 %"src_idx_val.13", 2
  store i64 %"add.14", i64* %"src_idx"
  %"offset_low_val" = load i8, i8* %"offset_low"
  %".137" = zext i8 %"offset_low_val" to i64
  store i64 %".137", i64* %"offset_low_int"
  %"offset_high_val" = load i8, i8* %"offset_high"
  %".139" = zext i8 %"offset_high_val" to i64
  store i64 %".139", i64* %"offset_high_int"
  %"offset_high_int_val" = load i64, i64* %"offset_high_int"
  %"shl" = shl i64 %"offset_high_int_val", 8
  store i64 %"shl", i64* %"offset_high_shift"
  %"offset_low_int_val" = load i64, i64* %"offset_low_int"
  %"offset_high_shift_val" = load i64, i64* %"offset_high_shift"
  %"or" = or i64 %"offset_low_int_val", %"offset_high_shift_val"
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
  store i64 %"and", i64* %"match_len_nibble"
  %"match_len_nibble_val" = load i64, i64* %"match_len_nibble"
  store i64 %"match_len_nibble_val", i64* %"match_len"
  %"match_len_nibble_val.1" = load i64, i64* %"match_len_nibble"
  %"eq.4" = icmp eq i64 %"match_len_nibble_val.1", 15
  br i1 %"eq.4", label %"if.then.7", label %"if.merge.7"
if.then.7:
  %".148" = trunc i64 255 to i8
  store i8 %".148", i8* %"more_match"
  br label %"while.cond.3"
if.merge.7:
  %"match_len_val.1" = load i64, i64* %"match_len"
  %"add.18" = add i64 %"match_len_val.1", 4
  store i64 %"add.18", i64* %"full_match_len"
  %"offset_val.1" = load i64, i64* %"offset"
  %"dest_idx_val.4" = load i64, i64* %"dest_idx"
  %"gt.1" = icmp sgt i64 %"offset_val.1", %"dest_idx_val.4"
  br i1 %"gt.1", label %"if.then.9", label %"if.merge.9"
while.cond.3:
  %"more_match_val" = load i8, i8* %"more_match"
  %".151" = trunc i64 255 to i8
  %"eq.5" = icmp eq i8 %"more_match_val", %".151"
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
  %".154" = ptrtoint i8* %"src_val.5" to i64
  %"src_idx_val.15" = load i64, i64* %"src_idx"
  %"add.15" = add i64 %".154", %"src_idx_val.15"
  store i64 %"add.15", i64* %"addr"
  %"addr_val.1" = load i64, i64* %"addr"
  %".156" = inttoptr i64 %"addr_val.1" to i8*
  store i8* %".156", i8** %"p_more"
  %"p_more_val.1" = load i8*, i8** %"p_more"
  %".158" = load i8, i8* %"p_more_val.1"
  store i8 %".158", i8* %"more_match"
  %"src_idx_val.16" = load i64, i64* %"src_idx"
  %"add.16" = add i64 %"src_idx_val.16", 1
  store i64 %"add.16", i64* %"src_idx"
  %"more_match_val.1" = load i8, i8* %"more_match"
  %".161" = zext i8 %"more_match_val.1" to i64
  store i64 %".161", i64* %"more_match_int"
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
  %".175" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_idx_val.6" = load i64, i64* %"dest_idx"
  %"add.19" = add i64 %".175", %"dest_idx_val.6"
  %"offset_val.2" = load i64, i64* %"offset"
  %"sub.1" = sub i64 %"add.19", %"offset_val.2"
  store i64 %"sub.1", i64* %"match_src_addr"
  %"dest_val.2" = load i8*, i8** %"dest.1"
  %".177" = ptrtoint i8* %"dest_val.2" to i64
  %"dest_idx_val.7" = load i64, i64* %"dest_idx"
  %"add.20" = add i64 %".177", %"dest_idx_val.7"
  store i64 %"add.20", i64* %"match_dest_addr"
  %"match_src_addr_val" = load i64, i64* %"match_src_addr"
  %".179" = inttoptr i64 %"match_src_addr_val" to i8*
  store i8* %".179", i8** %"p_match_src"
  %"match_dest_addr_val" = load i64, i64* %"match_dest_addr"
  %".181" = inttoptr i64 %"match_dest_addr_val" to i8*
  store i8* %".181", i8** %"p_match_dest"
  %"p_match_src_val" = load i8*, i8** %"p_match_src"
  %".183" = load i8, i8* %"p_match_src_val"
  %"p_match_dest_val" = load i8*, i8** %"p_match_dest"
  store i8 %".183", i8* %"p_match_dest_val"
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
  %"next_run" = alloca i64
  store i64 0, i64* %"next_run"
  %"k" = alloca i64
  store i64 0, i64* %"k"
  %".16" = trunc i64 0 to i8
  %"found_run" = alloca i8
  store i8 %".16", i8* %"found_run"
  %"addr_k" = alloca i64
  store i64 0, i64* %"addr_k"
  %".19" = inttoptr i64 0 to i8*
  %"val0_ptr" = alloca i8*
  store i8* %".19", i8** %"val0_ptr"
  %".21" = trunc i64 0 to i8
  %"val0" = alloca i8
  store i8 %".21", i8* %"val0"
  %"offset1" = alloca i64
  store i64 0, i64* %"offset1"
  %".24" = inttoptr i64 0 to i8*
  %"val1_ptr" = alloca i8*
  store i8* %".24", i8** %"val1_ptr"
  %".26" = trunc i64 0 to i8
  %"val1" = alloca i8
  store i8 %".26", i8* %"val1"
  %"offset2" = alloca i64
  store i64 0, i64* %"offset2"
  %".29" = inttoptr i64 0 to i8*
  %"val2_ptr" = alloca i8*
  store i8* %".29", i8** %"val2_ptr"
  %".31" = trunc i64 0 to i8
  %"val2" = alloca i8
  store i8 %".31", i8* %"val2"
  %"offset3" = alloca i64
  store i64 0, i64* %"offset3"
  %".34" = inttoptr i64 0 to i8*
  %"val3_ptr" = alloca i8*
  store i8* %".34", i8** %"val3_ptr"
  %".36" = trunc i64 0 to i8
  %"val3" = alloca i8
  store i8 %".36", i8* %"val3"
  %"lit_len" = alloca i64
  store i64 0, i64* %"lit_len"
  %"run_len" = alloca i64
  store i64 0, i64* %"run_len"
  %"start_addr" = alloca i64
  store i64 0, i64* %"start_addr"
  %".41" = inttoptr i64 0 to i8*
  %"start_val_ptr" = alloca i8*
  store i8* %".41", i8** %"start_val_ptr"
  %".43" = trunc i64 0 to i8
  %"start_val" = alloca i8
  store i8 %".43", i8* %"start_val"
  %"r" = alloca i64
  store i64 0, i64* %"r"
  %".46" = trunc i64 0 to i8
  %"matched" = alloca i8
  store i8 %".46", i8* %"matched"
  %"r_addr" = alloca i64
  store i64 0, i64* %"r_addr"
  %".49" = inttoptr i64 0 to i8*
  %"r_val_ptr" = alloca i8*
  store i8* %".49", i8** %"r_val_ptr"
  %".51" = trunc i64 0 to i8
  %"r_val" = alloca i8
  store i8 %".51", i8* %"r_val"
  %"token_lit" = alloca i64
  store i64 0, i64* %"token_lit"
  %"token_match" = alloca i64
  store i64 0, i64* %"token_match"
  %"temp_match_len" = alloca i64
  store i64 0, i64* %"temp_match_len"
  %"token_dest_addr" = alloca i64
  store i64 0, i64* %"token_dest_addr"
  %".57" = inttoptr i64 0 to i8*
  %"p_token_dest" = alloca i8*
  store i8* %".57", i8** %"p_token_dest"
  %"token_lit_shift" = alloca i64
  store i64 0, i64* %"token_lit_shift"
  %"token_val" = alloca i64
  store i64 0, i64* %"token_val"
  %"remaining_lit" = alloca i64
  store i64 0, i64* %"remaining_lit"
  %".62" = trunc i64 0 to i8
  %"loop_lit" = alloca i8
  store i8 %".62", i8* %"loop_lit"
  %"rem_dest_addr" = alloca i64
  store i64 0, i64* %"rem_dest_addr"
  %".65" = inttoptr i64 0 to i8*
  %"p_rem_dest" = alloca i8*
  store i8* %".65", i8** %"p_rem_dest"
  %"l" = alloca i64
  store i64 0, i64* %"l"
  %"lit_src_addr" = alloca i64
  store i64 0, i64* %"lit_src_addr"
  %"lit_dest_addr" = alloca i64
  store i64 0, i64* %"lit_dest_addr"
  %".70" = inttoptr i64 0 to i8*
  %"p_lit_src" = alloca i8*
  store i8* %".70", i8** %"p_lit_src"
  %".72" = inttoptr i64 0 to i8*
  %"p_lit_dest" = alloca i8*
  store i8* %".72", i8** %"p_lit_dest"
  %"next_dest_idx_2" = alloca i64
  store i64 0, i64* %"next_dest_idx_2"
  %"offset_low_addr" = alloca i64
  store i64 0, i64* %"offset_low_addr"
  %".76" = inttoptr i64 0 to i8*
  %"p_offset_low" = alloca i8*
  store i8* %".76", i8** %"p_offset_low"
  %"offset_high_addr" = alloca i64
  store i64 0, i64* %"offset_high_addr"
  %".79" = inttoptr i64 0 to i8*
  %"p_offset_high" = alloca i8*
  store i8* %".79", i8** %"p_offset_high"
  %"match_len_val" = alloca i64
  store i64 0, i64* %"match_len_val"
  %"remaining_match" = alloca i64
  store i64 0, i64* %"remaining_match"
  %".83" = trunc i64 0 to i8
  %"loop_match" = alloca i8
  store i8 %".83", i8* %"loop_match"
  br label %"while.cond"
while.cond:
  %"src_idx_val" = load i64, i64* %"src_idx"
  %"src_len_val" = load i64, i64* %"src_len.1"
  %"lt" = icmp slt i64 %"src_idx_val", %"src_len_val"
  br i1 %"lt", label %"while.body", label %"while.end"
while.body:
  %"src_len_val.1" = load i64, i64* %"src_len.1"
  store i64 %"src_len_val.1", i64* %"next_run"
  %"src_idx_val.1" = load i64, i64* %"src_idx"
  %"add" = add i64 %"src_idx_val.1", 3
  store i64 %"add", i64* %"k"
  %".89" = trunc i64 0 to i8
  store i8 %".89", i8* %"found_run"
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
  %".93" = ptrtoint i8* %"src_val" to i64
  %"k_val.1" = load i64, i64* %"k"
  %"add.1" = add i64 %".93", %"k_val.1"
  store i64 %"add.1", i64* %"addr_k"
  %"addr_k_val" = load i64, i64* %"addr_k"
  %".95" = inttoptr i64 %"addr_k_val" to i8*
  store i8* %".95", i8** %"val0_ptr"
  %"val0_ptr_val" = load i8*, i8** %"val0_ptr"
  %".97" = load i8, i8* %"val0_ptr_val"
  store i8 %".97", i8* %"val0"
  %"addr_k_val.1" = load i64, i64* %"addr_k"
  %"sub.2" = sub i64 %"addr_k_val.1", 1
  store i64 %"sub.2", i64* %"offset1"
  %"offset1_val" = load i64, i64* %"offset1"
  %".100" = inttoptr i64 %"offset1_val" to i8*
  store i8* %".100", i8** %"val1_ptr"
  %"val1_ptr_val" = load i8*, i8** %"val1_ptr"
  %".102" = load i8, i8* %"val1_ptr_val"
  store i8 %".102", i8* %"val1"
  %"addr_k_val.2" = load i64, i64* %"addr_k"
  %"sub.3" = sub i64 %"addr_k_val.2", 2
  store i64 %"sub.3", i64* %"offset2"
  %"offset2_val" = load i64, i64* %"offset2"
  %".105" = inttoptr i64 %"offset2_val" to i8*
  store i8* %".105", i8** %"val2_ptr"
  %"val2_ptr_val" = load i8*, i8** %"val2_ptr"
  %".107" = load i8, i8* %"val2_ptr_val"
  store i8 %".107", i8* %"val2"
  %"addr_k_val.3" = load i64, i64* %"addr_k"
  %"sub.4" = sub i64 %"addr_k_val.3", 3
  store i64 %"sub.4", i64* %"offset3"
  %"offset3_val" = load i64, i64* %"offset3"
  %".110" = inttoptr i64 %"offset3_val" to i8*
  store i8* %".110", i8** %"val3_ptr"
  %"val3_ptr_val" = load i8*, i8** %"val3_ptr"
  %".112" = load i8, i8* %"val3_ptr_val"
  store i8 %".112", i8* %"val3"
  %"val0_val" = load i8, i8* %"val0"
  %"val1_val" = load i8, i8* %"val1"
  %"eq" = icmp eq i8 %"val0_val", %"val1_val"
  br i1 %"eq", label %"if.then", label %"if.merge"
while.end.1:
  %"next_run_val" = load i64, i64* %"next_run"
  %"src_idx_val.2" = load i64, i64* %"src_idx"
  %"sub.6" = sub i64 %"next_run_val", %"src_idx_val.2"
  store i64 %"sub.6", i64* %"lit_len"
  store i64 0, i64* %"run_len"
  %"found_run_val" = load i8, i8* %"found_run"
  %".128" = trunc i64 1 to i8
  %"eq.3" = icmp eq i8 %"found_run_val", %".128"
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
  %".118" = trunc i64 1 to i8
  store i8 %".118", i8* %"found_run"
  %"src_len_val.3" = load i64, i64* %"src_len.1"
  store i64 %"src_len_val.3", i64* %"k"
  br label %"if.merge.2"
if.merge.2:
  br label %"if.merge.1"
if.then.3:
  %"src_val.1" = load i8*, i8** %"src.1"
  %".130" = ptrtoint i8* %"src_val.1" to i64
  %"next_run_val.1" = load i64, i64* %"next_run"
  %"add.3" = add i64 %".130", %"next_run_val.1"
  store i64 %"add.3", i64* %"start_addr"
  %"start_addr_val" = load i64, i64* %"start_addr"
  %".132" = inttoptr i64 %"start_addr_val" to i8*
  store i8* %".132", i8** %"start_val_ptr"
  %"start_val_ptr_val" = load i8*, i8** %"start_val_ptr"
  %".134" = load i8, i8* %"start_val_ptr_val"
  store i8 %".134", i8* %"start_val"
  %"next_run_val.2" = load i64, i64* %"next_run"
  store i64 %"next_run_val.2", i64* %"r"
  %".137" = trunc i64 1 to i8
  store i8 %".137", i8* %"matched"
  br label %"while.cond.2"
if.merge.3:
  %"lit_len_val" = load i64, i64* %"lit_len"
  store i64 %"lit_len_val", i64* %"token_lit"
  %"lit_len_val.1" = load i64, i64* %"lit_len"
  %"gt" = icmp sgt i64 %"lit_len_val.1", 14
  br i1 %"gt", label %"if.then.6", label %"if.merge.6"
while.cond.2:
  %"r_val.1" = load i64, i64* %"r"
  %"src_len_val.4" = load i64, i64* %"src_len.1"
  %"lt.2" = icmp slt i64 %"r_val.1", %"src_len_val.4"
  br i1 %"lt.2", label %"while.body.2", label %"while.end.2"
while.body.2:
  %"matched_val" = load i8, i8* %"matched"
  %".141" = trunc i64 1 to i8
  %"eq.4" = icmp eq i8 %"matched_val", %".141"
  br i1 %"eq.4", label %"if.then.4", label %"if.merge.4"
while.end.2:
  br label %"if.merge.3"
if.then.4:
  %"src_val.2" = load i8*, i8** %"src.1"
  %".143" = ptrtoint i8* %"src_val.2" to i64
  %"r_val.2" = load i64, i64* %"r"
  %"add.4" = add i64 %".143", %"r_val.2"
  store i64 %"add.4", i64* %"r_addr"
  %"r_addr_val" = load i64, i64* %"r_addr"
  %".145" = inttoptr i64 %"r_addr_val" to i8*
  store i8* %".145", i8** %"r_val_ptr"
  %"r_val_ptr_val" = load i8*, i8** %"r_val_ptr"
  %".147" = load i8, i8* %"r_val_ptr_val"
  store i8 %".147", i8* %"r_val"
  %"r_val_val" = load i8, i8* %"r_val"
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
  %".152" = trunc i64 0 to i8
  store i8 %".152", i8* %"matched"
  br label %"if.merge.5"
if.then.6:
  store i64 15, i64* %"token_lit"
  br label %"if.merge.6"
if.merge.6:
  store i64 0, i64* %"token_match"
  %"found_run_val.1" = load i8, i8* %"found_run"
  %".164" = trunc i64 1 to i8
  %"eq.6" = icmp eq i8 %"found_run_val.1", %".164"
  br i1 %"eq.6", label %"if.then.7", label %"if.merge.7"
if.then.7:
  %"run_len_val.1" = load i64, i64* %"run_len"
  %"sub.7" = sub i64 %"run_len_val.1", 4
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
  %".174" = ptrtoint i8* %"dest_val" to i64
  %"dest_idx_val.1" = load i64, i64* %"dest_idx"
  %"add.7" = add i64 %".174", %"dest_idx_val.1"
  store i64 %"add.7", i64* %"token_dest_addr"
  %"token_dest_addr_val" = load i64, i64* %"token_dest_addr"
  %".176" = inttoptr i64 %"token_dest_addr_val" to i8*
  store i8* %".176", i8** %"p_token_dest"
  %"token_lit_val" = load i64, i64* %"token_lit"
  %"shl" = shl i64 %"token_lit_val", 4
  store i64 %"shl", i64* %"token_lit_shift"
  %"token_lit_shift_val" = load i64, i64* %"token_lit_shift"
  %"token_match_val" = load i64, i64* %"token_match"
  %"or" = or i64 %"token_lit_shift_val", %"token_match_val"
  store i64 %"or", i64* %"token_val"
  %"token_val_val" = load i64, i64* %"token_val"
  %".180" = trunc i64 %"token_val_val" to i8
  %"p_token_dest_val" = load i8*, i8** %"p_token_dest"
  store i8 %".180", i8* %"p_token_dest_val"
  %"dest_idx_val.2" = load i64, i64* %"dest_idx"
  %"add.8" = add i64 %"dest_idx_val.2", 1
  store i64 %"add.8", i64* %"dest_idx"
  %"lit_len_val.2" = load i64, i64* %"lit_len"
  %"gt.3" = icmp sgt i64 %"lit_len_val.2", 14
  br i1 %"gt.3", label %"if.then.10", label %"if.merge.10"
if.then.10:
  %"lit_len_val.3" = load i64, i64* %"lit_len"
  %"sub.8" = sub i64 %"lit_len_val.3", 15
  store i64 %"sub.8", i64* %"remaining_lit"
  %".185" = trunc i64 1 to i8
  store i8 %".185", i8* %"loop_lit"
  br label %"while.cond.3"
if.merge.10:
  store i64 0, i64* %"l"
  br label %"while.cond.4"
while.cond.3:
  %"loop_lit_val" = load i8, i8* %"loop_lit"
  %".188" = trunc i64 1 to i8
  %"eq.7" = icmp eq i8 %"loop_lit_val", %".188"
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
  %".192" = ptrtoint i8* %"dest_val.1" to i64
  %"dest_idx_val.4" = load i64, i64* %"dest_idx"
  %"add.9" = add i64 %".192", %"dest_idx_val.4"
  store i64 %"add.9", i64* %"rem_dest_addr"
  %"rem_dest_addr_val" = load i64, i64* %"rem_dest_addr"
  %".194" = inttoptr i64 %"rem_dest_addr_val" to i8*
  store i8* %".194", i8** %"p_rem_dest"
  %"remaining_lit_val" = load i64, i64* %"remaining_lit"
  %"gt.5" = icmp sgt i64 %"remaining_lit_val", 254
  br i1 %"gt.5", label %"if.then.12", label %"if.else.1"
if.then.12:
  %".197" = trunc i64 255 to i8
  %"p_rem_dest_val" = load i8*, i8** %"p_rem_dest"
  store i8 %".197", i8* %"p_rem_dest_val"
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
  %".202" = trunc i64 %"remaining_lit_val.2" to i8
  %"p_rem_dest_val.1" = load i8*, i8** %"p_rem_dest"
  store i8 %".202", i8* %"p_rem_dest_val.1"
  %"dest_idx_val.6" = load i64, i64* %"dest_idx"
  %"add.11" = add i64 %"dest_idx_val.6", 1
  store i64 %"add.11", i64* %"dest_idx"
  %".205" = trunc i64 0 to i8
  store i8 %".205", i8* %"loop_lit"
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
  %".228" = trunc i64 1 to i8
  %"eq.8" = icmp eq i8 %"found_run_val.2", %".228"
  br i1 %"eq.8", label %"if.then.14", label %"if.else.2"
if.then.13:
  %"err_val.2" = load i64, i64* %"err"
  ret i64 %"err_val.2"
if.merge.13:
  %"src_val.3" = load i8*, i8** %"src.1"
  %".215" = ptrtoint i8* %"src_val.3" to i64
  %"src_idx_val.3" = load i64, i64* %"src_idx"
  %"add.12" = add i64 %".215", %"src_idx_val.3"
  %"l_val.1" = load i64, i64* %"l"
  %"add.13" = add i64 %"add.12", %"l_val.1"
  store i64 %"add.13", i64* %"lit_src_addr"
  %"dest_val.2" = load i8*, i8** %"dest.1"
  %".217" = ptrtoint i8* %"dest_val.2" to i64
  %"dest_idx_val.8" = load i64, i64* %"dest_idx"
  %"add.14" = add i64 %".217", %"dest_idx_val.8"
  store i64 %"add.14", i64* %"lit_dest_addr"
  %"lit_src_addr_val" = load i64, i64* %"lit_src_addr"
  %".219" = inttoptr i64 %"lit_src_addr_val" to i8*
  store i8* %".219", i8** %"p_lit_src"
  %"lit_dest_addr_val" = load i64, i64* %"lit_dest_addr"
  %".221" = inttoptr i64 %"lit_dest_addr_val" to i8*
  store i8* %".221", i8** %"p_lit_dest"
  %"p_lit_src_val" = load i8*, i8** %"p_lit_src"
  %".223" = load i8, i8* %"p_lit_src_val"
  %"p_lit_dest_val" = load i8*, i8** %"p_lit_dest"
  store i8 %".223", i8* %"p_lit_dest_val"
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
  %".233" = ptrtoint i8* %"dest_val.3" to i64
  %"dest_idx_val.11" = load i64, i64* %"dest_idx"
  %"add.18" = add i64 %".233", %"dest_idx_val.11"
  store i64 %"add.18", i64* %"offset_low_addr"
  %"offset_low_addr_val" = load i64, i64* %"offset_low_addr"
  %".235" = inttoptr i64 %"offset_low_addr_val" to i8*
  store i8* %".235", i8** %"p_offset_low"
  %".237" = trunc i64 1 to i8
  %"p_offset_low_val" = load i8*, i8** %"p_offset_low"
  store i8 %".237", i8* %"p_offset_low_val"
  %"dest_val.4" = load i8*, i8** %"dest.1"
  %".239" = ptrtoint i8* %"dest_val.4" to i64
  %"dest_idx_val.12" = load i64, i64* %"dest_idx"
  %"add.19" = add i64 %".239", %"dest_idx_val.12"
  %"add.20" = add i64 %"add.19", 1
  store i64 %"add.20", i64* %"offset_high_addr"
  %"offset_high_addr_val" = load i64, i64* %"offset_high_addr"
  %".241" = inttoptr i64 %"offset_high_addr_val" to i8*
  store i8* %".241", i8** %"p_offset_high"
  %".243" = trunc i64 0 to i8
  %"p_offset_high_val" = load i8*, i8** %"p_offset_high"
  store i8 %".243", i8* %"p_offset_high_val"
  %"dest_idx_val.13" = load i64, i64* %"dest_idx"
  %"add.21" = add i64 %"dest_idx_val.13", 2
  store i64 %"add.21", i64* %"dest_idx"
  %"run_len_val.2" = load i64, i64* %"run_len"
  %"sub.10" = sub i64 %"run_len_val.2", 4
  store i64 %"sub.10", i64* %"match_len_val"
  %"match_len_val_val" = load i64, i64* %"match_len_val"
  %"gt.8" = icmp sgt i64 %"match_len_val_val", 14
  br i1 %"gt.8", label %"if.then.16", label %"if.merge.16"
if.then.16:
  %"match_len_val_val.1" = load i64, i64* %"match_len_val"
  %"sub.11" = sub i64 %"match_len_val_val.1", 15
  store i64 %"sub.11", i64* %"remaining_match"
  %".249" = trunc i64 1 to i8
  store i8 %".249", i8* %"loop_match"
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
  %".252" = trunc i64 1 to i8
  %"eq.9" = icmp eq i8 %"loop_match_val", %".252"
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
  %".256" = ptrtoint i8* %"dest_val.5" to i64
  %"dest_idx_val.15" = load i64, i64* %"dest_idx"
  %"add.22" = add i64 %".256", %"dest_idx_val.15"
  store i64 %"add.22", i64* %"rem_dest_addr"
  %"rem_dest_addr_val.1" = load i64, i64* %"rem_dest_addr"
  %".258" = inttoptr i64 %"rem_dest_addr_val.1" to i8*
  store i8* %".258", i8** %"p_rem_dest"
  %"remaining_match_val" = load i64, i64* %"remaining_match"
  %"gt.10" = icmp sgt i64 %"remaining_match_val", 254
  br i1 %"gt.10", label %"if.then.18", label %"if.else.3"
if.then.18:
  %".261" = trunc i64 255 to i8
  %"p_rem_dest_val.2" = load i8*, i8** %"p_rem_dest"
  store i8 %".261", i8* %"p_rem_dest_val.2"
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
  %".266" = trunc i64 %"remaining_match_val.2" to i8
  %"p_rem_dest_val.3" = load i8*, i8** %"p_rem_dest"
  store i8 %".266", i8* %"p_rem_dest_val.3"
  %"dest_idx_val.17" = load i64, i64* %"dest_idx"
  %"add.24" = add i64 %"dest_idx_val.17", 1
  store i64 %"add.24", i64* %"dest_idx"
  %".269" = trunc i64 0 to i8
  store i8 %".269", i8* %"loop_match"
  br label %"if.merge.18"
}
