
bb_0:
; in regs: R0, R2
   DO_LEN R1, R2
   %1 = LOAD_DOUBLE R0
   %2 = ADD_NUM %1, 1
   CHECK_SAFE_ENV bb_exit_1
   ; exit sync: R1, {%2}
   %8 = NUM_TO_UINT %2
   %9 = UINT_TO_NUM %8
   STORE_SPLIT_TVALUE R0, tnumber, %9
   RETURN R0, 1i

bb_exit_1:
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %2
   JUMP exit(1)

