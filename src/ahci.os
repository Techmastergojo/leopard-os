# ahci.os - AHCI/SATA Disk Controller Driver in OS-Lang

extern "C" fn inl(port: u16) -> int
extern "C" fn outl(port: u16, val: int) -> int
extern "C" fn malloc(size: int) -> ptr
extern "C" fn free(p: ptr)
extern "C" fn get_cr3() -> int
extern "C" fn map_page(pml4_addr: ptr, virt_addr: int, phys_addr: int, flags: int)

@unsafe
fn pci_config_read(bus: int, slot: int, func: int, offset: int) -> int:
    let bus_shift: int = bus << 16
    let slot_shift: int = slot << 11
    let func_shift: int = func << 8
    let offset_align: int = offset & 252
    
    let address: int = 2147483648 | bus_shift | slot_shift | func_shift | offset_align
    outl(3320 as u16, address) # 0xCF8
    let val: int = inl(3324 as u16) # 0xCFC
    return val

@unsafe
fn find_ahci_bar5() -> int:
    let mut bus: int = 0
    let mut slot: int = 0
    let mut func: int = 0
    let mut found: int = 0
    let mut target_bar: int = 0
    
    let mut id_reg: int = 0
    let mut class_reg: int = 0
    let mut class_shift: int = 0
    let mut class_code: int = 0
    let mut subclass_shift: int = 0
    let mut subclass_code: int = 0
    let mut cmd_reg: int = 0
    let mut new_cmd: int = 0
    let mut bus_s: int = 0
    let mut slot_s: int = 0
    let mut func_s: int = 0
    let mut addr: int = 0
    
    while bus < 8:
        slot = 0
        while slot < 32:
            func = 0
            while func < 8:
                id_reg = pci_config_read(bus, slot, func, 0)
                if id_reg != 0 - 1:
                    class_reg = pci_config_read(bus, slot, func, 8)
                    class_shift = class_reg >> 24
                    class_code = class_shift & 255
                    subclass_shift = class_reg >> 16
                    subclass_code = subclass_shift & 255
                    
                    if class_code == 1:
                        if subclass_code == 6:
                            # Found SATA! Read BAR 5
                            target_bar = pci_config_read(bus, slot, func, 36) # BAR5 is offset 0x24 (36)
                            
                            # Enable Bus Mastering and Memory Space
                            cmd_reg = pci_config_read(bus, slot, func, 4)
                            new_cmd = cmd_reg | 6
                            
                            bus_s = bus << 16
                            slot_s = slot << 11
                            func_s = func << 8
                            addr = 2147483648 | bus_s | slot_s | func_s | 4
                            outl(3320 as u16, addr)
                            outl(3324 as u16, new_cmd)
                            
                            found = 1
                            func = 8 # break func
                            slot = 32 # break slot
                            bus = 8 # break bus
                func = func + 1
            slot = slot + 1
        bus = bus + 1
        
    if found == 1:
        return target_bar
    return 0

@unsafe
fn get_ahci_port_base() -> int:
    let p: ptr[int] = 4197888 as ptr[int] # 0x400E00
    return *p

@unsafe
fn set_ahci_port_base(val: int):
    let p: ptr[int] = 4197888 as ptr[int]
    *p = val

@unsafe
fn get_ahci_cmd_list() -> int:
    let p: ptr[int] = 4197896 as ptr[int] # 0x400E08
    return *p

@unsafe
fn set_ahci_cmd_list(val: int):
    let p: ptr[int] = 4197896 as ptr[int]
    *p = val

@unsafe
fn get_ahci_cmd_table() -> int:
    let p: ptr[int] = 4197904 as ptr[int] # 0x400E10
    return *p

@unsafe
fn set_ahci_cmd_table(val: int):
    let p: ptr[int] = 4197904 as ptr[int]
    *p = val

@unsafe
fn get_ahci_init_flag() -> int:
    let p: ptr[int] = 4197912 as ptr[int] # 0x400E18
    return *p

@unsafe
fn set_ahci_init_flag(val: int):
    let p: ptr[int] = 4197912 as ptr[int]
    *p = val

@unsafe
fn ahci_cmd_send(port_addr: int, cmd_list_phys: int, cmd_table_phys: int, is_write: int, sector: int, count: int, buffer_phys: int) -> int:
    # 1. Clear port interrupts
    let is_addr: int = port_addr + 16
    let p_is: ptr[u32] = is_addr as ptr[u32] # 0x10 = 16
    *p_is = 4294967295 as u32 # Clear all
    
    # 2. Get first command header in command list
    let p_flags: ptr[u16] = cmd_list_phys as ptr[u16]
    let prd_pref: int = 1 << 6
    let mut flags_val: int = 5 | prd_pref # CFL=5, PRD prefetch
    if is_write == 1:
        let write_bit: int = 1 << 5
        flags_val = flags_val | write_bit
    *p_flags = flags_val as u16
    
    let len_addr: int = cmd_list_phys + 2
    let p_prdt_len: ptr[u16] = len_addr as ptr[u16]
    *p_prdt_len = 1 as u16 # 1 PRD entry
    
    let bc_addr: int = cmd_list_phys + 4
    let p_prdbc: ptr[u32] = bc_addr as ptr[u32]
    *p_prdbc = 0 as u32
    
    let ba_addr: int = cmd_list_phys + 8
    let p_ctba: ptr[u32] = ba_addr as ptr[u32]
    *p_ctba = cmd_table_phys as u32
    
    let bau_addr: int = cmd_list_phys + 12
    let p_ctbau: ptr[u32] = bau_addr as ptr[u32]
    *p_ctbau = 0 as u32
    
    # 3. Setup Command Table (CFIS)
    let mut i: int = 0
    let mut next_tbl: int = 0
    let mut p_t: ptr[u8] = 0 as ptr[u8]
    while i < 128:
        next_tbl = cmd_table_phys + i
        p_t = next_tbl as ptr[u8]
        *p_t = 0 as u8
        i = i + 1
        
    let p_fis: ptr[u8] = cmd_table_phys as ptr[u8]
    *p_fis = 39 as u8 # 0x27 (Register FIS - Host to Device)
    
    let c_addr: int = cmd_table_phys + 1
    let p_fis_c: ptr[u8] = c_addr as ptr[u8]
    *p_fis_c = 128 as u8 # Bit 7 set (1 = Command)
    
    let cmd_t_addr: int = cmd_table_phys + 2
    let p_fis_cmd: ptr[u8] = cmd_t_addr as ptr[u8]
    if is_write == 1:
        *p_fis_cmd = 53 as u8 # 0x35 (WRITE DMA EXT)
    else:
        *p_fis_cmd = 37 as u8 # 0x25 (READ DMA EXT)
        
    let lba0_addr: int = cmd_table_phys + 4
    let p_fis_lba0: ptr[u8] = lba0_addr as ptr[u8]
    let lba0_val: int = sector & 255
    *p_fis_lba0 = lba0_val as u8
    
    let lba1_addr: int = cmd_table_phys + 5
    let p_fis_lba1: ptr[u8] = lba1_addr as ptr[u8]
    let lba1_shift: int = sector >> 8
    let lba1_val: int = lba1_shift & 255
    *p_fis_lba1 = lba1_val as u8
    
    let lba2_addr: int = cmd_table_phys + 6
    let p_fis_lba2: ptr[u8] = lba2_addr as ptr[u8]
    let lba2_shift: int = sector >> 16
    let lba2_val: int = lba2_shift & 255
    *p_fis_lba2 = lba2_val as u8
    
    let dev_addr: int = cmd_table_phys + 7
    let p_fis_device: ptr[u8] = dev_addr as ptr[u8]
    *p_fis_device = 64 as u8 # LBA mode (0x40)
    
    let lba3_addr: int = cmd_table_phys + 8
    let p_fis_lba3: ptr[u8] = lba3_addr as ptr[u8]
    let lba3_shift: int = sector >> 24
    let lba3_val: int = lba3_shift & 255
    *p_fis_lba3 = lba3_val as u8
    
    let lba4_addr: int = cmd_table_phys + 9
    let p_fis_lba4: ptr[u8] = lba4_addr as ptr[u8]
    *p_fis_lba4 = 0 as u8
    
    let lba5_addr: int = cmd_table_phys + 10
    let p_fis_lba5: ptr[u8] = lba5_addr as ptr[u8]
    *p_fis_lba5 = 0 as u8
    
    let cntl_addr: int = cmd_table_phys + 12
    let p_fis_cnt_l: ptr[u8] = cntl_addr as ptr[u8]
    let cnt_l_val: int = count & 255
    *p_fis_cnt_l = cnt_l_val as u8
    
    let cnth_addr: int = cmd_table_phys + 13
    let p_fis_cnt_h: ptr[u8] = cnth_addr as ptr[u8]
    let cnt_h_shift: int = count >> 8
    let cnt_h_val: int = cnt_h_shift & 255
    *p_fis_cnt_h = cnt_h_val as u8
    
    # 4. Setup PRDT Entry (offset 128 of Command Table)
    let prdt_offset: int = cmd_table_phys + 128
    let p_prd_dba: ptr[u32] = prdt_offset as ptr[u32]
    *p_prd_dba = buffer_phys as u32
    
    let dbau_addr: int = prdt_offset + 4
    let p_prd_dbau: ptr[u32] = dbau_addr as ptr[u32]
    *p_prd_dbau = 0 as u32
    
    let sz_addr: int = prdt_offset + 12
    let p_prd_sz: ptr[u32] = sz_addr as ptr[u32]
    let byte_size: int = count * 512
    let sz_offset: int = byte_size - 1
    let intr_bit: int = 1 << 31
    let sz_val: int = sz_offset | intr_bit
    *p_prd_sz = sz_val as u32
    
    # 5. Issue command
    let ci_addr: int = port_addr + 56
    let p_ci: ptr[u32] = ci_addr as ptr[u32] # 0x38 = 56
    *p_ci = 1 as u32
    
    # 6. Wait
    let mut spins: int = 0
    let mut ci_val: u32 = *p_ci
    while ci_val != 0 as u32:
        ci_val = *p_ci
        spins = spins + 1
        if spins > 1000000:
            return 0 - 1
            
    let tfd_addr: int = port_addr + 32
    let p_tfd: ptr[u32] = tfd_addr as ptr[u32]
    let tfd_val: u32 = *p_tfd
    let tfd_int: int = tfd_val as int
    let err_bit: int = tfd_int & 1
    if err_bit == 1:
        return 0 - 2
        
    return count

@unsafe
fn init_ahci() -> int:
    let bar5: int = find_ahci_bar5()
    if bar5 == 0:
        return 0 - 1
        
    let hba_mask: int = 0 - 4096
    let hba_base: int = bar5 & hba_mask
    
    # Map the AHCI BAR memory-mapped I/O page
    let cr3_val: int = get_cr3()
    map_page(cr3_val as ptr, hba_base, hba_base, 7)
    
    let port_addr: int = hba_base + 256
    
    # Check SATA status
    let ssts_addr: int = port_addr + 40
    let p_ssts: ptr[u32] = ssts_addr as ptr[u32]
    let ssts_val: int = *p_ssts as int
    let det_state: int = ssts_val & 15
    if det_state != 3:
        return 0 - 2
        
    let sig_addr: int = port_addr + 36
    let p_sig: ptr[u32] = sig_addr as ptr[u32]
    let sig_val: int = *p_sig as int
    if sig_val != 257: # 0x00000101
        return 0 - 3
        
    # Allocate DMA buffer block
    let raw_buf: ptr = malloc(4096)
    if raw_buf as int == 0:
        return 0 - 4
        
    let raw_int: int = raw_buf as int
    let list_align: int = raw_int + 1023
    let list_mask: int = 0 - 1024
    let cmd_list_phys: int = list_align & list_mask
    
    let fis_align: int = cmd_list_phys + 1279
    let fis_mask: int = 0 - 256
    let fis_phys: int = fis_align & fis_mask
    
    let tbl_align: int = fis_phys + 383
    let tbl_mask: int = 0 - 128
    let cmd_table_phys: int = tbl_align & tbl_mask
    
    # Stop Command processor
    let cmd_addr: int = port_addr + 24
    let p_cmd: ptr[u32] = cmd_addr as ptr[u32]
    let mut cmd_val: int = *p_cmd as int
    let mask_st: int = 0 - 2
    cmd_val = cmd_val & mask_st  # clear bit 0
    let mask_fre: int = 0 - 17
    cmd_val = cmd_val & mask_fre # clear bit 4
    *p_cmd = cmd_val as u32
    
    let mut spins: int = 0
    let mut active: int = 1
    let mut cur_cmd: int = 0
    let mut cr: int = 0
    let mut fr: int = 0
    while active == 1:
        cur_cmd = *p_cmd as int
        cr = cur_cmd & 32768
        fr = cur_cmd & 16384
        if cr == 0:
            if fr == 0:
                active = 0
        spins = spins + 1
        if spins > 1000000:
            return 0 - 5
            
    # Set registers
    let p_clb: ptr[u32] = port_addr as ptr[u32]
    *p_clb = cmd_list_phys as u32
    
    let clbu_addr: int = port_addr + 4
    let p_clbu: ptr[u32] = clbu_addr as ptr[u32]
    *p_clbu = 0 as u32
    
    let fb_addr: int = port_addr + 8
    let p_fb: ptr[u32] = fb_addr as ptr[u32]
    *p_fb = fis_phys as u32
    
    let fbu_addr: int = port_addr + 12
    let p_fbu: ptr[u32] = fbu_addr as ptr[u32]
    *p_fbu = 0 as u32
    
    # Enable FIS Receive
    cur_cmd = *p_cmd as int
    cur_cmd = cur_cmd | 16
    *p_cmd = cur_cmd as u32
    
    # Wait for busy
    let tfd_addr: int = port_addr + 32
    let p_tfd: ptr[u32] = tfd_addr as ptr[u32]
    let mut tfd_val: int = *p_tfd as int
    let mut t_spins: int = 0
    let mut busy_val: int = tfd_val & 136
    while busy_val != 0:
        tfd_val = *p_tfd as int
        busy_val = tfd_val & 136
        t_spins = t_spins + 1
        if t_spins > 1000000:
            return 0 - 6
            
    # Start port
    let mut cur_cmd2: int = *p_cmd as int
    cur_cmd2 = cur_cmd2 | 1
    *p_cmd = cur_cmd2 as u32
    
    set_ahci_port_base(port_addr)
    set_ahci_cmd_list(cmd_list_phys)
    set_ahci_cmd_table(cmd_table_phys)
    set_ahci_init_flag(1)
    
    return 1

@unsafe
fn ahci_read(sector: int, count: int, dest_buf: ptr) -> int:
    if get_ahci_init_flag() == 0:
        return 0 - 10
        
    let port_addr: int = get_ahci_port_base()
    let cmd_list: int = get_ahci_cmd_list()
    let cmd_table: int = get_ahci_cmd_table()
    
    return ahci_cmd_send(port_addr, cmd_list, cmd_table, 0, sector, count, dest_buf as int)

@unsafe
fn ahci_write(sector: int, count: int, src_buf: ptr) -> int:
    if get_ahci_init_flag() == 0:
        return 0 - 10
        
    let port_addr: int = get_ahci_port_base()
    let cmd_list: int = get_ahci_cmd_list()
    let cmd_table: int = get_ahci_cmd_table()
    
    return ahci_cmd_send(port_addr, cmd_list, cmd_table, 1, sector, count, src_buf as int)
