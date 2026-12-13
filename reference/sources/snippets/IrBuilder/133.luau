
bb_0:
; in regs: R2
   %0 = NEW_TABLE 16u, 0u
   STORE_POINTER R1, %0
   STORE_TAG R1, ttable
   DO_LEN R3, R2
   %4 = LOAD_POINTER R1
   STORE_POINTER R2, %4
   STORE_TAG R2, ttable
   RETURN R2, 2i

