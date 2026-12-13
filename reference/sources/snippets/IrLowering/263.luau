
; function foo($arg0) line 2
bb_0:
  CHECK_TAG R0, tbuffer, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  %15 = LOAD_POINTER R0
  CHECK_BUFFER_LEN %15, 0i, 0i, 8i, undef, bb_exit_12
   ; exit sync: R4, R3, {}
  BUFFER_WRITEF64 %15, 0i, 3.1400000000000001, tbuffer
  STORE_SPLIT_TVALUE R3, tnumber, 4
  STORE_SPLIT_TVALUE R4, tnumber, 170
  SET_SAVEDPC 12u
  %28 = INVOKE_FASTCALL 67u, R1, R0, R3, R4, 3i, 1i
  CHECK_FASTCALL_RES %28, bb_fallback_4
  JUMP bb_linear_11
bb_linear_11:
  STORE_DOUBLE R4, 5
  STORE_TAG R4, tnumber
  STORE_DOUBLE R5, 187
  STORE_TAG R5, tnumber
  SET_SAVEDPC 20u
  %97 = INVOKE_FASTCALL 67u, R2, R0, R4, R5, 3i, 1i
  CHECK_FASTCALL_RES %97, bb_fallback_6
  STORE_DOUBLE R5, 0
  STORE_TAG R5, tnumber
  STORE_DOUBLE R6, 255
  STORE_TAG R6, tnumber
  SET_SAVEDPC 28u
  %106 = INVOKE_FASTCALL 67u, R3, R0, R5, R6, 3i, 1i
  CHECK_FASTCALL_RES %106, bb_fallback_8
  CHECK_BUFFER_LEN %15, 0i, 0i, 8i, undef, exit(34)
  %112 = BUFFER_READF64 %15, 0i, tbuffer
  STORE_DOUBLE R4, %112
  STORE_TAG R4, tnumber
  %116 = LOAD_TVALUE R1
  STORE_TVALUE R5, %116
  %118 = LOAD_TVALUE R2
  STORE_TVALUE R6, %118
  %120 = LOAD_TVALUE R3
  STORE_TVALUE R7, %120
  INTERRUPT 42u
  RETURN R4, 4i
