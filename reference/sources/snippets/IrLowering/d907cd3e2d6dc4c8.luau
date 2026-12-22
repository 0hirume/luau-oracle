
; function foo($arg0) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_TVALUE R0, 0i, tvector
  %9 = DOT_VEC %8, %8, 3i
  %10 = SQRT_FLOAT %9
  %11 = FLOAT_TO_NUM %10
  %18 = MUL_NUM %11, 3
  %24 = ADD_NUM %18, 6
  %32 = INVOKE_LIBM 24u, %24
  %56 = ADD_NUM %18, 1
  %64 = INVOKE_LIBM 24u, %56
  %88 = ADD_NUM %18, 2
  %96 = INVOKE_LIBM 24u, %88
  %111 = NUM_TO_FLOAT %32
  %112 = NUM_TO_FLOAT %64
  %113 = NUM_TO_FLOAT %96
  STORE_VECTOR R1, %111, %112, %113
  STORE_TAG R1, tvector
  INTERRUPT 37u
  RETURN R1, 1i
