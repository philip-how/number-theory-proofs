// Exact rational certificate. Run: node code/wieferich-third-digit-scan.js
// See proofs/non-wieferich-density-general-third-digit.md for the arithmetic.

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

const cert=integ(F(7,8));
if(cert.save!=="263583/123318272" || cert.cells!==60 || cert.pieces.length!==17) {
  throw new Error("Unexpected scan: "+JSON.stringify(cert));
}
const previous=F("2073180047533727117836211891579","6193304794348650000000000000000");
const coefficient=F("10991740069","49207500000");
const lower=add(previous,mul(coefficient,F(263583,123318272)));
if(cmp(lower,F(3352228,1e7))<=0)throw new Error("Density certificate failed");
console.log(JSON.stringify({...cert,densityLower:sm(lower),decimal:cv(lower)},null,2));
