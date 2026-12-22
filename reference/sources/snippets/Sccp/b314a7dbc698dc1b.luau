
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [branch], bb_2 [fallthrough]
  %0 = LOADB true                                            ; uses: %1, %1, %2, %3
  %1 = JUMPIFLT %0, %0, bb_1

bb_1:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %2 = RETURN 1, %0

bb_2:
; predecessors: bb_0 [fallthrough]
; successors: bb_3 [fallthrough]
  %3 = RETURN 1, %0

bb_3 (exit):
; predecessors: bb_1 [fallthrough], bb_2 [fallthrough]
