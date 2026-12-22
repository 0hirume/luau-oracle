
bb_0:
; in regs: R0, R2, R3
   %0 = LOAD_DOUBLE R0
   %4 = LOAD_TAG R2
   CHECK_TAG %4, tnumber, bb_exit_1
   ; exit sync: R1, {%0}
   %6 = LOAD_TAG R3
   CHECK_TAG %6, tnumber, bb_exit_2
   ; exit sync: R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   %9 = ADD_NUM %0, 1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %9
   JUMP exit(1)

bb_exit_2:
   %13 = ADD_NUM %0, 1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, %13
   JUMP exit(2)

