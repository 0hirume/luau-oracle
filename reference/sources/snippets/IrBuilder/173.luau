
bb_0:
; in regs: R0, R1, R2
   %0 = LOAD_TAG R1
   CHECK_TAG %0, tnumber, exit(0)
   %2 = LOAD_TAG R2
   CHECK_TAG %2, tnumber, exit(0)
   %4 = LOAD_DOUBLE R0
   %5 = ADD_NUM %4, 1
   CHECK_SAFE_ENV bb_exit_1
   ; exit sync: R3, R2, R1, {%5}
   %10 = NUM_TO_UINT %5
   %11 = UINT_TO_NUM %10
   STORE_SPLIT_TVALUE R0, tnumber, %11
   RETURN R0, 1i

bb_exit_1:
   STORE_SPLIT_TVALUE R3, tnumber, %5
   STORE_DOUBLE R2, 6
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %5
   JUMP exit(1)

