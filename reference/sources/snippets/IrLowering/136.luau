
; function foo($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, ttable, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  %6 = LOAD_POINTER R0
  CHECK_ARRAY_SIZE %6, 0i, bb_fallback_3
  CHECK_NO_METATABLE %6, bb_fallback_3
  CHECK_READONLY %6, bb_fallback_3
  %10 = GET_ARR_ADDR %6, 0i
  %11 = LOAD_TVALUE R1
  STORE_TVALUE %10, %11, 0i
  BARRIER_TABLE_FORWARD %6, R1, undef
  JUMP bb_linear_9
bb_linear_9:
  CHECK_ARRAY_SIZE %6, 1i, bb_fallback_5
  %51 = LOAD_TVALUE R2
  STORE_TVALUE %10, %51, 16i
  BARRIER_TABLE_FORWARD %6, R2, undef
  STORE_TVALUE R3, %11
  INTERRUPT 3u
  RETURN R3, 1i
