
bb_0:
; in regs: R0
   CHECK_SAFE_ENV bb_exit_1
   ; exit sync: R1, {}
   RETURN R0, 1i

bb_exit_1:
   STORE_VECTOR R1, 1, 2, 3, tvector
   JUMP exit(20)

