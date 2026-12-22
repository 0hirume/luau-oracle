
K0: 'Point'
K1: 'x'
K2: 'y'
K3: '__init'
K4: class Point (public fields: 2, public methods: 1, private fields: 0, private methods: 0)
  props:
    K1 ['x']
    K2 ['y']
  methods:
    K3 ['__init']
K5: 1
K6: {['x'] = 1 #0} sizenode=1
K7: 2
K8: 3
K9: {['x'] = 2 #1, ['y'] = 3 #0} sizenode=2
K10: {['x'] = 3 #1, ['y'] #0} sizenode=2
K11: {['x'] #1, ['y'] #0} sizenode=2
slot 0: shape K6
slot 1: shape K9
slot 2: shape K10
slot 3: shape K11
GETVARARGS R0 2
NEWCLASS R2 no_base K4 0 [class Point (public fields: 2, public methods: 1, private fields: 0, private methods: 0)]
MOVE R3 R2
CONSTRUCT R4 R3 slot 0
FINCONSTRUCT R4 L0
CALL R3 1 1
L0: MOVE R4 R2
CONSTRUCT R5 R4 slot 1
FINCONSTRUCT R5 L1
CALL R4 1 1
L1: MOVE R5 R2
CONSTRUCT R6 R5 slot 2
SETTABLEKS R0 R6 K2 ['y']
FINCONSTRUCT R6 L2
CALL R5 1 1
L2: MOVE R6 R2
CONSTRUCT R7 R6 slot 3
MUL R8 R0 R1
SETTABLEKS R8 R7 K1 ['x']
SUB R8 R0 R1
SETTABLEKS R8 R7 K2 ['y']
FINCONSTRUCT R7 L3
CALL R6 1 1
L3: RETURN R3 4
