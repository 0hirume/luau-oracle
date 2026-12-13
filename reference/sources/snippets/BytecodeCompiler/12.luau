
; function fn() line 2 maxstacksize: 2 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_4 [fallthrough]
  %0 = LOADK K0 (0)                                          ; uses: phi.0

bb_4:
; predecessors: bb_0 [fallthrough], bb_3 [loop]
; successors: bb_2 [branch], bb_3 [fallthrough]
  phi.0 = %0 from bb_0, %2 from bb_4                         ; uses: %2
  %1 = LOADK K1 (1)                                          ; uses: %2
  %2 = ADD phi.0, %1                                         ; uses: %4, phi.0
  %3 = LOADK K2 (10)                                         ; uses: %4
  %4 = JUMPIFLT %2, %3, bb_2

bb_3:
; predecessors: bb_4 [fallthrough]
; successors: bb_4 [loop]
  %5 = JUMPBACK bb_4

bb_2:
; predecessors: bb_4 [branch]
; successors: bb_1 [fallthrough]
  %6 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
