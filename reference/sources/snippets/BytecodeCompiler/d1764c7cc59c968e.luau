
; function fn($arg0) line 2 maxstacksize: 6 upvalues: 1 flags: 0
; feedback slot 0: CALLTARGET %8
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = LOADK K0 (0)                                          ; uses: %1
  %1 = JUMPIFNOTLT %0, R0, bb_2

bb_3:
; predecessors: bb_0 [fallthrough]
; successors: bb_1 [fallthrough]
  %2 = LOADK K0 (0)                                          ; uses: %4
  %3 = LOADK K1 (1)                                          ; uses: %4
  %4 = RETURN 2, %2, %3

bb_2:
; predecessors: bb_0 [branch]
; successors: bb_1 [fallthrough]
  %5 = GETUPVAL U0                                           ; uses: %8
  %6 = LOADK K1 (1)                                          ; uses: %7
  %7 = SUB R0, %6                                            ; uses: %8
  %8 = CALLFB 1, 2, 0, %5, %7
  %9 = ADD %8[0], %8[1]                                      ; uses: %13
  %10 = GETUPVAL U0                                          ; uses: %12
  %11 = MOVE R0                                              ; uses: %12
  %12 = CALL 1, -1, %10, %11                                 ; uses: %13
  %13 = RETURN -1, %9, %12

bb_1 (exit):
; predecessors: bb_3 [fallthrough], bb_2 [fallthrough]
