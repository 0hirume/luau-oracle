
; align 32 using ud2
bb_0:
.L11:
  %0 = LOAD_POINTER R0
 mov         rax,qword ptr [r14]
  ; %0 can be restored from R0
  STORE_DOUBLE R0, 1
  ; %0 can no longer be restored from R0
 vmovsd      xmm0,qword ptr [.start-8]
 vmovsd      qword ptr [r14],xmm0
  STORE_TAG R0, tnumber
 mov         dword ptr [r14+0Ch],3
  %3 = LOAD_DOUBLE R4
 vmovsd      xmm0,qword ptr [r14+040h]
  ; %3 can be restored from R4
  ; %3 can no longer be restored from R4
  ; %0 has a lazy restore location R4
  FASTCALL 20u, R5, R7, 1i
 vmovsd      qword ptr [rsp+048h],xmm0
  ; spill %3 (double xmm0) to slot 0
 vmovsd      xmm0,qword ptr [r14+070h]
 lea         rdx,[rsp+040h]
 mov         qword ptr [r14+040h],rax
 mov         dword ptr [r14+04Ch],0
  ; evict %0 (pointer rax) into R4 [lazy]
 call        qword ptr [r13+<offset>]
 vmovsd      xmm1,qword ptr [rsp+040h]
 vmovsd      qword ptr [r14+050h],xmm1
 mov         dword ptr [r14+05Ch],3
  %7 = SQRT_NUM %3
 vmovsd      xmm1,qword ptr [rsp+048h]
  ; restore %3 (double xmm1) from slot 0
 vsqrtsd     xmm0,xmm0,xmm1
  STORE_DOUBLE R1, %7
 vmovsd      qword ptr [r14+010h],xmm0
  STORE_TAG R1, tnumber
 mov         dword ptr [r14+01Ch],3
  STORE_POINTER R2, %0
 mov         rax,qword ptr [r14+040h]
  ; restore %0 (pointer rax) from R4
 mov         qword ptr [r14+020h],rax
  STORE_TAG R2, tfunction
 mov         dword ptr [r14+02Ch],7
  RETURN R0, 3i
 lea         rdi,[r14-010h]
 vmovups     xmm0,xmmword ptr [r14]
 vmovups     xmmword ptr [rdi],xmm0
 vmovups     xmm0,xmmword ptr [r14+010h]
 vmovups     xmmword ptr [rdi+010h],xmm0
 vmovups     xmm0,xmmword ptr [r14+020h]
 vmovups     xmmword ptr [rdi+020h],xmm0
 add         rdi,30h
 mov         ecx,3
 jmp         .L7

