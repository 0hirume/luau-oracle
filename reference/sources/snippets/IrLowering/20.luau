
; function vecops($arg0) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_TVALUE R0, 0i, tvector
  %9 = ABS_VEC %8
  %10 = TAG_VECTOR %9
  STORE_TVALUE R1, %10
  %18 = FLOOR_VEC %8
  %19 = TAG_VECTOR %18
  STORE_TVALUE R2, %19
  %27 = CEIL_VEC %8
  %28 = TAG_VECTOR %27
  STORE_TVALUE R3, %28
  INTERRUPT 15u
  RETURN R1, 3i
