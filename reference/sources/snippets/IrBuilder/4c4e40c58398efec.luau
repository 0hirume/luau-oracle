
bb_0:
; successors: bb_1
; in regs: R0, R1
; out regs: R0, R1
   %0 = LOAD_TAG R0
   CHECK_TAG %0, tvector, exit(0)
   %2 = LOAD_TVALUE R0, 0i, tvector
   STORE_TVALUE R9, %2
   JUMP bb_1
; glued to: bb_1

bb_1:
; predecessors: bb_0
; successors: bb_fallback_2, bb_fallback_2, bb_3
; in regs: R0, R1
; out regs: R2, R3
   STORE_TVALUE R2, %2
   STORE_VECTOR R0, 1, 2, 3
   STORE_TVALUE R3, %2
   %11 = LOAD_TAG R1
   CHECK_TAG %11, ttable, bb_fallback_2
   %13 = LOAD_POINTER R1
   CHECK_NO_METATABLE %13, bb_fallback_2
   %15 = TABLE_LEN %13
   %16 = INT_TO_NUM %15
   STORE_DOUBLE R8, %16
   STORE_TAG R8, tnumber
   JUMP bb_linear_6
; glued to: bb_linear_6

bb_fallback_2:
; predecessors: bb_1, bb_1
; successors: bb_3
; in regs: R1, R2, R3
; out regs: R2, R3
   SET_SAVEDPC 2u
   DO_LEN R8, R1
   JUMP bb_3

bb_3:
; predecessors: bb_1, bb_fallback_2
; successors: bb_4
; in regs: R2, R3
; out regs: R2, R3
   JUMP bb_4
; glued to: bb_4

bb_4:
; predecessors: bb_3
; successors: bb_5
; in regs: R2, R3
; out regs: R2, R3
   JUMP bb_5
; glued to: bb_5

bb_5:
; predecessors: bb_4
; in regs: R2, R3
   %25 = LOAD_TVALUE R2, 0i, tvector
   STORE_TVALUE R4, %25
   %27 = LOAD_FLOAT R3, 0i
   %28 = FLOAT_TO_NUM %27
   STORE_DOUBLE R5, %28
   STORE_TAG R5, tnumber
   %31 = LOAD_FLOAT R3, 4i
   %32 = FLOAT_TO_NUM %31
   STORE_DOUBLE R6, %32
   STORE_TAG R6, tnumber
   %35 = LOAD_FLOAT R3, 8i
   %36 = FLOAT_TO_NUM %35
   STORE_DOUBLE R7, %36
   STORE_TAG R7, tnumber
   RETURN R4, 4i

bb_linear_6:
; predecessors: bb_1
; in regs: R2, R3
   STORE_TVALUE R4, %2
   %44 = EXTRACT_VEC %2, 0i
   %45 = FLOAT_TO_NUM %44
   STORE_DOUBLE R5, %45
   STORE_TAG R5, tnumber
   %48 = EXTRACT_VEC %2, 1i
   %49 = FLOAT_TO_NUM %48
   STORE_DOUBLE R6, %49
   STORE_TAG R6, tnumber
   %52 = EXTRACT_VEC %2, 2i
   %53 = FLOAT_TO_NUM %52
   STORE_DOUBLE R7, %53
   STORE_TAG R7, tnumber
   RETURN R4, 4i

