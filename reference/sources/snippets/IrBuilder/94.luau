
bb_0:
   %0 = LOAD_POINTER R0
   %1 = LOAD_DOUBLE R1
   %2 = MUL_NUM %1, 0
   %3 = NUM_TO_INT %2
   CHECK_BUFFER_LEN %0, %3, 0i, 1i, %2, bb_fallback_1
   %5 = BUFFER_READU8 %0, %3, tbuffer
   %6 = MUL_NUM %1, 4
   %7 = MUL_NUM %6, 0
   %8 = NUM_TO_INT %7
   CHECK_BUFFER_LEN %0, %8, 0i, 1i, %7, bb_fallback_1
   %10 = BUFFER_READU8 %0, %8, tbuffer
   RETURN R2, 1u

bb_fallback_1:
   RETURN R0, 1u

