
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  CHECK_TAG R1, tvector, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %10 = LOAD_TVALUE R0, 0i, tvector
  %11 = DOT_VEC %10, %10, 3i
  %12 = SQRT_FLOAT %11
  %13 = DIV_FLOAT 1, %12
  %14 = FLOAT_TO_VEC %13
  %15 = MUL_VEC %10, %14
  %23 = LOAD_TVALUE R1, 0i, tvector
  %24 = DOT_VEC %23, %23, 3i
  %25 = SQRT_FLOAT %24
  %26 = FLOAT_TO_NUM %25
  %39 = DOT_VEC %10, %23, 3i
  %40 = FLOAT_TO_NUM %39
  %50 = ADD_NUM %26, %40
  %59 = NUM_TO_FLOAT %50
  %60 = FLOAT_TO_VEC %59
  %61 = MUL_VEC %15, %60
  %62 = TAG_VECTOR %61
  STORE_TVALUE R2, %62
  INTERRUPT 19u
  RETURN R2, 1i
