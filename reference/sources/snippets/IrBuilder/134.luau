
bb_0:
; in regs: R0
   %0 = LOAD_POINTER R0
   %1 = DUP_TABLE %0
   STORE_POINTER R1, %1
   STORE_TAG R1, ttable
   CHECK_GC
   %5 = TABLE_LEN %1
   %6 = INT_TO_NUM %5
   STORE_DOUBLE R2, %6
   STORE_TAG R2, tnumber
   STORE_DOUBLE R1, 1
   STORE_TAG R1, tnumber
   RETURN R1, 2i

