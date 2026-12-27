/* Exact algebraic diagnostics for native element-divisor norm symmetrization.
   Constructed examples establish identities only, not unknown native owners. */
function assert(x,msg){if(!x)throw Error(msg)}
let d=1,n=3;
function zero(){return Array(d).fill(0n)}
function one(){let a=zero();a[0]=1n;return a}
function add(a,b){return a.map((x,i)=>x+b[i])}
function sub(a,b){return a.map((x,i)=>x-b[i])}
function neg(a){return a.map(x=>-x)}
function mul(a,b){let c=zero();for(let i=0;i<d;i++)for(let j=0;j<d;j++){let k=i+j;if(k>=d)c[k-d]-=a[i]*b[j];else c[k]+=a[i]*b[j]}return c}
function bar(a){let b=zero();b[0]=a[0];for(let i=1;i<d;i++)b[d-i]=-a[i];return b}
function eq(a,b){return a.every((x,i)=>x===b[i])}
function iszero(a){return a.every(x=>x===0n)}
function sq(a){return a.reduce((s,x)=>s+x*x,0n)}
function cz(){return Array.from({length:n},zero)}
function mon(v,c){let a=cz();a[(v%n+n)%n]=c;return a}
function cmul(a,b){let c=cz();for(let i=0;i<n;i++)if(!iszero(a[i]))for(let j=0;j<n;j++)if(!iszero(b[j]))c[(i+j)%n]=add(c[(i+j)%n],mul(a[i],b[j]));return c}
function csub(a,b){return a.map((x,j)=>sub(x,b[j]))}
function cstar(a){return a.map((_,j)=>bar(a[(n-j)%n]))}
function cpow(a,k){let y=mon(0,one());while(k){if(k%2)y=cmul(y,a);k>>=1;if(k)a=cmul(a,a)}return y}
function cadd(a,b){return a.map((x,j)=>add(x,b[j]))}
function shift(a,s){return a.map((_,j)=>a[(j-s+n)%n])}
function key(a){return a.join(",")}
function fiberDiff(a,b,r){let h=n/r;for(let j=0;j<h;j++)for(let l=1;l<r;l++)if(!eq(sub(a[j],b[j]),sub(a[j+l*h],b[j+l*h])))return false;return true}
let cases=0,fibers=0,kernelNonzero=0,relations=0,energyChecks=0,splitIdentities=0,ramifiedChecks=0,normalized=0;
for(let C of [2,4,8,16])for(let r of [3,5,7,11])for(let j=1;j<=3;j++){
 n=r**j;if(n>150)continue;d=C/2;
 let U=zero();if(C===2)U[0]=-1n;else U[1]=1n;
 let two=one().map(x=>2n*x),alpha=csub(mon(0,two),mon(1,U)),ab=cstar(alpha),w=(n+1)/2;
 let A=null,B=null;
 if(C===4){let rho=[1n,-1n];assert(eq(mul(rho,rho),mul(two,bar(U))),"limb square");A=csub(mon(w,one()),mon(0,rho));B=cadd(mon(w,one()),mon(0,rho));assert(fiberDiff(cmul(mon(0,neg(U)),cmul(A,B)),alpha,r),"limb factor");splitIdentities++}
 for(let t=1;t<=4;t++)for(let k=0;k<=t;k++)for(let m0 of C===4?[0,k,t]:[k]){
  let q;
  if(C===4)q=cmul(cmul(cpow(A,t-k),cpow(cstar(A),k)),cmul(cpow(B,t-m0),cpow(cstar(B),m0)));
  else q=cmul(cpow(alpha,t-k),cpow(ab,k));
  q=shift(q,(17*t+9*k+3*m0)%n);
  let qorig=q.map(x=>x.slice()),h=n/r;
  // Add arbitrary kernel vectors; modal normalization must remove their effect.
  for(let b=0;b<h;b++){let c=zero();c[0]=BigInt((b%5)-2);for(let l=0;l<r;l++)q[b+l*h]=add(q[b+l*h],c)}
  assert(fiberDiff(q,qorig,r),"added kernel");
  let vari=0n;
  for(let b=0;b<h;b++){
   let counts=new Map();for(let l=0;l<r;l++){let c=q[b+l*h],id=key(c);counts.set(id,{c,count:(counts.get(id)?.count||0)+1})}
   let modal=[...counts.values()].sort((x,y)=>y.count-x.count)[0].c;
   for(let l=0;l<r;l++)for(let l2=l+1;l2<r;l2++)vari+=sq(sub(q[b+l*h],q[b+l2*h]));
   for(let l=0;l<r;l++)q[b+l*h]=sub(q[b+l*h],modal);
   fibers++;
  }
  assert(fiberDiff(q,qorig,r),"normalized kernel");normalized++;
  let a=q.filter(c=>!iszero(c)).length;
  assert(BigInt(r*a)<=2n*vari,"modal sparsity");
  assert(vari<=BigInt(r-1)*9n**BigInt(t),"symmetrized mean upper");
  energyChecks+=2;
  let diff=csub(cmul(q,cstar(q)),cpow(cmul(alpha,ab),t)),support=diff.filter(x=>!iszero(x)).length;
  assert(fiberDiff(diff,cz(),r),"norm identity in kernel");
  assert(support<=a*a+2*t+1,"support count");
  if(support){kernelNonzero++;assert(r<=a*a+2*t+1,"nonzero full fiber");for(let b=0;b<h;b++)if(!iszero(diff[b]))for(let l=0;l<r;l++){assert(eq(diff[b],diff[b+l*h]),"fiber common coefficient");assert((b+l*h-b-l*h)%n===0,"h relation");relations++}}
  cases++;
 }
}
for(let j=1;j<=6;j++){let m=3**(j-1),x=2n**BigInt(m),N=x*x-x+1n;assert(N%3n===0n&&N%9n!==0n,"stripped norm valuation");ramifiedChecks++}
console.log({cases,fibers,kernelNonzero,relations,energyChecks,splitIdentities,ramifiedChecks,normalized});

/* Multi-anchor norm diagnostics. Swapped factors are constructed profiles,
   not assumed principal ideal relations. */
function igcd(a,b){while(b){let c=a%b;a=b;b=c}return a}
function rootPower(U,j){let a=one();for(let i=0;i<j;i++)a=mul(a,U);return a}
let multiCases=0,multiFibers=0,multiKernel=0,multiKernelRelations=0,multiSupport=0,multiLimbChecks=0;
for(let C of [2,4,8,16])for(let r of [3,5,7,11])for(let j=1;j<=2;j++){
 n=r**j;if(n>125)continue;d=C/2;
 let U=zero();if(C===2)U[0]=-1n;else U[1]=1n;
 let two=one().map(x=>2n*x),w=(n+1)/2,sg=[];
 for(let u=1;u<C;u+=2)for(let v=1;v<n;v++)if(igcd(v,n)===1)sg.push([u,v]);
 for(let rep=0;rep<12;rep++){
  let beta=mon(0,one()),q=mon(0,one()),K=0,active=2+rep%2,S=Math.min(active,sg.length),seen=new Set();
  for(let a=0;a<S;a++){
   let ix=(rep*7+a*5)%sg.length;while(seen.has(ix))ix=(ix+1)%sg.length;seen.add(ix);
   let [u,v]=sg[ix],V=rootPower(U,u),A=csub(mon(0,two),mon(v,V)),k=1+((rep+a)%2);
   K+=k;beta=cmul(beta,cpow(A,k));
   if(C===4){
    let rho=u===1?[1n,-1n]:[1n,1n],B=csub(mon(w*v,one()),mon(0,rho)),D=cadd(mon(w*v,one()),mon(0,rho));
    assert(fiberDiff(cmul(mon(0,neg(V)),cmul(B,D)),A,r),"multi limb orientation");
    multiLimbChecks++;
    let kb=(rep+a)%(k+1),kd=(rep+2*a+1)%(k+1);
    q=cmul(q,cmul(cmul(cpow(B,k-kb),cpow(cstar(B),kb)),cmul(cpow(D,k-kd),cpow(cstar(D),kd))));
   }else{
    let ka=(rep+a)%(k+1);q=cmul(q,cmul(cpow(A,k-ka),cpow(cstar(A),ka)));
   }
  }
  q=shift(q,(9*rep+1)%n);let h=n/r,vari=0n;
  for(let b=0;b<h;b++){
   let c=zero();c[0]=BigInt((b+rep)%7-3);
   for(let l=0;l<r;l++)q[b+l*h]=add(q[b+l*h],c);
   let counts=new Map();for(let l=0;l<r;l++){let c0=q[b+l*h],id=key(c0);counts.set(id,{c:c0,count:(counts.get(id)?.count||0)+1})}
   let modal=[...counts.values()].sort((x,y)=>y.count-x.count)[0].c;
   for(let l=0;l<r;l++)for(let l2=l+1;l2<r;l2++)vari+=sq(sub(q[b+l*h],q[b+l2*h]));
   for(let l=0;l<r;l++)q[b+l*h]=sub(q[b+l*h],modal);
   multiFibers++;
  }
  let support=q.filter(c=>!iszero(c)).length;
  assert(BigInt(r*support)<=2n*vari&&vari<=BigInt(r-1)*9n**BigInt(K),"multi norm support");
  multiSupport+=2;
  let diff=csub(cmul(q,cstar(q)),cmul(beta,cstar(beta))),nonzero=diff.filter(x=>!iszero(x)).length;
  assert(fiberDiff(diff,cz(),r),"multianchor kernel identity");
  assert(BigInt(nonzero)<=BigInt(support*support)+3n**BigInt(K),"multianchor target support");
  multiSupport++;
  if(nonzero){multiKernel++;for(let b=0;b<h;b++)if(!iszero(diff[b]))for(let l=0;l<r;l++){assert(eq(diff[b],diff[b+l*h]),"multianchor fiber relation");multiKernelRelations++}}
  multiCases++;
 }
}
console.log({multiCases,multiFibers,multiKernel,multiKernelRelations,multiSupport,multiLimbChecks});

/* Explicit 3-ray Bernoulli trace formula (Section 9). */
let traceCases=0,traceTerms=0,inertChecks=0;
for(let k=1;k<=8;k++){
 const q=3**k,F=3*q,ds=new Int32Array(F).fill(-1);let x=1;
 for(let e=0;e<q;e++){assert(ds[x]===-1,"primitive generator4");ds[x]=e;x=x*4%F}
 assert(x===1,"order4");
 for(let b=1;b<=k;b++)if(k>=2*b-1){
  let B=3**(k-b),m=3**b,h=m/3,coef=Array(m).fill(0n),count=0;
  for(let u=0;u<q;u++){let e=ds[1+3*u];assert(e>=0,"principal unit log");if(e%B===0){assert(u%B===0,"trace selects fiber");coef[e/B]-=BigInt(B*u);count++;traceTerms++}}
  assert(count===m,"trace term count");
  let e0=ds[1+3*B];assert(e0%B===0&&igcd(e0/B,m)===1,"primitive xi");
  let t=e0/B,D=coef.map((x,j)=>coef[(j-t+m)%m]-x);
  D[0]+=3n**BigInt(2*k-b);
  for(let j=0;j<h;j++)assert(D[j]===D[j+h]&&D[j]===D[j+2*h],"exact trace identity modulo Phi3^b");
  traceCases++;
 }
}
function iprime(p){if(p<2)return false;for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
for(let ell=2;ell<180;ell++)if(iprime(ell)&&ell!==3){
 let a=ell*ell-1,b=0;while(a%3===0){a/=3;b++}
 for(let k=b;k<=Math.min(8,b+3);k++){
  let F=3**k,y=1,q=0;do{y=y*(ell*ell%F)%F;q++}while(y!==1);
  assert(q===3**(k-b),"inert decomposition kernel");inertChecks++;
 }
}
console.log({traceCases,traceTerms,inertChecks});
