
bb_0:
; successors: bb_2, bb_1
; in regs: R1
; out regs: R0, R1
   STORE_TAG R0, tnumber
   STORE_DOUBLE R0, 1
   %2 = LOAD_TAG R1
   JUMP_EQ_TAG %2, tnumber, bb_2, bb_1

bb_1:
; predecessors: bb_0
; successors: bb_2, bb_3
; in regs: R1
; out regs: R0, R1
   STORE_TAG R0, tnumber
   STORE_DOUBLE R0, 2
   %6 = LOAD_TAG R1
   JUMP_EQ_TAG %6, tstring, bb_2, bb_3

bb_2:
; predecessors: bb_0, bb_1
; in regs: R0
   STORE_DOUBLE R0, 4
   RETURN R0, 1i

bb_3:
; predecessors: bb_1
; in regs: R1
   RETURN R1, 1i

