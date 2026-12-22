
; captured regs: R1

bb_0:
; in regs: R1
   CAPTURE R1, 1u
   %1 = LOAD_TVALUE R1
   STORE_TVALUE R7, %1
   STORE_DOUBLE R1, 4
   STORE_TAG R1, tnumber
   STORE_TVALUE R6, %1
   %7 = LOAD_DOUBLE R6
   STORE_DOUBLE R8, %7
   STORE_TAG R8, tnumber
   RETURN R8, 1i

