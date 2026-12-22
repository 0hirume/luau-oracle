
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
  %9 = ADD_NUM %8, 8
  %19 = LOAD_POINTER R0
  %21 = NUM_TO_INT %9
  CHECK_BUFFER_LEN %19, %21, -8i, 4i, %8, bb_exit_6
   ; exit sync: R6, {%9}
  %23 = BUFFER_READI32 %19, %21, tbuffer
  %24 = INT_TO_NUM %23
  %43 = ADD_INT %21, -4i
  %45 = BUFFER_READI32 %19, %43, tbuffer
  %46 = INT_TO_NUM %45
  %56 = ADD_NUM %24, %46
  %74 = ADD_INT %21, -8i
  %76 = BUFFER_READI32 %19, %74, tbuffer
  %77 = INT_TO_NUM %76
  %87 = ADD_NUM %56, %77
  STORE_DOUBLE R2, %87
  STORE_TAG R2, tnumber
  INTERRUPT 23u
  RETURN R2, 1i
