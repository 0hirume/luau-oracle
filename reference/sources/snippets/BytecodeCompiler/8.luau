
; function(...) line 1 maxstacksize: 9 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = PREPVARARGS 0
  %1 = LOADK K0 (1)                                          ; uses: %4
  %2 = GETGLOBAL 22, K1 ('outerLimit')                       ; uses: %4
  %3 = LOADN 1                                               ; uses: %4
  %4 = FORNPREP %2, %3, %1, bb_2

bb_3:
; predecessors: bb_0 [fallthrough], bb_4 [loop]
; successors: bb_4 [branch], bb_5 [fallthrough]
  phi.4 = %4[2], %14[2]                                      ; uses: phi.0, %10, phi.11, phi.11, %14
  %5 = LOADK K0 (1)                                          ; uses: %8
  %6 = GETGLOBAL 63, K2 ('innerLimit')                       ; uses: %8
  %7 = LOADN 1                                               ; uses: %8
  %8 = FORNPREP %6, %7, %5, bb_4

bb_5:
; predecessors: bb_3 [fallthrough], bb_5 [loop]
; successors: bb_5 [loop], bb_4 [fallthrough]
  phi.1 = %8[2], %13[2]                                      ; uses: %11, %13
  %9 = GETGLOBAL 42, K3 ('consume')                          ; uses: %12
  %10 = MOVE phi.4                                           ; uses: %12
  %11 = MOVE phi.1                                           ; uses: %12
  %12 = CALL 2, 0, %9, %10, %11
  %13 = FORNLOOP %8[0], %8[1], phi.1, bb_5

bb_4:
; predecessors: bb_3 [branch], bb_5 [fallthrough]
; successors: bb_3 [loop], bb_2 [fallthrough]
  %14 = FORNLOOP %4[0], %4[1], phi.4, bb_3

bb_2:
; predecessors: bb_0 [branch], bb_4 [fallthrough]
; successors: bb_1 [fallthrough]
  %15 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
