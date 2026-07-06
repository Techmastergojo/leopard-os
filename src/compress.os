# compress.os - LZ4 Decompressor for LeopardOS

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
