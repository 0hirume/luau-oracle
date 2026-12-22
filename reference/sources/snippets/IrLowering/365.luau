
; function foo() line 3
; U0: vec2?
bb_bytecode_0:
  %0 = GET_UPVALUE U0
  STORE_TVALUE R0, %0
  INTERRUPT 1u
  RETURN R0, 1i
