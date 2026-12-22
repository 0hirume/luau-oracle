
bb_0:
   %0 = LOAD_POINTER R0
   %1 = LOAD_DOUBLE R1
   %2 = MUL_NUM %1, 3
   %3 = ADD_NUM %2, 1000
   %4 = SUB_NUM %3, 1249
   %5 = NUM_TO_INT %4
   CHECK_BUFFER_LEN %0, %5, -1i, 1i, %1, bb_fallback_1
   BUFFER_WRITEI8 %0, %5, 24i, tbuffer
   %8 = SUB_NUM %2, 249
   %9 = NUM_TO_INT %8
   %10 = ADD_INT %9, -1i
   BUFFER_WRITEI8 %0, %10, 42i, tbuffer
   RETURN 0u

bb_fallback_1:
   RETURN 0u

