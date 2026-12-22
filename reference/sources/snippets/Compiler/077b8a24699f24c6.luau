
NEWTABLE R1 0 0
NEWCLASS R0 no_base K4 0 [class Point (public fields: 2, public methods: 1, private fields: 0, private methods: 0)]
MOVE R2 R0
CONSTRUCT R3 R2 slot 0
FINCONSTRUCT R3 L0
CALL R2 1 1
L0: SETTABLEKS R0 R1 K0 ['Point']
GETIMPORT R3 10 [table.freeze]
MOVE R4 R1
CALL R3 1 1
RETURN R3 1
