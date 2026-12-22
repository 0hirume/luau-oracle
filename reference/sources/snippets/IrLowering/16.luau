
; function vec3lerp($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  CHECK_TAG R1, tvector, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %18 = LOAD_TVALUE R0, 0i, tvector
  %19 = LOAD_TVALUE R1, 0i, tvector
  %20 = LOAD_DOUBLE R2
  %21 = NUM_TO_FLOAT %20
  %22 = FLOAT_TO_VEC %21
  %23 = FLOAT_TO_VEC 1
  %24 = SUB_VEC %19, %18
  %25 = MULADD_VEC %24, %22, %18
  %26 = SELECT_VEC %25, %19, %22, %23
  %27 = TAG_VECTOR %26
  STORE_TVALUE R3, %27
  INTERRUPT 8u
  RETURN R3, 1i
