
; function foo($arg0) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_DOUBLE R0
  %9 = NUM_TO_UINT %8
  %11 = BITAND_UINT %9, 31i
  %12 = CMP_INT %11, 0i, not_eq
  STORE_INT R1, %12
  STORE_TAG R1, tboolean
  INTERRUPT 7u
  RETURN R1, 1i
