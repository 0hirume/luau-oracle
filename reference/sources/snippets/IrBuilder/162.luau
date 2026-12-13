
bb_0:
; in regs: R0, R2
   %0 = LOAD_FLOAT R0, 0i
   %1 = LOAD_FLOAT R0, 4i
   %2 = LOAD_FLOAT R0, 8i
   %5 = LOAD_TAG R2
   CHECK_TAG %5, tnumber, bb_exit_1
   ; exit sync: R1, {%0, %1, %2}
   RETURN R0, 1i

bb_exit_1:
   STORE_TAG R1, tvector
   STORE_VECTOR R1, %0, %1, %2
   JUMP exit(1)

