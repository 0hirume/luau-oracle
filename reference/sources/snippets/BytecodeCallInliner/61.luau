
; function caller() line 2 maxstacksize: 3 upvalues: 0 flags: 8
; feedback slot 0: CALLTARGET %4
bb_0 (entry):
; successors: bb_2 [fallthrough], bb_2 [loop]
  %0 = DUPCLOSURE K0 (0)                                     ; uses: phi.0, phi.0, %2, %3

bb_2:
; predecessors: bb_0 [fallthrough], bb_0 [loop]
  %1 = NEWCLOSURE P1
  %2 = CAPTURE 1, %0, 0
  %3 = MOVE %0                                               ; uses: %4
  %4 = CALLFB 0, 0, 0, %3
  %5 = JUMPBACK bb_2

bb_1 (exit):
; predecessors: bb_3 [fallthrough]
