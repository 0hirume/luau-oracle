
; function foo($arg0, $arg1, $arg2) line 2
; R3: any from 0 to 10
bb_bytecode_0:
; successors: bb_fallback_1, bb_2
; in regs: R0, R1, R2
; out regs: R3
  %0 = LOAD_TVALUE R0
  STORE_TVALUE R3, %0
  SET_SAVEDPC 3u
  CONSTRUCT R4, R3, 0u
  FALLBACK_SETTABLEKS 3u, R1, R4, K0 ('x')
  FALLBACK_SETTABLEKS 5u, R2, R4, K1 ('y')
  CHECK_TAG R4, tobject, bb_fallback_1
  %9 = LOAD_TVALUE R4, 0i, tobject
  STORE_TVALUE R3, %9
  JUMP bb_2
bb_2:
; predecessors: bb_bytecode_0, bb_fallback_1
; in regs: R3
  INTERRUPT 9u
  RETURN R3, 1i
bb_fallback_1:
; predecessors: bb_bytecode_0
; successors: bb_2
; in regs: R3, R4
; out regs: R3
  INTERRUPT 8u
  SET_SAVEDPC 9u
  CALL R3, 1i, 1i
  JUMP bb_2
