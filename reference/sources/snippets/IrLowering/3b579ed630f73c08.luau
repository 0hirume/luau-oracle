
; function live($arg0) line 5
bb_bytecode_0:
  STORE_DOUBLE R1, 1
  STORE_TAG R1, tnumber
  INTERRUPT 1u
  RETURN R1, 1i
; function _hidden($arg0) line 8
bb_bytecode_0:
  STORE_DOUBLE R1, 2
  STORE_TAG R1, tnumber
  INTERRUPT 1u
  RETURN R1, 1i
; function foo() line 2
bb_bytecode_0:
  FALLBACK_NEWCLASS 0u, R0, undef
  FALLBACK_DUPCLOSURE 2u, R1, K2 ()
  FALLBACK_NEWCLASSMEMBER 3u, R0, R1
  FALLBACK_DUPCLOSURE 5u, R1, K4 ()
  FALLBACK_NEWCLASSMEMBER 6u, R0, R1
  FALLBACK_NEWCLASS 8u, R1, R0
  INTERRUPT 10u
  RETURN R1, 1i
