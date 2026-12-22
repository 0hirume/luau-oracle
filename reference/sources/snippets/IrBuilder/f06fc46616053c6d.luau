
bb_0:
; in regs: R0, R4
   %0 = LOAD_DOUBLE R0
   %10 = LOAD_TAG R4
   CHECK_TAG %10, tnumber, bb_exit_1
   ; exit sync: R3, R2, R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   %13 = ADD_NUM %0, 1
   %14 = ADD_NUM %13, 3
   %15 = ADD_NUM %14, 5
   STORE_TAG R3, tnumber
   STORE_DOUBLE R3, %13
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, %14
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %15
   JUMP exit(1)

