
bb_0:
   %0 = LOAD_TVALUE R0
   %1 = TAG_VECTOR %0
   %2 = UNTAG_VECTOR %1
   %4 = DOT_VEC %0, %2, 3i
   %5 = DOT_VEC %1, %2, 4i
   %6 = FLOAT_TO_NUM %4
   STORE_DOUBLE R1, %6
   %8 = FLOAT_TO_NUM %5
   STORE_DOUBLE R2, %8
   RETURN R1, 2i

