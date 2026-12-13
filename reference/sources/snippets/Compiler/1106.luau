
local 0 (b): reg 1, start pc 2 line 4, end pc 5 line 8
local 1 (c): reg 2, start pc 2 line 4, end pc 6 line 9
local 2 (a): reg 0, start pc 2 line 4, end pc 9 line 12
local 3 (l): reg 1, start pc 7 line 10, end pc 9 line 12
local 4 (h): reg 3, start pc 6 line 9, end pc 9 line 12
local 5 (n): reg 2, start pc 8 line 12, end pc 9 line 12
2: GETVARARGS R0 3
4: ADDK R0 R0 K0 [1]
5: ADDK R1 R1 K1 [2]
6: ADDK R2 R2 K2 [3]
8: MUL R3 R0 R1
9: DIV R1 R2 R0
10: DIV R2 R3 R1
12: ADDK R4 R2 K0 [1]
12: RETURN R4 1
