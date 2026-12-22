
bb_0:
   STORE_TAG R2, tstring
   %1 = LOAD_TVALUE R2, 0i, tstring
   STORE_TVALUE R1, %1
   %3 = NEW_TABLE 0u, 0u
   STORE_POINTER R2, %3
   STORE_TAG R2, ttable
   STORE_TVALUE R0, %1
   JUMP bb_fallback_1

bb_fallback_1:
   RETURN 1u

