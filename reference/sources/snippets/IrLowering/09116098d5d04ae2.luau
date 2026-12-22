
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tvector, exit(entry)
  CHECK_TAG R1, tvector, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %8 = LOAD_FLOAT R0, 0i
  %9 = FLOAT_TO_NUM %8
  %15 = MUL_NUM %9, 0.59999999999999998
  %20 = LOAD_FLOAT R1, 4i
  %21 = FLOAT_TO_NUM %20
  %29 = INVOKE_LIBM 24u, %21
  %36 = MUL_NUM %29, 0.40000000000000002
  %45 = ADD_NUM %15, %36
  %51 = ADD_NUM %45, 0
  %59 = INVOKE_LIBM 9u, %51
  %108 = ADD_NUM %45, 1
  %116 = INVOKE_LIBM 9u, %108
  %165 = ADD_NUM %45, 2
  %173 = INVOKE_LIBM 9u, %165
  %188 = NUM_TO_FLOAT %59
  %189 = NUM_TO_FLOAT %116
  %190 = NUM_TO_FLOAT %173
  STORE_VECTOR R2, %188, %189, %190
  STORE_TAG R2, tvector
  INTERRUPT 52u
  RETURN R2, 1i
