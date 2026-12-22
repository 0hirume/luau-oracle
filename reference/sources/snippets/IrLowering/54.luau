
; function foo($arg0, $arg1) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  JUMP bb_4
bb_4:
  JUMP_EQ_TAG R0, tnumber, bb_3, bb_bytecode_1
bb_3:
  implicit CHECK_SAFE_ENV exit(7)
  JUMP bb_7
bb_7:
  JUMP_EQ_TAG R1, tnumber, bb_6, bb_bytecode_1
bb_6:
  CHECK_TAG R0, tnumber, bb_fallback_8
  CHECK_TAG R1, tnumber, bb_fallback_8
  %28 = LOAD_DOUBLE R0
  %30 = ADD_NUM %28, R1
  STORE_DOUBLE R2, %30
  STORE_TAG R2, tnumber
  JUMP bb_9
bb_9:
  INTERRUPT 15u
  RETURN R2, 1i
bb_bytecode_1:
  STORE_TAG R2, tnil
  INTERRUPT 17u
  RETURN R2, 1i
