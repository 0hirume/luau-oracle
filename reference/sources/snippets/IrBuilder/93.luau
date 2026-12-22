
bb_0:
   %0 = LOAD_POINTER R0
   %1 = LOAD_POINTER R1
   %2 = LOAD_DOUBLE R2
   %3 = NUM_TO_INT %2
   %4 = ADD_NUM %2, 1
   %5 = NUM_TO_INT %4
   CHECK_BUFFER_LEN %0, %5, 0i, 1i, undef, bb_fallback_1
   BUFFER_WRITEI8 %0, %5, 42i, tbuffer
   CHECK_BUFFER_LEN %1, %3, 0i, 2i, %2, bb_fallback_1
   BUFFER_WRITEI8 %1, %5, 24i, tbuffer
   RETURN 0u

bb_fallback_1:
   RETURN 0u

