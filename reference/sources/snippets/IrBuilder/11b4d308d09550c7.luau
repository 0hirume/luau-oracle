
bb_0:
; in regs: R0, R2
   %0 = LOAD_TVALUE R0
   %2 = LOAD_TAG R2
   CHECK_TAG %2, tnumber, bb_exit_1
   ; exit sync: R1, {%0}
   RETURN R0, 1i

bb_exit_1:
   STORE_TVALUE R1, %0
   JUMP exit(1)

