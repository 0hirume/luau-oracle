
; function fn($arg0) line 3 maxstacksize: 5 upvalues: 1 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = DUPTABLE K2 ({...})                                   ; uses: %1, %5, %7
  %1 = SETTABLEKS R0, %0, 128, K0 ('a')
  %2 = MOVE R0                                               ; uses: %4
  %3 = LOADN 42                                              ; uses: %4
  %4 = CONCAT %2, %3                                         ; uses: %5
  %5 = SETTABLEKS %4, %0, 131, K1 ('b')
  %6 = NEWTABLE 0, 1                                         ; uses: %8, %10, %12
  %7 = MOVE %0                                               ; uses: %8
  %8 = SETLIST 1, 1, %6, %7
  %9 = GETUPVAL U0                                           ; uses: %10, %12
  %10 = FASTCALL2 52, %6, %9, 3
  %11 = GETIMPORT K5 (table.insert), 2, K3 ('table'), K4 ('insert') ; uses: %12
  %12 = CALL 2, -1, %11, %6, %9                              ; uses: %13
  %13 = RETURN -1, %12

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
