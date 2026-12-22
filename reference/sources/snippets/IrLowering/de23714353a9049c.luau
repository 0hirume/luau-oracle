
; function foo($arg0) line 2
bb_bytecode_0:
  STORE_DOUBLE R3, 1
  STORE_TAG R3, tnumber
  CHECK_TAG R0, ttable, bb_fallback_5
  %4 = LOAD_POINTER R0
  %5 = GET_HASH_NODE_ADDR %4, 228911u
  JUMP_SLOT_MATCH %5, K0 ('Foo'), bb_3, bb_4
bb_3:
  STORE_POINTER R2, %4
  STORE_TAG R2, ttable
  %9 = LOAD_TVALUE %5, 0i
  STORE_TVALUE R1, %9
  JUMP bb_1
bb_4:
  CHECK_NODE_NO_NEXT %5, bb_fallback_2
  %13 = TRY_CALL_FASTGETTM %4, 0i, bb_fallback_2
  %14 = LOAD_TAG %13
  CHECK_TAG %14, ttable, bb_fallback_2
  %16 = LOAD_POINTER %13
  %17 = GET_SLOT_NODE_ADDR %16, 1u, K0 ('Foo')
  CHECK_SLOT_MATCH %17, K0 ('Foo'), bb_fallback_2
  %19 = LOAD_POINTER R0
  STORE_POINTER R2, %19
  STORE_TAG R2, ttable
  %22 = LOAD_TVALUE %17, 0i
  STORE_TVALUE R1, %22
  JUMP bb_1
bb_1:
  INTERRUPT 3u
  SET_SAVEDPC 4u
  CALL R1, 2i, -1i
  JUMP bb_6
bb_6:
  INTERRUPT 4u
  RETURN R1, -1i
bb_fallback_2:
  FALLBACK_NAMECALL 1u, R1, R0, K0 ('Foo')
  JUMP bb_1
bb_fallback_5:
  INTERRUPT 1u
  INVOKE_NAMECALL 1u, R1, R0, 2i, -1i
  JUMP bb_6
