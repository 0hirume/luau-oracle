
; function test($arg0) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_POINTER R0
  CHECK_BUFFER_LEN %8, 0i, 0i, 8i, undef, exit(2)
  %11 = BUFFER_READF32 %8, 0i, tbuffer
  %12 = FLOAT_TO_NUM %11
  %34 = MUL_NUM %12, %12
  %44 = BUFFER_READF32 %8, 4i, tbuffer
  %45 = FLOAT_TO_NUM %44
  %67 = MUL_NUM %45, %45
  %76 = ADD_NUM %34, %67
  STORE_DOUBLE R1, %76
  STORE_TAG R1, tnumber
  INTERRUPT 31u
  RETURN R1, 1i
