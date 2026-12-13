
; function fn() line 2 maxstacksize: 4 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_7 [fallthrough]
  %0 = LOADK K0 (0)                                          ; uses: phi.4
  %1 = LOADK K0 (0)                                          ; uses: phi.3

bb_7:
; predecessors: bb_0 [fallthrough], bb_6 [loop]
; successors: bb_4 [fallthrough]
  phi.3 = %1 from bb_0, %11 from bb_2                        ; uses: phi.1, %3, %11
  phi.4 = %0 from bb_0, %4 from bb_4                         ; uses: phi.2
  %2 = LOADK K0 (0)                                          ; uses: phi.0

bb_4:
; predecessors: bb_7 [fallthrough], bb_3 [loop]
; successors: bb_2 [branch], bb_3 [fallthrough]
  phi.0 = %2 from bb_7, %6 from bb_4                         ; uses: %3, %6
  phi.2 = phi.4, %4 from bb_4                                ; uses: %4
  %3 = MUL phi.0, phi.3                                      ; uses: %4
  %4 = ADD phi.2, %3                                         ; uses: phi.2, phi.4
  %5 = LOADK K1 (1)                                          ; uses: %6
  %6 = ADD phi.0, %5                                         ; uses: %8, phi.0
  %7 = LOADK K2 (5)                                          ; uses: %8
  %8 = JUMPIFLT %6, %7, bb_2

bb_3:
; predecessors: bb_4 [fallthrough]
; successors: bb_4 [loop]
  %9 = JUMPBACK bb_4

bb_2:
; predecessors: bb_4 [branch]
; successors: bb_5 [branch], bb_6 [fallthrough]
  %10 = LOADK K1 (1)                                         ; uses: %11
  %11 = ADD phi.3, %10                                       ; uses: %13, phi.3
  %12 = LOADK K3 (10)                                        ; uses: %13
  %13 = JUMPIFLT %11, %12, bb_5

bb_6:
; predecessors: bb_2 [fallthrough]
; successors: bb_7 [loop]
  %14 = JUMPBACK bb_7

bb_5:
; predecessors: bb_2 [branch]
; successors: bb_1 [fallthrough]
  %15 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_5 [fallthrough]
