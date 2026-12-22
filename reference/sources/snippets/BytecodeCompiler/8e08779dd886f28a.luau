
; function fn() line 2 maxstacksize: 6 upvalues: 0 flags: 8
; feedback slot 0: CALLTARGET %9
bb_0 (entry):
; successors: bb_2 [branch], bb_3 [fallthrough]
  %0 = LOADK K0 (3)                                          ; uses: phi.0
  %1 = LOADK K1 (1)                                          ; uses: %4
  %2 = LOADK K2 (10)                                         ; uses: %4
  %3 = LOADN 1                                               ; uses: %4
  %4 = FORNPREP %2, %3, %1, bb_2

bb_3:
; predecessors: bb_0 [fallthrough], bb_4 [loop]
; successors: bb_4 [branch], bb_5 [fallthrough]
  phi.0 = %0 from bb_0, %11 from bb_4                        ; uses: %6, phi.2, phi.2, %11
  phi.1 = %4[2], %12[2]                                      ; uses: %8, phi.7, phi.7, %12
  %5 = LOADK K3 (0)                                          ; uses: %6
  %6 = JUMPIFNOTLT %5, phi.0, bb_4

bb_5:
; predecessors: bb_3 [fallthrough]
; successors: bb_4 [fallthrough]
  %7 = GETGLOBAL 70, K4 ('print')                            ; uses: %9
  %8 = MOVE phi.1                                            ; uses: %9
  %9 = CALLFB 1, 0, 0, %7, %8

bb_4:
; predecessors: bb_3 [branch], bb_5 [fallthrough]
; successors: bb_3 [loop], bb_2 [fallthrough]
  %10 = LOADK K1 (1)                                         ; uses: %11
  %11 = SUB phi.0, %10                                       ; uses: phi.0
  %12 = FORNLOOP %4[0], %4[1], phi.1, bb_3

bb_2:
; predecessors: bb_0 [branch], bb_4 [fallthrough]
; successors: bb_1 [fallthrough]
  %13 = RETURN 0, R0

bb_1 (exit):
; predecessors: bb_2 [fallthrough]
