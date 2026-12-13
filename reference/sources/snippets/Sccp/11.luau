
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = LOADN 1
  %1 = LOADK K0 (2)
  %2 = LOADK K1 (3)                                          ; uses: %3
  %3 = RETURN 1, %2

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
