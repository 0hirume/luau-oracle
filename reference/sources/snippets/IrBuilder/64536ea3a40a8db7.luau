
bb_0:
   %0 = LOAD_POINTER R0
   %1 = LOAD_TVALUE R1
   BUFFER_WRITEF32X4 %0, 0i, %1, tuserdata
   STORE_TVALUE R2, %1
   BUFFER_WRITEF32 %0, 12i, 99, tuserdata
   %6 = BUFFER_READF32X4 %0, 0i, tuserdata
   STORE_TVALUE R3, %6
   RETURN R2, 2i

