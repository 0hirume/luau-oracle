
; function fn($arg0, $arg1) line 2 maxstacksize: 5 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = LOADK K0 (0)                                          ; uses: phi.0
  %1 = JUMPIFNOTLT R1, R0, bb_2

bb_3:
; predecessors: bb_0 [fallthrough]
; successors: bb_2 [fallthrough]
  %2 = LOADK K1 (1)                                          ; uses: phi.0

bb_2:
; predecessors: bb_0 [branch], bb_3 [fallthrough]
; successors: bb_1 [fallthrough]
  phi.0 = %0 from bb_0, %2 from bb_3                         ; uses: %3
  %3 = ADD phi.0, R0                                         ; uses: %4
  %4 = ADD %3, R1                                            ; uses: %5
  %5 = RETURN 1, %4

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
