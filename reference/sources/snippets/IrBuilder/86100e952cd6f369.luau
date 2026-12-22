
bb_0:
; successors: bb_1
; in regs: R0, R1
; out regs: R0, R1
   %0 = LOAD_TAG R0
   CHECK_TAG %0, ttable, exit(0)
   %2 = LOAD_TVALUE R0, 0i, ttable
   STORE_TVALUE R9, %2
   JUMP bb_1
; glued to: bb_1

bb_1:
; predecessors: bb_0
; successors: bb_fallback_2, bb_fallback_2, bb_3
; in regs: R0, R1
; out regs: R2
   STORE_TVALUE R2, %2
   SET_SAVEDPC 1u
   %8 = NEW_TABLE 0u, 0u
   STORE_POINTER R0, %8
   CHECK_GC
   %12 = LOAD_TAG R1
   CHECK_TAG %12, ttable, bb_fallback_2
   %14 = LOAD_POINTER R1
   CHECK_NO_METATABLE %14, bb_fallback_2
   %16 = TABLE_LEN %14
   %17 = INT_TO_NUM %16
   STORE_DOUBLE R8, %17
   STORE_TAG R8, tnumber
   JUMP bb_linear_6
; glued to: bb_linear_6

bb_fallback_2:
; predecessors: bb_1, bb_1
; successors: bb_3
; in regs: R1, R2
; out regs: R2
   SET_SAVEDPC 2u
   DO_LEN R8, R1
   JUMP bb_3

bb_3:
; predecessors: bb_1, bb_fallback_2
; successors: bb_4
; in regs: R2
; out regs: R2
   JUMP bb_4
; glued to: bb_4

bb_4:
; predecessors: bb_3
; successors: bb_5
; in regs: R2
; out regs: R2
   JUMP bb_5
; glued to: bb_5

bb_5:
; predecessors: bb_4
; in regs: R2
   %26 = LOAD_TVALUE R2, 0i, ttable
   STORE_TVALUE R3, %26
   RETURN R3, 1i

bb_linear_6:
; predecessors: bb_1
; in regs: R2
   STORE_TVALUE R3, %2
   RETURN R3, 1i

