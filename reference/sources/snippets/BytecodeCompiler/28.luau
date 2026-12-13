
; function fn($arg0, $arg1) line 2 maxstacksize: 5 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_4 [fallthrough]
  %0 = ADD R0, R1                                            ; uses: phi.1, %2
  %1 = LOADK K0 (0)                                          ; uses: phi.0

bb_4:
; predecessors: bb_0 [fallthrough], bb_3 [loop]
; successors: bb_2 [branch], bb_3 [fallthrough]
  phi.0 = %1 from bb_0, %2 from bb_4                         ; uses: %2
  %2 = ADD phi.0, %0                                         ; uses: %4, phi.0, %6
  %3 = LOADK K1 (100)                                        ; uses: %4
  %4 = JUMPIFLT %2, %3, bb_2

bb_3:
; predecessors: bb_4 [fallthrough]
; successors: bb_4 [loop]
  %5 = JUMPBACK bb_4

bb_2:
; predecessors: bb_4 [branch]
; successors: bb_1 [fallthrough]
  %6 = RETURN 1, %2

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
