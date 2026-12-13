
; function fn($arg0, ...) line 2 maxstacksize: 8 upvalues: 0 flags: 0
bb_0 (entry):
; successors: bb_1 [fallthrough]
  %0 = PREPVARARGS 1
  %1 = GETVARARGS R1, 2
  %2 = NEWTABLE 0, 0                                         ; uses: %4, %8
  %3 = GETVARARGS R4, -1                                     ; uses: %4
  %4 = SETLIST 1, -1, %2, %3
  %5 = ADD R0, %1[0]                                         ; uses: %6
  %6 = ADD %5, %1[1]                                         ; uses: %9
  %7 = LOADK K0 (1)                                          ; uses: %8
  %8 = GETTABLE %2, %7                                       ; uses: %9
  %9 = ADD %6, %8                                            ; uses: %11
  %10 = GETVARARGS R5, -1                                    ; uses: %11
  %11 = RETURN -1, %9, %10

bb_1 (exit):
; predecessors: bb_0 [fallthrough]
