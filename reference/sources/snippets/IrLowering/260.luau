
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
  %26 = LOAD_POINTER R0
  %27 = LOAD_DOUBLE R3
  %28 = NUM_TO_INT %27
  CHECK_BUFFER_LEN %26, %28, 0i, 4i, undef, bb_exit_5
   ; exit sync: R5, {%16, %17}
  %30 = BUFFER_READI32 %26, %28, tbuffer
  %31 = INT_TO_NUM %30
  %41 = LOAD_DOUBLE R4
  %42 = NUM_TO_INT %41
  CHECK_BUFFER_LEN %26, %42, 0i, 4i, undef, bb_exit_6
   ; exit sync: R6, R5, {%31, %16, %17}
  %44 = BUFFER_READI32 %26, %42, tbuffer
  %45 = INT_TO_NUM %44
  %55 = ADD_NUM %31, %45
  STORE_SPLIT_TVALUE R5, tnumber, %55
  INTERRUPT 16u
  RETURN R5, 1i
