
bb_0:
   %0 = LOAD_TAG R2
   CHECK_TAG %0, tnumber, bb_fallback_1
   JUMP bb_2

bb_fallback_1:
   DO_LEN R1, R2
   JUMP bb_2

bb_2:
   %5 = LOAD_TAG R2
   CHECK_TAG %5, tnumber, bb_fallback_3
   JUMP bb_4

bb_fallback_3:
   DO_LEN R0, R2
   JUMP bb_4

bb_4:
   INVOKE_FASTPCALL R0, 0i, 1i, 1i
   JUMP bb_5
; glued to: bb_5

bb_5:
   JUMP bb_6
; glued to: bb_6

bb_6:
   RETURN R0, 0i

