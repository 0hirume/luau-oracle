
bb_0:
; predecessors: bb_5
; successors: bb_1
; in regs: R0, R1
; out regs: R0, R1
   STORE_TAG R2, tnumber
   JUMP bb_linear_6
; glued to: bb_linear_6

bb_1:
; predecessors: bb_0, bb_fallback_2
; successors: bb_fallback_2, bb_3
; in regs: R0, R1
; out regs: R0, R1
   %2 = LOAD_TAG R0
   CHECK_TAG %2, ttable, exit(0)
   %4 = LOAD_TAG R1
   CHECK_TAG %4, tnumber, bb_fallback_2
   %6 = LOAD_POINTER R0
   STORE_POINTER R3, %6
   JUMP bb_3
; glued to: bb_3

bb_fallback_2:
; predecessors: bb_1
; successors: bb_1
; in regs: R0, R1
; out regs: R0, R1
   JUMP bb_1

bb_3:
; predecessors: bb_1
; successors: bb_4
; in regs: R0, R1
; out regs: R0, R1
   STORE_DOUBLE R4, 1
   STORE_TAG R4, tnumber
   JUMP bb_4
; glued to: bb_4

bb_4:
; predecessors: bb_3
; successors: bb_5
; in regs: R0, R1
; out regs: R0, R1
   STORE_DOUBLE R5, 2
   STORE_TAG R5, tnumber
   JUMP bb_5
; glued to: bb_5

bb_5:
; predecessors: bb_4
; successors: bb_0
; in regs: R0, R1
; out regs: R0, R1
   STORE_DOUBLE R6, 3
   STORE_TAG R6, tnumber
   JUMP bb_0

bb_linear_6:
; predecessors: bb_0
; in regs: R0, R1
; out regs: R0, R1
   %19 = LOAD_TAG R0
   CHECK_TAG %19, ttable, exit(0)
   %21 = LOAD_TAG R1
   CHECK_TAG %21, tnumber, bb_fallback_2
   %23 = LOAD_POINTER R0
   STORE_POINTER R3, %23
   STORE_DOUBLE R4, 1
   STORE_TAG R4, tnumber
   STORE_DOUBLE R5, 2
   STORE_TAG R5, tnumber
   STORE_DOUBLE R6, 3
   STORE_TAG R6, tnumber
   JUMP bb_0

