
bb_0:
   %0 = LOAD_TAG R1
   CHECK_TAG %0, tnumber, bb_fallback_3
   JUMP bb_2
; glued to: bb_2

bb_2:
   RETURN 2u

bb_fallback_3:
   RETURN 3u

