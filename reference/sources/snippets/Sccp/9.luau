
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_2 [fallthrough]
  %0 = LOADK K0 (nan)

bb_2:
; predecessors: bb_0 [fallthrough]
; successors: bb_3 [fallthrough]
  %3 = RETURN 1, K2 (0)

bb_3 (exit):
; predecessors: bb_1 [fallthrough], bb_2 [fallthrough]
