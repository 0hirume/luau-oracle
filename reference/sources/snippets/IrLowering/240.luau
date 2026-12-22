
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_4
bb_4:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  STORE_DOUBLE R2, 0
  STORE_TAG R2, tnumber
  STORE_DOUBLE R5, 0
  STORE_TAG R5, tnumber
  GET_CACHED_IMPORT R6, K3 (nil), 2148534272u ('buffer'.'len'), 3u
  %12 = LOAD_TVALUE R0, 0i, tbuffer
  STORE_TVALUE R7, %12
  INTERRUPT 5u
  SET_SAVEDPC 7u
  CALL R6, 1i, 1i
  CHECK_TAG R6, tnumber, bb_fallback_5
  %19 = LOAD_DOUBLE R6
  %20 = SUB_NUM %19, 1
  STORE_DOUBLE R3, %20
  STORE_TAG R3, tnumber
  JUMP bb_6
bb_6:
  STORE_DOUBLE R4, 12
  STORE_TAG R4, tnumber
  CHECK_TAG R3, tnumber, exit(9)
  %33 = LOAD_DOUBLE R3
  JUMP_CMP_NUM R5, %33, not_le, bb_bytecode_3, bb_bytecode_2
bb_bytecode_2:
  implicit CHECK_SAFE_ENV exit(10)
  INTERRUPT 10u
  CHECK_TAG R5, tnumber, exit(12)
  %44 = LOAD_POINTER R0
  %45 = LOAD_DOUBLE R5
  %46 = NUM_TO_INT %45
  CHECK_BUFFER_LEN %44, %46, 0i, 12i, %45, exit(12)
  %48 = BUFFER_READF32 %44, %46, tbuffer
  %49 = FLOAT_TO_NUM %48
  %68 = ADD_INT %46, 4i
  %70 = BUFFER_READF32 %44, %68, tbuffer
  %71 = FLOAT_TO_NUM %70
  %81 = MUL_NUM %49, %71
  %99 = ADD_INT %46, 8i
  %101 = BUFFER_READF32 %44, %99, tbuffer
  %102 = FLOAT_TO_NUM %101
  %112 = MUL_NUM %81, %102
  CHECK_TAG R2, tnumber, bb_exit_10
   ; exit sync: R8, R7, R6, {%102, %81, %112}
  %119 = LOAD_DOUBLE R2
  %121 = ADD_NUM %119, %112
  STORE_DOUBLE R2, %121
  CHECK_GC
  %124 = LOAD_DOUBLE R3
  %126 = ADD_NUM %45, 12
  STORE_DOUBLE R5, %126
  JUMP_CMP_NUM %126, %124, le, bb_bytecode_2, bb_bytecode_3
bb_bytecode_3:
  INTERRUPT 35u
  RETURN R2, 1i
