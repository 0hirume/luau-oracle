
bb_0:
   %0 = LOAD_POINTER R0
   %1 = GET_SLOT_NODE_ADDR %0, 0u, K1
   CHECK_SLOT_MATCH %1, K1, bb_fallback_1
   %3 = LOAD_TVALUE %1, 0i
   STORE_TVALUE R2, %3
   STORE_SPLIT_TVALUE R1, ttable, %0
   STORE_TVALUE R3, %3
   RETURN R2, 2i

bb_fallback_1:
   RETURN R0, 1i

