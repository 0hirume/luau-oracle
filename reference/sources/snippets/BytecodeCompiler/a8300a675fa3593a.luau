
; function(...) line 1 maxstacksize: 8 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_2 [branch]
  %0 = PREPVARARGS 0
  %1 = GETGLOBAL 68, K0 ('iterate')                          ; uses: %2
  %2 = CALL 0, 3, %1
  %3 = FORGPREP %2[0], %2[1], %2[2], bb_2

bb_3:
; predecessors: bb_2 [loop]
; successors: bb_2 [fallthrough]
  %4 = GETGLOBAL 42, K1 ('consume')                          ; uses: %7
  %5 = MOVE %8[3]                                            ; uses: %7
  %6 = MOVE %8[4]                                            ; uses: %7
  %7 = CALL 2, 0, %4, %5, %6

bb_2:
; predecessors: bb_0 [branch], bb_3 [fallthrough]
; successors: bb_3 [loop], bb_4 [fallthrough]
  phi.6 = %3[2], %8[2]                                       ; uses: %8
  %8 = FORGLOOP %3[0], %3[1], phi.6, false, 2, bb_3

bb_4:
; predecessors: bb_2 [fallthrough]
; successors: bb_1 [fallthrough]
  %9 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_4 [fallthrough]
