
LOADK R0 K0 ['hello, world %*!']
LOADN R2 42
NAMECALL R0 R0 K1 ['format']
CALL R0 2 1
RETURN R0 1
