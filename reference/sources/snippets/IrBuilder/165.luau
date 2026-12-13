
bb_0:
; in regs: R0
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tnumber, exit(1)
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, 2
   RETURN R1, 1i

