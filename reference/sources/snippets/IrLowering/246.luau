
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %13 = LOAD_POINTER R0
  %14 = LOAD_DOUBLE R1
  %15 = NUM_TO_INT %14
  CHECK_BUFFER_LEN %13, %15, -4i, 8i, %14, exit(2)
  %17 = BUFFER_READI32 %13, %15, tbuffer
  %18 = INT_TO_NUM %17
  %37 = ADD_INT %15, -4i
  %39 = BUFFER_READI32 %13, %37, tbuffer
  %40 = INT_TO_NUM %39
  %50 = ADD_NUM %18, %40
  %68 = ADD_INT %15, 4i
  %70 = BUFFER_READI32 %13, %68, tbuffer
  %71 = INT_TO_NUM %70
  %81 = ADD_NUM %50, %71
  STORE_DOUBLE R2, %81
  STORE_TAG R2, tnumber
  INTERRUPT 23u
  RETURN R2, 1i
