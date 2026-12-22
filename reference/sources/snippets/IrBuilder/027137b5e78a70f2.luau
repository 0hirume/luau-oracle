
bb_0:
; in regs: R0
   %2 = LOAD_TAG R0
   CHECK_TAG %2, tnumber, bb_exit_1
   ; exit sync: R1, {}
   RETURN R0, 1i

bb_exit_1:
   %5 = LOAD_TVALUE K5, 0i, tstring
   STORE_TVALUE R1, %5
   JUMP exit(1)

