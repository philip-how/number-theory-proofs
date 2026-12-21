// Exact integer residue certificate for signed squarefree factorial transfer ratios.
// Run: node factorial-signed-squarefree-quadratic-resonance.js
// Analytic input: the separate proof gives h+l<22000, h,l multiples of 4.
function verify(log) {
  const assert = (ok, why) => { if (!ok) throw Error(why); };
  const prime = q => { for (let p=2;p*p<=q;p++) if(q%p===0)return false; return q>=2; };
  const qs = Array.from({length:315},(_,j)=>j+3).filter(prime);
  const mod = (a,q) => ((a%q)+q)%q;
  function product(t,D,n,left,q) {
    let u=1,v=0;
    for(let i=0;i<n;i++){
      let j=left?-i:i+1;
      let a=mod(j*u-D*v,q), b=mod(u+(t+j)*v,q);u=a;v=b;
    }
    return [u,v];
  }
  // Rational exponential bounds used in the analytic cutoff (pi > 157/50).
  function expBounds(m,n,N=48){
    m=BigInt(m);n=BigInt(n);let fact=1n;
    for(let j=1n;j<=BigInt(N);j++)fact*=j;
    const den=n**BigInt(N)*fact;let num=0n,fk=1n;
    for(let k=0;k<=N;k++){if(k)fk*=BigInt(k);num+=m**BigInt(k)*n**BigInt(N-k)*(fact/fk);}
    const tailDen=n**BigInt(N+1)*fact*BigInt(N+1)*(n*BigInt(N+2)-m);
    const tailNum=m**BigInt(N+1)*n*BigInt(N+2);
    return [[num,den],[num*tailDen+tailNum*den,den*tailDen]];
  }
  let [[a,b]]=expBounds(1185,100);assert(a>140000n*b,"log 140000 bound");
  [[a,b]]=expBounds(10,1);assert(a>22000n*b,"log 22000 bound");
  let [, [c,d]]=expBounds(78,10);assert(c*2500n<d*256n*157n*157n,"log 256pi² bound");
  assert(2632n**2n<70000n*100n,"first split-prime margin");
  assert((1881n*5220n+618000n)**2n<11000n*100000n**2n,"table split-prime margin");
  assert(3120n*50n<994n*157n,"trace bound");
  // By an inert q we mean an irreducible defining quadratic modulo q.
  // Full q-factor blocks have product w^q-w; two such periods give a rational unit.
  function slowTable(q) {
    const m=2*q, tab=new Uint8Array(m*m),sq=new Uint8Array(q);
    for(let i=0;i<q;i++)sq[i*i%q]=1;
    for(let t=0;t<q;t++)for(let D=0;D<q;D++){
      if(sq[mod(t*t-4*D,q)])continue;
      const a=[0],b=[0];let u=1,v=0;
      for(let h=1;h<m;h++){let j=1-h,nu=mod(j*u-D*v,q),nv=mod(u+(t+j)*v,q);u=nu;v=nv;if(v===0)a.push(h);}
      u=1;v=0;
      for(let l=1;l<m;l++){let nu=mod(l*u-D*v,q),nv=mod(u+(t+l)*v,q);u=nu;v=nv;if(v===0)b.push(l);}
      for(const i of a)for(const j of b)tab[i*m+j]=1;
    }
    return tab;
  }
  // Faster norm-one-group implementation, independently compared against direct products for small q.
  function logs(q) {
    const sq=new Uint8Array(q);for(let i=0;i<q;i++)sq[i*i%q]=1;
    let d=1;while(sq[d])d++;
    const inv=new Int32Array(q);inv[1]=1;
    for(let i=2;i<q;i++)inv[i]=(q-Math.floor(q/i)*inv[q%i]%q)%q;
    const Rx=new Int32Array(q),Ry=new Int32Array(q);
    for(let u=0;u<q;u++){let den=inv[mod(u*u-d,q)];Rx[u]=(u*u+d)%q*den%q;Ry[u]=2*u%q*den%q;}
    outer:for(let u=0;u<q;u++){
      const a=Rx[u],b=Ry[u],map=new Map();let x=1,y=0;
      for(let k=0;k<=q;k++){
        const key=x*q+y;if(map.has(key))continue outer;
        map.set(key,k);const X=(x*a+y*b*d)%q,Y=(x*b+y*a)%q;x=X;y=Y;
      }
      assert(x===1&&y===0,"bad group order");
      const lg=new Int32Array(q);
      for(let i=0;i<q;i++){const key=Rx[i]*q+Ry[i];assert(map.has(key),"missing ratio");lg[i]=map.get(key);}
      return lg;
    }
    throw Error("no generator");
  }
  function fastTable(q){
    const m=2*q,lg=logs(q),p=new Int32Array(m+1),tab=new Uint8Array(m*m),order=q+1,half=order/2;
    for(let b=1;b<q;b++){
      for(let j=0;j<m;j++)p[j+1]=p[j]+lg[(j*b)%q];
      for(let a=0;a<q;a++){
        const left=[],right=[];
        for(let k=0;k<m;k++){
          const rem=k%q,full=Math.floor(k/q)*half;
          if((p[a+q+1]-p[a+q+1-rem]+full)%order===0)left.push(k);
          if((p[a+1+rem]-p[a+1]+full)%order===0)right.push(k);
        }
        for(const i of left)for(const j of right)tab[i*m+j]=1;
      }
    }
    return tab;
  }
  function allowedRequested(q,h,l,lg) {
    const m=2*q,order=q+1,half=order/2,p=new Int32Array(m+1);
    h%=m;l%=m;const hr=h%q,lr=l%q,hs=Math.floor(h/q)*half,ls=Math.floor(l/q)*half;
    for(let b=1;b<q;b++){
      for(let j=0;j<m;j++)p[j+1]=p[j]+lg[(j*b)%q];
      for(let a=0;a<q;a++){
        if((p[a+q+1]-p[a+q+1-hr]+hs)%order===0&&(p[a+1+lr]-p[a+1]+ls)%order===0)return true;
      }
    }
    return false;
  }
  // We only need the weaker cutoff max(h,floor(l/3)) for the initial gap sieve.
  const tables=qs.filter(q=>q<=151).map(q=>{
    const tab=fastTable(q);
    if(q<=13){const ref=slowTable(q);assert(tab.every((x,i)=>x===ref[i]),"table mismatch "+q);}
    return {q,m:2*q,tab};
  });
  let pairs=[],total=0;
  for(let h=4;2*h<22000;h+=4)for(let l=h;h+l<22000;l+=4){
    total++;
    const cutoff=Math.max(h,Math.floor(l/3));let ok=true;
    for(const {q,m,tab} of tables){
      if(q>cutoff)break;
      if(!tab[(h%m)*m+(l%m)]){ok=false;break;}
    }
    if(ok)pairs.push([h,l]);
  }
  log({total,after151:pairs.length});
  for(const q of qs.filter(q=>q>151)){
    if(!pairs.some(([h,l])=>q<=Math.max(h,Math.floor(l/3))))continue;
    const lg=logs(q);
    pairs=pairs.filter(([h,l])=>q>Math.max(h,Math.floor(l/3))||allowedRequested(q,h,l,lg));
  }
  const expected=[[4,8],[4,12],[4,20],[4,56],[4,60],[4,80],[4,360],[8,52],[12,28],[28,60]];
  assert(JSON.stringify(pairs)===JSON.stringify(expected),"unexpected gap survivors");
  log({after317:pairs});
  // h=4 rationality forces trace 3 or 2D=(t−1)(t−2). Here check the trace-3 branch.
  const q4=[23,5,7,11,7,13,11];
  for(let i=0;i<7;i++){
    const [h,l]=pairs[i],q=q4[i],sq=new Uint8Array(q);for(let j=0;j<q;j++)sq[j*j%q]=1;
    let survivors=0;
    for(let D=0;D<q;D++){
      if(q<=Math.max(h,Math.floor((h+l)/3))&&sq[mod(9-4*D,q)])continue;
      if(product(3,D,l,false,q)[1]===0)survivors++;
    }
    assert(!survivors,"h4 survivor");
  }
  // More precise local test: rational constants coprime, combined product squarefree.
  function allowed(h,l,q){
    const out=[];
    for(let t=0;t<q;t++)for(let D=0;D<q;D++){
      const roots=[];for(let w=0;w<q;w++)if(mod(w*w-t*w+D,q)===0)roots.push(w);
      const [a,b]=product(t,D,h,true,q),[c,d]=product(t,D,l,false,q);
      if(b||d||(!a&&!c))continue;
      if(roots.some(w=>{
        let count=0;for(let i=0;i<h;i++)if(i%q===w)count++;
        for(let j=1;j<=l;j++)if((w+j)%q===0)count++;
        return count >= (roots.length===2?2:3);
      }))continue;
      out.push([t,D]);
    }
    return out;
  }
    // h=4 noncentered branch, derived by expanding the two quadratic pairs.
  const q4other=[7,5,5,5,5,5,5];
  for(let i=0;i<7;i++){
    const [h,l]=pairs[i],q=q4other[i];
    assert(!allowed(h,l,q).some(([t,D])=>mod(2*D-(t-1)*(t-2),q)===0),"noncentered h4 survivor");
  }
  assert(!allowed(12,28,13).length,"(12,28) survivor");
  assert(!allowed(28,60,29).length,"(28,60) survivor");
  const tracePrimes=[2,3,5,7,11,17],traceResidues=[1,1,2,0,10,15];
  for(let i=0;i<tracePrimes.length;i++){
    const q=tracePrimes[i],s=new Set(allowed(8,52,q).map(x=>x[0]));
    assert(s.size===1&&s.has(traceResidues[i]),"trace residue mismatch");
  }
  // The angle-difference bound gives |trace|<1114 for (8,52).
  for(let t=-1114;t<=1114;t++)assert(!tracePrimes.every((q,i)=>mod(t,q)===traceResidues[i]),"trace survivor");
  log({unresolved:0});
}
if(typeof console!=="undefined")verify(x=>console.log(JSON.stringify(x)));
