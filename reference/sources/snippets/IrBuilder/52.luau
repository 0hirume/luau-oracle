
bb_0:
   %0 = LOAD_POINTER R0
   %1 = TABLE_LEN %0
   %5 = ADD_INT %1, 1i
   STORE_INT R0, %5
   RETURN R0, 1u

