
; function foo($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tbuffer, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %15 = LOAD_POINTER R0
  %16 = LOAD_DOUBLE R2
  %17 = NUM_TO_INT %16
  CHECK_BUFFER_LEN %15, %17, 0i, 4i, undef, exit(2)
  %19 = BUFFER_READI32 %15, %17, tbuffer
  %20 = INT_TO_NUM %19
  %37 = LOAD_POINTER R1
  %39 = NUM_TO_INT %20
  CHECK_BUFFER_LEN %37, %39, 0i, 12i, %20, bb_exit_7
   ; exit sync: R8, R3, {%20}
  %41 = BUFFER_READF32 %37, %39, tbuffer
  %42 = FLOAT_TO_NUM %41
  %61 = ADD_INT %39, 4i
  %63 = BUFFER_READF32 %37, %61, tbuffer
  %64 = FLOAT_TO_NUM %63
  %74 = MUL_NUM %42, %64
  %92 = ADD_INT %39, 8i
  %94 = BUFFER_READF32 %37, %92, tbuffer
  %95 = FLOAT_TO_NUM %94
  %105 = MUL_NUM %74, %95
  STORE_DOUBLE R4, %105
  STORE_TAG R4, tnumber
  INTERRUPT 30u
  RETURN R4, 1i
