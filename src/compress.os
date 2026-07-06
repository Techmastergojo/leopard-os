# compress.os - LZ4 Decompressor & Compressor for LeopardOS

# Decompresses src buffer to dest buffer. Returns decompressed size, or -1 on error.
@unsafe
fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int:
    let err: int = 0 - 1
    let mut src_idx: int = 0
    let mut dest_idx: int = 0
    
    while src_idx < src_len:
        # Read the token byte
        let token_addr: int = src as int + src_idx
        let p_token: ptr[u8] = token_addr as ptr[u8]
        let token: u8 = *p_token
        src_idx = src_idx + 1
        
        let token_int: int = token as int
        
        # 1. Extract literal length (high 4 bits)
        let lit_len_nibble: int = token_int >> 4
        let mut lit_len: int = lit_len_nibble
        
        if lit_len_nibble == 15:
            # Read extra literal length bytes
            let mut more: u8 = 255 as u8
            while more == 255 as u8:
                if src_idx < src_len:
                    let addr: int = src as int + src_idx
                    let p_more: ptr[u8] = addr as ptr[u8]
                    more = *p_more
                    src_idx = src_idx + 1
                    let more_int: int = more as int
                    lit_len = lit_len + more_int
                else:
                    return err
                    
        # 2. Copy literals to dest
        let mut i: int = 0
        while i < lit_len:
            if src_idx < src_len:
                if dest_idx < dest_len:
                    let src_addr: int = src as int + src_idx
                    let dest_addr: int = dest as int + dest_idx
                    
                    let p_src: ptr[u8] = src_addr as ptr[u8]
                    let p_dest: ptr[u8] = dest_addr as ptr[u8]
                    *p_dest = *p_src
                    
                    src_idx = src_idx + 1
                    dest_idx = dest_idx + 1
                else:
                    return err
            else:
                return err
            i = i + 1
            
        if src_idx == src_len:
            # Reached end of block (last literals have no match offset)
            return dest_idx
            
        # 3. Read 2-byte match offset (little-endian u16)
        let next_src_idx_2: int = src_idx + 2
        if next_src_idx_2 > src_len:
            return err
            
        let offset_addr_low: int = src as int + src_idx
        let p_offset_low: ptr[u8] = offset_addr_low as ptr[u8]
        let offset_low: u8 = *p_offset_low
        
        let offset_addr_high: int = src as int + src_idx + 1
        let p_offset_high: ptr[u8] = offset_addr_high as ptr[u8]
        let offset_high: u8 = *p_offset_high
        
        src_idx = src_idx + 2
        
        let offset_low_int: int = offset_low as int
        let offset_high_int: int = offset_high as int
        let offset_high_shift: int = offset_high_int << 8
        let offset: int = offset_low_int | offset_high_shift
        
        if offset == 0:
            return err
            
        # 4. Extract match length (low 4 bits of token)
        let match_len_nibble: int = token_int & 15
        let mut match_len: int = match_len_nibble
        
        if match_len_nibble == 15:
            let mut more_match: u8 = 255 as u8
            while more_match == 255 as u8:
                if src_idx < src_len:
                    let addr: int = src as int + src_idx
                    let p_more: ptr[u8] = addr as ptr[u8]
                    more_match = *p_more
                    src_idx = src_idx + 1
                    let more_match_int: int = more_match as int
                    match_len = match_len + more_match_int
                else:
                    return err
                    
        # Match length has a baseline offset of 4
        let full_match_len: int = match_len + 4
        
        # Verify that match offset is within range of written dest data
        if offset > dest_idx:
            return err
            
        # 5. Copy match bytes (handling overlap copy)
        let mut j: int = 0
        while j < full_match_len:
            if dest_idx < dest_len:
                let match_src_addr: int = dest as int + dest_idx - offset
                let match_dest_addr: int = dest as int + dest_idx
                
                let p_match_src: ptr[u8] = match_src_addr as ptr[u8]
                let p_match_dest: ptr[u8] = match_dest_addr as ptr[u8]
                *p_match_dest = *p_match_src
                
                dest_idx = dest_idx + 1
            else:
                return err
            j = j + 1
            
    return dest_idx

# Compresses src buffer to dest buffer. Returns compressed size, or -1 on error.
@unsafe
fn lz4_compress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int:
    let err: int = 0 - 1
    let mut src_idx: int = 0
    let mut dest_idx: int = 0
    let dest_limit: int = dest_len - 1
    
    while src_idx < src_len:
        # Find next run of 4 identical bytes
        let mut next_run: int = src_len
        let mut k: int = src_idx + 3
        let mut found_run: u8 = 0 as u8
        
        while k < src_len:
            let addr_k: int = src as int + k
            let val0_ptr: ptr[u8] = addr_k as ptr[u8]
            let val0: u8 = *val0_ptr
            
            let offset1: int = addr_k - 1
            let val1_ptr: ptr[u8] = offset1 as ptr[u8]
            let val1: u8 = *val1_ptr
            
            let offset2: int = addr_k - 2
            let val2_ptr: ptr[u8] = offset2 as ptr[u8]
            let val2: u8 = *val2_ptr
            
            let offset3: int = addr_k - 3
            let val3_ptr: ptr[u8] = offset3 as ptr[u8]
            let val3: u8 = *val3_ptr
            
            if val0 == val1:
                if val1 == val2:
                    if val2 == val3:
                        next_run = k - 3
                        found_run = 1 as u8
                        k = src_len # break loop
            k = k + 1
            
        let lit_len: int = next_run - src_idx
        
        # Calculate run length if found
        let mut run_len: int = 0
        if found_run == 1 as u8:
            let start_addr: int = src as int + next_run
            let start_val_ptr: ptr[u8] = start_addr as ptr[u8]
            let start_val: u8 = *start_val_ptr
            
            let mut r: int = next_run
            let mut matched: u8 = 1 as u8
            while r < src_len:
                if matched == 1 as u8:
                    let r_addr: int = src as int + r
                    let r_val_ptr: ptr[u8] = r_addr as ptr[u8]
                    let r_val: u8 = *r_val_ptr
                    if r_val == start_val:
                        run_len = run_len + 1
                    else:
                        matched = 0 as u8
                r = r + 1
                
        # 1. Prepare token literal length field
        let mut token_lit: int = lit_len
        if lit_len > 14:
            token_lit = 15
            
        # 2. Prepare token match length field
        let mut token_match: int = 0
        if found_run == 1 as u8:
            let temp_match_len: int = run_len - 4
            token_match = temp_match_len
            if temp_match_len > 14:
                token_match = 15
                
        # 3. Write token byte
        if dest_idx > dest_limit:
            return err
            
        let token_dest_addr: int = dest as int + dest_idx
        let p_token_dest: ptr[u8] = token_dest_addr as ptr[u8]
        let token_lit_shift: int = token_lit << 4
        let token_val: int = token_lit_shift | token_match
        *p_token_dest = token_val as u8
        dest_idx = dest_idx + 1
        
        # 4. Write extra literal length bytes
        if lit_len > 14:
            let mut remaining_lit: int = lit_len - 15
            let mut loop_lit: u8 = 1 as u8
            while loop_lit == 1 as u8:
                if dest_idx > dest_limit:
                    return err
                let rem_dest_addr: int = dest as int + dest_idx
                let p_rem_dest: ptr[u8] = rem_dest_addr as ptr[u8]
                if remaining_lit > 254:
                    *p_rem_dest = 255 as u8
                    dest_idx = dest_idx + 1
                    remaining_lit = remaining_lit - 255
                else:
                    *p_rem_dest = remaining_lit as u8
                    dest_idx = dest_idx + 1
                    loop_lit = 0 as u8
                    
        # 5. Write literal bytes
        let mut l: int = 0
        while l < lit_len:
            if dest_idx > dest_limit:
                return err
            let lit_src_addr: int = src as int + src_idx + l
            let lit_dest_addr: int = dest as int + dest_idx
            
            let p_lit_src: ptr[u8] = lit_src_addr as ptr[u8]
            let p_lit_dest: ptr[u8] = lit_dest_addr as ptr[u8]
            *p_lit_dest = *p_lit_src
            
            dest_idx = dest_idx + 1
            l = l + 1
            
        # 6. Write match details (offset & extra match length)
        if found_run == 1 as u8:
            let next_dest_idx_2: int = dest_idx + 2
            if next_dest_idx_2 > dest_len:
                return err
                
            # Offset is always 1 (Run Length repeat)
            let offset_low_addr: int = dest as int + dest_idx
            let p_offset_low: ptr[u8] = offset_low_addr as ptr[u8]
            *p_offset_low = 1 as u8
            
            let offset_high_addr: int = dest as int + dest_idx + 1
            let p_offset_high: ptr[u8] = offset_high_addr as ptr[u8]
            *p_offset_high = 0 as u8
            
            dest_idx = dest_idx + 2
            
            let match_len_val: int = run_len - 4
            if match_len_val > 14:
                let mut remaining_match: int = match_len_val - 15
                let mut loop_match: u8 = 1 as u8
                while loop_match == 1 as u8:
                    if dest_idx > dest_limit:
                        return err
                    let rem_dest_addr: int = dest as int + dest_idx
                    let p_rem_dest: ptr[u8] = rem_dest_addr as ptr[u8]
                    if remaining_match > 254:
                        *p_rem_dest = 255 as u8
                        dest_idx = dest_idx + 1
                        remaining_match = remaining_match - 255
                    else:
                        *p_rem_dest = remaining_match as u8
                        dest_idx = dest_idx + 1
                        loop_match = 0 as u8
                        
            # Advance src_idx by processed literal + run length
            src_idx = src_idx + lit_len + run_len
        else:
            # Advance src_idx by processed literals only
            src_idx = src_idx + lit_len
            
    return dest_idx
