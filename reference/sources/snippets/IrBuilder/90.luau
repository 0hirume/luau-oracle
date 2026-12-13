
bb_0:
   %0 = LOAD_TVALUE R0
   STORE_TVALUE R2, %0
   %2 = LOAD_POINTER R0
   CHECK_BUFFER_LEN %2, 12i, -4i, 8i, undef, bb_fallback_1
   BUFFER_WRITEI32 %2, 12i, 32i, tbuffer
   BUFFER_WRITEI32 %2, 8i, 30i, tbuffer
   BUFFER_WRITEI32 %2, 16i, 60i, tbuffer
   BUFFER_WRITEI16 %2, 16i, 55i, tbuffer
   %15 = LOAD_INT R1
   CHECK_BUFFER_LEN %2, %15, 0i, 2i, undef, bb_fallback_1
   BUFFER_WRITEI16 %2, %15, 1i, tbuffer
   BUFFER_WRITEI16 %2, %15, 2i, tbuffer
   RETURN R1, 1u

bb_fallback_1:
   RETURN R0, 1u

