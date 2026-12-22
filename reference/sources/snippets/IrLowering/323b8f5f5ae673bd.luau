
; function foo($arg0, $arg1, $arg2, $arg3) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  CHECK_TAG R3, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %14 = LOAD_DOUBLE R1
  %16 = MUL_NUM %14, R2
  %26 = LOAD_POINTER R0
  %28 = NUM_TO_INT %16
  CHECK_BUFFER_LEN %26, %28, 0i, 1i, undef, bb_exit_5
   ; exit sync: R6, {%16}
  %30 = BUFFER_READU8 %26, %28, tbuffer
  %31 = INT_TO_NUM %30
  STORE_DOUBLE R4, %31
  STORE_TAG R4, tnumber
  %50 = ADD_NUM %16, R3
  %62 = NUM_TO_INT %50
  CHECK_BUFFER_LEN %26, %62, 0i, 1i, undef, bb_exit_6
   ; exit sync: R8, R7, {%16, %50}
  %64 = BUFFER_READU8 %26, %62, tbuffer
  %65 = INT_TO_NUM %64
  STORE_DOUBLE R5, %65
  STORE_TAG R5, tnumber
  INTERRUPT 15u
  RETURN R4, 2i
