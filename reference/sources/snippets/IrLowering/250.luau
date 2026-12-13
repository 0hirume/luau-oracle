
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
  CHECK_BUFFER_LEN %17, %19, 0i, 4i, undef, bb_exit_5
   ; exit sync: R5, {%9}
  %21 = BUFFER_READI32 %17, %19, tbuffer
  %22 = INT_TO_NUM %21
  %29 = ADD_NUM %8, 1
  %35 = MUL_NUM %29, 8
  %45 = NUM_TO_INT %35
  CHECK_BUFFER_LEN %17, %45, 0i, 4i, undef, bb_exit_6
   ; exit sync: R7, R6, R3, {%29, %35, %22}
  %47 = BUFFER_READI32 %17, %45, tbuffer
  %48 = INT_TO_NUM %47
  %58 = ADD_NUM %22, %48
  STORE_DOUBLE R2, %58
  STORE_TAG R2, tnumber
  INTERRUPT 16u
  RETURN R2, 1i
