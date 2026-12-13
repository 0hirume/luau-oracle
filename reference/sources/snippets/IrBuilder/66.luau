
bb_0:
; successors: bb_fallback_1, bb_fallback_1, bb_2
; in regs: R0, R1
; out regs: R0, R1, R2
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tnumber, bb_fallback_1
   %2 = LOAD_TAG R1
   CHECK_TAG %2, tnumber, bb_fallback_1
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, 3
   JUMP bb_2

bb_fallback_1:
; predecessors: bb_0, bb_0
; successors: bb_2
; in regs: R0, R1
; out regs: R0, R1, R2
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, 7
   JUMP bb_2

bb_2:
; predecessors: bb_0, bb_fallback_1
; in regs: R0, R1, R2
   %10 = LOAD_TAG R0
   CHECK_TAG %10, tnumber, exit(0)
   %12 = LOAD_TAG R1
   CHECK_TAG %12, tnumber, exit(0)
   RETURN R2, 1i

