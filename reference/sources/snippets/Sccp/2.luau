
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = LOADN 1                                               ; uses: %3
  %1 = LOADN 2                                               ; uses: %4

bb_1:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %3 = RETURN 1, %0

bb_3 (exit):
; predecessors: bb_1 [fallthrough], bb_2 [fallthrough]
