
bb_0:
   %0 = LOAD_TVALUE R0
   STORE_TVALUE R2, %0
   %2 = LOAD_POINTER R0
   CHECK_BUFFER_LEN %2, 0i, 0i, 4i, undef, bb_fallback_1
   JUMP bb_fallback_1

bb_fallback_1:
   RETURN R0, 1u

