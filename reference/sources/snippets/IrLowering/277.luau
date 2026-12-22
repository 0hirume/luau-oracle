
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
  %14 = UINT_TO_NUM %11
  %21 = SUB_NUM %14, 0.75
  %29 = NUM_TO_UINT %21
  %31 = BITAND_UINT %29, 65535i
  %32 = UINT_TO_NUM %31
  STORE_DOUBLE R2, %32
  STORE_TAG R2, tnumber
  %51 = SUB_NUM %32, 1e+30
  %59 = NUM_TO_UINT %51
  %61 = BITAND_UINT %59, 65535i
  %62 = UINT_TO_NUM %61
  STORE_SPLIT_TVALUE R3, tnumber, %62
  %73 = BITOR_UINT %31, 1i
  %74 = UINT_TO_NUM %73
  %81 = SUB_NUM 1e+30, %74
  %89 = NUM_TO_UINT %81
  %91 = BITAND_UINT %89, 65535i
  %92 = UINT_TO_NUM %91
  STORE_SPLIT_TVALUE R4, tnumber, %92
  INTERRUPT 42u
  RETURN R2, 3i
