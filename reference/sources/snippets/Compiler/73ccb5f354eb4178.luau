
local 0 (helper): reg 3, start pc 3 line 8, end pc 6 line 8
local 1 (b): reg 1, start pc 2 line 4, end pc 7 line 10
local 2 (utility): reg 3, start pc 8 line 14, end pc 12 line 14
local 3 (a): reg 0, start pc 2 line 4, end pc 15 line 18
local 4 (l): reg 1, start pc 13 line 16, end pc 15 line 18
local 5 (c): reg 2, start pc 2 line 4, end pc 15 line 18
local 6 (h): reg 4, start pc 7 line 10, end pc 15 line 18
local 7 (n): reg 3, start pc 14 line 18, end pc 15 line 18
2: GETVARARGS R0 3
4: DUPCLOSURE R3 K0 ['helper']
8: MOVE R4 R3
8: MOVE R5 R0
8: MOVE R6 R1
8: CALL R4 2 1
10: DUPCLOSURE R3 K1 ['utility']
14: MOVE R5 R3
14: MOVE R6 R2
14: MOVE R7 R0
14: CALL R5 2 1
14: MOVE R1 R5
16: DIV R3 R4 R1
18: ADDK R5 R3 K2 [1]
18: RETURN R5 1
