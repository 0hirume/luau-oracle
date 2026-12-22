
; function lessThan($arg0, $arg1) line 2 maxstacksize: 3 upvalues: 0 flags: 8
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = JUMPIFLT R0, R1, bb_2

bb_3:
; predecessors: bb_0 [fallthrough]
; successors: bb_4 [branch]
  %1 = LOADB false, bb_4                                     ; uses: phi.0

bb_2:
; predecessors: bb_0 [branch]
; successors: bb_4 [fallthrough]
  %2 = LOADB true                                            ; uses: phi.0

bb_4:
; predecessors: bb_3 [branch], bb_2 [fallthrough]
; successors: bb_1 [fallthrough]
  phi.0 = %1 from bb_3, %2 from bb_2                         ; uses: %3
  %3 = RETURN 1, phi.0

bb_1 (exit):
; predecessors: bb_4 [fallthrough]
