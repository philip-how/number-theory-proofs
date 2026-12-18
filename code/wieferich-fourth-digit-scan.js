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
function rref(A,n){A=A.map(row=>row.slice());let k=0,piv=[];
 for(let j=0;j<n;j++){
 let i=k;while(i<A.length&&!A[i][j][0])i++;
 if(i===A.length)continue;
 [A[i],A[k]]=[A[k],A[i]];const d=A[k][j];for(let z=j;z<n;z++)A[k][z]=div(A[k][z],d);
 for(let z=0;z<A.length;z++)if(z!==k&&A[z][j][0]){
 const c=A[z][j];for(let l=j;l<n;l++)A[z][l]=sub(A[z][l],mul(c,A[k][l]));}
 piv.push(j);k++;
 }
 return [A,piv];
}
function kernel(A,n){
 const [D,piv]=rref(A,n);
 let out=[];for(let j=0;j<n;j++)if(!piv.includes(j)){
 let w=Array(n).fill(F(0));w[j]=F(1);for(let i=0;i<piv.length;i++)w[piv[i]]=neg(D[i][j]);out.push(w);}
 return out;
}
const bankCache=new Map(), ccache=new Map();
function form(ks,t,b){
 const uv=ks.map(k=>{
 const h=abs(add(F(k),t)),pa=(k+b)%2===0?0:1;
 let U=F(0),V=F(0);
 for(let v=1;cmp(F(v,2),h)<0;v+=2){const a=F(2,v);U=add(U,a);V=add(V,mul(a,a));}
 for(let v=1;cmp(F(v,3),h)<0;v++)if(v%3&&v%2!==pa){const a=F(3,v);U=sub(U,a);V=sub(V,mul(a,a));}
 return [U,V]
 });
 const flag=ks.every(k=>ks.includes(-k))&&(b===1||cmp(t,F(1,3))<0);
 const key=[flag,ks,uv.flat().map(sm)].toString();if(bankCache.has(key))return bankCache.get(key);
 const D=ks.map((k,i)=>ks.map((l,j)=>i===j?mul(F(k<0?1:-1),uv[i][1]):div(sub(uv[i][0],uv[j][0]),F(k-l))));
 const ker=kernel(D,ks.length),n=ks.length,nu=ker.length;
 let a=F(0),b0=F(0),good=false;
 if(flag&&nu===1&&ker[0].every((w,i)=>cmp(w,ker[0][ks.indexOf(-ks[i])])===0)){
   good=true;for(let i=0;i<n;i++){a=add(a,ker[0][i]);b0=add(b0,mul(ker[0][i],uv[i][0]));}
 }
 const v={key,flag,D,n,nu,a,b0,good,uv,ks};bankCache.set(key,v);return v;
}
function cor(form,A,B){
 if(form.flag)return F(0);
 if(form.nu)return null;
 const key=[form.key,sm(A),sm(B)].toString();if(ccache.has(key))return ccache.get(key);
 const C=form.uv.map(([u])=>sub(B,mul(A,u)));
 const [DD]=rref(form.D.map((r,i)=>r.concat([C[i]])),form.n+1);
 const v=C.reduce((a,c,i)=>add(a,mul(c,DD[i][form.n])),F(0));
 ccache.set(key,v);return v;
}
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
function integ(alpha,lo=F(1,8),hi=F(1)){
 const L=lines(alpha,lo,hi), map=new Map([[sm(lo),lo],[sm(hi),hi]]);const K=Math.ceil(1/cv(lo))+1;
 for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++){
  const t=root(L[i],L[j]);if(t&&cmp(t,lo)>0&&cmp(t,hi)<0&&cmp(ev(L[i],t),F(0))>=0&&cmp(ev(L[i],t),ev(lt,t))<=0)map.set(sm(t),t);
 }
 const U=[...map.values()].sort(cmp);let save=F(0),pieces=[];
 for(let i=0;i<U.length-1;i++){
 const u0=U[i],u1=U[i+1],mid=mul(add(u0,u1),F(1,2));
 const strips=L.filter(a=>cmp(ev(a,mid),F(0))>=0&&cmp(ev(a,mid),ev(lt,mid))<=0).sort((a,b)=>cmp(ev(a,mid),ev(b,mid)));
 let nu=zil,comp=[zil,zil],all=[],banks=new Map();
 for(let j=0;j<strips.length-1;j++){
 const width=lc(ls(strips[j+1],strips[j]),F(1,2)),z=mul(ev(la(strips[j],strips[j+1]),mid),F(1,2));
 if(!ev(width,mid)[0])continue;
 const t=div(z,mid);
 for(let b=0;b<2;b++){
 const ks=[];for(let k=-K;k<=K;k++)if(cmp(abs(add(z,mul(F(k),mid))),((k+b)%2===0)?F(1):alpha)<=0)ks.push(k);
 if(!ks.length)continue;
 const D=form(ks,t,b);nu=la(nu,lc(width,F(D.nu)));
 if(D.flag)comp[b]=la(comp[b],width);
 if(b===1&&D.good&&D.a[0])banks.set(D.key,{D,S:la(banks.get(D.key)?.S??zil,width)});
 all.push({b,t,width,D});
 }
 }
 const basis=[lc(comp[0],F(2)),lc(comp[1],F(2))],extra=[nu,...basis];
 for(const {D,S} of banks.values()){
   let R=zil,Asq=mul(D.a,D.a);
   for(const z of all){
    const raw=z.b===0&&cmp(z.t,F(1,3))>0?Asq:F(0);
    const v=cor(z.D,D.a,D.b0);
    if(v===null||cmp(v,raw)) R=la(R,z.width);
   }
   extra.push(ls(ls(lc(S,F(4)),nu),R));
 }
 const cc=new Map([[sm(u0),u0],[sm(u1),u1]]);
 for(let j=0;j<extra.length;j++)for(let k=j+1;k<extra.length;k++){const p=root(extra[j],extra[k]);if(p&&cmp(p,u0)>0&&cmp(p,u1)<0)cc.set(sm(p),p);}
 const rr=[...cc.values()].sort(cmp);
 for(let j=0;j<rr.length-1;j++){
 const x=rr[j],y=rr[j+1],t=mul(add(x,y),F(1,2));
 const mx=ls(extra.reduce((a,b)=>cmp(ev(a,t),ev(b,t))>0?a:b),cmp(ev(basis[0],t),ev(basis[1],t))>0?basis[0]:basis[1]);
 const gain=mul(ev(mx,t),sub(y,x));
 if(gain[0]){pieces.push([sm(x),sm(y),sm(gain)]);save=add(save,gain);}
 }
 }
return {save:sm(save),a:cv(save),cells:U.length-1,pieces,cache:bankCache.size}
}


function integ4(alpha,lo=F(1,8),hi=F(1)){
 const L=lines(alpha,lo,hi), map=new Map([[sm(lo),lo],[sm(hi),hi]]);const K=Math.ceil(1/cv(lo))+1;
 for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++){
  const t=root(L[i],L[j]);if(t&&cmp(t,lo)>0&&cmp(t,hi)<0&&cmp(ev(L[i],t),F(0))>=0&&cmp(ev(L[i],t),ev(lt,t))<=0)map.set(sm(t),t);
 }
 const U=[...map.values()].sort(cmp);let area=F(0),pieces=[];
 const dot=(u,v)=>u.reduce((s,e,i)=>add(s,mul(e,v[i])),F(0));
 const h=d=>d.ks.map(x=>F(Math.abs(x)%2));
 const G0=(d)=>d.ks.map((k,i)=>d.ks.map((l,j)=>i===j?F(0):div(sub(h(d)[i],h(d)[j]),F(k-l))));
 for(let i=0;i<U.length-1;i++){
  const u0=U[i],u1=U[i+1],mid=mul(add(u0,u1),F(1,2));
  const strips=L.filter(a=>cmp(ev(a,mid),F(0))>=0&&cmp(ev(a,mid),ev(lt,mid))<=0).sort((a,b)=>cmp(ev(a,mid),ev(b,mid)));
  let nu=zil,profiles=[];
  for(let j=0;j<strips.length-1;j++){
   const width=lc(ls(strips[j+1],strips[j]),F(1,2)),z=mul(ev(la(strips[j],strips[j+1]),mid),F(1,2));
   if(!ev(width,mid)[0])continue;
   const t=div(z,mid);
   for(let b=0;b<2;b++){
    const ks=[];for(let k=-K;k<=K;k++)if(cmp(abs(add(z,mul(F(k),mid))),((k+b)%2===0)?F(1):alpha)<=0)ks.push(k);
    if(!ks.length)continue;
    const D=form(ks,t,b);nu=la(nu,lc(width,F(D.nu)));
    profiles.push({b,t,width,D});
   }
  }
  const D=profiles.find(k=>k.b===1)?.D;
  if(!D?.good||!D.a[0]||profiles.some(z=>z.b===1&&z.D.key!==D.key))continue;
  const A=D.a,B=D.b0,w=kernel(D.D,D.n)[0],cs=(d)=>d.uv.map(([u])=>sub(B,mul(A,u)));
  const Go=G0(D),V=Go.map(r=>dot(r,w)),idx=D.ks.indexOf(0);if(!w[idx][0])continue;
  const subm=D.D.filter((_,i)=>i!==idx).map((r,i)=>r.filter((_,j)=>j!==idx).concat([V[i<idx?i:i+1]]));
  const [E0]=rref(subm,subm.length+1),e=E0.map(r=>r[subm.length]);e.splice(idx,0,F(0));
  const hW=dot(h(D),w),ae=e.reduce(add,F(0)),be=dot(D.uv.map(([u])=>u),e),kd=dot(cs(D),w.map((w,i)=>mul(F(D.ks[i]**2),w)));
  let s=zil,R=zil;let ok=true;
  for(const z of profiles){
   const J=z.D;if(z.b===1){s=la(s,z.width);continue;}
   if(J.nu){
    const we=kernel(J.D,J.n)[0];
    if(!J.flag||J.nu!==1||!dot(cs(J),we)[0]){ok=false;break}
    continue;
   }
   const early=cmp(z.t,F(1,3))<=0,raw=early?F(0):mul(A,A),q=cor(J,A,B);
   if(cmp(q,raw)){R=la(R,z.width);continue;}
   if(early){ok=false;break;}
   const c=cs(J),[M]=rref(J.D.map((l,i)=>l.concat([c[i]])),J.n+1),v=M.map(row=>row[J.n]);
   const mu=v.reduce(add,F(0)),gam=v.reduce((s,x,i)=>add(s,mul(F(J.ks[i]),mul(x,c[i]))),F(0)),gd=dot(v,G0(J).map(row=>dot(row,v)));
   const dd=add(sub(add(neg(raw),mul(F(2),mul(A,mu))),mul(F(2),gam)),mul(F(2),kd));
   const cc=sub(mul(F(4),sub(mul(mu,sub(add(sub(be,div(mul(B,ae),A)),A),hW)),mul(A,dot(h(J),v)))),mul(F(2),gd));
   if(dd[0]||cc[0]){ok=false;break}
  }
  if(!ok)continue;
  const dim=ls(ls(lc(s,F(2)),nu),R), r=root(dim,zil);
  let x=u0,y=u1;if(r&&cmp(r,x)>0&&cmp(r,y)<0){if(cmp(ev(dim,x),F(0))>0)y=r;else x=r;}
  if(cmp(ev(dim,mul(add(x,y),F(1,2))),F(0))<=0)continue;
  const gain=mul(ev(dim,mul(add(x,y),F(1,2))),sub(y,x));area=add(area,gain);pieces.push([sm(x),sm(y),sm(gain), D.ks.length]);
 }
 return {area:sm(area),decimal:cv(area),pieces};
}

const r=integ4(F(7,8));
if(r.area!=="263583/123318272" || r.pieces.length!==17) throw Error(JSON.stringify(r));
const result=add(F("11364774058204219536474950915987821","33902150444264510100000000000000000"),mul(F(263583,123318272),F(10991740069,49207500000)));
if(sm(result)!=="2845240134052204207478619484368049/8475537611066127525000000000000000")throw Error("wrong sum");
console.log(JSON.stringify({...r,density:sm(result),decimal:cv(result)},null,2));
