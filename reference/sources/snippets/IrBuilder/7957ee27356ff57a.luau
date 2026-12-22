
bb_0:
; in regs: R1
   %0 = LOAD_TVALUE R1
   STORE_TVALUE R0, %0
   STORE_SPLIT_TVALUE R0, tnumber, 4
   RETURN R0, 1i

