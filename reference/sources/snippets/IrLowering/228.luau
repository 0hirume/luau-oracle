
; function test($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %18 = LOAD_DOUBLE R0
  %19 = LOAD_DOUBLE R1
  %21 = NUM_TO_FLOAT %18
  %22 = NUM_TO_FLOAT %19
  %30 = FLOAT_TO_NUM %21
  %36 = FLOAT_TO_NUM %22
  %45 = ADD_NUM %30, %36
  %60 = ADD_NUM %45, 0
  STORE_DOUBLE R3, %60
  STORE_TAG R3, tnumber
  INTERRUPT 16u
  RETURN R3, 1i
