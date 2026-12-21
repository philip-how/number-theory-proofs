# Exact upper-tail scan; requires AVX512/FMA, Linux x86-64, and libLLVM.so.19.1.
# This file checks only 4,000,000 < p <= 10,000,000, from the exact baseline in the proof note.
import ctypes as C, math,time,sys,os
L=C.CDLL("libLLVM.so.19.1")
for n in ['LLVMLinkInMCJIT','LLVMInitializeX86TargetInfo','LLVMInitializeX86Target','LLVMInitializeX86TargetMC','LLVMInitializeX86AsmPrinter','LLVMInitializeX86AsmParser']:
 getattr(L,n)()
def tool(n,rest,*a):
 f=getattr(L,n);f.restype=rest;f.argtypes=a;return f
p=C.c_void_p; z=C.c_size_t;I=C.c_int; U=C.c_uint64; D=C.c_double; B=C.c_uint8; pp=C.POINTER(p)
J=8
ir=r'''
target triple = "x86_64-pc-linux-gnu"
declare <8 x double> @llvm.fma.v8f64(<8 x double>,<8 x double>,<8 x double>)
declare <8 x double> @llvm.trunc.v8f64(<8 x double>)
declare i8 @llvm.cttz.i8(i8, i1 immarg)
define i64 @scan(ptr %pe, ptr %me, ptr %ie, ptr %alive, ptr %out, i64 %last) #0 {
entry:
 %pv = load <8 x double>,ptr %pe,align 8
 %mv = load <8 x double>,ptr %me,align 8
 %iv = load <8 x double>,ptr %ie,align 8
 br label %loop
loop:
 %n = phi i64 [1,%entry],[%np,%cont]
 %r = phi <8 x double> [<double 1.0,double 1.0,double 1.0,double 1.0,double 1.0,double 1.0,double 1.0,double 1.0>,%entry],[%rr,%cont]
 %h = phi i64 [0,%entry],[%hnext,%cont]
 %nd= uitofp i64 %n to double
 %vv = insertelement <8 x double> poison,double %nd,i32 0
 %nv = shufflevector <8 x double> %vv,<8 x double> poison,<8 x i32> zeroinitializer
 %pr = fmul <8 x double> %r,%nv
 %neg = fneg <8 x double> %pr
 %er = call <8 x double> @llvm.fma.v8f64(<8 x double> %r,<8 x double> %nv,<8 x double> %neg)
 %qa = fmul <8 x double> %pr,%iv
 %q = call <8 x double> @llvm.trunc.v8f64(<8 x double> %qa)
 %nq = fneg <8 x double> %q
 %rem0 = call <8 x double> @llvm.fma.v8f64(<8 x double> %nq,<8 x double> %mv,<8 x double> %pr)
 %rem = fadd <8 x double> %rem0,%er
 %lo = fcmp olt <8 x double> %rem,zeroinitializer
 %add = fadd <8 x double> %rem,%mv
 %rem1 = select <8 x i1> %lo,<8 x double> %add,<8 x double> %rem
 %hi = fcmp oge <8 x double> %rem1,%mv
 %sub = fsub <8 x double> %rem1,%mv
 %rr = select <8 x i1> %hi,<8 x double> %sub,<8 x double> %rem1
 %cv = fsub <8 x double> %mv,%rr
 %cl = fcmp ole <8 x double> %cv,<double 1e5,double 1e5,double 1e5,double 1e5,double 1e5,double 1e5,double 1e5,double 1e5>
 %nl = fcmp olt <8 x double> %nv,%pv
 %both = and <8 x i1> %cl,%nl
 %mask = bitcast <8 x i1> %both to i8
 %hit = icmp ne i8 %mask,0
 br i1 %hit,label %found,label %cont
found:
 br label %lane
lane:
 %bm = phi i8 [%mask,%found],[%bm2,%lanecont]
 %hh = phi i64 [%h,%found],[%hh2,%lanecont]
 %index8 = call i8 @llvm.cttz.i8(i8 %bm,i1 true)
 %index = zext i8 %index8 to i32
 %ca = extractelement <8 x double> %cv,i32 %index
 %ci = fptoui double %ca to i64
 %aa = getelementptr i8,ptr %alive,i64 %ci
 %v = load i8,ptr %aa,align 1
 %on = icmp ne i8 %v,0
 br i1 %on,label %savecheck,label %lanecont
savecheck:
 %ok=icmp ult i64 %hh,10000
 br i1 %ok,label %save,label %overflow
overflow:
 ret i64 -1
save:
 %pa = extractelement <8 x double> %pv,i32 %index
 %pi = fptoui double %pa to i64
 %base = mul i64 %hh,3
 %o0 = getelementptr i64,ptr %out,i64 %base
 %o1 = getelementptr i64,ptr %o0,i64 1
 %o2 = getelementptr i64,ptr %o0,i64 2
 store i64 %ci,ptr %o0,align 8
 store i64 %n,ptr %o1,align 8
 store i64 %pi,ptr %o2,align 8
 %hp = add i64 %hh,1
 br label %lanecont
lanecont:
 %hh2 = phi i64 [%hh,%lane],[%hp,%save]
 %min = add i8 %bm,-1
 %bm2 = and i8 %bm,%min
 %more = icmp ne i8 %bm2,0
 br i1 %more,label %lane,label %cont
cont:
 %hnext = phi i64 [%h,%loop],[%hh2,%lanecont]
 %np = add i64 %n,1
 %go = icmp ule i64 %np,%last
 br i1 %go,label %loop,label %end
end:
 ret i64 %hnext
}
attributes #0 = { "target-cpu"="znver4" "target-features"="+avx512f,+avx512dq,+fma" }
'''
ir=ir.replace('double 1e5','double 1.000000e+05')
buf=tool('LLVMCreateMemoryBufferWithMemoryRangeCopy',p,C.c_char_p,z,C.c_char_p)(ir.encode(),len(ir),b"scan")
ctx=tool('LLVMContextCreate',p)()
mod=p(); err=p()
rr=tool('LLVMParseIRInContext',I,p,p,pp,pp)(ctx,buf,C.byref(mod),C.byref(err))
if rr: print(C.string_at(err));sys.exit(1)
ee=p()
rr=tool('LLVMCreateExecutionEngineForModule',I,pp,p,pp)(C.byref(ee),mod,C.byref(err))
if rr: print(C.string_at(err));sys.exit(1)
adr=tool('LLVMGetFunctionAddress',U,p,C.c_char_p)(ee,b"scan")
scan=C.CFUNCTYPE(U,C.POINTER(D),C.POINTER(D),C.POINTER(D),C.POINTER(B),C.POINTER(U),U)(adr)
def worker(args):
 start,end, alive, primes=args
 aval=(B*len(alive))(*alive); out=(U*30000)(); ps=(D*8)(); ms=(D*8)(); iv=(D*8)()
 hit=[]; nrow=0; take=[q for q in primes if start<=q<=end]
 np=len(take)
 for i in range(0,np,8):
  block=take[i:i+8]; nrow+=sum(p-1 for p in block)
  block+=([0]*(8-len(block)))
  for j,v in enumerate(block):
   ps[j]=v; ms[j]=v*v or 1; iv[j]=1/ms[j]
  count=scan(ps,ms,iv,aval,out,max(block)-1)
  if count>10000: raise RuntimeError("hit buffer exceeded")
  for g in range(count):hit.append(tuple(out[3*g:3*g+3]))
 return start,end,hit,nrow,np
def mkprimes(stop):
 prime=bytearray(b"\1")*(stop+1);prime[0]=prime[1]=0
 for i in range(2,math.isqrt(stop)+1):
  if prime[i]:prime[i*i::i]=b"\0"*((stop-i*i)//i+1)
 return [i for i in range(2,stop+1) if prime[i]]

if __name__=="__main__":
 from concurrent.futures import ThreadPoolExecutor, as_completed
 from bisect import bisect_left,bisect_right
 MAX=10000000; START=4000000; STEP=40000
 ps=mkprimes(MAX)
 alive=bytearray(100001)
 for c in [209,965,1793,3857,3997,4541,4565,5665,5933,7337,7697,8365,8857,9229,9713,10777,13117,13261,16157,16565,17365,17717,20009,20381,20777,20893,21637,22493,23261,23365,24653,25093,26381,27137,27757,28261,28877,32161,32477,37121,37937,40133,40781,42809,43841,44561,44861,47233,47993,51265,52465,52753,56777,60517,60565,61229,61421,62065,62957,65441,66233,66289,67513,67897,68297,69665,70817,71797,73265,74065,74281,77765,77981,78161,79409,80389,82337,84541,84757,84865,85393,86329,88597,90589,90689,96313,99797]:alive[c]=1
 print("JITSTART",START,MAX,"initial candidates",sum(alive),flush=True)
 def one(s,t):
  a,b=bisect_left(ps,s),bisect_right(ps,t)
  return worker((s,t,alive,ps[a:b]))
 def proof(c,n,p):
  assert p in pset
  m=p*p*p;r=1
  for j in range(1,n+1):r=r*j%m
  x=(r+c)%m
  assert x%(p*p)==0,(c,n,p)
  return (c,n,p,2 if x else 3,x//(p*p))
 pset=set(ps); nxt=START+1; rows=primes=0; checks=[]; t0=time.time()
 with ThreadPoolExecutor(max_workers=8) as ex:
  fs=[ex.submit(one,s,min(MAX,s+STEP-1)) for s in range(nxt,MAX+1,STEP)]
  pending={}
  for f in as_completed(fs):
   s,t,hit,nr,np=f.result();pending[s]=(t,hit,nr,np)
   while nxt in pending:
    t,hit,nr,np=pending.pop(nxt);rows+=nr;primes+=np
    for row in hit:
     entry=proof(*row);checks.append(entry);print("JITHIT",*entry,flush=True)
    if (t-START)%(STEP*5)==0 or t==MAX:print("JITBOUND",t,rows,primes,len(checks),round(time.time()-t0,3),flush=True)
    nxt=t+1
 print("JITFINAL",checks,flush=True)
