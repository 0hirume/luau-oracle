
; function foo($arg0) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  %2 = LOAD_TAG R0
  %10 = CMP_TAG %2, tnumber, eq
  STORE_TAG R1, tboolean
  STORE_INT R1, %10
  JUMP bb_bytecode_2
bb_bytecode_2:
  INTERRUPT 9u
  RETURN R1, 1i
