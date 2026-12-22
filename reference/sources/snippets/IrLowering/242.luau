
; function foo($arg0, $arg1, $arg2, $arg3, $arg4) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  CHECK_TAG R3, tnumber, exit(entry)
  CHECK_TAG R4, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %22 = LOAD_POINTER R0
  %23 = LOAD_DOUBLE R1
  %24 = NUM_TO_INT %23
  CHECK_BUFFER_LEN %22, %24, 0i, 12i, %23, exit(2)
  %26 = LOAD_DOUBLE R2
  %27 = NUM_TO_UINT %26
  BUFFER_WRITEI32 %22, %24, %27, tbuffer
  %33 = ADD_NUM %23, 4
  %47 = ADD_INT %24, 4i
  %49 = LOAD_DOUBLE R3
  %50 = NUM_TO_UINT %49
  BUFFER_WRITEI32 %22, %47, %50, tbuffer
  %56 = ADD_NUM %33, 4
  %70 = ADD_INT %24, 8i
  %72 = LOAD_DOUBLE R4
  %73 = NUM_TO_UINT %72
  BUFFER_WRITEI32 %22, %70, %73, tbuffer
  %79 = ADD_NUM %56, 4
  STORE_DOUBLE R1, %79
  INTERRUPT 27u
  RETURN R1, 1i
