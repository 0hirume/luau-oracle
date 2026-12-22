
bb_0:
; successors: bb_1
   STORE_TAG R1, tnumber
   STORE_DOUBLE R1, 1
   JUMP bb_1
; glued to: bb_1

bb_1:
; predecessors: bb_0
   RETURN R1, 1i

