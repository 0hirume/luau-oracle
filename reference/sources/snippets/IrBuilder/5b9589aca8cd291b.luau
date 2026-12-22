
bb_0:
   %0 = LOAD_DOUBLE R0
   SETLIST 0u, R1, R2, 1i, 1u, undef
   %2 = LOAD_DOUBLE R0
   %3 = ADD_NUM %0, %2
   STORE_DOUBLE R0, %3
   RETURN R0, 1i

