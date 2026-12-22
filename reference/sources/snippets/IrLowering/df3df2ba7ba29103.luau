
; function getsum($arg0, $arg1) line 4
; U0: vector
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  CHECK_TAG R0, tnumber, bb_exit_4
   ; exit sync: R5, R4, {}
  %14 = LOAD_DOUBLE R0
  %17 = NUM_TO_FLOAT %14
  STORE_VECTOR R2, %17, 2, 3
  STORE_TAG R2, tvector
  %23 = LOAD_TVALUE R2, 0i, tvector
  SET_UPVALUE U0, %23, tvector
  JUMP_IF_FALSY R1, bb_bytecode_1, bb_3
bb_3:
  %26 = GET_UPVALUE U0
  STORE_TVALUE R3, %26
  CHECK_TAG R3, tvector, exit(11)
  %30 = EXTRACT_VEC %26, 0i
  %31 = FLOAT_TO_NUM %30
  STORE_TVALUE R4, %26
  %38 = EXTRACT_VEC %26, 1i
  %39 = FLOAT_TO_NUM %38
  %48 = ADD_NUM %31, %39
  STORE_DOUBLE R2, %48
  STORE_TAG R2, tnumber
  INTERRUPT 17u
  RETURN R2, 1i
bb_bytecode_1:
  %53 = GET_UPVALUE U0
  STORE_TVALUE R2, %53
  CHECK_TAG R2, tvector, exit(19)
  %57 = EXTRACT_VEC %53, 2i
  %58 = FLOAT_TO_NUM %57
  STORE_DOUBLE R2, %58
  STORE_TAG R2, tnumber
  INTERRUPT 21u
  RETURN R2, 1i
