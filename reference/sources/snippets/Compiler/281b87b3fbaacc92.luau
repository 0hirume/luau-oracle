
K0: 'Animal'
K1: 'species'
K2: function live
K3: 'live'
K4: '__init'
K5: class Animal (public fields: 1, public methods: 2, private fields: 0, private methods: 0)
  props:
    K1 ['species']
  methods:
    K3 ['live']
    K4 ['__init']
K6: 'Cat'
K7: 'breed'
K8: function describe
K9: 'describe'
K10: class Cat (public fields: 1, public methods: 2, private fields: 0, private methods: 0)
  props:
    K7 ['breed']
  methods:
    K9 ['describe']
    K4 ['__init']
K11: 'print'
K12: print
NEWCLASS R0 no_base K5 1 [class Animal (public fields: 1, public methods: 2, private fields: 0, private methods: 0)]
DUPCLOSURE R1 K2 ['live']
NEWCLASSMEMBER R0 R1 [public] ['live']
NEWCLASS R1 R0 K10 0 [class Cat (public fields: 1, public methods: 2, private fields: 0, private methods: 0)]
DUPCLOSURE R2 K8 ['describe']
NEWCLASSMEMBER R1 R2 [public] ['describe']
GETIMPORT R2 12 [print]
MOVE R3 R1
CALL R2 1 0
RETURN R0 0
