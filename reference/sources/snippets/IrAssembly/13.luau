
bb_exit_1:
.L15:
  ; %2 can be restored from R3
  ; %3 can be restored from R3 as int
  STORE_DOUBLE R3, 5
 vmovsd      xmm0,qword ptr [r14+030h]
  ; restore %2 (double xmm0) from R3
  ; %2 can no longer be restored from R3
 vcvttsd2si  eax,qword ptr [r14+030h]
  ; restore %3 (int eax) from R3 as int
  ; %3 can no longer be restored from R3 as int
 vmovsd      xmm1,qword ptr [.start-8]
 vmovsd      qword ptr [r14+030h],xmm1
  STORE_TAG R2, tnumber
 mov         dword ptr [r14+02Ch],3
  STORE_DOUBLE R2, %2
 vmovsd      qword ptr [r14+020h],xmm0
  STORE_TAG R1, tboolean
 mov         dword ptr [r14+01Ch],1
  STORE_INT R1, %3
 mov         dword ptr [r14+010h],eax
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

