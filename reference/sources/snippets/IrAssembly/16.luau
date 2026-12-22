
; align 32 using ud2
bb_0:
.L11:
  %1 = LOAD_INT R0
 mov         eax,dword ptr [r14]
  ; %1 can be restored from R0
  INTERRUPT 0u
  ; evict %1 (int eax) into R0
 mov         rax,qword ptr [r15+<offset>]
 cmp         qword ptr [rax+<offset>],0
 jne         .L12
.L13:
  CHECK_TRUTHY R0, %1, exit(0)
 mov         eax,dword ptr [r14]
  ; restore %1 (int eax) from R0
 cmp         dword ptr [r14+0Ch],0
 je          .L14
 cmp         dword ptr [r14+0Ch],1
 jne         .L15
 cmp         eax,0
 je          .L14
.L15:
  STORE_INT R1, %1
 mov         dword ptr [r14+010h],eax
  RETURN R1, 1i
 vmovups     xmm0,xmmword ptr [r14+010h]
 vmovups     xmmword ptr [r14-010h],xmm0
 mov         rdi,r14
 mov         ecx,1
 jmp         .L7

