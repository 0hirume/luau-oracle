
; function clamp($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  implicit CHECK_SAFE_ENV exit(0)
  STORE_DOUBLE R3, 0
  STORE_TAG R3, tnumber
  %10 = LOAD_DOUBLE R0
  %11 = ADD_NUM %10, 1
  STORE_DOUBLE R4, %11
  STORE_TAG R4, tnumber
  %16 = LOAD_DOUBLE R1
  %17 = SUB_NUM %16, 1
  STORE_DOUBLE R5, %17
  STORE_TAG R5, tnumber
  CHECK_CMP_NUM %11, %17, le, bb_fallback_3
  %32 = MAX_NUM %11, 0
  %33 = MIN_NUM %17, %32
  STORE_DOUBLE R2, %33
  STORE_TAG R2, tnumber
  JUMP bb_4
bb_4:
  INTERRUPT 7u
  RETURN R2, 1i
bb_fallback_3:
  implicit CHECK_SAFE_ENV exit(3)
  GET_CACHED_IMPORT R2, K3 (nil), 2148534272u ('math'.'clamp'), 5u
  INTERRUPT 6u
  SET_SAVEDPC 7u
  CALL R2, 3i, 1i
  JUMP bb_4
