
 add         sp,sp,#4
 add         w0,w1,w2
 add         x0,x1,x2 LSL #2
 add         x0,x1,x2 LSR #2
 add         w7,w8,#5
 add         x7,x8,#5
 ldr         x7,[x8]
 ldr         x7,[x8,#8]
 ldr         x7,[x8,x9]
 mov         x1,x2
 movk        x1,#42 LSL #16
 cmp         x1,x2
 blr         x0
 b.pl        .L1
 cbz         x7,.L1
 ldp         x0,x1,[x8,#8]
 adr         x0,.L1
 fabs        d1,d2
 ldr         q1,[x2]
 csel        x0,x1,x2,eq
 cset        x0,eq
 fcmp        d0,d1
 fcmp        d0,#0
 fmov        d0,#0.25
 tbz         x0,#5,.L1
 fcvt        s1,d2
 ubfx        x1,x2,#3705
 ldr         x0,[x1,#1]
 ldr         x0,[x1,#1]!
 ldr         x0,[x1]!,#1
 add         x1,x2,w3 UXTW #3
 ins         v29.s[3],w17
 ins         v31.s[1],v29.s[2]
 dup         s29,v31.s[2]
 dup         v29.4s,v30.s[0]
 umov        w1,v30.s[3]
 fmul        v0.4s,v1.4s,v2.4s
 fcmeq       v2.4s,v0.4s,v1.4s
 bit         v1.16b,v0.16b,v2.16b
.L1:
 ret
