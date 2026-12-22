
bb_0:
; in regs: R4, R5
   %0 = LOAD_TAG R4
   CHECK_TAG %0, tvector, exit(1)
   %2 = LOAD_TAG R5
   CHECK_TAG %2, tvector, exit(1)
   %4 = LOAD_FLOAT R4, 0i
   %5 = FLOAT_TO_NUM %4
   %6 = LOAD_FLOAT R5, 0i
   %7 = FLOAT_TO_NUM %6
   %8 = MIN_NUM %5, %7
   %9 = NUM_TO_FLOAT %8
   STORE_VECTOR R7, %9, 0, 0
   STORE_TAG R7, tvector
   %12 = LOAD_TVALUE R7, 0i, tvector
   STORE_TVALUE R6, %12
   %14 = MAX_NUM %5, %7
   %15 = NUM_TO_FLOAT %14
   STORE_VECTOR R7, %15, 0, 0
   %18 = LOAD_TVALUE R7, 0i, tvector
   STORE_TVALUE R5, %18
   STORE_TVALUE R4, %12
   %21 = EXTRACT_VEC %12, 0i
   %22 = FLOAT_TO_NUM %21
   STORE_DOUBLE R0, %22
   STORE_TAG R0, tnumber
   RETURN R0, 1i

