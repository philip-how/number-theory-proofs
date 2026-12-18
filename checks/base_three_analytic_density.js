'use strict';
// Exact local ranks, low clearing, 2-adic credit and capacity extraction.

const gcd=(x,y)=>{x=x<0n?-x:x;y=y<0n?-y:y;while(y){[x,y]=[y,x%y]}return x};
const F=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0){n=-n;d=-d}const g=gcd(n,d);return [n/g,d/g]};
const A=(x,y)=>F(x[0]*y[1]+x[1]*y[0],x[1]*y[1]), M=(x,y)=>F(x[0]*y[0],x[1]*y[1]),
S=(x,y)=>A(x,F(-y[0],y[1])), D=(x,y)=>M(x,F(y[1],y[0])), Z=F(0),
C=(x,y)=>{const z=x[0]*y[1]-y[0]*x[1];return z>0n?1:z<0n?-1:0;}, num=x=>Number(x[0])/Number(x[1]);
const ev=(l,u)=>A(l[1],D(l[0],u)); const eff=(l,u)=>A(l[0],M(l[1],u));
const mod=(a,n)=>((a%n)+n)%n;
const sortuniq=L=>L.sort(C).filter((x,i,A)=>!i||C(x,A[i-1])!==0);

function rk(Mt){
 const n=Mt.length, m=Mt[0]?.length??0;
 const B=Mt.map(row=>{let d=1n;for(const x of row)d=d/gcd(d,x[1])*x[1];return row.map(x=>x[0]*(d/x[1]));});
 let R=0,p=1n;
 for(let j=0;j<m&&R<n;j++){
  let i=R;while(i<n&&!B[i][j])i++;
  if(i===n)continue;[B[i],B[R]]=[B[R],B[i]];
  const q=B[R][j];
  for(let k=R+1;k<n;k++){
   for(let l=j+1;l<m;l++){const h=q*B[k][l]-B[k][j]*B[R][l];if(h%p)throw Error('non-exact bareiss');B[k][l]=h/p;}
   B[k][j]=0n;
  }
  p=q;R++;
 }
 return R;
}
function L(a,s,k){let v=Z;for(let ell=1;C(F(ell,4),a)<0;ell+=2)if(ell%3===s)v=A(v,F(4**k,ell**k));
for(let ell=1;C(F(ell,2),a)<0;ell+=2)if((ell+s)%3!==0)v=S(v,F(2**k,ell**k));return v}
const mem=new Map();
function mat(u,y,s,alpha){
 const T0=D(F(1),u),T1=D(alpha,u),x=[];
 for(let m=0;C(A(F(m),y),T0)<0;m++)x.push([m,1,A(F(m),y),mod(m+s,3)]);
 for(let m=1;C(S(F(m),y),T0)<0;m++)x.push([m,-1,S(F(m),y),mod(m-s,3)]);
 const A0=x.filter(a=>a[3]===0||C(a[2],T1)<0);
 const key=(C(y,F(1,4))<0?"L":"H")+JSON.stringify(A0.map(a=>[a[0],a[1],a[3]]));
 if(mem.has(key))return mem.get(key);
 for(let a of A0){a.push(L(a[2],a[3],1),L(a[2],a[3],2))}
 const R=A0.filter(a=>a[3]!==2),Cc=A0.filter(a=>a[3]!==1);
 const B=R.map(a=>Cc.map(b=>a===b?a[5]:D(S(b[4],a[4]),F(a[0]-a[1]*b[1]*b[0]))));
 const rank=rk(B);
 // Only use cheaper clearers on tiny blocks; elsewhere rank estimate works.
 let cost=R.length+Cc.length;
 if(R.length<=5){
  const lo=x=>x[4][0]?1:0, E=[];
  function rec(i,c){
   if(c>=cost)return;
   if(i<R.length){for(let z=lo(R[i]);z<=2;z++){E[i]=z;rec(i+1,c+z)}}
   else {
    for(let j=0;j<Cc.length;j++){
     let z=lo(Cc[j]);for(let i=0;i<R.length;i++){
      const v=B[i][j][0]?2:R[i]===Cc[j]?0:1;z=Math.max(z,v-E[i])
     }c+=z;
    }
    cost=Math.min(cost,c)
   }
  }rec(0,0)
 }
 const ans=[rank,cost];mem.set(key,ans);return ans;
}
function area(l,a,b){return M(S(b,a),eff(l,D(A(a,b),F(2))))}
function minarea(f,g,a,b){
 const dl=[S(f[0],g[0]),S(f[1],g[1])], l=C(eff(dl,a),Z),r=C(eff(dl,b),Z);
 if(l>=0&&r>=0)return area(g,a,b);if(l<=0&&r<=0)return area(f,a,b);
 const c=D(F(-dl[0][0],dl[0][1]),dl[1]);return l<0?A(area(f,a,c),area(g,c,b)):A(area(g,a,c),area(f,c,b));
}
function integrate(alpha,U){
 const Ls=[[Z,Z],[Z,F(1,4)],[Z,F(1,2)]];
 for(let n=0; n<=Math.ceil(1/num(U))+2;n++)for(const a of [F(1),alpha]){
   Ls.push([a,F(-n)],[F(-a[0],a[1]),F(n)])
 }
 const br=[U,F(1)];
 for(let i=0;i<Ls.length;i++)for(let j=i+1;j<Ls.length;j++){
   const v=S(Ls[i][1],Ls[j][1]);if(v[0]===0n)continue;
   const u=D(S(Ls[j][0],Ls[i][0]),v);
   if(C(u,U)>0&&C(u,F(1))<0)br.push(u);
 }
 const B=sortuniq(br);let area_tot=Z;
 const m=D(A(F(1),alpha),F(3));
 for(let i=1;i<B.length;i++){
  const a=B[i-1], b=B[i], u=D(A(a,b),F(2));
  const cut=Ls.filter(e=>C(ev(e,u),Z)>=0&&C(ev(e,u),F(1,2))<=0).sort((f,g)=>C(ev(f,u),ev(g,u)));
  let rg=[m,Z], gc=[Z,Z];
  for(let j=1;j<cut.length;j++){
    const L=cut[j-1], R=cut[j], lo=ev(L,u), hi=ev(R,u);if(C(lo,hi)===0)continue;
    const X=[D(S(R[0],L[0]),F(3)),D(S(R[1],L[1]),F(3))];
    let p=0,q=0;
    for(let s=0;s<3;s++){const v=mat(u,D(A(lo,hi),F(2)),s,alpha);p+=v[0];q+=v[1]}
    for(let k=0;k<2;k++){rg[k]=A(rg[k],M(F(p),X[k]));gc[k]=A(gc[k],M(F(q),X[k]));}
  }
  area_tot=A(area_tot,minarea(rg,gc,a,b));
 }
 return {area_tot,breaks:B.length,types:mem.size}
}

const alpha=F(18,25), cutoff=F(1,32), m=F(43,75), U=F(172,25);
function w(u){
 if(C(u,F(1))<0||C(u,U)>=0)return Z;
 if(C(u,F(4,3))<0)return S(D(u,F(2)),F(1,3));
 if(C(u,F(43,25))<0)return D(u,F(4));
 return S(m,D(u,F(12)));
}
const ds=[[100,103],[50,51],[39,10],[4,1],[5,1],[16,1],[17,1],[20,1],[72,1],[80,1],[88,1],[96,1],[320,1],[384,1],[1024,1]].map(x=>F(...x));
const av=[69493,167195,34533,139869,65778,78377,26919,139931,39037,179622,16987,1490,156050,44972,129482].map(n=>F(n,100000));
const v=u=>ds.reduce((s,d,i)=>A(s,M(av[i],w(M(d,u)))),Z);
const B=sortuniq([Z,U,...ds.flatMap(d=>[F(1),F(4,3),F(43,25),U].map(q=>D(q,d)))]);
let pen=Z, spill=Z;
for(let i=1;i<B.length;i++){
 const l=B[i-1],r=B[i],mi=D(A(l,r),F(2)),f=v(mi),q=v(D(A(l,mi),F(2))),len=S(r,l);
 if(C(l,U)>=0){spill=A(spill,M(len,f));continue;}
 const [lo,hi]=[S(S(M(F(2),q),f),F(1)),S(S(M(F(3),f),M(F(2),q)),F(1))].sort(C);
 if(lo[0]>=0n)pen=A(pen,M(len,D(A(lo,hi),F(2))));
 else if(hi[0]>0n)pen=A(pen,M(len,D(M(hi,hi),M(F(2),S(hi,lo)))));
}
const wKnots=[F(1),F(4,3),F(43,25),U];
const wMass=wKnots.slice(1).reduce((a,u,i)=>A(a,M(S(u,wKnots[i]),w(D(A(u,wKnots[i]),F(2))))),Z);
// Rh+Rha+2Ch+C2 and the low-r pole contribution.
const hc=A(A(M(F(2,3),M(S(alpha,F(1,2)),S(alpha,F(1,2)))),D(M(alpha,alpha),F(3))),F(5,36));
const {area_tot:areaLow,breaks,types}=integrate(alpha,cutoff);

const plain=S(S(S(wMass,hc),M(M(F(2),m),cutoff)),areaLow);
const N=[1,2,2];for(let i=3;i<=12;i++)N[i]=2**(i-3)+N[i-2];
const credit2=M(N.slice(1).reduce((a,k)=>A(a,F(1,k)),F(2)),F(49,5625));
let log2lo=Z;for(let j=0;j<20;j++)log2lo=A(log2lo,F(2n,BigInt(2*j+1)*3n**BigInt(2*j+1)));
const delta=A(plain,M(credit2,log2lo));
const objective=D(S(S(M(delta,av.reduce((z,a,i)=>A(z,D(a,ds[i])),Z)),pen),spill),U);
if(C(areaLow,F(1738030630192048053580141322467n,1897981109645361235631136000000n))!==0||breaks!==270||types!==352)throw Error('low-prime certificate mismatch');
if(C(delta,F(6832914,10**8))<=0||C(objective,F(30867,10**6))<=0)throw Error('lower bound not certified');
console.log(JSON.stringify({breaks,types,areaLow:num(areaLow),highNullity:num(wMass),highClearers:num(hc),credit2:num(credit2),delta:num(delta),densityBound:num(objective),penalty:num(pen),spill:num(spill)}));
