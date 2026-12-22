
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %13 = LOAD_DOUBLE R1
  %15 = NUM_TO_INT %13
  %27 = LOAD_POINTER R0
  CHECK_BUFFER_LEN %27, %15, 0i, 8i, %13, bb_exit_6
   ; exit sync: R2, {%13, %15}
  %31 = BUFFER_READI32 %27, %15, tbuffer
  %32 = INT_TO_NUM %31
  %51 = ADD_INT %15, 4i
  %53 = BUFFER_READI32 %27, %51, tbuffer
  %54 = INT_TO_NUM %53
  %64 = ADD_NUM %32, %54
  STORE_SPLIT_TVALUE R2, tnumber, %64
  INTERRUPT 22u
  RETURN R2, 1i
