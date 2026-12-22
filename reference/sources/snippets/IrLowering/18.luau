
; function vecops($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  CHECK_TAG R1, tvector, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %13 = LOAD_TVALUE R0, 0i, tvector
  %14 = LOAD_TVALUE R1, 0i, tvector
  %15 = MIN_VEC %14, %13
  %16 = TAG_VECTOR %15
  STORE_TVALUE R2, %16
  %28 = MAX_VEC %14, %13
  %29 = TAG_VECTOR %28
  STORE_TVALUE R3, %29
  INTERRUPT 14u
  RETURN R2, 2i
