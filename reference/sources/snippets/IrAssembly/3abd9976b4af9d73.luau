
; align 32 using ud2
bb_0:
.L11:
  %0 = LOAD_TAG R0
 mov         eax,dword ptr [r14+0Ch]
  ; %0 can be restored from R0
  %1 = LOAD_INT R0
 mov         edx,dword ptr [r14]
  ; %0 can no longer be restored from R0
  ; %1 can be restored from R0
  INTERRUPT 0u
 mov         dword ptr [rsp+048h],eax
  ; spill %0 (tag eax) to slot 0
  ; evict %1 (int edx) into R0
 mov         rax,qword ptr [r15+<offset>]
 cmp         qword ptr [rax+<offset>],0
 jne         .L12
.L13:
  %3 = NOT_ANY %0, %1
 mov         edx,dword ptr [r14]
  ; restore %1 (int edx) from R0
 mov         ecx,dword ptr [rsp+048h]
  ; restore %0 (tag ecx) from slot 0
 cmp         ecx,0
 je          .L14
 cmp         ecx,1
 jne         .L15
 cmp         edx,0
 je          .L14
.L15:
 mov         eax,0
 jmp         .L16
.L14:
 mov         eax,1
.L16:
  STORE_INT R1, %3
 mov         dword ptr [r14+010h],eax
  STORE_INT R2, %1
 mov         dword ptr [r14+020h],edx
  RETURN R1, 2i
 lea         rdi,[r14-010h]
 vmovups     xmm0,xmmword ptr [r14+010h]
 vmovups     xmmword ptr [rdi],xmm0
 vmovups     xmm0,xmmword ptr [r14+020h]
 vmovups     xmmword ptr [rdi+010h],xmm0
 add         rdi,20h
 mov         ecx,2
 jmp         .L7

