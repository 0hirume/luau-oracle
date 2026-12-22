
bb_0:
; successors: bb_fallback_1, bb_2
; in regs: R0
; out regs: R1
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tnumber, bb_fallback_1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, 1
   JUMP bb_2

bb_fallback_1:
; predecessors: bb_0
; successors: bb_2
; out regs: R1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, 2
   JUMP bb_2

bb_2:
; predecessors: bb_0, bb_fallback_1
; in regs: R1
   RETURN R1, 1i

