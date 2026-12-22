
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
   DO_LEN R1, R2
   JUMP bb_4

bb_4:
   %10 = LOAD_TAG R2
   CHECK_TAG %10, tnumber, bb_fallback_5
   JUMP bb_6

bb_fallback_5:
   DO_LEN R1, R2
   JUMP bb_6

bb_6:
   %15 = LOAD_DOUBLE R4
   STORE_DOUBLE R5, %15
   JUMP bb_7
; glued to: bb_7

bb_7:
   STORE_DOUBLE R6, %15
   CALL R0, 1i, 1i
   JUMP bb_8
; glued to: bb_8

bb_8:
   RETURN R0, 0i

