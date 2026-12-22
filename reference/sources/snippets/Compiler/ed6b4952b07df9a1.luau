
local 0 (t): reg 2, start pc 6 line 10, no live range
local 1 (x): reg 0, start pc 2 line 3, end pc 10 line 10
local 2 (f): reg 1, start pc 3 line 5, end pc 10 line 10
local 3 (y): reg 2, start pc 6 line 10, end pc 10 line 10
R2: any from 6 to 6
R0: any from 1 to 11
R1: any from 2 to 11
R2: any from 3 to 11
GETVARARGS R0 1
DUPCLOSURE R1 K0 ['f']
GETIMPORT R2 3 [math.random]
CALL R2 0 1
JUMPIFNOTEQ R2 R0 L0
LOADB R3 0 +1
L0: LOADB R3 1
L1: RETURN R3 1
