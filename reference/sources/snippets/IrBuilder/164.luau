
bb_0:
; in regs: R0, R3
   %2 = LOAD_TVALUE R3
   %4 = LOAD_TAG R0
   CHECK_TAG %4, tnumber, bb_exit_1
   ; exit sync: R2, R1, {%2}
   RETURN R0, 1i

bb_exit_1:
   STORE_TVALUE R2, %2
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, 1
   JUMP exit(1)

