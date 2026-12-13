
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_DOUBLE R1
  %9 = MUL_NUM %8, 4
  %17 = LOAD_POINTER R0
  %19 = NUM_TO_INT %9
  CHECK_BUFFER_LEN %17, %19, 0i, 12i, %9, bb_exit_6
   ; exit sync: R6, {%9}
  %21 = BUFFER_READI32 %17, %19, tbuffer
  %22 = INT_TO_NUM %21
  %45 = ADD_INT %19, 4i
  %47 = BUFFER_READI32 %17, %45, tbuffer
  %48 = INT_TO_NUM %47
  %58 = ADD_NUM %22, %48
  %80 = ADD_INT %19, 8i
  %82 = BUFFER_READI32 %17, %80, tbuffer
  %83 = INT_TO_NUM %82
  %93 = ADD_NUM %58, %83
  STORE_DOUBLE R2, %93
  STORE_TAG R2, tnumber
  INTERRUPT 25u
  RETURN R2, 1i
