
; function test($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %15 = LOAD_DOUBLE R0
  %16 = LOAD_DOUBLE R1
  %18 = NUM_TO_FLOAT %15
  %19 = NUM_TO_FLOAT %16
  %27 = FLOAT_TO_NUM %18
  %33 = FLOAT_TO_NUM %19
  %42 = ADD_NUM %27, %33
  %57 = ADD_NUM %42, 0
  STORE_DOUBLE R3, %57
  STORE_TAG R3, tnumber
  INTERRUPT 16u
  RETURN R3, 1i
