
; function() maxstacksize: 0 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = LOADB true

bb_1:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %2 = LOADK K0 (42)                                         ; uses: phi.0

bb_3:
; predecessors: bb_1 [fallthrough], bb_2 [fallthrough]
; successors: bb_4 [fallthrough]
  phi.0 = %2 from bb_1, %3 from bb_2                         ; uses: %4
  %4 = RETURN 1, phi.0

bb_4 (exit):
; predecessors: bb_3 [fallthrough]
