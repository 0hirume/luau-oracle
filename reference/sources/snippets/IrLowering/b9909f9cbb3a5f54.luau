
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
  %19 = LOAD_POINTER R0
  %21 = NUM_TO_INT %9
  CHECK_BUFFER_LEN %19, %21, 0i, 12i, %8, bb_exit_6
   ; exit sync: R6, {%9}
  %23 = BUFFER_READI32 %19, %21, tbuffer
  %24 = INT_TO_NUM %23
  %49 = ADD_INT %21, 4i
  %51 = BUFFER_READI32 %19, %49, tbuffer
  %52 = INT_TO_NUM %51
  %62 = ADD_NUM %24, %52
  %86 = ADD_INT %21, 8i
  %88 = BUFFER_READI32 %19, %86, tbuffer
  %89 = INT_TO_NUM %88
  %99 = ADD_NUM %62, %89
  STORE_DOUBLE R2, %99
  STORE_TAG R2, tnumber
  INTERRUPT 25u
  RETURN R2, 1i
