
; function foo($arg0) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  %2 = GET_TYPEOF R0
  %8 = LOAD_POINTER K2 ('User')
  %9 = CMP_SPLIT_TVALUE tstring, tstring, %2, %8, eq
  STORE_TAG R1, tboolean
  STORE_INT R1, %9
  JUMP bb_bytecode_2
bb_bytecode_2:
  INTERRUPT 9u
  RETURN R1, 1i
