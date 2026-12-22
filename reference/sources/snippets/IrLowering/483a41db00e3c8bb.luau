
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
  %10 = CMP_INT %9, 0i, not_eq
  STORE_INT R1, %10
  STORE_TAG R1, tboolean
  INTERRUPT 5u
  RETURN R1, 1i
