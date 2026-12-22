
; function _helper($arg0) line 4
bb_bytecode_0:
; in regs: R0
  FALLBACK_GETPRIVATEFIELD 0u, R1, R0, 0u
  INTERRUPT 2u
  RETURN R1, 1i
; function set($arg0, $arg1) line 7
bb_bytecode_0:
; in regs: R0, R1
  FALLBACK_SETPRIVATEFIELD 0u, R1, R0
  INTERRUPT 2u
  RETURN R0, 0i
; function get($arg0) line 10
bb_bytecode_0:
; in regs: R0
  FALLBACK_GETPRIVATEFIELD 0u, R1, R0, 1u
  INTERRUPT 2u
  SET_SAVEDPC 3u
  CALL R1, 1i, -1i
  INTERRUPT 3u
  RETURN R1, -1i
