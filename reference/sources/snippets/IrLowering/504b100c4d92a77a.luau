
; function getsum($arg0, $arg1) line 2
; R0: vector [argument]
bb_bytecode_0:
  implicit CHECK_SAFE_ENV exit(0)
  CHECK_TAG R1, tnumber, bb_exit_2
   ; exit sync: R5, R3, {}
  %15 = LOAD_DOUBLE R1
  %18 = NUM_TO_FLOAT %15
  STORE_VECTOR R2, 1, %18, 3
  STORE_TAG R2, tvector
  %28 = FLOAT_TO_NUM %18
  %43 = ADD_NUM %28, 3
  STORE_DOUBLE R2, %43
  STORE_TAG R2, tnumber
  INTERRUPT 14u
  RETURN R2, 1i
