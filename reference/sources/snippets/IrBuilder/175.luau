
bb_0:
; in regs: R0, R2
   %0 = LOAD_DOUBLE R0
   %6 = LOAD_TAG R2
   CHECK_TAG %6, tnumber, bb_exit_1
   ; exit sync: R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   %9 = ADD_NUM %0, 1
   %10 = ADD_NUM %9, 2
   %11 = ADD_NUM %10, 3
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %11
   JUMP exit(1)

