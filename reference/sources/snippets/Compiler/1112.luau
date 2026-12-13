
local 0 (a): reg 0, start pc 2 line 5, no live range
local 1 (b): reg 0, start pc 2 line 5, no live range
local 2 (_): reg 0, start pc 2 line 5, no live range
local 3 (x): reg 1, start pc 2 line 5, end pc 3 line 6
local 4 (y): reg 2, start pc 2 line 5, end pc 5 line 8
local 5 (c): reg 0, start pc 3 line 6, end pc 5 line 8
local 6 (d): reg 3, start pc 4 line 8, end pc 5 line 8
local 7 (keep): reg 1, start pc 4 line 8, end pc 5 line 8
2: GETVARARGS R0 3
5: ADDK R0 R1 K0 [0]
6: ADDK R3 R2 K0 [0]
8: SUB R4 R0 R3
8: RETURN R4 1
