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
let jetChecks=0,blockChecks=0,auxChecks=0,rootChecks=0,derivativeChecks=0;
for(let p of [5,7,11,13,17,19,23,31,43,61,101]){
 let L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 for(let d=1;d<p;d++)if((p-1)%d===0){
  let k=(p-1)/d;
  // Build the actual second-coset powers, without using formal log change.
  let oneMinus=[1,p-1],W=[1];for(let j=0;j<d;j++)W=mul(W,oneMinus,p,p-1);
  for(let A=1;A<=Math.min(d,4);A++)for(let B2=1;B2<=Math.min(k,4);B2++)for(let C=1;C<=Math.min(4,Math.floor(d/(A*B2)));C++){
   let n=A*B2*C,lp=[1],cols=[];
   for(let c=0;c<C;c++){let wp=[1];for(let b=0;b<B2;b++){let f=mul(lp,wp,p,p-1);for(let a=0;a<A;a++)cols.push(f.slice());wp=mul(wp,W,p,p-1);}lp=mul(lp,L,p,p-1);}
   let shifts=[];for(let c=0;c<C;c++)for(let b=0;b<B2;b++)for(let a=0;a<A;a++)shifts.push(a);
   let matrix=Array.from({length:n},(_,i)=>cols.map((z,j)=>z[i-shifts[j]]||0));
   assert(rankNull(matrix,p,n).rank===n,"double coset jet rank");
   jetChecks++;
   let full=Array.from({length:p-1},(_,i)=>Array.from({length:k*n},(_,j)=>cols[j%n][i-shifts[j%n]-d*Math.floor(j/n)]||0));
   assert(rankNull(full,p,k*n).rank===k*n,"double coset spaced block rank");
   blockChecks++;
  }
 }
}
function Dmon(mon,p,d){
 let out=new Map();function put(a,b,w,z,c,v){if(v===0)return;let key=[a,b,w,z,c].join(',');out.set(key,mod((out.get(key)||0)+v,p));}
 for(let [key,v] of mon){let [a,b,w,z,c]=key.split(',').map(Number);
 put(a,b,w,z,c,v*(a+d*b));put(a+1,b,w,z,c,-v*(a+d*b+d*w));if(c){put(a+1,b,w,z,c-1,v*c);put(a,b,w,z+1,c-1,-v*c);}
 }return out;
}
function specialize(mon,p,y,w,C){let P=Array.from({length:C},()=>[0]);for(let [key,v] of mon){let [a,b,c2,z,c]=key.split(',').map(Number);let q=Array(a+z+1).fill(0);q[a+z]=v*pow(y,b,p)%p*pow(w,c2,p)%p;P[c]=add(P[c],q,p);}return P;}
function pseudorem(P,G,p,C,e){for(let c=C-1;c>=e;c--){let old=P[c];P=P.map(poly=>mul(poly,G[e],p));for(let i=0;i<=e;i++)P[c-e+i]=add(P[c-e+i],smul(mul(old,G[i],p),-1,p),p);assert(P[c].every(v=>!v),"elimination failed");}return P.slice(0,e);}
function evalGraph(G,x,t,p){let v=0;for(let i=G.length-1;i>=0;i--)v=mod(v*t+evalp(G[i],x,p),p);return v;}
function exactAux({p,d,A,B1,B2,C,E,J,y,w,G}){
 let k=(p-1)/d,e=G?G.length-1:1,M=G?Math.max(...G.map(z=>z.length-1)):0,cols=[],idx=[];
 assert(A*B2*C<=d&&B1<=k&&B2<=k,"illegal parameters");
 for(let a=0;a<A;a++)for(let b=0;b<B1;b++)for(let w2=0;w2<B2;w2++)for(let u=0;u<E;u++)for(let c=0;c<C;c++){
  idx.push([a,b,w2,u,c]);let mon=new Map([[[a,b,w2,u,c].join(','),1]]),col=[];
  for(let j=0;j<J;j++){let P=specialize(mon,p,y,w,C),R=G?pseudorem(P,G,p,C,e):P,width=A+E-1+j+C*M;
   for(let i=0;i<e;i++){assert((R[i]||[]).slice(width).every(v=>!v),"degree overflow");for(let n=0;n<width;n++)col.push(R[i]?.[n]||0);}mon=Dmon(mon,p,d);
  }cols.push(col);
 }
 let mat=Array.from({length:cols[0].length},(_,i)=>cols.map(col=>col[i])),{rank,null:lambda}=rankNull(mat,p,idx.length);
 assert(lambda,"no null vector");assert(mat.every(row=>mod(row.reduce((s,x,i)=>s+x*lambda[i],0),p)===0),"null vector failed");
 let L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))],Lp=[[1]],Wp=[[1]],W=[1];
 for(let c=1;c<C;c++)Lp.push(mul(Lp[c-1],L,p));for(let j=0;j<d;j++)W=mul(W,[1,p-1],p);for(let b=1;b<B2;b++)Wp.push(mul(Wp[b-1],W,p));
 let Psi=[0];
 for(let i=0;i<idx.length;i++)if(lambda[i]){let[a,b,b2,u,c]=idx[i],shift=a+b*d+p*u;Psi=add(Psi,[...Array(shift).fill(0),...smul(mul(Lp[c],Wp[b2],p),lambda[i],p)],p);}
 assert(Psi.some(v=>v),"zero auxiliary");assert(Psi.length-1<=(A-1)+(B1+B2-2)*d+p*(E-1)+(p-1)*(C-1),"degree bound");
 let roots=0,checks=0;for(let x=2;x<p;x++)if(pow(x,d,p)===y&&pow(1+p-x,d,p)===w&&(!G||(evalp(G[e],x,p)!==0&&evalGraph(G,x,evalp(L,x,p),p)===0))){
  roots++;let Q=Psi;for(let j=0;j<J;j++){assert(evalp(Q,x,p)===0,"derivative vanish failed");checks++;Q=Q.slice(1).map((v,i)=>v*(i+1)%p);}
 }
 auxChecks++;rootChecks+=roots;derivativeChecks+=checks;
 return {p,d,e,A,B1,B2,C,E,J,variables:idx.length,conditions:mat.length,rank,degree:Psi.length-1,roots,checks};
}
let results=[];
for(let spec of [{p:43,d:14,A:6,B1:2,B2:2,C:1,E:1,J:2,e:0},{p:61,d:15,A:3,B1:2,B2:2,C:2,E:3,J:4,e:1},{p:101,d:50,A:5,B1:2,B2:2,C:3,E:3,J:4,e:2}]){
 let {p,d,e}=spec,seen=new Set,L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 for(let x=2;x<p;x++){
  let y=pow(x,d,p),w=pow(1+p-x,d,p),key=[y,w].join(',');
  if(seen.has(key)) continue;
  seen.add(key);let t=evalp(L,x,p),G=e===0?null:e===1?[[mod(-(1+x)*t-x,p),1],[1,1]]:[[mod(-(1+x)*t*t-x*t,p)],[0,1],[1,1]];
  results.push(exactAux({...spec,y,w,G}));
 }
}
let actual=[];
for(let rec of [{p:1093,d:364},{p:3511,d:1755}]){
 let {p,d}=rec,P=BigInt(p),p2=P*P;
 function bpow(x,n,m){let y=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y;}
 let lift=Array.from({length:d},(_,u)=>bpow(2n,BigInt(u),p2)),H=new Set(lift.map(String)),H1=new Set(lift.map(t=>String(t%P))),L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 let hits=[],contacts=0,distinctCarries=new Set,contactCarries=new Map,liftByMod=new Map(lift.map((z,i)=>[String(z%P),i]));
 for(let u=0;u<d;u++){
  let x=Number((P-lift[u]%P)%P),c=1n+lift[u],hit=H.has(String((p2-c%p2)%p2));
  let condition=H1.has(String(mod(-x,p)===0?0:(-x+p)%p))&&H1.has(String(mod(x-1,p)))&&evalp(L,x,p)===0;
  assert(hit===condition,"actual double-coset equivalence failed");
  if(hit)hits.push(u);
  let m=liftByMod.get(String(mod(x-1,p)));if(m!==undefined){let carry=Number((1n+lift[u]+lift[m])/P%P);assert((1n+lift[u]+lift[m])%P===0n&&carry===evalp(L,x,p),"actual carry sign mismatch");contacts++;distinctCarries.add(carry);contactCarries.set(carry,(contactCarries.get(carry)||0)+1);}

 }
 actual.push({...rec,hits,contacts,distinctCarries:distinctCarries.size,zeroCarries:contactCarries.get(0)||0,maxCarryFiber:Math.max(...contactCarries.values())});
}
let coefficientContacts=0,coefficientSquares=0,coefficientTriples=0;
for(let [p,d] of [[1093,364],[3511,1755]]){
 let P=BigInt(p),p2=P*P;
 function bpow(x,n,m){x=((x%m)+m)%m;let y=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y;}
 let lift=Array.from({length:d},(_,u)=>bpow(2n,BigInt(u),p2)),L=[0,...Array.from({length:p-1},(_,i)=>inv(i+1,p))];
 let qp=z=>Number((bpow(BigInt(z),P-1n,p2)-1n)/P%P);
 for(let [a,b,c] of [[1,1,1],[5,3,7],[-1,2,5],[p+1,p-1,2],[(p+2)*3,-p-4,11]]){
  let qa=qp(a),qb=qp(b),qc=qp(c),im=inv(a,p),mBy=new Map(lift.map((z,i)=>[String(mod(c*Number(z%P),p)),i]));
  for(let u=0;u<d;u++){let m=mBy.get(String(mod(-a-b*Number(lift[u]%P),p)));if(m===undefined)continue;
   let numerator=BigInt(a)+BigInt(b)*lift[u]+BigInt(c)*lift[m];assert(numerator%P===0n,"coefficient contact");
   let carry=mod(Number(numerator/P%P)*im,p),x=mod(-b*Number(lift[u]%P)*im,p),want=mod(evalp(L,x,p)-qa+x*qb+(1-x)*qc,p);
   assert(carry===want,"coefficient first carry");
   coefficientContacts++;if(!carry)coefficientSquares++;
  }coefficientTriples++;
 }
}
let cosetCountChecks=0;
for(let p=3;p<102;p+=2){if(Array.from({length:Math.floor(Math.sqrt(p))-1},(_,j)=>j+2).some(j=>p%j===0))continue;
 for(let d=1;d<p;d++)if((p-1)%d===0){
  let k=(p-1)/d,labels=[...new Set(Array.from({length:p-1},(_,j)=>pow(j+1,d,p)))],count=new Map();
  for(let x=2;x<p;x++){let key=pow(x,d,p)+","+pow(1+p-x,d,p);count.set(key,(count.get(key)||0)+1);}
  for(let a of labels)for(let b of labels){let n=count.get(a+","+b)||0;assert((k*k*n-(p-2))**2<=p*k**4,"Jacobi bound");cosetCountChecks++;}
 }
}
console.log(JSON.stringify({jetChecks,blockChecks,auxChecks,rootChecks,derivativeChecks,results,actual,cosetCountChecks,coefficientTriples,coefficientContacts,coefficientSquares},null,2));