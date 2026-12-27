'use strict';
// Modular arithmetic and independent dense polynomial / jet checks.
const mod=(a,p)=>((a%p)+p)%p;
function pow(x,n,p){ let z=1; for(;n;n=Math.floor(n/2),x=x*x%p) if(n%2) z=z*x%p; return z; }
const inv=(a,p)=>pow(mod(a,p),p-2,p);
function add(a,b,p){let c=Array(Math.max(a.length,b.length)).fill(0); for(let i=0;i<c.length;i++) c[i]=mod((a[i]||0)+(b[i]||0),p);while(c.length>1&&!c.at(-1)) c.pop();return c;}
function mul(a,b,p,n=Infinity){let c=Array(Math.min(a.length+b.length-1,n)).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length&&i+j<c.length;j++)c[i+j]=(c[i+j]+a[i]*b[j])%p;return c;}
function smul(a,z,p){return a.map(x=>mod(x*z,p));}
function evalp(a,x,p){let y=0;for(let i=a.length-1;i>=0;i--)y=mod(y*x+a[i],p);return y;}
function rankNull(mat,p,n){mat=mat.map(a=>Array.from({length:n},(_,i)=>mod(a[i]||0,p)));let piv=[],r=0;for(let j=0;j<n&&r<mat.length;j++){let k=r;while(k<mat.length&&mat[k][j]==0)k++;if(k==mat.length)continue;[mat[r],mat[k]]=[mat[k],mat[r]];let v=inv(mat[r][j],p);for(let l=j;l<n;l++)mat[r][l]=mat[r][l]*v%p;for(let i=0;i<mat.length;i++)if(i!==r&&mat[i][j]){v=mat[i][j];for(let l=j;l<n;l++)mat[i][l]=mod(mat[i][l]-v*mat[r][l],p);}piv.push(j);r++;}
let free=Array.from({length:n},(_,i)=>i).find(i=>!piv.includes(i)); if(free===undefined) return {rank:r,null:null};
let v=Array(n).fill(0);v[free]=1;for(let i=0;i<r;i++)v[piv[i]]=mod(-mat[i][free],p);return {rank:r,null:v};}
function assert(ok,msg){if(!ok)throw Error(msg);}
let jets=0,blocks=0,coeffChecks=0;
for(let p of [5,7,11,13,17,19,23,31,43,61,101]){
 let L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 for(let d=1;d<p;d++)if((p-1)%d===0) {
  let k=(p-1)/d;
  for(let A=1;A<=Math.min(d,5);A++)for(let C=1;C<=Math.min(6,Math.floor(d/A));C++){
   let N=A*C,lp=[1],cols=[];
   for(let c=0;c<C;c++){
    for(let a=0;a<A;a++)cols.push(Array.from({length:N},(_,j)=>lp[j-a]||0));
    lp=mul(lp,L,p,N);
   }
   let mat=Array.from({length:N},(_,i)=>cols.map(col=>col[i]));
   assert(rankNull(mat,p,N).rank===N,'jet rank fail p,d,A,C '+[p,d,A,C]);jets++;
   // Direct coefficient valuations through degree p-2: shifted full functions
   // are independent even before passing to the Frobenius field.
   let n=k*N,all=[];lp=[1];for(let c=0;c<C;c++){for(let b=0;b<k;b++)for(let a=0;a<A;a++)all.push(Array.from({length:p-1},(_,j)=>lp[j-b*d-a]||0));lp=mul(lp,L,p,p-1);}
   assert(rankNull(Array.from({length:p-1},(_,i)=>all.map(col=>col[i])),p,n).rank===n,'spaced jet fail '+[p,d,A,C]);blocks++;
  }
 }
}
// Build the exact linear equations by differentiating symbolic monomials,
// specializing X^d and X^p, and doing fixed-step polynomial pseudoreduction.
function Dmon(mon,p,d){
 let out=new Map();function put(a,b,z,c,v){if(v===0)return;let key=[a,b,z,c].join(',');out.set(key,mod((out.get(key)||0)+v,p));}
 for(let [key,v] of mon){let [a,b,z,c]=key.split(',').map(Number);
 put(a,b,z,c,v*(a+d*b));put(a+1,b,z,c,-v*(a+d*b));if(c){put(a+1,b,z,c-1,v*c);put(a,b,z+1,c-1,-v*c);}
 }return out;
}
function specialize(mon,p,y,C){let P=Array.from({length:C},()=>[0]);for(let [key,v] of mon){let [a,b,z,c]=key.split(',').map(Number);let q=Array(a+z+1).fill(0);q[a+z]=v*pow(y,b,p)%p;P[c]=add(P[c],q,p);}return P;}
function pseudorem(P,G,p,C,e){for(let c=C-1;c>=e;c--){let old=P[c];P=P.map(poly=>mul(poly,G[e],p));for(let i=0;i<=e;i++)P[c-e+i]=add(P[c-e+i],smul(mul(old,G[i],p),-1,p),p);assert(P[c].every(v=>!v),"elimination failed");}return P.slice(0,e);}
function evalGraph(G,x,t,p){let v=0;for(let i=G.length-1;i>=0;i--)v=mod(v*t+evalp(G[i],x,p),p);return v;}
function exactAux({p,d,A,C,E,J,y,G}){
 let k=(p-1)/d,e=G.length-1,M=Math.max(...G.map(z=>z.length-1)),cols=[],idx=[];
 for(let a=0;a<A;a++)for(let b=0;b<k;b++)for(let u=0;u<E;u++)for(let c=0;c<C;c++){
  idx.push([a,b,u,c]);let mon=new Map([[[a,b,u,c].join(','),1]]),col=[];
  for(let j=0;j<J;j++){let R=pseudorem(specialize(mon,p,y,C),G,p,C,e),width=A+E-1+j+C*M;
   for(let i=0;i<e;i++){assert((R[i]||[]).slice(width).every(v=>!v),"degree overflow");for(let n=0;n<width;n++)col.push(R[i]?.[n]||0);}mon=Dmon(mon,p,d);
  }cols.push(col);
 }
 let mat=Array.from({length:cols[0].length},(_,i)=>cols.map(col=>col[i])),{rank,null:lambda}=rankNull(mat,p,idx.length);
 assert(lambda,"no null vector");assert(mat.every(row=>mod(row.reduce((s,x,i)=>s+x*lambda[i],0),p)===0),"null vector failed");
 let L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))],Lp=[[1]];for(let c=1;c<C;c++)Lp.push(mul(Lp[c-1],L,p));
 let Psi=[0];
 for(let i=0;i<idx.length;i++)if(lambda[i]){let[a,b,u,c]=idx[i],shift=a+b*d+p*u;Psi=add(Psi,[...Array(shift).fill(0),...smul(Lp[c],lambda[i],p)],p);}
 assert(Psi.some(v=>v),"zero auxiliary");assert(Psi.length-1<=p*(E+C),"degree bound");
 let roots=0,checks=0;for(let x=2;x<p;x++)if(pow(x,d,p)===y&&evalp(G[e],x,p)!==0&&evalGraph(G,x,evalp(L,x,p),p)===0){
  roots++;let Q=Psi;for(let j=0;j<J;j++){assert(evalp(Q,x,p)===0,"derivative vanish failed");checks++;Q=Q.slice(1).map((v,i)=>v*(i+1)%p);}
 }
 coeffChecks+=checks;
 return {p,d,e,A,C,E,J,variables:idx.length,conditions:mat.length,rank,degree:Psi.length-1,roots,checks};
}
let results=[];
for(let spec of [{p:43,d:14,A:2,C:2,E:2,J:3,e:1},{p:61,d:15,A:3,C:3,E:3,J:4,e:2},{p:101,d:25,A:3,C:3,E:3,J:4,e:2}]){
 let {p,d,e}=spec,seen=new Set,L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 for(let x=2;x<p;x++){
  let y=pow(x,d,p);
  if(seen.has(y)) continue;
  seen.add(y);
  let t=evalp(L,x,p);
  let G=e===1?[[mod(-(1+x)*t-x,p),1],[1,1]]:[[mod(-(1+x)*t*t-x*t,p)],[0,1],[1,1]];
  results.push(exactAux({...spec,y,G}));
 }
 assert(seen.size===(p-1)/d,"missing cosets");
}
let digits=[];
for(let p of [7,19,43,101,1093,3511]){
 let P=BigInt(p),p2=P*P;
 function bpow(x,n,m){let y=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y;}
 let L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))],count=0,zeros=0;
 for(let x=1;x<p-1;x++){
  let xp=bpow(BigInt(x),P,p2),q=(bpow(1n+xp,P-1n,p2)-1n)/P%P;
  let f=mod(-evalp(L,p-x,p)*inv(x+1,p),p);
  assert(Number(q)===f,"Teichmuller quotient formula fail");count++;if(!f)zeros++;
 }
 digits.push({p,count,zeros});
}
let actual={p:1093,d:364};
{
 let {p,d}=actual,P=BigInt(p),p2=P*P;
 function bpow(x,n,m){let y=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y;}
 let lift=Array.from({length:d},(_,u)=>bpow(2n,BigInt(u),p2)),H=new Set(lift.map(String)),L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 assert(H.size===d&&bpow(2n,BigInt(d),p2)===1n,"actual order lift");
 let nonzero=0,zero=0,crossSquare=0;
 for(let u=0;u<d;u++) if(u!==d/2){
  let x=Number(lift[u]%P),c=1n+lift[u],q=(bpow(c,P-1n,p2)-1n)/P%P,f=mod(-evalp(L,p-x,p)*inv(x+1,p),p);
  assert(Number(q)===f,"actual owner companion formula");
  let hit=H.has(String((p2-c%p2)%p2)); if(hit)crossSquare++;
  if(f){nonzero++;assert(!hit,"cross-square hit despite nonzero digit");}else zero++;
 }
 Object.assign(actual,{nonzero,zero,crossSquare});
}
console.log(JSON.stringify({jets,blocks,coeffChecks,results,digits,actual},null,2));