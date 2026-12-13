
bb_0:
   STORE_DOUBLE R1, 1000000
   STORE_TAG R1, tnumber
   JUMP bb_fallback_1

bb_fallback_1:
   RETURN R0, 1u

