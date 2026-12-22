
bb_0:
   %0 = LOAD_POINTER R0
   %1 = LOAD_POINTER R1
   %2 = LOAD_DOUBLE R2
   %3 = MUL_NUM %2, 3
   %4 = SUB_NUM %3, 249
   %5 = NUM_TO_INT %4
   %6 = SUB_NUM %3, 250
   %7 = NUM_TO_INT %6
   %8 = ADD_NUM %3, 1000
   %9 = SUB_NUM %8, 1250
   %10 = NUM_TO_INT %9
   CHECK_BUFFER_LEN %0, %10, 0i, 1i, %2, bb_fallback_1
   BUFFER_WRITEI8 %0, %7, 42i, tbuffer
   CHECK_BUFFER_LEN %1, %5, -1i, 1i, %2, bb_fallback_1
   BUFFER_WRITEI8 %1, %7, 24i, tbuffer
   RETURN 0u

bb_fallback_1:
   RETURN 0u

