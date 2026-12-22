
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %10 = LOAD_DOUBLE R1
  %11 = NUM_TO_UINT %10
  %29 = ADD_INT %11, 8i
  %47 = ADD_INT %11, 16i
  %61 = LOAD_POINTER R0
  %63 = TRUNCATE_UINT %11
  CHECK_BUFFER_LEN %61, %63, 0i, 24i, undef, bb_exit_9
   ; exit sync: R4, R3, R2, {%47, %29, %11}
  %65 = BUFFER_READF64 %61, %63, tbuffer
  %80 = BUFFER_READF64 %61, %29, tbuffer
  %90 = ADD_NUM %65, %80
  %104 = BUFFER_READF64 %61, %47, tbuffer
  %114 = ADD_NUM %90, %104
  STORE_SPLIT_TVALUE R5, tnumber, %114
  INTERRUPT 44u
  RETURN R5, 1i
