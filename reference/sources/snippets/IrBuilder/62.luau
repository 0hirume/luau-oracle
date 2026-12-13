
bb_0:
; successors: bb_2, bb_3
; in regs: R0
; out regs: R1, R2
   STORE_TAG R1, tnumber
   STORE_TAG R2, tnumber
   %2 = LOAD_TAG R0
   JUMP_EQ_TAG %2, tnumber, bb_2, bb_3

bb_1:
; successors: bb_2, bb_3
; in regs: R0
; out regs: R1, R2
   STORE_TAG R1, tstring
   STORE_TAG R2, tnumber
   %6 = LOAD_TAG R0
   JUMP_EQ_TAG %6, tnumber, bb_2, bb_3

bb_2:
; predecessors: bb_0, bb_1
; in regs: R1, R2
   %8 = LOAD_TAG R1
   CHECK_TAG %8, tnumber, exit(0)
   RETURN R0, 0i

bb_3:
; predecessors: bb_0, bb_1
; in regs: R1, R2
   %13 = LOAD_TAG R1
   CHECK_TAG %13, tnumber, exit(0)
   RETURN R0, 0i

