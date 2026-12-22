
bb_0:
   %0 = GET_UPVALUE U0
   STORE_TVALUE R4, %0
   CHECK_TAG R4, tnumber, bb_fallback_1
   %3 = LOAD_DOUBLE R4
   %4 = GET_UPVALUE U1
   STORE_TVALUE R4, %4
   CHECK_TAG R4, tnumber, bb_fallback_1
   %7 = LOAD_DOUBLE R4
   %8 = MUL_NUM %7, %3
   STORE_DOUBLE R3, %8
   STORE_TAG R3, tnumber
   RETURN 0u

bb_fallback_1:
   RETURN 1u

