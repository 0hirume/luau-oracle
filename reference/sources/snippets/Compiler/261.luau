
local 0 (i): reg 8, start pc 6 line 5, end pc 10 line 5
local 1 (k): reg 9, start pc 17 line 8, end pc 22 line 8
local 2 (v): reg 10, start pc 17 line 8, end pc 22 line 8
local 3 (b): reg 6, start pc 27 line 12, end pc 31 line 12
local 4 (c): reg 6, start pc 34 line 16, end pc 39 line 16
local 5 (e): reg 0, start pc 0 line 3, end pc 43 line 21
local 6 (f): reg 1, start pc 0 line 3, end pc 43 line 21
local 7 (x): reg 2, start pc 0 line 3, end pc 43 line 21
local 8 (y): reg 3, start pc 0 line 3, end pc 43 line 21
local 9 (z): reg 4, start pc 0 line 3, end pc 43 line 21
local 10 (a): reg 5, start pc 2 line 4, end pc 43 line 21
local 11 (inner): reg 6, start pc 43 line 21, end pc 43 line 21
3: LOADN R6 1
3: ADD R5 R6 R2
4: LOADN R8 1
4: LOADN R6 3
4: LOADN R7 1
4: FORNPREP R6 L1
5: L0: GETIMPORT R9 1 [print]
5: MOVE R10 R8
5: CALLFB R9 1 0 [0]
4: FORNLOOP R6 L0
7: L1: GETIMPORT R6 3 [pairs]
7: CALLFB R6 0 3 [1]
7: FORGPREP_NEXT R6 L3
8: L2: GETIMPORT R11 1 [print]
8: MOVE R12 R9
8: MOVE R13 R10
8: CALLFB R11 2 0 [2]
7: L3: FORGLOOP R6 L2 2
11: LOADN R7 2
11: ADD R6 R7 R3
12: GETIMPORT R7 1 [print]
12: MOVE R8 R6
12: CALLFB R7 1 0 [3]
15: LOADN R7 2
15: ADD R6 R7 R4
16: GETIMPORT R7 1 [print]
16: GETIMPORT R8 5 [b]
16: CALLFB R7 1 0 [4]
18: NEWCLOSURE R6 P0
18: CAPTURE VAL R6
18: CAPTURE VAL R5
21: RETURN R5 1
