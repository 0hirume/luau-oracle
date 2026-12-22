
; function getsum($arg0, $arg1) line 2
; R2: vector from 0 to 18
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  CHECK_TAG R0, tnumber, bb_exit_4
   ; exit sync: R5, R4, {}
  %14 = LOAD_DOUBLE R0
  %17 = NUM_TO_FLOAT %14
  STORE_VECTOR R2, %17, 2, 3
  STORE_TAG R2, tvector
  JUMP_IF_FALSY R1, bb_bytecode_1, bb_3
bb_3:
  %26 = LOAD_FLOAT R2, 0i
  %27 = FLOAT_TO_NUM %26
  %32 = LOAD_FLOAT R2, 4i
  %33 = FLOAT_TO_NUM %32
  %42 = ADD_NUM %27, %33
  STORE_DOUBLE R3, %42
  STORE_TAG R3, tnumber
  INTERRUPT 14u
  RETURN R3, 1i
bb_bytecode_1:
  %49 = LOAD_FLOAT R2, 8i
  %50 = FLOAT_TO_NUM %49
  STORE_DOUBLE R3, %50
  STORE_TAG R3, tnumber
  INTERRUPT 17u
  RETURN R3, 1i
