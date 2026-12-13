
bb_0:
; successors: dead_1, bb_2
; in regs: R2
; out regs: R2
   STORE_TAG R0, tnumber
   STORE_TAG R1, tnumber
   JUMP bb_2
; glued to: bb_2

bb_2:
; predecessors: bb_0
; successors: bb_3, bb_4
; in regs: R2
; out regs: R0
   %7 = LOAD_TAG R2
   JUMP_EQ_TAG %7, tstring, bb_3, bb_4

bb_3:
; predecessors: dead_1, bb_2
; in regs: R0
   RETURN R0, 1i

bb_4:
; predecessors: bb_2
; in regs: R0
   RETURN R0, 1i

