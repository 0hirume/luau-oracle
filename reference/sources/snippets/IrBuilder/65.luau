
bb_0:
; successors: bb_fallback_1, bb_2
; in regs: R0, R1
; out regs: R0
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tnumber, exit(0)
   %2 = LOAD_TAG R1
   CHECK_TAG %2, ttable, bb_fallback_1
   JUMP bb_2

bb_fallback_1:
; predecessors: bb_0
; successors: bb_2
; out regs: R0
   STORE_TAG R0, tboolean
   JUMP bb_2

bb_2:
; predecessors: bb_0, bb_fallback_1
; in regs: R0
   %7 = LOAD_TAG R0
   CHECK_TAG %7, tnumber, exit(0)
   RETURN R0, 1i

