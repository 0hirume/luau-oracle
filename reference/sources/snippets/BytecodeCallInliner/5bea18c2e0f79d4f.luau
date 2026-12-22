
; function caller($arg0) line 12 maxstacksize: 11 upvalues: 2 flags: 0
; feedback slot 0: CALLTARGET %4
; feedback slot 1: CONSTRUCT K3 ({...})
bb_0 (entry):
; successors: bb_4 [fallthrough], bb_2 [branch]
  %0 = LOADK K0 ('caller')
  %1 = GETUPVAL U0
  %2 = GETUPVAL U1
  %3 = MOVE R0
  %6 = CMPPROTO %1, 0, bb_2

bb_4:
; predecessors: bb_0 [fallthrough]
; successors: bb_3 [fallthrough]
  %7 = MOVE %2
  %8 = CONSTRUCT %7, 1
  %9 = LOADK K1 ('x')
  %10 = SETTABLE %3, %8, %9
  %11 = LOADK K2 ('y')
  %12 = LOADK K4 (42)
  %13 = SETTABLE %12, %8, %11
  %14 = FINCONSTRUCT %8, 0
  %15 = CALL 1, 1, %7, %8
  %17 = MOVE %15[0]

bb_2:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %4 = CALLFB 2, 1, -1, %1, %2, %3

bb_3:
; predecessors: bb_2 [fallthrough], bb_4 [fallthrough]
; successors: bb_1 [fallthrough]
  phi.0 = %4[0], %17 from bb_4
  %5 = RETURN 2, %0, phi.0

bb_1 (exit):
; predecessors: bb_3 [fallthrough]
