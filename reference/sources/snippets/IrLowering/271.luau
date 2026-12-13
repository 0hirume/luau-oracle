
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %9 = LOAD_DOUBLE R0
  %10 = NUM_TO_UINT %9
  %13 = UINT_TO_NUM %10
  %20 = SUB_NUM %13, 0.75
  %27 = NUM_TO_UINT %20
  %29 = BITAND_UINT %27, 65535i
  %30 = UINT_TO_NUM %29
  STORE_DOUBLE R2, %30
  STORE_TAG R2, tnumber
  %48 = SUB_NUM %30, 1e+30
  %55 = NUM_TO_UINT %48
  %57 = BITAND_UINT %55, 65535i
  %58 = UINT_TO_NUM %57
  STORE_SPLIT_TVALUE R3, tnumber, %58
  %68 = BITOR_UINT %29, 1i
  %69 = UINT_TO_NUM %68
  %76 = SUB_NUM 1e+30, %69
  %83 = NUM_TO_UINT %76
  %85 = BITAND_UINT %83, 65535i
  %86 = UINT_TO_NUM %85
  STORE_SPLIT_TVALUE R4, tnumber, %86
  INTERRUPT 42u
  RETURN R2, 3i
