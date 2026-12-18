// Exact rational certificate. Run: node code/wieferich-fourth-digit-scan.js
// See proofs/non-wieferich-density-general-fourth-digit.md for the arithmetic.

const g=(a,b)=>b?g(b,a%b):(a<0n?-a:a);
const F=(a,b=1)=>{a=BigInt(a);b=BigInt(b);const d=g(a,b)*(b<0n?-1n:1n);return[a/d,b/d]};
const add=(a,b)=>F(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]);const sm=a=>a[0].toString()+"/"+a[1].toString();

const cmp=(a,b)=>{const d=a[0]*b[1]-b[0]*a[1];return d<0n?-1:d>0n?1:0};
const abs=a=>a[0]<0n?neg(a):a;
const cv=a=>Number(a[0])/Number(a[1]);
const l=(a,b)=>[a,b],ev=(l,t)=>add(l[0],mul(l[1],t)),lc=(a,c)=>l(mul(a[0],c),mul(a[1],c)),la=(a,b)=>l(add(a[0],b[0]),add(a[1],b[1])),ls=(a,b)=>l(sub(a[0],b[0]),sub(a[1],b[1]));
const zil=l(F(0),F(0)),lt=l(F(0),F(1,2));
function root(a,b){const q=ls(a,b);return q[1][0]?div(neg(q[0]),q[1]):null;}
function lines(alpha,lo,hi){
 const L=[zil,l(F(0),F(1,3)),lt],K=Math.ceil(1/cv(lo))+1;
 for(const b of [F(1),alpha])for(let j=1;j<=K;j++)for(const eps of [-1,1]){
 const A=l(mul(b,F(eps)),F(-eps*j));
 const vl=ev(A,lo),vh=ev(A,hi);
 if(cmp(vl,F(0))<=0&&cmp(vh,F(0))<=0) continue;
 if(cmp(vl,ev(lt,lo))>=0&&cmp(vh,ev(lt,hi))>=0) continue;
 L.push(A);
 }
 return L;
}

const P=1000003;
const ff=x=>((x%P)+P)%P;
function invmod(a){a=ff(a);if(!a)throw Error('not unit');let r=1,d=P-2;while(d){if(d%2)r=ff(r*a);d=Math.floor(d/2);a=ff(a*a);}return r;}
function rr(A,n){A=A.map(r=>r.slice());let i=0, piv=[];for(let j=0;j<n;j++){let q=i;while(q<A.length&&!A[q][j])q++;if(q===A.length)continue;
[A[i],A[q]]=[A[q],A[i]];let d=invmod(A[i][j]);for(let l=j;l<n;l++)A[i][l]=ff(A[i][l]*d);
for(let r=0;r<A.length;r++)if(r!==i&&A[r][j]){let w=A[r][j];for(let l=j;l<n;l++)A[r][l]=ff(A[r][l]-w*A[i][l]);}
piv.push(j);i++;}
return [A,piv];}
function prof(ks,t,b){let uv=ks.map(k=>{
 const h=abs(add(F(k),t)),pa=(k+b)%2===0?0:1;let U=0,V=0;
 for(let v=1;cmp(F(v,2),h)<0;v+=2){const a=ff(2*invmod(v));U=ff(U+a);V=ff(V+a*a);}
 for(let v=1;cmp(F(v,3),h)<0;v++)if(v%3&&v%2!==pa){const a=ff(3*invmod(v));U=ff(U-a);V=ff(V-a*a);}
 return [U,V];
 });
 const flag=ks.every(k=>ks.includes(-k))&&(b===1||cmp(t,F(1,3))<0),key=[flag,ks,uv.flat()].toString();
 const D=ks.map((k,i)=>ks.map((l,j)=>i===j?ff((k<0?1:-1)*uv[i][1]):ff((uv[i][0]-uv[j][0])*invmod(k-l))));
 const n=D.length,[R,piv]=rr(D,n), nu=n-piv.length;
 let w=null;if(nu===1){w=Array(n).fill(0);const j=w.findIndex((_,j)=>!piv.includes(j));w[j]=1;for(let i=0;i<piv.length;i++)w[piv[i]]=ff(-R[i][j]);}
 return {flag,key,D,n,nu,w,uv,ks};
}
function compute(lo,hi){
 const alpha=F(7,8),L=lines(alpha,lo,hi), Umap=new Map([[sm(lo),lo],[sm(hi),hi]]);const K=Math.ceil(1/cv(lo))+1;
 for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++){let t=root(L[i],L[j]);if(t&&cmp(t,lo)>0&&cmp(t,hi)<0&&cmp(ev(L[i],t),F(0))>=0&&cmp(ev(L[i],t),ev(lt,t))<=0)Umap.set(sm(t),t);}
 const U=[...Umap.values()].sort(cmp);
 const dot=(a,b)=>ff(a.reduce((s,v,i)=>s+v*b[i],0));let area=F(0),pieces=[], bad=[];
 for(let i=0;i<U.length-1;i++){
  let x=U[i],y=U[i+1],mid=mul(add(x,y),F(1,2));
  const strips=L.filter(a=>cmp(ev(a,mid),F(0))>=0&&cmp(ev(a,mid),ev(lt,mid))<=0).sort((a,b)=>cmp(ev(a,mid),ev(b,mid)));
  let profs=[];
  for(let j=0;j<strips.length-1;j++){
   let width=lc(ls(strips[j+1],strips[j]),F(1,2));if(!ev(width,mid)[0])continue;const z=mul(ev(la(strips[j],strips[j+1]),mid),F(1,2)),t=div(z,mid);
   for(let b=0;b<2;b++){
    let ks=[];for(let k=-K;k<=K;k++)if(cmp(abs(add(z,mul(F(k),mid))),((k+b)%2===0)?F(1):alpha)<=0)ks.push(k);
    let D=prof(ks,t,b);profs.push({b,t,width,D});
   }
  }
  let D=profs.find(k=>k.b===1)?.D;if(!D?.flag||D.nu!==1||D.w[D.ks.indexOf(0)]===0||profs.some(z=>z.b===1&&z.D.key!==D.key)){bad.push([sm(x),sm(y),'odd invalid']);continue;}
  const A=ff(D.w.reduce((s,e)=>s+e,0)),B=dot(D.w,D.uv.map(([u])=>u));if(!A){bad.push([sm(x),sm(y),'A=0']);continue;}
  let save=zil,why=null;const invR=D.ks.map(j=>invmod(ff(j*2-1))*2);if(!dot(invR,D.w)){bad.push([sm(x),sm(y),'rank-one dot']);continue;}
  for(const z of profs){const J=z.D;if(z.b)continue;const c=J.uv.map(([u])=>ff(B-A*u)), shifted=cmp(z.t,F(1,3))>0&&String(J.ks)===String(D.ks.map(j=>j-1));
   if(shifted){if(J.nu){why='shifted determinant';break;}save=la(save,z.width);continue;}
   if(J.flag){if(J.nu!==1||!dot(J.w,c)){why='complete even charge';break;}continue;}
   if(J.nu){why='incomplete even singular';break;}
   const [M]=rr(J.D.map((l,i)=>l.concat([c[i]])),J.n+1),q=dot(c,M.map(row=>row[J.n]));const raw=cmp(z.t,F(1,3))>0?ff(A*A):0;
   if(q===raw){why='unexplained cancellation';break;}
  }
  if(why){bad.push([sm(x),sm(y),why]);continue;}
  if(!ev(save,mid)[0])continue;
  const a=mul(ev(save,mid),sub(y,x));area=add(area,a);pieces.push([sm(x),sm(y),sm(a),D.n]);
 }
 return {exact:sm(area),dec:cv(area),pieces,bad};
}

for(let q=2;q*q<=P;q++)if(P%q===0)throw Error("auxiliary modulus not prime");
const radii=[1,3,5,7,9,11,13];
const alpha=F(7,8);
function band(r){
 const mx=(x,y)=>cmp(x,y)>0?x:y, mn=(x,y)=>cmp(x,y)<0?x:y;
 return [div(F(1),mn(F(2*r+3,2),div(F(2*r+1,2),alpha))),div(F(1),mx(F(2*r+1,2),div(F(2*r-1,2),alpha)))];
}
const bands=radii.map(r=>band(r));
const expected=["1/768","101/197120","191/765952","4/29325","3611/73661952","331/22732800","1/556800"];
const answers=bands.map(([lo,hi],i)=>({r:radii[i],lo:sm(lo),hi:sm(hi),...compute(lo,hi)}));
if(answers.some((o,i)=>o.bad.length||o.exact!==expected[i]))throw Error(JSON.stringify(answers));
// The formerly published third bound already integrated precisely the area high.
// The entire full area is new at four digits, and its low portion is also new at three.
const high=F(263583,123318272);
const full=expected.reduce((a,z)=>add(a,F(...z.split("/"))),F(0));
const low=sub(full,high);
if(sm(low)!=="4052629579/31615709798400") throw Error("wrong below-1/8 area");
const added=add(full,low), coeff=F(10991740069,49207500000);
const previous=F("11364774058204219536474950915987821","33902150444264510100000000000000000");
const density=add(previous,mul(added,coeff));
const harmonic=add(F("2250696065177129","4750650000000000"),div(added,mul(F(225,256),sub(F(50,11),F(2,35)))));
if(sm(density)!=="28020017614453840302576347514640036861/83453134684772762009100000000000000000")throw Error("wrong density");
console.log(JSON.stringify({bands:answers.map(({r,lo,hi,exact,pieces})=>({r,lo,hi,area:exact,cells:pieces.length})),full:sm(full),low:sm(low),added:sm(added),density:sm(density),decimal:cv(density),harmonic:sm(harmonic),harmonicDecimal:cv(harmonic)},null,2));
