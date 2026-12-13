
bb_0:
; successors: bb_2, bb_3
; in regs: R2
; out regs: R0, R1
   STORE_TAG R0, tnumber
   STORE_TAG R1, tnumber
   %2 = LOAD_TAG R2
   JUMP_EQ_TAG %2, tnumber, bb_2, bb_3

bb_1:
; successors: bb_2, bb_3
; in regs: R2
; out regs: R0, R1
   STORE_TAG R0, tnumber
   STORE_TAG R1, tstring
   %6 = LOAD_TAG R2
   JUMP_EQ_TAG %6, tnumber, bb_2, bb_3

bb_2:
; predecessors: bb_0, bb_1
; in regs: R0, R1
   %10 = LOAD_TAG R1
   CHECK_TAG %10, tnumber, exit(0)
   RETURN R0, 0i

bb_3:
; predecessors: bb_0, bb_1
; in regs: R0, R1
   %15 = LOAD_TAG R1
   CHECK_TAG %15, tnumber, exit(0)
   RETURN R0, 0i

