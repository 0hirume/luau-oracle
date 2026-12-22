
bb_0:
; in regs: R2, R3
   %0 = LOAD_TAG R3
   CHECK_TAG %0, tnumber, exit(0)
   CALL R2, 0i, 1i
   %5 = LOAD_TAG R2
   CHECK_TAG %5, tnumber, bb_exit_1
   ; exit sync: R1, {}
   RETURN R2, 1i

bb_exit_1:
   STORE_SPLIT_TVALUE R1, tnumber, 2
   JUMP exit(1)

