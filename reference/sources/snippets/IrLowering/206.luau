
; function foo($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %12 = LOAD_DOUBLE R0
  %13 = NUM_TO_UINT %12
  %14 = UINT_TO_NUM %13
  %22 = LOAD_DOUBLE R1
  %23 = NUM_TO_UINT %22
  %24 = UINT_TO_NUM %23
  %34 = ADD_NUM %14, %24
  %41 = LOAD_DOUBLE R2
  %42 = NUM_TO_UINT %41
  %43 = UINT_TO_NUM %42
  %53 = ADD_NUM %34, %43
  STORE_DOUBLE R3, %53
  STORE_TAG R3, tnumber
  INTERRUPT 17u
  RETURN R3, 1i
