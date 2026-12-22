
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %16 = LOAD_DOUBLE R0
  %17 = LOAD_DOUBLE R1
  %18 = NUM_TO_UINT %16
  %19 = NUM_TO_INT %17
  %24 = ADD_INT %19, 4i
  CHECK_CMP_INT %19, 0i, ge, bb_exit_4
   ; exit sync: R5, {}
  CHECK_CMP_INT %24, 32i, u_le, bb_exit_5
   ; exit sync: R5, {}
  %31 = BITRSHIFT_UINT %18, %19
  %32 = BITAND_UINT %31, 15i
  %33 = UINT_TO_NUM %32
  STORE_DOUBLE R2, %33
  STORE_TAG R2, tnumber
  INTERRUPT 8u
  RETURN R2, 1i
