
bb_0:
; in regs: R0, R3
   %0 = LOAD_DOUBLE R0
   %7 = LOAD_TAG R3
   CHECK_TAG %7, tnumber, bb_exit_1
   ; exit sync: R2, R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   %10 = ADD_NUM %0, 1
   %11 = ADD_NUM %10, %10
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, %10
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %11
   JUMP exit(1)

