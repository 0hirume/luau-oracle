
; function caller($arg0) line 2 maxstacksize: 3 upvalues: 0 flags: 8
; feedback slot 0: CALLTARGET %2
bb_0 (entry):
; predecessors: bb_3 [loop]
; successors: bb_3 [fallthrough]
  %0 = LOADNIL
  %1 = DUPCLOSURE K0 (0)                                     ; uses: %2
  %2 = CALLFB 0, 0, 0, %1

bb_3:
; predecessors: bb_0 [fallthrough]
; successors: bb_0 [loop]
  %4 = JUMPBACK bb_0

bb_1 (exit):
; predecessors: bb_4 [fallthrough]
