
bb_0:
; successors: bb_fallback_1
; in regs: R1, R2
; out regs: R1, R2
   STORE_TAG R0, tboolean
   %1 = LOAD_TAG R1
   CHECK_TAG %1, tnumber, exit(0)
   JUMP bb_fallback_1

bb_fallback_1:
; predecessors: bb_0
; successors: bb_2
; in regs: R1
; out regs: R1, R2
   STORE_TAG R2, tnumber
   STORE_DOUBLE R2, 42
   JUMP bb_2

bb_2:
; predecessors: bb_fallback_1
; in regs: R1, R2
   RETURN R2, 1i

