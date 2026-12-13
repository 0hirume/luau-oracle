
; function caller($arg0) line 6 maxstacksize: 7 upvalues: 1 flags: 0
; feedback slot 0: CALLTARGET %1
; feedback slot 1: CALLTARGET %4
; feedback slot 2: CALLTARGET %6
bb_0 (entry):
; successors: bb_4 [fallthrough], bb_2 [branch]
  %0 = GETGLOBAL 135, K0 ('f')
  %1 = CALLFB 0, 1, 0, %0
  %2 = GETUPVAL U0
  %3 = MOVE R0
  %8 = CMPPROTO %2, 0, bb_2

bb_4:
; predecessors: bb_0 [fallthrough]
; successors: bb_3 [fallthrough]
  %9 = LOADK K2 (1)
  %10 = ADD %3, %9
  %12 = MOVE %10

bb_2:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %4 = CALLFB 1, 1, -1, %2, %3

bb_3:
; predecessors: bb_2 [fallthrough], bb_4 [fallthrough]
; successors: bb_1 [fallthrough]
  phi.0 = %4[0], %12 from bb_4
  %5 = GETGLOBAL 134, K1 ('g')
  %6 = CALLFB 0, 1, 2, %5
  %7 = RETURN 3, %1[0], phi.0, %6[0]

bb_1 (exit):
; predecessors: bb_3 [fallthrough]
