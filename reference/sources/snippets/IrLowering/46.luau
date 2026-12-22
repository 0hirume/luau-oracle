
; function foo($arg0) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  %2 = GET_TYPEOF R0
  %10 = LOAD_POINTER K2 ('number')
  %11 = CMP_SPLIT_TVALUE tstring, tstring, %2, %10, eq
  STORE_TAG R2, tboolean
  STORE_INT R2, %11
  JUMP bb_bytecode_2
bb_bytecode_2:
  INTERRUPT 10u
  RETURN R2, 1i
