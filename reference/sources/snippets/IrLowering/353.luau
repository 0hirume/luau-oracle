
; function test($arg0, $arg1, $arg2) line 2
; R1: table [argument]
; R2: number [argument]
; R4: string from 10 to 11
; R6: string from 17 to 18
; R8: string from 8 to 9
bb_0:
  CHECK_TAG R1, ttable, exit(entry)
  CHECK_TAG R2, tnumber, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  CHECK_TAG R0, ttable, bb_fallback_3
  %8 = LOAD_POINTER R0
  %9 = GET_SLOT_NODE_ADDR %8, 0u, K0 ('map')
  CHECK_SLOT_MATCH %9, K0 ('map'), bb_fallback_3
  %11 = LOAD_TVALUE %9, 0i
  STORE_TVALUE R3, %11
  JUMP bb_linear_19
bb_linear_19:
  %100 = LOAD_POINTER R1
  %101 = GET_SLOT_NODE_ADDR %100, 2u, K1 ('id')
  CHECK_SLOT_MATCH %101, K1 ('id'), bb_fallback_5
  %103 = LOAD_TVALUE %101, 0i
  STORE_TVALUE R4, %103
  STORE_TVALUE R7, %11
  STORE_TVALUE R8, %103
  SET_SAVEDPC 9u
  GET_TABLE R6, R7, R8
  CHECK_TAG R6, tnumber, bb_fallback_11
  %124 = LOAD_DOUBLE R6
  %126 = ADD_NUM %124, R2
  STORE_DOUBLE R5, %126
  STORE_TAG R5, tnumber
  SET_SAVEDPC 11u
  SET_TABLE R5, R3, R4
  %134 = LOAD_POINTER R0
  %135 = GET_SLOT_NODE_ADDR %134, 11u, K2 ('foo')
  CHECK_SLOT_MATCH %135, K2 ('foo'), bb_fallback_13
  %137 = LOAD_TVALUE %135, 0i
  STORE_TVALUE R3, %137
  %143 = GET_SLOT_NODE_ADDR %134, 13u, K0 ('map')
  CHECK_SLOT_MATCH %143, K0 ('map'), bb_fallback_15
  %145 = LOAD_TVALUE %143, 0i
  STORE_TVALUE R5, %145
  %148 = LOAD_POINTER R1
  %149 = GET_SLOT_NODE_ADDR %148, 15u, K1 ('id')
  CHECK_SLOT_MATCH %149, K1 ('id'), bb_fallback_17
  %151 = LOAD_TVALUE %149, 0i
  STORE_TVALUE R6, %151
  JUMP bb_18
bb_4:
  %18 = LOAD_POINTER R1
  %19 = GET_SLOT_NODE_ADDR %18, 2u, K1 ('id')
  CHECK_SLOT_MATCH %19, K1 ('id'), bb_fallback_5
  %21 = LOAD_TVALUE %19, 0i
  STORE_TVALUE R4, %21
  JUMP bb_6
bb_6:
  CHECK_TAG R0, ttable, bb_fallback_7
  %28 = LOAD_POINTER R0
  %29 = GET_SLOT_NODE_ADDR %28, 4u, K0 ('map')
  CHECK_SLOT_MATCH %29, K0 ('map'), bb_fallback_7
  %31 = LOAD_TVALUE %29, 0i
  STORE_TVALUE R7, %31
  JUMP bb_8
bb_8:
  %38 = LOAD_POINTER R1
  %39 = GET_SLOT_NODE_ADDR %38, 6u, K1 ('id')
  CHECK_SLOT_MATCH %39, K1 ('id'), bb_fallback_9
  %41 = LOAD_TVALUE %39, 0i
  STORE_TVALUE R8, %41
  JUMP bb_10
bb_10:
  SET_SAVEDPC 9u
  GET_TABLE R6, R7, R8
  CHECK_TAG R6, tnumber, bb_fallback_11
  %52 = LOAD_DOUBLE R6
  %54 = ADD_NUM %52, R2
  STORE_DOUBLE R5, %54
  STORE_TAG R5, tnumber
  JUMP bb_12
bb_12:
  SET_SAVEDPC 11u
  SET_TABLE R5, R3, R4
  CHECK_TAG R0, ttable, bb_fallback_13
  %65 = LOAD_POINTER R0
  %66 = GET_SLOT_NODE_ADDR %65, 11u, K2 ('foo')
  CHECK_SLOT_MATCH %66, K2 ('foo'), bb_fallback_13
  %68 = LOAD_TVALUE %66, 0i
  STORE_TVALUE R3, %68
  JUMP bb_14
bb_14:
  CHECK_TAG R0, ttable, bb_fallback_15
  %75 = LOAD_POINTER R0
  %76 = GET_SLOT_NODE_ADDR %75, 13u, K0 ('map')
  CHECK_SLOT_MATCH %76, K0 ('map'), bb_fallback_15
  %78 = LOAD_TVALUE %76, 0i
  STORE_TVALUE R5, %78
  JUMP bb_16
bb_16:
  %85 = LOAD_POINTER R1
  %86 = GET_SLOT_NODE_ADDR %85, 15u, K1 ('id')
  CHECK_SLOT_MATCH %86, K1 ('id'), bb_fallback_17
  %88 = LOAD_TVALUE %86, 0i
  STORE_TVALUE R6, %88
  JUMP bb_18
bb_18:
  SET_SAVEDPC 18u
  GET_TABLE R4, R5, R6
  INTERRUPT 18u
  SET_SAVEDPC 20u
  CALL R3, 1i, 0i
  INTERRUPT 20u
  RETURN R0, 0i
