
; function foo($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tstring, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %12 = LOAD_DOUBLE R1
  %13 = NUM_TO_UINT %12
  %27 = LOAD_POINTER R0
  %29 = TRUNCATE_UINT %13
  CHECK_BUFFER_LEN %27, %29, 0i, 4i, undef, bb_exit_9
   ; exit sync: R5, {%13}
  %31 = BUFFER_READI32 %27, %29, tbuffer
  %32 = INT_TO_NUM %31
  STORE_DOUBLE R3, %32
  STORE_TAG R3, tnumber
  CHECK_BUFFER_LEN %27, %31, 0i, 4i, undef, exit(15)
  %47 = BUFFER_READI32 %27, %31, tbuffer
  %48 = UINT_TO_NUM %47
  STORE_DOUBLE R4, %48
  STORE_TAG R4, tnumber
  CHECK_BUFFER_LEN %27, %47, 0i, 4i, undef, exit(22)
  %63 = BUFFER_READI32 %27, %47, tbuffer
  %64 = INT_TO_NUM %63
  STORE_SPLIT_TVALUE R5, tnumber, %64
  %72 = LOAD_POINTER R2
  %73 = STRING_LEN %72
  CHECK_BUFFER_LEN %27, %73, 0i, 4i, undef, bb_exit_10
   ; exit sync: R8, {%73}
  %89 = BUFFER_READI32 %27, %73, tbuffer
  %90 = UINT_TO_NUM %89
  STORE_DOUBLE R6, %90
  STORE_TAG R6, tnumber
  INTERRUPT 38u
  RETURN R3, 4i
