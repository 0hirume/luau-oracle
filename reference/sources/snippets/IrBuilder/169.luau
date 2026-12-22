
bb_0:
; in regs: R0, R2
   %0 = LOAD_POINTER R0
   %1 = STRING_LEN %0
   STORE_DOUBLE R0, 0
   STORE_TAG R0, tnumber
   CHECK_GC
   %8 = LOAD_TAG R2
   CHECK_TAG %8, tnumber, bb_exit_1
   ; exit sync: R1, {%1}
   RETURN R0, 1i

bb_exit_1:
   %11 = INT_TO_NUM %1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %11
   JUMP exit(1)

