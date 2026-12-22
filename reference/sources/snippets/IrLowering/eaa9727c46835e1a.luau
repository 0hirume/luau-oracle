
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %10 = LOAD_DOUBLE R0
  %11 = NUM_TO_UINT %10
  %22 = LOAD_DOUBLE R1
  %23 = NUM_TO_UINT %22
  %44 = ADD_INT %11, %23
  %46 = BITAND_UINT %44, 65535i
  %47 = UINT_TO_NUM %46
  STORE_DOUBLE R2, %47
  STORE_TAG R2, tnumber
  %74 = ADD_INT %46, 127i
  %76 = BITAND_UINT %74, 65535i
  %77 = UINT_TO_NUM %76
  STORE_SPLIT_TVALUE R3, tnumber, %77
  %88 = BITOR_UINT %46, 1i
  %104 = ADD_INT %88, 254i
  %106 = BITAND_UINT %104, 65535i
  %107 = UINT_TO_NUM %106
  STORE_SPLIT_TVALUE R4, tnumber, %107
  INTERRUPT 49u
  RETURN R2, 3i
