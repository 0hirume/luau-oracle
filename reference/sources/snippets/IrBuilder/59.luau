
bb_0:
   %2 = LOAD_TAG R0
   STORE_INT R2, 0i
   STORE_INT R3, 1i
   STORE_INT R4, 0i
   STORE_INT R5, 1i
   STORE_INT R6, 0i
   STORE_INT R7, 1i
   STORE_INT R8, 0i
   STORE_INT R9, 1i
   STORE_INT R10, 0i
   STORE_INT R11, 1i
   %23 = CMP_TAG %2, tboolean, eq
   STORE_INT R12, %23
   STORE_INT R13, 0i
   %27 = CMP_TAG %2, tnumber, eq
   STORE_INT R14, %27
   STORE_INT R15, 0i
   %31 = CMP_TAG %2, tboolean, not_eq
   STORE_INT R16, %31
   STORE_INT R17, 1i
   %35 = CMP_TAG %2, tnumber, not_eq
   STORE_INT R18, %35
   STORE_INT R19, 1i
   STORE_INT R20, 0i
   STORE_INT R21, 1i
   STORE_INT R22, 0i
   STORE_INT R23, 1i
   RETURN R2, 21i

