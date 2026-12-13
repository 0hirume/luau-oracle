
; function foo($arg0, $arg1, $arg2) line 2
; R0: vec2 [argument]
; R1: vec2 [argument]
; R2: vec2 [argument]
bb_0:
  CHECK_TAG R0, tuserdata, exit(entry)
  CHECK_TAG R1, tuserdata, exit(entry)
  CHECK_TAG R2, tuserdata, exit(entry)
  JUMP bb_2
bb_2:
  JUMP bb_bytecode_1
bb_bytecode_1:
  %10 = LOAD_POINTER R2
  CHECK_USERDATA_TAG %10, 12i, exit(0)
  %12 = BUFFER_READF32 %10, 0i, tuserdata
  %13 = BUFFER_READF32 %10, 4i, tuserdata
  %14 = UNM_FLOAT %12
  %15 = UNM_FLOAT %13
  %16 = NEW_USERDATA 8i, 12i
  BUFFER_WRITEF32 %16, 0i, %14, tuserdata
  BUFFER_WRITEF32 %16, 4i, %15, tuserdata
  %25 = LOAD_POINTER R0
  CHECK_USERDATA_TAG %25, 12i, bb_exit_3
   ; exit sync: R4, {%16}
  %27 = LOAD_POINTER R1
  CHECK_USERDATA_TAG %27, 12i, bb_exit_4
   ; exit sync: R4, {%16}
  %29 = BUFFER_READF32 %25, 0i, tuserdata
  %30 = BUFFER_READF32 %27, 0i, tuserdata
  %31 = MUL_FLOAT %29, %30
  %32 = BUFFER_READF32 %25, 4i, tuserdata
  %33 = BUFFER_READF32 %27, 4i, tuserdata
  %34 = MUL_FLOAT %32, %33
  %50 = ADD_FLOAT %14, %31
  %53 = ADD_FLOAT %15, %34
  %54 = NEW_USERDATA 8i, 12i
  BUFFER_WRITEF32 %54, 0i, %50, tuserdata
  BUFFER_WRITEF32 %54, 4i, %53, tuserdata
  STORE_POINTER R3, %54
  STORE_TAG R3, tuserdata
  INTERRUPT 3u
  RETURN R3, 1i
