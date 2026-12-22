
; function test($arg0) line 2
bb_0:
  CHECK_TAG R0, tuserdata, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  %6 = LOAD_POINTER R0
  CHECK_USERDATA_TAG %6, 13i, exit(0)
  %8 = BUFFER_READF32 %6, 24i, tuserdata
  %9 = BUFFER_READF32 %6, 28i, tuserdata
  %20 = FLOAT_TO_NUM %8
  %39 = FLOAT_TO_NUM %9
  %48 = MUL_NUM %20, %39
  STORE_DOUBLE R1, %48
  STORE_TAG R1, tnumber
  INTERRUPT 9u
  RETURN R1, 1i
