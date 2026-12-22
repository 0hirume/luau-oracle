
bb_0:
; in regs: R1, R2
   %2 = INVOKE_FASTCALL 52u, R0, R1, R2, undef, 2i, -1i
   STORE_DOUBLE R0, 2
   STORE_TAG R0, tnumber
   RETURN R0, 1i

