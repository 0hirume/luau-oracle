
bb_0:
; successors: bb_fallback_1, bb_2
; in regs: R0, R1, R2
; out regs: R0, R1, R3
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tnumber, exit(0)
   %2 = LOAD_TAG R1
   CHECK_TAG %2, tnumber, exit(0)
   %4 = LOAD_TAG R2
   CHECK_TAG %4, ttable, bb_fallback_1
   STORE_TAG R3, tnumber
   STORE_DOUBLE R3, 42
   JUMP bb_2

bb_fallback_1:
; predecessors: bb_0
; successors: bb_2
; in regs: R0, R1
; out regs: R0, R1, R3
   STORE_TAG R3, tnumber
   STORE_DOUBLE R3, 99
   JUMP bb_2

bb_2:
; predecessors: bb_0, bb_fallback_1
; in regs: R0, R1, R3
   RETURN R3, 1i

