
; function foo($arg0, $arg1, $arg2, $arg3, $arg4) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  CHECK_TAG R3, tnumber, exit(entry)
  CHECK_TAG R4, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %17 = FLOOR_NUM R0
  %26 = CEIL_NUM R1
  %36 = ADD_NUM %17, %26
  %44 = ROUND_NUM R2
  %54 = ADD_NUM %36, %44
  %62 = SQRT_NUM R3
  %72 = ADD_NUM %54, %62
  %80 = ABS_NUM R4
  %90 = ADD_NUM %72, %80
  STORE_DOUBLE R5, %90
  STORE_TAG R5, tnumber
  INTERRUPT 29u
  RETURN R5, 1i
