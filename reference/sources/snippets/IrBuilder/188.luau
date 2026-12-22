
bb_0:
   %0 = NEW_USERDATA 16i, 1i
   BUFFER_WRITEI32 %0, 4i, 42i, tuserdata
   BUFFER_WRITEI32 %0, 4i, 99i, tuserdata
   STORE_INT R0, 99i
   RETURN R0, 1u

