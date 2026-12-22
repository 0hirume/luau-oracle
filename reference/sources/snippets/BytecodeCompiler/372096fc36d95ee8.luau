
; function(...) line 1 maxstacksize: 5 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = PREPVARARGS 0
  %1 = LOADK K0 (1)                                          ; uses: %4
  %2 = GETGLOBAL 234, K1 ('limit')                           ; uses: %4
  %3 = LOADN 1                                               ; uses: %4
  %4 = FORNPREP %2, %3, %1, bb_2

bb_3:
; predecessors: bb_0 [fallthrough], bb_3 [loop]
; successors: bb_3 [loop], bb_2 [fallthrough]
  phi.0 = %4[2], %8[2]                                       ; uses: %6, %8
  %5 = GETGLOBAL 42, K2 ('consume')                          ; uses: %7
  %6 = MOVE phi.0                                            ; uses: %7
  %7 = CALL 1, 0, %5, %6
  %8 = FORNLOOP %4[0], %4[1], phi.0, bb_3

bb_2:
; predecessors: bb_0 [branch], bb_3 [fallthrough]
; successors: bb_1 [fallthrough]
  %9 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
