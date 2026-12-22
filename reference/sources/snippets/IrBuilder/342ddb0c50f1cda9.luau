
bb_0:
; in regs: R1, R2
   %3 = LOAD_DOUBLE R2
   STORE_SPLIT_TVALUE R0, tnumber, %3
   RETURN R0, 1i

