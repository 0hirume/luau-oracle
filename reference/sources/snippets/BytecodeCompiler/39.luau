
; function fn() line 2 maxstacksize: 3 upvalues: 0 flags: 8
; feedback slot 0: CALLTARGET %1
; feedback slot 1: CALLTARGET %3
; feedback slot 2: CALLTARGET %5
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = GETGLOBAL 135, K0 ('f')
  %1 = CALLFB 0, 1, 0, %0
  %2 = GETGLOBAL 134, K1 ('g')
  %3 = CALLFB 0, 1, 1, %2
  %4 = GETGLOBAL 137, K2 ('h')
  %5 = CALLFB 0, 1, 2, %4
  %6 = RETURN 3, %1[0], %3[0], %5[0]

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
