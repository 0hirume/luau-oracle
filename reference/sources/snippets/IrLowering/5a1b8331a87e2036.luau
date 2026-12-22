
; function foo($arg0, $arg1) line 2
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  %2 = LOAD_TAG R1
  %3 = GET_TYPE %2
  STORE_POINTER R2, %3
  STORE_TAG R2, tstring
  %7 = LOAD_TAG R0
  %8 = LOAD_INT R0
  %9 = NOT_ANY %7, %8
  STORE_INT R4, %9
  STORE_TAG R4, tboolean
  SET_SAVEDPC 7u
  %13 = CMP_ANY R4, R1, eq
  %14 = SUB_INT 1i, %13
  STORE_INT R3, %14
  STORE_TAG R3, tboolean
  JUMP bb_bytecode_2
bb_bytecode_2:
  implicit CHECK_SAFE_ENV exit(10)
  %23 = LOAD_TAG R1
  %24 = GET_TYPE %23
  STORE_POINTER R4, %24
  STORE_TAG R4, tstring
  INTERRUPT 15u
  RETURN R2, 3i
