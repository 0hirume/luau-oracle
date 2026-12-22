
bb_0:
; in regs: R0, R4
   FASTCALL 20u, R1, R4, 1i
   FASTCALL 14u, R2, R4, 2i
   %2 = LOAD_DOUBLE R0
   %3 = ADD_NUM %2, 1
   CHECK_SAFE_ENV bb_exit_1
   ; exit sync: R3, R2, R1, {%3}
   %17 = NUM_TO_UINT %3
   %18 = UINT_TO_NUM %17
   STORE_SPLIT_TVALUE R0, tnumber, %18
   RETURN R0, 1i

bb_exit_1:
   STORE_TAG R3, tnumber
   STORE_DOUBLE R3, %3
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, %3
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %3
   JUMP exit(1)

