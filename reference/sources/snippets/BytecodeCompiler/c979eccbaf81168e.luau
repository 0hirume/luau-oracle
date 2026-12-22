
K0: 'Animal'
K1: 'species'
K2: function __tostring
K3: '__tostring'
K4: function live
K5: 'live'
K6: '__init'
K7: class Animal (public fields: 1, public methods: 3, private fields: 0, private methods: 0)
  props:
    K1 ['species']
  methods:
    K3 ['__tostring']
    K5 ['live']
    K6 ['__init']
K8: 'Cat'
K9: 'breed'
K10: function __tostring
K11: class Cat (public fields: 1, public methods: 2, private fields: 0, private methods: 0)
  props:
    K9 ['breed']
  methods:
    K3 ['__tostring']
    K6 ['__init']
K12: 'print'
K13: print
K14: {['Animal'] #1, ['Cat'] #0} sizenode=2
NEWCLASS R0 no_base K7 1 [class Animal (public fields: 1, public methods: 3, private fields: 0, private methods: 0)]
DUPCLOSURE R1 K2 ['__tostring']
NEWCLASSMEMBER R0 R1 [public] ['__tostring']
DUPCLOSURE R1 K4 ['live']
NEWCLASSMEMBER R0 R1 [public] ['live']
NEWCLASS R1 R0 K11 0 [class Cat (public fields: 1, public methods: 2, private fields: 0, private methods: 0)]
DUPCLOSURE R2 K10 ['__tostring']
CAPTURE VAL R0
NEWCLASSMEMBER R1 R2 [public] ['__tostring']
GETIMPORT R2 13 [print]
MOVE R3 R1
CALL R2 1 0
DUPTABLE R2 14
SETTABLEKS R0 R2 K0 ['Animal']
SETTABLEKS R1 R2 K8 ['Cat']
RETURN R2 1
