
bb_0:
   STORE_INT R0, 1i
   %1 = LOAD_TAG R0
   CHECK_TAG %1, tnumber, exit(1)
   %3 = LOAD_TVALUE R0, 0i, tnumber
   STORE_TVALUE R1, %3
   RETURN R1, 1i

