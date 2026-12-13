
NEWTABLE R0 0 3
LOADN R3 1
LOADN R1 3
LOADN R2 1
FORNPREP R1 L1
L0: NEWCLASS R4 no_base K3 0 [class Point (public fields: 0, public methods: 2, private fields: 0, private methods: 0)]
NEWCLOSURE R5 P0
CAPTURE VAL R3
NEWCLASSMEMBER R4 R5 [public] ['index']
SETTABLE R4 R0 R3
FORNLOOP R1 L0
L1: RETURN R0 1
