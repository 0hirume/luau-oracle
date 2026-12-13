
bb_0:
   %0 = LOAD_TAG R1
   CHECK_TAG %0, tnumber, bb_fallback_3
   JUMP bb_1
; glued to: bb_1

bb_1:
   RETURN 1u

bb_fallback_3:
   RETURN 3u

