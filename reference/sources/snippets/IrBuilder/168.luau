
bb_0:
; in regs: R0, R2
   %0 = LOAD_DOUBLE R0
   %4 = LOAD_TAG R2
   CHECK_TAG %4, tnumber, bb_exit_1
   ; exit sync: R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   %7 = ADD_NUM %0, 1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %7
   JUMP exit(1)

