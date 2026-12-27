/* Finite diagnostic of modular Fourier/recurrence identities.
   Synthetic bases model native p-adic depth; not new base-two Wieferich primes. */
function mod(x,n){x%=n;return x<0n?x+n:x}
function pow(x,k,n){let y=1n;for(x=mod(x,n);k;k>>=1n,x=x*x%n)if(k&1n)y=y*x%n;return y}
function inv(x,n,p){return pow(x,n-n/p-1n,n)}
function prime(p){if(p<2)return false;for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function val(x,p){if(x===0n)return Infinity;let h=0;while(x%p===0n){h++;x/=p}return h}
function primitive(p,d){const P=BigInt(p),D=BigInt(d);for(let x=2n;x<P;x++){let b=pow(x,(P-1n)/D,P);if(pow(b,D,P)!==1n)continue;let ok=true;for(let j=1;j<d;j++)if(pow(b,BigInt(j),P)===1n){ok=false;break}if(ok)return b}throw Error("no root")}
function lift(b,p,d,e){let q=p;for(let i=1;i<e;i++){let newq=q*p,found=false;for(let j=0n;j<p;j++){let c=b+j*q;if(pow(c,BigInt(d),newq)===1n){b=c;found=true;break}}if(!found)throw Error("Hensel");q=newq}return b}
function op(c,a,b,n,t=1){return c.map((x,j)=>mod(a*c[(j+t)%c.length]+b*x,n))}
function filt3(c,a,n,t=1){return c.map((x,j)=>mod(x+a*c[(j+t)%c.length]+a*a*c[(j+2*t)%c.length],n))}
function assert(x,msg){if(!x)throw Error(msg)}
let cases=0,orientations=0,residueChecks=0,valuationChecks=0;
for(let p=7;p<180;p++) if(prime(p)) for(let C of [2,4,8]) for(let r=3;r<30;r+=2) if(prime(r)&&(p-1)%(C*r)===0){
 const P=BigInt(p),c0=primitive(p,C),r0=primitive(p,r);
 for(let h=1;h<=3;h++)for(let m=1;m<=8;m++){
  let e=Math.max(m,h+1),Q=P**BigInt(e),N=P**BigInt(m),u=lift(c0,P,C,e),b=lift(r0,P,r,e),B=mod(u*b+P**BigInt(h),Q);
  assert(val(pow(B,BigInt(C*r),Q)-1n,P)===h,"base depth");
  const k=Math.ceil(m/h),l=Math.ceil(k/5),rB=BigInt(r);
  for(let j0=1;j0<C;j0+=2){
   let v=pow(u,BigInt(j0),N),iv=inv(v,N,P),a=mod(B*iv,N),coeff=Array(r).fill(5n);
   if(j0===1){for(let j=0;j<r;j++)coeff[j]=mod(5n+7n*pow(inv(b,N,P),BigInt(j),N),N); if(p===7)for(let j=0;j<r;j++)coeff[j]=mod(5n+3n*pow(inv(b,N,P),BigInt(j),N),N)}
   let lam=p===7?3n:7n;
   for(let j=1;j<r;j++){let root=pow(b,BigInt(j),N),f=coeff.reduce((s,x,t)=>mod(s+x*pow(root,BigInt(t),N),N),0n);assert(f===mod((j0===1&&j===1)?rB*lam:0n,N),"Fourier");residueChecks++}
   let w=op(coeff,1n,-1n,N);
   for(let j=0;j<l;j++){w=op(w,iv,1n,N);w=filt3(w,iv,N)}
   for(let j=0;j<k-1;j++)w=op(w,a,-1n,N);
   let R=op(w,a,-1n,N);
   for(let j=0;j<r;j++){assert(R[j]===0n,"R zero");assert(j0===1?val(w[j],P)===(k-1)*h:w[j]===0n,"W depth");valuationChecks+=2}
   orientations++;
  }
  cases++;
 }
}
console.log({cases,orientations,residueChecks,valuationChecks});

/* Simulate a general signed anti-invariant orbit relation locally at several
   same-conductor split primes. These coefficient vectors are diagnostics, not
   claims that a global constant-house element or ideal relation exists. */
function intInv(x,n){for(let j=1;j<n;j++)if(x*j%n===1)return j;throw Error("intInv")}
let seed=51973;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let relCases=0,relOrient=0,relCoeffs=0,relFourier=0,relNonzero=0;
for(let C of [2,4,8])for(let r of [3,5,7,11,13,17]){
 let ps=[];for(let p=7;p<220;p++)if(prime(p)&&(p-1)%(C*r)===0)ps.push(p);
 if(!ps.length)continue;
 let sig=[];for(let j=1;j<C;j+=2)for(let t=1;t<r;t++)sig.push([j,t]);
 const id=(j,t)=>sig.findIndex(z=>z[0]===j&&z[1]===t);
 for(let rep=0;rep<18;rep++){
  let data=ps.slice(0,3).map(p=>{
   let e=sig.map(()=>rand(7)-3),d=sig.map(([j,t],i)=>e[i]-e[id(C-j,r-t)]),M=Math.max(...d),h=1+rand(3);
   return {p,d,M,h}
  }).filter(z=>z.M>0);
  if(!data.length)continue;
  let K=sig.map((_,j)=>Math.max(...data.map(z=>Math.ceil(Math.max(z.d[j],0)/z.h))));
  let cand=K.map((k,j)=>[k,j]).filter(z=>z[0]>0),s0=cand[rand(cand.length)][1],att=0;
  for(const D of data){
   let {p,d,M,h}=D,P=BigInt(p),e=Math.max(M,h+1),Q=P**BigInt(e),N=P**BigInt(M),u=lift(primitive(p,C),P,C,e),b=lift(primitive(p,r),P,r,e),B=mod(u*b+P**BigInt(h),Q);
   assert(val(pow(B,BigInt(C*r),Q)-1n,P)===h,"relation depth");
   let attaining=d[s0]>0&&Math.ceil(d[s0]/h)===K[s0];
   if(attaining)att++;
   for(let uidx=1;uidx<C;uidx+=2){
    let U=pow(u,BigInt(uidx),N),coef=Array(r).fill(9n),ji=intInv(uidx,C);
    for(let l=1;l<r;l++){
     let t=intInv(l,r),ss=id(ji,t),delta=d[ss];if(delta<=0)continue;
     let root=pow(b,BigInt(l),N),lambda=P**BigInt(M-delta),ib=inv(root,N,P);
     for(let j=0;j<r;j++)coef[j]=mod(coef[j]+lambda*pow(ib,BigInt(j),N),N);
    }
    for(let l=1;l<r;l++){
     let ss=id(ji,intInv(l,r)),delta=d[ss],root=pow(b,BigInt(l),N),f=coef.reduce((s,x,j)=>mod(s+x*pow(root,BigInt(j),N),N),0n);
     assert(delta>0?val(f,P)===M-delta:f===0n,"orbit Fourier depth");relFourier++;
    }
    let w=op(coef,1n,-1n,N);
    for(let ss=0;ss<sig.length;ss++){
     if(!K[ss])continue;
     let [j,t]=sig[ss],A=inv(pow(U,BigInt(j),N),N,P),l=Math.ceil(K[ss]/5);
     for(let q=0;q<l;q++){w=op(w,A,1n,N,t);w=filt3(w,A,N,t)}
     for(let q=0;q<K[ss]-(ss===s0?1:0);q++)w=op(w,B*A,-1n,N,t);
    }
    let [j0,t0]=sig[s0],R=op(w,B*inv(pow(U,BigInt(j0),N),N,P),-1n,N,t0);
    for(let j=0;j<r;j++){
     assert(R[j]===0n,"orbit R zero");
     if(attaining&&ji===j0){assert(val(w[j],P)===M-d[s0]+(K[s0]-1)*h,"orbit W exact");relNonzero++}
     else assert(w[j]===0n,"orbit W other zero");
     relCoeffs+=2;
    }
    relOrient++;
   }
  }
  assert(att>0,"max attained");relCases++;
 }
}
console.log({relCases,relOrient,relFourier,relCoeffs,relNonzero});
/* Rational upper bounds for the sharpened trigonometric filter. */
for(const [l,u,neg] of [[8970,8971,false],[-87096,-87095,true]]) {
 const D=100000n,L=BigInt(l),H=BigInt(u);
 const numerator=(5n*D-4n*L)**5n*(2n*D+2n*H)*(D+2n*(neg?L:H))**2n,denominator=D**8n;
 assert(numerator*5n**5n<29n**5n*denominator,"filter rational upper");
}

/* Composite odd conductor: inject arbitrary imprimitive Fourier components.
   The integral J(T) filter must remove them; all primitive orientation and
   valuation identities must remain valid. */
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a}
function distinctPrimeFactors(n){let out=[];for(let q=2;q*q<=n;q++)if(n%q===0){out.push(q);while(n%q===0)n/=q}if(n>1)out.push(n);return out}
let compositeCases=0,compOrients=0,compFourier=0,compCoeffs=0,compNonzero=0,compImprimitive=0;
for(let C of [2,4,8])for(let n of [9,15,21,25,27,33,35,45,49]){
 let ps=[];for(let p=7;p<1200&&ps.length<2;p++)if(prime(p)&&(p-1)%(C*n)===0)ps.push(p);
 if(!ps.length)continue;
 let sig=[];for(let j=1;j<C;j+=2)for(let t=1;t<n;t++)if(gcd(t,n)===1)sig.push([j,t]);
 const id=(j,t)=>sig.findIndex(z=>z[0]===j&&z[1]===t);
 for(let rep=0;rep<7;rep++){
  let data=ps.map(p=>{
   let e=sig.map(()=>0);
   for(let j=0;j<5;j++)e[rand(sig.length)]=1+rand(6)-3;
   let d=sig.map(([j,t],i)=>e[i]-e[id(C-j,n-t)]),M=Math.max(...d),h=1+rand(3);
   return {p,d,M,h}
  }).filter(z=>z.M>0);
  if(!data.length)continue;
  let K=sig.map((_,j)=>Math.max(...data.map(z=>Math.ceil(Math.max(z.d[j],0)/z.h))));
  let cand=K.map((k,j)=>[k,j]).filter(z=>z[0]>0),s0=cand[rand(cand.length)][1],att=0;
  for(const D of data){
   let {p,d,M,h}=D,P=BigInt(p),e=Math.max(M,h+1),Q=P**BigInt(e),N=P**BigInt(M),u=lift(primitive(p,C),P,C,e),b=lift(primitive(p,n),P,n,e),B=mod(u*b+P**BigInt(h),Q);
   assert(val(pow(B,BigInt(C*n),Q)-1n,P)===h,"composite depth");
   let attaining=d[s0]>0&&Math.ceil(d[s0]/h)===K[s0];
   if(attaining)att++;
   for(let uidx=1;uidx<C;uidx+=2){
    let U=pow(u,BigInt(uidx),N),coef=Array(n).fill(9n),ji=intInv(uidx,C);
    for(let l=1;l<n;l++){
     let lambda;
     if(gcd(l,n)>1){lambda=BigInt(1+rand(100));compImprimitive++}
     else {let t=intInv(l,n),ss=id(ji,t),delta=d[ss];if(delta<=0)continue;lambda=P**BigInt(M-delta)}
     let root=pow(b,BigInt(l),N),ib=inv(root,N,P);
     for(let j=0;j<n;j++)coef[j]=mod(coef[j]+lambda*pow(ib,BigInt(j),N),N);
    }
    for(let l=1;l<n;l++){
     if(gcd(l,n)>1)continue;
     let ss=id(ji,intInv(l,n)),delta=d[ss],root=pow(b,BigInt(l),N),f=coef.reduce((s,x,j)=>mod(s+x*pow(root,BigInt(j),N),N),0n);
     assert(delta>0?val(f,P)===M-delta:f===0n,"composite Fourier depth");compFourier++;
    }
    let w=coef;
    for(let q of distinctPrimeFactors(n))w=op(w,1n,-1n,N,n/q);
    for(let ss=0;ss<sig.length;ss++){
     if(!K[ss])continue;
     let [j,t]=sig[ss],A=inv(pow(U,BigInt(j),N),N,P),l=Math.ceil(K[ss]/5);
     for(let q=0;q<l;q++){w=op(w,A,1n,N,t);w=filt3(w,A,N,t)}
     for(let q=0;q<K[ss]-(ss===s0?1:0);q++)w=op(w,B*A,-1n,N,t);
    }
    let [j0,t0]=sig[s0],R=op(w,B*inv(pow(U,BigInt(j0),N),N,P),-1n,N,t0);
    for(let j=0;j<n;j++){
     assert(R[j]===0n,"composite R zero");
     if(attaining&&ji===j0){assert(val(w[j],P)===M-d[s0]+(K[s0]-1)*h,"composite W exact");compNonzero++}
     else assert(w[j]===0n,"composite W other zero");
     compCoeffs+=2;
    }
    compOrients++;
   }
  }
  assert(att>0,"composite max attained");compositeCases++;
 }
}
console.log({compositeCases,compOrients,compFourier,compCoeffs,compNonzero,compImprimitive});
