
; function foo($arg0) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  %2 = LOAD_TAG R0
  %3 = GET_TYPE %2
  STORE_POINTER R3, %3
  STORE_TAG R3, tstring
  %10 = CMP_TAG %2, tnumber, eq
  STORE_TAG R2, tboolean
  STORE_INT R2, %10
  JUMP bb_bytecode_2
bb_bytecode_2:
  CHECK_TRUTHY tboolean, %10, exit(10)
  JUMP bb_5
bb_5:
  CHECK_TAG %2, tnumber, bb_fallback_6
  %32 = LOAD_DOUBLE R0
  %33 = ADD_NUM %32, %32
  STORE_DOUBLE R1, %33
  STORE_TAG R1, tnumber
  JUMP bb_7
bb_7:
  INTERRUPT 14u
  RETURN R1, 1i
