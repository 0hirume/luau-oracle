
bb_0:
; in regs: R2
   FASTCALL 20u, R1, R2, 1i
   %3 = LOAD_TAG R2
   CHECK_TAG %3, tnumber, exit(1)
   RETURN R1, 2i

