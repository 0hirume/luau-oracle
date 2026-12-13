
bb_0:
   STORE_INT R0, 2i
   %1 = LOAD_TAG R0
   CHECK_TAG %1, tnumber, exit(1)
   STORE_TAG R2, tnumber
   %4 = LOAD_DOUBLE R0
   STORE_DOUBLE R2, %4
   %6 = LOAD_TVALUE R0, 0i, tnumber
   STORE_TVALUE R1, %6
   STORE_TAG R1, tboolean
   RETURN R1, 1i

