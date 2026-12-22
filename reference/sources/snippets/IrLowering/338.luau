
; function test($arg0, $arg1, $arg2) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %20 = LOAD_POINTER R0
  CHECK_BUFFER_LEN %20, 0i, 0i, 212i, undef, bb_exit_55
   ; exit sync: R5, {}
  %24 = LOAD_DOUBLE R1
  %25 = NUM_TO_UINT %24
  BUFFER_WRITEI8 %20, 0i, %25, tbuffer
  %37 = SEXTI8_INT %25
  %38 = INT_TO_NUM %37
  BUFFER_WRITEF64 %20, 100i, %38, tbuffer
  BUFFER_WRITEI8 %20, 108i, %25, tbuffer
  BUFFER_WRITEI8 %20, 109i, %25, tbuffer
  BUFFER_WRITEI8 %20, 2i, %25, tbuffer
  %152 = BITAND_UINT %25, 255i
  %153 = INT_TO_NUM %152
  BUFFER_WRITEF64 %20, 116i, %153, tbuffer
  BUFFER_WRITEI8 %20, 124i, %25, tbuffer
  BUFFER_WRITEI8 %20, 125i, %25, tbuffer
  BUFFER_WRITEI16 %20, 4i, %25, tbuffer
  %267 = SEXTI16_INT %25
  %268 = INT_TO_NUM %267
  BUFFER_WRITEF64 %20, 132i, %268, tbuffer
  BUFFER_WRITEI16 %20, 140i, %25, tbuffer
  BUFFER_WRITEI16 %20, 142i, %25, tbuffer
  BUFFER_WRITEI16 %20, 8i, %25, tbuffer
  %382 = BITAND_UINT %25, 65535i
  %383 = INT_TO_NUM %382
  BUFFER_WRITEF64 %20, 148i, %383, tbuffer
  BUFFER_WRITEI16 %20, 156i, %25, tbuffer
  BUFFER_WRITEI16 %20, 158i, %25, tbuffer
  BUFFER_WRITEI32 %20, 12i, %25, tbuffer
  %497 = TRUNCATE_UINT %25
  %498 = INT_TO_NUM %497
  BUFFER_WRITEF64 %20, 164i, %498, tbuffer
  BUFFER_WRITEI32 %20, 172i, %25, tbuffer
  BUFFER_WRITEI32 %20, 176i, %25, tbuffer
  BUFFER_WRITEI32 %20, 20i, %25, tbuffer
  %613 = UINT_TO_NUM %25
  BUFFER_WRITEF64 %20, 180i, %613, tbuffer
  BUFFER_WRITEI32 %20, 188i, %25, tbuffer
  BUFFER_WRITEI32 %20, 192i, %25, tbuffer
  %714 = LOAD_DOUBLE R2
  %715 = NUM_TO_FLOAT %714
  BUFFER_WRITEF32 %20, 28i, %715, tbuffer
  %728 = FLOAT_TO_NUM %715
  BUFFER_WRITEF64 %20, 196i, %728, tbuffer
  BUFFER_WRITEF32 %20, 196i, %715, tbuffer
  BUFFER_WRITEF64 %20, 32i, %714, tbuffer
  BUFFER_WRITEF64 %20, 204i, %714, tbuffer
  BUFFER_WRITEF32 %20, 204i, %715, tbuffer
  INTERRUPT 372u
  RETURN R0, 0i
