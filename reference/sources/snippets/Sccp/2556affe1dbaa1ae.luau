
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = LOADK K0 (42)                                         ; uses: %1

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
  %1 = RETURN 1, %0
