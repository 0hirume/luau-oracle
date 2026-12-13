
; function foo($arg0) line 2
; R0: vec2? [argument]
bb_0:
  %0 = LOAD_TAG R0
  JUMP_EQ_TAG %0, tnil, bb_2, bb_3
bb_3:
  CHECK_TAG %0, tuserdata, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  INTERRUPT 0u
  RETURN R0, 1i
