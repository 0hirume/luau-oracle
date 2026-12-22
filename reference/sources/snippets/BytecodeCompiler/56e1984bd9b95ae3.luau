
; function fn($arg0, $arg1, $arg2) line 2 maxstacksize: 7 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = ADD R0, R1                                            ; uses: %1, %2
  %1 = ADD %0, R2                                            ; uses: %3
  %2 = ADD %0, R0                                            ; uses: %3
  %3 = ADD %1, %2                                            ; uses: %4
  %4 = RETURN 1, %3

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
