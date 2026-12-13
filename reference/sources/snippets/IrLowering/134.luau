
; function getsum($arg0, $arg1) line 2
; R2: vector from 0 to 18
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  CHECK_TAG R0, tnumber, bb_exit_4
   ; exit sync: R5, R4, {}
  %11 = LOAD_DOUBLE R0
  %14 = NUM_TO_FLOAT %11
  STORE_VECTOR R2, %14, 2, 3
  STORE_TAG R2, tvector
  JUMP_IF_FALSY R1, bb_bytecode_1, bb_3
bb_3:
  %23 = LOAD_FLOAT R2, 0i
  %24 = FLOAT_TO_NUM %23
  %29 = LOAD_FLOAT R2, 4i
  %30 = FLOAT_TO_NUM %29
  %39 = ADD_NUM %24, %30
  STORE_DOUBLE R3, %39
  STORE_TAG R3, tnumber
  INTERRUPT 14u
  RETURN R3, 1i
bb_bytecode_1:
  %46 = LOAD_FLOAT R2, 8i
  %47 = FLOAT_TO_NUM %46
  STORE_DOUBLE R3, %47
  STORE_TAG R3, tnumber
  INTERRUPT 17u
  RETURN R3, 1i
