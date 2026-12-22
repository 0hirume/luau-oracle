
; function foo($arg0, $arg1) line 2
bb_bytecode_0:
  CHECK_TAG R0, tnumber, bb_fallback_1
  CHECK_TAG R1, tnumber, bb_fallback_1
  %4 = LOAD_DOUBLE R0
  %6 = ADD_NUM %4, R1
  STORE_DOUBLE R2, %6
  STORE_TAG R2, tnumber
  JUMP bb_2
bb_2:
  INTERRUPT 1u
  RETURN R2, 1i
bb_fallback_1:
  UPDATE_COUNTERS 0u
   ; counters: R0 tag at pcpos 0 (tnumber expected), R1 tag at pcpos 0 (tnumber expected)
  SET_SAVEDPC 1u
  DO_ARITH R2, R0, R1, 8i
  JUMP bb_2
