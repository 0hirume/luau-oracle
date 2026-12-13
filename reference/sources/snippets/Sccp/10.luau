
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = LOADK K0 (1)
  %1 = LOADK K1 (nan)

bb_1:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %3 = RETURN 1, K2 (1)

bb_3 (exit):
; predecessors: bb_1 [fallthrough], bb_2 [fallthrough]
