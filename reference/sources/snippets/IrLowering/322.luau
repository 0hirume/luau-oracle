
; function f($arg0) line 3
bb_bytecode_0:
; in regs: R0
; out regs: R0, R1, R2, R3
  STORE_DOUBLE R3, 1
  STORE_TAG R3, tnumber
  STORE_DOUBLE R1, 2
  STORE_TAG R1, tnumber
  STORE_DOUBLE R2, 1
  STORE_TAG R2, tnumber
  JUMP bb_bytecode_1
bb_bytecode_1:
; in regs: R0, R1, R2, R3
; out regs: R0, R1, R2, R3, R5, R6, R7
  INTERRUPT 4u
  %14 = LOAD_TVALUE R0
  STORE_TVALUE R5, %14
  %16 = LOAD_TVALUE R3
  STORE_TVALUE R6, %16
  STORE_TVALUE R8, %16
  STORE_TVALUE R9, %16
  SET_SAVEDPC 9u
  CONCAT R8, 2u
  %24 = LOAD_TVALUE R8
  STORE_TVALUE R7, %24
  CHECK_GC
  JUMP_IF_TRUTHY R7, bb_bytecode_2, bb_4
bb_4:
; in regs: R0, R1, R2, R3, R5, R6
; out regs: R0, R1, R2, R3, R5, R6, R7
  implicit CHECK_SAFE_ENV exit(10)
  GET_CACHED_IMPORT R7, K1 (nil), 1073741824u ('zz'), 11u
  JUMP bb_bytecode_2
bb_bytecode_2:
; in regs: R0, R1, R2, R3, R5, R6, R7
; out regs: R0, R1, R2, R3, R5, R6, R7, R8
  implicit CHECK_SAFE_ENV exit(12)
  SET_SAVEDPC 13u
  %32 = NEW_TABLE 0u, 1u
  STORE_POINTER R8, %32
  STORE_TAG R8, ttable
  CHECK_GC
  GET_CACHED_IMPORT R9, K3 (nil), 1075838976u ('assert'), 15u
  %40 = LOAD_POINTER R8
  %41 = GET_SLOT_NODE_ADDR %40, 16u, K4 ('x')
  CHECK_SLOT_MATCH %41, K4 ('x'), bb_fallback_5
  CHECK_READONLY %40, bb_fallback_5
  %44 = LOAD_TVALUE R9
  STORE_TVALUE %41, %44, 0i
  BARRIER_TABLE_FORWARD %40, R9, undef
  JUMP bb_6
bb_6:
; in regs: R0, R1, R2, R3, R5, R6, R7, R8
; out regs: R0, R1, R2, R3
  implicit CHECK_SAFE_ENV exit(18)
  CHECK_TRUTHY R5, R5, exit(19)
  JUMP bb_8
bb_8:
; in regs: R0, R1, R2, R3
; out regs: R0, R1, R2, R3
  CHECK_GC
  %64 = LOAD_DOUBLE R1
  %65 = LOAD_DOUBLE R3
  %66 = ADD_NUM %65, 1
  STORE_DOUBLE R3, %66
  JUMP_CMP_NUM %66, %64, le, bb_bytecode_1, bb_bytecode_3
bb_bytecode_3:
  INTERRUPT 23u
  RETURN R0, 0i
bb_fallback_5:
; in regs: R0, R1, R2, R3, R5, R6, R7, R8, R9
; out regs: R0, R1, R2, R3, R5, R6, R7, R8
  FALLBACK_SETTABLEKS 16u, R9, R8, K4 ('x')
  JUMP bb_6
