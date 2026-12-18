'use strict';
// Checks the local rank statements against Bachmann's entries computed
// directly from partial fractions, without using the block formulas.
function mod(a,p){return (a%p+p)%p}
function pow(a,n,p){a=mod(a,p);let z=1;while(n){if(n%2)z=z*a%p;a=a*a%p;n=Math.floor(n/2);}return z}
function bin(n,k){let z=1;for(let i=1;i<=k;i++)z=z*(n+1-i)/i;return z;}
function rk(A,p){let r=0;for(let j=0;j<A[0].length;j++){
 let k=r;while(k<A.length&&!A[k][j])++k;if(k===A.length)continue;
 [A[k],A[r]]=[A[r],A[k]];let inv=pow(A[r][j],p-2,p);
 for(let a=r+1;a<A.length;a++)if(A[a][j]){let c=A[a][j]*inv%p;for(let b=j;b<A[0].length;b++)A[a][b]=mod(A[a][b]-c*A[r][b],p);}
 ++r;
}return r;}
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return p>=2;}
let samples=[];
for(const wol of [true,false]){
for(let m of [26,37,50,65,76,97]){
 let primes=Array.from({length:Math.min(397,24*m)-m},(_,i)=>m+1+i).filter(p=>p>23&&prime(p));
 let pick=new Set;
 for(let t of [1.05,1.15,1.24,1.31,1.36,1.42,1.49,1.53,1.68,1.85,1.99,2.01,2.38,2.9,3.1,3.6,3.95,4.11,7,12,23.7]){
  let p=primes.find(p=>p>=t*m);
  if(p)pick.add(p);
 }
 for(let p of pick){
  const L=p**3, phi=(p-1)*p*p;
  const cache=new Map();
  function invert(a){a=mod(a,L);let r=cache.get(a);if(r!=null)return r;
   r=pow(a,phi-1,L);cache.set(a,r);return r;}
  const D=[];for(let a=1;a<=m;a++)for(let r=1;r<=2;r++)D.push([a,r]);
  let F=Array.from({length:m+1},()=>Array.from({length:5},()=>[0,0]));
  for(let a=1;a<=m;a++)for(let d of [3,4])for(let j=1-a;j<=a;j++){
   let b=Math.abs(d*j-1), vp=+(b%p===0), unit=vp?b/p:b;
   let u=d*invert(unit)%L,v=1;
   for(let k=1;k<=4;k++){v=v*u%L;F[a][k][vp]=mod(F[a][k][vp]+(d===3?v:-v),L);}
  }
  const scaled=a=>+(Math.max(m+a,4*a)>=p);
  let S=[];for(let t=Math.floor(p/4)+1;t<p/3;t++)S.push(t);
  const h=S.reduce((r,v)=>mod(r+pow(v,p-4,p),p),0);
  const A=D.map(([a,r])=>D.map(([b,s])=>{
   const E=r*scaled(a)+s*scaled(b);let z=0;
   function add(a,k,u,e,w=1){
    if(E-e<0)throw Error('uncleared shift');
    z=mod(z+mod(u*w,L)*mod(F[a][k][0]*pow(p,E-e,L),L),L);
    if(F[a][k][1]){
     if(E-e-k<0)throw Error('uncleared pole');
     z=mod(z+mod(u*w,L)*mod(F[a][k][1]*pow(p,E-e-k,L),L),L);
    }
   }
   for(let e of [1,-1])for(let f of [1,-1]){
    let shift=f*b-e*a,c=e**r*f**(s+1);
    if(shift===0){if(e===1)add(a,r+s,c,0);continue;}
    let val=+(shift%p===0),unit=val?shift/p:shift,inv=invert(unit);
    if(e===1)for(let k=1;k<=r;k++){
      let l=r-k,j=s+l;add(a,k,c*(-1)**l*bin(s+l-1,l),val*j,pow(inv,j,L));
    }
    if(f===1)for(let k=1;k<=s;k++){
      let l=s-k,j=r+l;add(b,k,c*(-1)**l*bin(r+l-1,l),val*j,pow(-inv,j,L));
    }
   }
   if(wol&&a===b&&r+s===3&&E===0)z+=2*h;
   return mod(z,L);
  }));
  let I=[];for(let a=1;a<=m;a++)if(4*a>p&&3*a<p&&p-a>m)I.push(a);
  const P2=p*p;let B=A.map(r=>r.slice());
  for(const a of I){const i=2*(a-1), U=mod(4*invert(8*a-p),L);
   const e1=mod(4+p*U,L);
   const o1=mod(-4+p*U,L);
   const squared=pow(p*U,2,L);
   const lr=mod((16+squared)*invert(e1),L),lc=mod((-16+squared)*invert(o1),L);
   for(let j=0;j<B.length;j++){
    const x=mod(B[i+1][j]-lr*B[i][j],L);
    if(x%p)throw Error('null-row error');
    B[i+1][j]=x/p;
   }
   // Store column multipliers temporarily on the array.
   B[i+1].lc=lc;
  }
  for(const a of I){const i=2*(a-1),lc=B[i+1].lc;
   for(let j=0;j<B.length;j++){
    const x=mod(B[j][i+1]-lc*B[j][i],L);
    if(x%p)throw Error('null-column error');
    B[j][i+1]=x/p;
   }
  }
  let bound;
  if(p>=3*m)bound=S.length;
  else if(p>=1.5*m)bound=S.length+2*(m-Math.floor(p/3));
  else if(p>=4*m/3)bound=S.length+2*(m-Math.floor(p/3))+2*Math.max(0,Math.floor(p/3)-(p-m)+1);
  else bound=S.length+2*(2*m-p+1);
  const rank=rk(B.map(r=>r.map(a=>a%p)),p);
  if(!wol)bound=2*m-Math.max(0,2*I.length-S.length);
  if(rank>bound)throw Error(JSON.stringify({wol,m,p,rank,bound,zone:p/m,I:I.length}));
  samples.push({wol,m,p,rank,bound,nullRows:I.length});
 }
}
}
for(const wol of [true,false]){
 const a=samples.filter(x=>x.wol===wol);
 console.log({wol,checks:a.length,withNullRows:a.filter(x=>x.nullRows>0).length,equal:a.filter(x=>x.rank===x.bound).length,maxSlack:Math.max(...a.map(x=>x.bound-x.rank))});
}
