
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %10 = LOAD_DOUBLE R0
  %11 = NUM_TO_UINT %10
  %13 = BITAND_UINT %11, 4194303i
  %22 = LOAD_DOUBLE R1
  %23 = NUM_TO_UINT %22
  %25 = BITAND_UINT %23, 4194303i
  %36 = BITRSHIFT_UINT %11, 22i
  %47 = BITRSHIFT_UINT %23, 22i
  %83 = BITAND_UINT %36, -1047553i
  %84 = BITAND_UINT %47, 1023i
  %85 = BITLSHIFT_UINT %84, 10i
  %86 = BITOR_UINT %83, %85
  %104 = UINT_TO_FLOAT %13
  %105 = UINT_TO_FLOAT %25
  %106 = UINT_TO_FLOAT %86
  STORE_VECTOR R5, %104, %105, %106, tvector
  %110 = LOAD_TVALUE R5, 0i, tvector
  STORE_TVALUE R6, %110
  %115 = FLOAT_TO_NUM %104
  %121 = FLOAT_TO_NUM %105
  %130 = ADD_NUM %115, %121
  STORE_SPLIT_TVALUE R7, tnumber, %130
  INTERRUPT 48u
  RETURN R6, 2i
