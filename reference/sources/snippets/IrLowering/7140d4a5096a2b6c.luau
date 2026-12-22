
; function foo($arg0, $arg1) line 2
bb_0:
  CHECK_TAG R0, tnumber, exit(entry)
  CHECK_TAG R1, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  %6 = LOAD_ENV
  %7 = GET_SLOT_NODE_ADDR %6, 0u, K0 ('x')
  CHECK_SLOT_MATCH %7, K0 ('x'), bb_fallback_3
  CHECK_READONLY %6, bb_fallback_3
  %10 = LOAD_TVALUE R0, 0i, tnumber
  STORE_TVALUE %7, %10, 0i
  JUMP bb_linear_9
bb_linear_9:
  %39 = GET_SLOT_NODE_ADDR %6, 2u, K1 ('y')
  CHECK_SLOT_MATCH %39, K1 ('y'), bb_fallback_5
  %42 = LOAD_TVALUE R1, 0i, tnumber
  STORE_TVALUE %39, %42, 0i
  STORE_TVALUE %7, %42, 0i
  INTERRUPT 6u
  RETURN R0, 0i
