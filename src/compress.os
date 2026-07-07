# compress.os - LZ4 Decompressor & Compressor for LeopardOS

# Decompresses src buffer to dest buffer. Returns decompressed size, or -1 on error.
@unsafe
fn lz4_decompress(src: ptr, dest: ptr, src_len: int, dest_len: int) -> int:
    let err: int = 0 - 1
    let mut src_idx: int = 0
    let mut dest_idx: int = 0
    
    # Declare variables used inside loops outside to avoid stack exhaustion
    let mut token_addr: int = 0
    let mut p_token: ptr[u8] = 0 as ptr[u8]
    let mut token: u8 = 0 as u8
    let mut token_int: int = 0
    let mut lit_len_nibble: int = 0
    let mut lit_len: int = 0
    let mut more: u8 = 0 as u8
    let mut addr: int = 0
    let mut p_more: ptr[u8] = 0 as ptr[u8]
    let mut more_int: int = 0
    let mut i: int = 0
    let mut src_addr: int = 0
    let mut dest_addr: int = 0
    let mut p_src: ptr[u8] = 0 as ptr[u8]
    let mut p_dest: ptr[u8] = 0 as ptr[u8]
    let mut next_src_idx_2: int = 0
    let mut offset_addr_low: int = 0
    let mut p_offset_low: ptr[u8] = 0 as ptr[u8]
    let mut offset_low: u8 = 0 as u8
    let mut offset_addr_high: int = 0
    let mut p_offset_high: ptr[u8] = 0 as ptr[u8]
    let mut offset_high: u8 = 0 as u8
    let mut offset_low_int: int = 0
    let mut offset_high_int: int = 0
    let mut offset_high_shift: int = 0
    let mut offset: int = 0
    let mut match_len_nibble: int = 0
    let mut match_len: int = 0
    let mut more_match: u8 = 0 as u8
    let mut more_match_int: int = 0
    let mut full_match_len: int = 0
    let mut j: int = 0
    let mut match_src_addr: int = 0
    let mut match_dest_addr: int = 0
    let mut p_match_src: ptr[u8] = 0 as ptr[u8]
    let mut p_match_dest: ptr[u8] = 0 as ptr[u8]

    while src_idx < src_len:
        # Read the token byte
        token_addr = src as int + src_idx
        p_token = token_addr as ptr[u8]
        token = *p_token
        src_idx = src_idx + 1
        
        token_int = token as int
        
        # 1. Extract literal length (high 4 bits)
        lit_len_nibble = token_int >> 4
        lit_len = lit_len_nibble
        
        if lit_len_nibble == 15:
            # Read extra literal length bytes
            more = 255 as u8
            while more == 255 as u8:
                if src_idx < src_len:
                    addr = src as int + src_idx
                    p_more = addr as ptr[u8]
                    more = *p_more
                    src_idx = src_idx + 1
                    more_int = more as int
                    lit_len = lit_len + more_int
                else:
                    return err
                    
        # 2. Copy literals to dest
        i = 0
        while i < lit_len:
            if src_idx < src_len:
                if dest_idx < dest_len:
                    src_addr = src as int + src_idx
                    dest_addr = dest as int + dest_idx
                    
                    p_src = src_addr as ptr[u8]
                    p_dest = dest_addr as ptr[u8]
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
        next_src_idx_2 = src_idx + 2
        if next_src_idx_2 > src_len:
            return err
            
        offset_addr_low = src as int + src_idx
        p_offset_low = offset_addr_low as ptr[u8]
        offset_low = *p_offset_low
        
        offset_addr_high = src as int + src_idx + 1
        p_offset_high = offset_addr_high as ptr[u8]
        offset_high = *p_offset_high
        
        src_idx = src_idx + 2
        
        offset_low_int = offset_low as int
        offset_high_int = offset_high as int
        offset_high_shift = offset_high_int << 8
        offset = offset_low_int | offset_high_shift
        
        if offset == 0:
            return err
            
        # 4. Extract match length (low 4 bits of token)
        match_len_nibble = token_int & 15
        match_len = match_len_nibble
        
        if match_len_nibble == 15:
            more_match = 255 as u8
            while more_match == 255 as u8:
                if src_idx < src_len:
                    addr = src as int + src_idx
                    p_more = addr as ptr[u8]
                    more_match = *p_more
                    src_idx = src_idx + 1
                    more_match_int = more_match as int
                    match_len = match_len + more_match_int
                else:
                    return err
                    
        # Match length has a baseline offset of 4
        full_match_len = match_len + 4
        
        # Verify that match offset is within range of written dest data
        if offset > dest_idx:
            return err
            
        # 5. Copy match bytes (handling overlap copy)
        j = 0
        while j < full_match_len:
            if dest_idx < dest_len:
                match_src_addr = dest as int + dest_idx - offset
                match_dest_addr = dest as int + dest_idx
                
                p_match_src = match_src_addr as ptr[u8]
                p_match_dest = match_dest_addr as ptr[u8]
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
    
    # Declare variables used inside loops outside to avoid stack exhaustion
    let mut next_run: int = 0
    let mut k: int = 0
    let mut found_run: u8 = 0 as u8
    let mut addr_k: int = 0
    let mut val0_ptr: ptr[u8] = 0 as ptr[u8]
    let mut val0: u8 = 0 as u8
    let mut offset1: int = 0
    let mut val1_ptr: ptr[u8] = 0 as ptr[u8]
    let mut val1: u8 = 0 as u8
    let mut offset2: int = 0
    let mut val2_ptr: ptr[u8] = 0 as ptr[u8]
    let mut val2: u8 = 0 as u8
    let mut offset3: int = 0
    let mut val3_ptr: ptr[u8] = 0 as ptr[u8]
    let mut val3: u8 = 0 as u8
    let mut lit_len: int = 0
    let mut run_len: int = 0
    let mut start_addr: int = 0
    let mut start_val_ptr: ptr[u8] = 0 as ptr[u8]
    let mut start_val: u8 = 0 as u8
    let mut r: int = 0
    let mut matched: u8 = 0 as u8
    let mut r_addr: int = 0
    let mut r_val_ptr: ptr[u8] = 0 as ptr[u8]
    let mut r_val: u8 = 0 as u8
    let mut token_lit: int = 0
    let mut token_match: int = 0
    let mut temp_match_len: int = 0
    let mut token_dest_addr: int = 0
    let mut p_token_dest: ptr[u8] = 0 as ptr[u8]
    let mut token_lit_shift: int = 0
    let mut token_val: int = 0
    let mut remaining_lit: int = 0
    let mut loop_lit: u8 = 0 as u8
    let mut rem_dest_addr: int = 0
    let mut p_rem_dest: ptr[u8] = 0 as ptr[u8]
    let mut l: int = 0
    let mut lit_src_addr: int = 0
    let mut lit_dest_addr: int = 0
    let mut p_lit_src: ptr[u8] = 0 as ptr[u8]
    let mut p_lit_dest: ptr[u8] = 0 as ptr[u8]
    let mut next_dest_idx_2: int = 0
    let mut offset_low_addr: int = 0
    let mut p_offset_low: ptr[u8] = 0 as ptr[u8]
    let mut offset_high_addr: int = 0
    let mut p_offset_high: ptr[u8] = 0 as ptr[u8]
    let mut match_len_val: int = 0
    let mut remaining_match: int = 0
    let mut loop_match: u8 = 0 as u8

    while src_idx < src_len:
        # Find next run of 4 identical bytes
        next_run = src_len
        k = src_idx + 3
        found_run = 0 as u8
        
        while k < src_len:
            addr_k = src as int + k
            val0_ptr = addr_k as ptr[u8]
            val0 = *val0_ptr
            
            offset1 = addr_k - 1
            val1_ptr = offset1 as ptr[u8]
            val1 = *val1_ptr
            
            offset2 = addr_k - 2
            val2_ptr = offset2 as ptr[u8]
            val2 = *val2_ptr
            
            offset3 = addr_k - 3
            val3_ptr = offset3 as ptr[u8]
            val3 = *val3_ptr
            
            if val0 == val1:
                if val1 == val2:
                    if val2 == val3:
                        next_run = k - 3
                        found_run = 1 as u8
                        k = src_len # break loop
            k = k + 1
            
        lit_len = next_run - src_idx
        
        # Calculate run length if found
        run_len = 0
        if found_run == 1 as u8:
            start_addr = src as int + next_run
            start_val_ptr = start_addr as ptr[u8]
            start_val = *start_val_ptr
            
            r = next_run
            matched = 1 as u8
            while r < src_len:
                if matched == 1 as u8:
                    r_addr = src as int + r
                    r_val_ptr = r_addr as ptr[u8]
                    r_val = *r_val_ptr
                    if r_val == start_val:
                        run_len = run_len + 1
                    else:
                        matched = 0 as u8
                r = r + 1
                
        # 1. Prepare token literal length field
        token_lit = lit_len
        if lit_len > 14:
            token_lit = 15
            
        # 2. Prepare token match length field
        token_match = 0
        if found_run == 1 as u8:
            temp_match_len = run_len - 4
            token_match = temp_match_len
            if temp_match_len > 14:
                token_match = 15
                
        # 3. Write token byte
        if dest_idx > dest_limit:
            return err
            
        token_dest_addr = dest as int + dest_idx
        p_token_dest = token_dest_addr as ptr[u8]
        token_lit_shift = token_lit << 4
        token_val = token_lit_shift | token_match
        *p_token_dest = token_val as u8
        dest_idx = dest_idx + 1
        
        # 4. Write extra literal length bytes
        if lit_len > 14:
            remaining_lit = lit_len - 15
            loop_lit = 1 as u8
            while loop_lit == 1 as u8:
                if dest_idx > dest_limit:
                    return err
                rem_dest_addr = dest as int + dest_idx
                p_rem_dest = rem_dest_addr as ptr[u8]
                if remaining_lit > 254:
                    *p_rem_dest = 255 as u8
                    dest_idx = dest_idx + 1
                    remaining_lit = remaining_lit - 255
                else:
                    *p_rem_dest = remaining_lit as u8
                    dest_idx = dest_idx + 1
                    loop_lit = 0 as u8
                    
        # 5. Write literal bytes
        l = 0
        while l < lit_len:
            if dest_idx > dest_limit:
                return err
            lit_src_addr = src as int + src_idx + l
            lit_dest_addr = dest as int + dest_idx
            
            p_lit_src = lit_src_addr as ptr[u8]
            p_lit_dest = lit_dest_addr as ptr[u8]
            *p_lit_dest = *p_lit_src
            
            dest_idx = dest_idx + 1
            l = l + 1
            
        # 6. Write match details (offset & extra match length)
        if found_run == 1 as u8:
            next_dest_idx_2 = dest_idx + 2
            if next_dest_idx_2 > dest_len:
                return err
                
            # Offset is always 1 (Run Length repeat)
            offset_low_addr = dest as int + dest_idx
            p_offset_low = offset_low_addr as ptr[u8]
            *p_offset_low = 1 as u8
            
            offset_high_addr = dest as int + dest_idx + 1
            p_offset_high = offset_high_addr as ptr[u8]
            *p_offset_high = 0 as u8
            
            dest_idx = dest_idx + 2
            
            match_len_val = run_len - 4
            if match_len_val > 14:
                remaining_match = match_len_val - 15
                loop_match = 1 as u8
                while loop_match == 1 as u8:
                    if dest_idx > dest_limit:
                        return err
                    rem_dest_addr = dest as int + dest_idx
                    p_rem_dest = rem_dest_addr as ptr[u8]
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
