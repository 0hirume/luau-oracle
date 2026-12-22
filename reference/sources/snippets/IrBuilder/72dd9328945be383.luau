
bb_0:
; in regs: R0, R2, R4
   %0 = LOAD_DOUBLE R0
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %0
   DO_LEN R3, R2
   %4 = LOAD_TAG R4
   CHECK_TAG %4, tnumber, exit(1)
   RETURN R0, 1i

