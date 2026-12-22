
bb_0:
; successors: bb_1, bb_2
; in regs: R1
; out regs: R0
   STORE_TAG R0, tnumber
   %1 = LOAD_TAG R1
   JUMP_EQ_TAG %1, tnumber, bb_1, bb_2

bb_1:
; predecessors: bb_0
; in regs: R0
   RETURN R0, 0i

bb_2:
; predecessors: bb_0
; in regs: R0
   RETURN R0, 0i

