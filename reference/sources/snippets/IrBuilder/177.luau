
bb_0:
; in regs: R0, R3
   %0 = LOAD_DOUBLE R3
   CHECK_SAFE_ENV bb_exit_1
   ; exit sync: R2, {%0}
   RETURN R0, 1i

bb_exit_1:
   %6 = SUB_NUM 11008, %0
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, %6
   JUMP exit(8)

