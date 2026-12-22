
; function foo($arg0, $arg1, $arg2, $arg3, $arg4) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  CHECK_TAG R3, tnumber, exit(entry)
  CHECK_TAG R4, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %16 = LOAD_DOUBLE R1
  %17 = LOAD_DOUBLE R2
  %28 = LOAD_POINTER R0
  %29 = LOAD_DOUBLE R3
  %30 = NUM_TO_INT %29
  CHECK_BUFFER_LEN %28, %30, 0i, 4i, undef, bb_exit_5
   ; exit sync: R5, {%16, %17}
  %32 = BUFFER_READI32 %28, %30, tbuffer
  %33 = INT_TO_NUM %32
  %45 = LOAD_DOUBLE R4
  %46 = NUM_TO_INT %45
  CHECK_BUFFER_LEN %28, %46, 0i, 4i, undef, bb_exit_6
   ; exit sync: R6, R5, {%33, %16, %17}
  %48 = BUFFER_READI32 %28, %46, tbuffer
  %49 = INT_TO_NUM %48
  %59 = ADD_NUM %33, %49
  STORE_SPLIT_TVALUE R5, tnumber, %59
  INTERRUPT 16u
  RETURN R5, 1i
