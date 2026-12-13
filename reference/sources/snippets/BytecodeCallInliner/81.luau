
; function caller($arg0) line 6 maxstacksize: 8 upvalues: 1 flags: 0
; feedback slot 0: CALLTARGET %2
; feedback slot 1: CALLTARGET %7
bb_0 (entry):
; successors: bb_4 [fallthrough], bb_2 [branch]
  %0 = GETUPVAL U0                                           ; uses: %2, %4
  %1 = MOVE R0                                               ; uses: %2
  %4 = CMPPROTO %0, 0, bb_2

bb_4:
; predecessors: bb_0 [fallthrough]
; successors: bb_3 [fallthrough]
  %5 = GETGLOBAL 10, K0 ('os')                               ; uses: %6
  %6 = GETTABLEKS %5, 140, K1 ('clock')                      ; uses: %7
  %7 = CALLFB 0, 5, 1, %6

bb_2:
; predecessors: bb_0 [branch]
; successors: bb_3 [fallthrough]
  %2 = CALLFB 1, 0, -1, %0, %1

bb_3:
; predecessors: bb_2 [fallthrough], bb_4 [fallthrough]
; successors: bb_1 [fallthrough]
  %3 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_3 [fallthrough]
