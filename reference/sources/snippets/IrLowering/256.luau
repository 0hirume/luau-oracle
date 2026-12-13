
; function foo($arg0, $arg1, $arg2, $arg3, $arg4, $arg5) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  STORE_DOUBLE R1, 0
  CHECK_TAG R2, tnumber, bb_fallback_3
  CHECK_TAG R3, tnumber, bb_fallback_3
  %12 = LOAD_DOUBLE R2
  %14 = ADD_NUM %12, R3
  STORE_DOUBLE R11, %14
  STORE_TAG R11, tnumber
  JUMP bb_linear_11
bb_linear_11:
  CHECK_TAG R4, tnumber, bb_fallback_5
  %93 = ADD_NUM %14, R4
  STORE_DOUBLE R10, %93
  STORE_TAG R10, tnumber
  CHECK_TAG R5, tnumber, bb_fallback_7
  %103 = ADD_NUM %93, R5
  STORE_DOUBLE R9, %103
  STORE_TAG R9, tnumber
  CHECK_SAFE_ENV exit(4)
  JUMP exit(6)
bb_4:
  CHECK_TAG R11, tnumber, bb_fallback_5
  CHECK_TAG R4, tnumber, bb_fallback_5
  %25 = LOAD_DOUBLE R11
  %27 = ADD_NUM %25, R4
  STORE_DOUBLE R10, %27
  STORE_TAG R10, tnumber
  JUMP bb_6
bb_6:
  CHECK_TAG R10, tnumber, bb_fallback_7
  CHECK_TAG R5, tnumber, bb_fallback_7
  %38 = LOAD_DOUBLE R10
  %40 = ADD_NUM %38, R5
  STORE_DOUBLE R9, %40
  STORE_TAG R9, tnumber
  JUMP bb_8
bb_8:
  implicit CHECK_SAFE_ENV exit(4)
  CHECK_TAG R9, tnumber, exit(6)
  %54 = LOAD_POINTER R0
  %55 = LOAD_DOUBLE R1
  %56 = NUM_TO_INT %55
  CHECK_BUFFER_LEN %54, %56, -4i, 1i, %55, exit(6)
  %58 = LOAD_DOUBLE R9
  %59 = NUM_TO_UINT %58
  BUFFER_WRITEI8 %54, %56, %59, tbuffer
  %79 = ADD_INT %56, -4i
  BUFFER_WRITEI8 %54, %79, 0i, tbuffer
  INTERRUPT 19u
  RETURN R0, 0i
