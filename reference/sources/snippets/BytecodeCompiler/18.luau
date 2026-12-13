
; function x() line 2 maxstacksize: 3 upvalues: 0 flags: 8
; feedback slot 0: CALLTARGET %1
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = GETGLOBAL 135, K0 ('f')
  %1 = CALLFB 0, 2, 0, %0
  %2 = MOVE %1[0]
  %3 = RETURN 2, %1[1], %2

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
