
; function foo($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tbuffer, exit(entry)
  CHECK_TAG R2, tbuffer, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %10 = LOAD_DOUBLE R0
  %11 = SUB_NUM %10, 1
  %27 = LOAD_POINTER R1
  %29 = NUM_TO_INT %11
  CHECK_BUFFER_LEN %27, %29, 0i, 1i, undef, bb_exit_19
   ; exit sync: R8, R5, {%11}
  %31 = BUFFER_READI8 %27, %29, tbuffer
  BUFFER_WRITEI8 %27, %29, %31, tbuffer
  %77 = BUFFER_READU8 %27, %29, tbuffer
  BUFFER_WRITEI8 %27, %29, %77, tbuffer
  %119 = LOAD_POINTER R2
  CHECK_BUFFER_LEN %119, %29, 0i, 2i, %10, bb_exit_20
   ; exit sync: R8, R5, {%11}
  %123 = BUFFER_READI8 %119, %29, tbuffer
  BUFFER_WRITEI8 %119, %29, %123, tbuffer
  %169 = BUFFER_READU8 %119, %29, tbuffer
  BUFFER_WRITEI8 %119, %29, %169, tbuffer
  %213 = ADD_INT %29, 1i
  %215 = BUFFER_READI8 %119, %213, tbuffer
  BUFFER_WRITEI8 %119, %213, %215, tbuffer
  %261 = BUFFER_READU8 %119, %213, tbuffer
  BUFFER_WRITEI8 %119, %213, %261, tbuffer
  %307 = BUFFER_READI16 %119, %29, tbuffer
  BUFFER_WRITEI16 %119, %29, %307, tbuffer
  %353 = BUFFER_READU16 %119, %29, tbuffer
  BUFFER_WRITEI16 %119, %29, %353, tbuffer
  INTERRUPT 112u
  RETURN R0, 0i
