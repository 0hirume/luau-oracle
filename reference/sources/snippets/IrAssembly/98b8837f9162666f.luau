
; align 32 using ud2
bb_0:
.L11:
  %0 = LOAD_DOUBLE R1
 vmovsd      xmm0,qword ptr [r14+010h]
  ; %0 can be restored from R1
  %1 = NUM_TO_INT %0
 vcvttsd2si  eax,xmm0
  ; %1 can be restored from R1 as int
  %2 = ADD_NUM %0, %0
 vaddsd      xmm0,xmm0,xmm0
  STORE_DOUBLE R1, %2
  ; %0 can no longer be restored from R1
  ; %1 can no longer be restored from R1 as int
 vmovsd      qword ptr [r14+010h],xmm0
  STORE_TAG R1, tnumber
 mov         dword ptr [r14+01Ch],3
  %5 = INT_TO_NUM %1
 vcvtsi2sd   xmm0,xmm0,eax
  ; %5 has a lazy restore location R4
  CHECK_GC
 mov         rax,qword ptr [r15+<offset>]
 mov         rdx,qword ptr [rax+<offset>]
 cmp         rdx,qword ptr [rax+<offset>]
 jb          .L12
 mov         rcx,r15
 mov         edx,1
 vmovsd      qword ptr [r14+040h],xmm0
 mov         dword ptr [r14+04Ch],0
  ; evict %5 (double xmm0) into R4 [lazy]
 call        qword ptr [r13+<offset>]
 mov         r14,qword ptr [r15+<offset>]
 vmovsd      xmm0,qword ptr [r14+040h]
  ; restore %5 (double xmm0) from R4
.L12:
  INTERRUPT 0u
 vmovsd      qword ptr [r14+040h],xmm0
 mov         dword ptr [r14+04Ch],0
  ; evict %5 (double xmm0) into R4 [lazy]
 mov         rax,qword ptr [r15+<offset>]
 cmp         qword ptr [rax+<offset>],0
 jne         .L13
.L14:
  STORE_DOUBLE R2, %5
 vmovsd      xmm0,qword ptr [r14+040h]
  ; restore %5 (double xmm0) from R4
 vmovsd      qword ptr [r14+020h],xmm0
  STORE_TAG R2, tnumber
 mov         dword ptr [r14+02Ch],3
  RETURN R1, 2i
 lea         rdi,[r14-010h]
 vmovups     xmm0,xmmword ptr [r14+010h]
 vmovups     xmmword ptr [rdi],xmm0
 vmovups     xmm0,xmmword ptr [r14+020h]
 vmovups     xmmword ptr [rdi+010h],xmm0
 add         rdi,20h
 mov         ecx,2
 jmp         .L7

