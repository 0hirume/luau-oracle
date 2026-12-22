
; function foo($arg0, $arg1, $arg2, ...) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  FALLBACK_PREPVARARGS 0u, 3i
  FALLBACK_GETVARARGS 1u, R4, 1i
  %4 = GET_TYPEOF R4
  STORE_SPLIT_TVALUE R0, tstring, %4
  CHECK_TAG R1, tnumber, bb_fallback_4
  JUMP bb_linear_6
bb_linear_6:
  FALLBACK_GETVARARGS 8u, R3, 2i
  %37 = LOAD_TVALUE R3
  STORE_TVALUE R1, %37
  %39 = LOAD_TVALUE R4
  STORE_TVALUE R2, %39
  %42 = LOAD_POINTER K3 ('number')
  %43 = CMP_SPLIT_TVALUE tstring, tstring, %4, %42, eq
  STORE_TAG R3, tboolean
  STORE_INT R3, %43
  JUMP bb_bytecode_2
bb_5:
  FALLBACK_GETVARARGS 8u, R3, 2i
  %20 = LOAD_TVALUE R3
  STORE_TVALUE R1, %20
  %22 = LOAD_TVALUE R4
  STORE_TVALUE R2, %22
  %25 = LOAD_POINTER R0
  %26 = LOAD_POINTER K3 ('number')
  %27 = CMP_SPLIT_TVALUE tstring, tstring, %25, %26, eq
  STORE_TAG R3, tboolean
  STORE_INT R3, %27
  JUMP bb_bytecode_2
bb_bytecode_2:
  INTERRUPT 15u
  RETURN R3, 1i
