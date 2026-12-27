/* Independent finite diagnostic for nonsplit factorial orbit-product
   Jacobi reductions. Run: node factorial-nonsplit-orbit-jacobi.cjs
   The proof does not depend on this finite computation.
   All ring arithmetic uses exact JS integer operations in this range:
   p<=31, modulus p^4<10^6, reduced multiplication terms <10^12. */
"use strict";
function gcd(a,b){return b?gcd(b,a%b):a;}
function mod(x,m){return (x%m+m)%m;}
function runPair(p,d){
  if(p<=d||gcd(p,d)!==1)throw Error("invalid pair");
  const H=[];let t=1;
  do{H.push(t);t=t*p%d;}while(t!==1);
  if(H.length!==3)throw Error("diagnostic expects cubic residue field");
  const q=p**3;
  let a=null,b=null;
  search:for(let A=0;A<p;A++)for(let B=1;B<p;B++){
    let ok=true;for(let x=0;x<p;x++)if((x*x*x+A*x+B)%p===0){ok=false;break;}
    if(ok){a=A;b=B;break search;}
  }
  if(a===null)throw Error("no irreducible cubic found");
  // Ring with x^3+a*x+b=0, over either F_p or Z/p^4.
  function mul(u,v,M){
    let c=[0,0,0,0,0];
    for(let i=0;i<3;i++)for(let j=0;j<3;j++)
      c[i+j]=mod(c[i+j]+u[i]*v[j],M);
    for(let k=4;k>=3;k--){
      c[k-2]=mod(c[k-2]-a*c[k],M);
      c[k-3]=mod(c[k-3]-b*c[k],M);
    }
    return c.slice(0,3);
  }
  function pow(u,k,M){
    let v=[1,0,0];
    while(k){if(k%2)v=mul(v,u,M);u=mul(u,u,M);k=Math.floor(k/2);}
    return v;
  }
  const one=u=>u[0]===1&&u[1]===0&&u[2]===0;
  const enc=u=>u[0]+p*u[1]+p*p*u[2];
  const dec=x=>[x%p,Math.floor(x/p)%p,Math.floor(x/(p*p))];
  let factors=[],qq=q-1;
  for(let v=2;v*v<=qq;v++)if(qq%v===0){
    factors.push(v);while(qq%v===0)qq/=v;
  }
  if(qq>1)factors.push(qq);
  let g=null;
  for(let i=2;i<q;i++){
    let u=dec(i);
    if(factors.every(v=>!one(pow(u,(q-1)/v,p)))){g=u;break;}
  }
  if(!g)throw Error("no primitive root");
  let logs=new Int32Array(q);logs.fill(-1);let u=[1,0,0];
  for(let i=0;i<q-1;i++){logs[enc(u)]=i;u=mul(u,g,p);}
  if(!one(u)||logs.includes(-1,1))throw Error("bad logarithm table");
  const M=p**4;
  let z=pow(g,(q-1)/d,p);
  // Raising to q^4 preserves the residue and kills the principal
  // unit part modulo p^4, giving a lift of the primitive d-th root.
  for(let i=0;i<4;i++)z=pow(z,q,M);
  if(!one(pow(z,d,M)))throw Error("root-of-unity lift failed");
  let zp=[];for(let i=0;i<d;i++)zp.push(pow(z,i,M));
  let F=[1];for(let i=1;i<p;i++)F.push(F[i-1]*i%p);
  function pm(x,k){let v=1;while(k){if(k%2)v=v*x%p;x=x*x%p;k=Math.floor(k/2);}return v;}
  let ainv=1;while((p*ainv)%d!==1)ainv++;
  function gamma(a){
    let r=mod(-a*ainv,d),m=Math.floor(r*p/d);
    return mod((m%2===0?-1:1)*F[m],p);
  }
  let checks=0,kap=[];
  for(let j=2;j<d;j++){
    let J=[0,0,0];
    for(let x=0;x<q;x++){
      if(x===0||x===1)continue;
      let xr=dec(x),y=enc([mod(1-xr[0],p),mod(-xr[1],p),mod(-xr[2],p)]);
      let e=mod(-logs[x]+j*logs[y],d),w=zp[e];
      for(let i=0;i<3;i++)J[i]=mod(J[i]+w[i],M);
    }
    let k=H.filter(t=>j*t%d<t).length,pk=p**k;kap.push(k);
    let exp=(k+1)%2===0?1:p-1;
    for(let t of H){
      exp=exp*gamma(t)%p;
      exp=exp*gamma(mod((d-j)*t,d))%p;
      exp=exp*pm(gamma(mod((d-j+1)*t,d)),p-2)%p;
    }
    let got=J.map(v=>Math.floor(v/pk)%p);
    if(J.some(v=>v%pk!==0)||got[0]!==exp||got[1]!==0||got[2]!==0)
      throw Error(JSON.stringify({p,d,j,k,J,got,exp}));
    checks++;
  }
  return {p,d,H,polynomial:[b,a,0,1],kap,checks};
}
const pairs=[[11,7],[23,7],[13,9],[31,9],[29,13]];
const report=pairs.map(([p,d])=>runPair(p,d));
console.log(JSON.stringify({report,totalChecks:report.reduce((n,r)=>n+r.checks,0),failures:0},null,2));
