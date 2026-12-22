
bb_exit_1:
.L15:
  ; %2 can be restored from R3
  STORE_DOUBLE R3, 5
 vmovsd      xmm0,qword ptr [r14+030h]
  ; restore %2 (double xmm0) from R3
  ; %2 can no longer be restored from R3
 vmovsd      xmm1,qword ptr [.start-8]
 vmovsd      qword ptr [r14+030h],xmm1
  STORE_TAG R1, tnumber
 mov         dword ptr [r14+01Ch],3
  STORE_DOUBLE R1, %2
 vmovsd      qword ptr [r14+010h],xmm0
  JUMP exit(0)
 jmp         .L12
; interrupt handlers
.L13:
 mov         eax,1
 lea         rbx,.L14
 jmp         .L5
; exit handlers
.L12:
 mov         edx,0
 jmp         .L1
.L18:
 ud2

