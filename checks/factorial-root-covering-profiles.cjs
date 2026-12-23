'use strict';
// Exact finite algebra checks for factorial root-covering profiles.
// Run: node checks/factorial-root-covering-profiles.cjs
const assert=require('node:assert/strict');
const abs=x=>x<0n?-x:x;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;};
const R=(n,d=1n)=>{assert(d!==0n);if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return [n/g,d/g];};
const add=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>R(x[0]*y[0],x[1]*y[1]);
const neg=x=>[-x[0],x[1]];
const trim=p=>{while(p.length>1&&p[p.length-1]===0n)p.pop();return p;};
const times=(a,b)=>{const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);};
const evalP=(a,x)=>a.reduceRight((v,b)=>v*x+b,0n);
const eqP=(a,b)=>JSON.stringify(a.map(String))===JSON.stringify(b.map(String));
const divides=(f,g)=>{const q=f.slice();while(q.length>=g.length&&!(q.length===1&&q[0]===0n)){const c=q[q.length-1],k=q.length-g.length;for(let i=0;i<g.length;i++)q[k+i]-=c*g[i];trim(q);}return q.every(x=>x===0n);};
const interp=(xs,mask)=>{
  const n=xs.length,z=Array.from({length:n},()=>R(0n));
  for(let i=0;i<n;i++){
    let term=[1n],den=1n;
    for(let j=0;j<n;j++)if(i!==j){term=times(term,[-xs[j],1n]);den*=xs[i]-xs[j];}
    const sign=(mask>>i&1)?1n:-1n;
    for(let j=0;j<n;j++)z[j]=add(z[j],R(sign*term[j],den));
  }
  return z.every(x=>x[1]===1n)?trim(z.map(x=>x[0])):null;
};
let samples=0,reducible=0,cubic=0,squares=0;
for(let r=2;r<=8;r++){
  const visit=(xs=[0n])=>{
    if(xs.length<r){for(let v=xs[xs.length-1];v<=5n;v++)visit([...xs,v]);return;}
    const distinct=[...new Set(xs)],M=r-distinct.length;
    if(!(3*M<r||(r===3&&M===1)))return;
    const B=xs.reduce((p,a)=>times(p,[-a,1n]),[1n]);
    for(const sigma of [-1n,1n]){
      samples++;const P=B.slice();P[0]-=sigma;let found=false;
      for(let d=1;d<=Math.floor(r/2);d++)if(distinct.length>=d+1){
        const points=distinct.slice(0,d+1);
        for(let mask=0;mask<(1<<(d+1));mask++){
          const g=interp(points,mask);
          if(!g||g.length!==d+1||g[d]!==1n)continue;
          if(!distinct.every(x=>abs(evalP(g,x))===1n)||!divides(P,g))continue;
          found=true;
          if(3*M<r){
            assert.equal(sigma,-1n);assert(eqP(P,times(g,g)));squares++;
          }else{
            const a=xs.find(x=>xs.filter(y=>y===x).length===2),b=xs.find(x=>x!==a);
            assert.equal(b,a-2n*sigma);
            const linear=[sigma-a,1n],Y=[-a,1n],quadratic=times(Y,Y);
            quadratic[0]-=sigma*a+1n;quadratic[1]+=sigma;
            assert(eqP(P,times(linear,quadratic)));cubic++;
          }
        }
      }
      if(found)reducible++;
    }
  };
  visit();
}
console.log('factor profiles: %d polynomials, %d reducible, %d square factor witnesses, %d cubic factor witnesses',samples,reducible,squares,cubic);

// Bareiss determinant over exact integers.
const det=A=>{
  A=A.map(x=>x.slice());const n=A.length;if(n===0)return 1n;
  let piv=1n,sign=1n;
  for(let k=0;k<n-1;k++){
    if(A[k][k]===0n){let j=k+1;while(j<n&&A[j][k]===0n)j++;if(j===n)return 0n;[A[k],A[j]]=[A[j],A[k]];sign=-sign;}
    const z=A[k][k];
    for(let i=k+1;i<n;i++){for(let j=k+1;j<n;j++){const t=A[i][j]*z-A[i][k]*A[k][j];assert.equal(t%piv,0n);A[i][j]=t/piv;}A[i][k]=0n;}
    piv=z;
  }
  return sign*A[n-1][n-1];
};
const resultant=(P,Q)=>{
  const d=P.length-1,e=Q.length-1,n=d+e,A=Array.from({length:n},()=>Array(n).fill(0n));
  for(let i=0;i<e;i++)for(let j=0;j<=d;j++)A[i][i+j]=P[d-j];
  for(let i=0;i<d;i++)for(let j=0;j<=e;j++)A[e+i][i+j]=Q[e-j];
  return det(A);
};
const traceChecks=[
 [1n,-1n,2n],[3n,2n,5n],[5n,0n,-3n,2n],
 [2n,3n,0n,-7n,1n],[7n,-4n,1n,3n,2n,9n],
 [1n,-3n,2n,0n,4n,-2n]
];
let lattice=0;
for(const desc of traceChecks){
  // Coefficients in descending order, P=a0 X^d+...+ad.
  const d=desc.length-1,a0=desc[0],s=[R(BigInt(d))];
  for(let k=1;k<=2*d-2;k++){
    let sum=R(0n);
    for(let i=1;i<=Math.min(k-1,d);i++)sum=add(sum,mul(R(desc[i],a0),s[k-i]));
    if(k<=d)sum=add(sum,R(BigInt(k)*desc[k],a0));
    s.push(neg(sum));
  }
  const z=[[1n]];
  for(let i=1;i<d;i++){const a=Array(i+1).fill(0n);for(let j=1;j<=i;j++)a[j]=desc[i-j];z.push(a);}
  const G=z.map(a=>z.map(b=>{
    let r=R(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r=add(r,mul(R(a[i]*b[j]),s[i+j]));
    assert.equal(r[1],1n);return r[0];
  }));
  const P=desc.slice().reverse(),D=P.slice(1).map((x,i)=>x*BigInt(i+1)),res=resultant(P,D);
  assert.equal(res%a0,0n);
  const disc=(d*(d-1)/2%2?-1n:1n)*res/a0;
  assert.equal(det(G),disc);
  const GG=Array.from({length:d*d},(_,i)=>Array.from({length:d*d},(_,j)=>G[Math.floor(i/d)][Math.floor(j/d)]*G[i%d][j%d]));
  assert.equal(det(GG),disc**BigInt(2*d));lattice++;
}
console.log('passed %d exact nonmonic trace discriminants and tensor determinant identities',lattice);


// Exact signed-subset/full-cycle character checks. The signed trace on
// invariant subsets is counted via restrictions of the permutation.
const perms=m=>{const out=[];const rec=(v=[],left=Array.from({length:m},(_,i)=>i))=>{if(!left.length){out.push(v);return;}for(const i of left)rec([...v,i],left.filter(x=>x!==i));};rec();return out;};
const cycleLengths=g=>{const seen=new Set(),lens=[];for(let i=0;i<g.length;i++)if(!seen.has(i)){let x=i,n=0;do{seen.add(x);n++;x=g[x];}while(x!==i);lens.push(n);}return lens;};
const pop=x=>{let n=0;while(x){n++;x&=x-1;}return n;};
const signedSubsetTrace=g=>{
  const r=g.length,cs=cycleLengths(g),ch=Array(r+1).fill(0n);
  // Enumerate invariant subsets directly and compute sign on their restriction.
  for(let mask=0;mask<(1<<r);mask++){
    let valid=true,cycles=0,seen=new Set();
    for(let i=0;i<r;i++)if(mask>>i&1){if(!(mask>>g[i]&1)){valid=false;break;}if(!seen.has(i)){let x=i;do{seen.add(x);x=g[x];}while(x!==i);cycles++;}}
    if(valid){const k=pop(mask);ch[k]+=(k-cycles)%2?-1n:1n;}
  }
  const poly=cs.reduce((a,l)=>{const b=Array(l+1).fill(0n);b[0]=1n;b[l]=l%2?1n:-1n;return times(a,b);},[1n]);
  assert(eqP(poly,ch));
  return ch;
};
let cycleChecks=0,pairChecks=0;
for(let r=1;r<=8;r++)for(const g of perms(r)){
  const lens=cycleLengths(g),ch=signedSubsetTrace(g),n=BigInt(r);
  const full=ch.slice(1).reduce((a,v,j)=>a+(j%2?-1n:1n)*BigInt(j+1)*v,0n);
  assert.equal(full,lens.length===1?n:0n);
  // Substitute t=(r-1)/r in det(I-t g), with exact common denominator r^r.
  const detnum=ch.reduce((a,v,j)=>a+v*(-(n-1n))**BigInt(j)*n**BigInt(r-j),0n);
  const cyclenum=lens.reduce((a,l)=>a*(n**BigInt(l)-(n-1n)**BigInt(l)),1n);
  assert.equal(detnum,cyclenum);
  if(lens.includes(1))assert(detnum<=n**BigInt(r-1));
  cycleChecks++;
}
for(let r=2;r<=4;r++){
  const all=perms(r).map(g=>({ch:signedSubsetTrace(g),one:cycleLengths(g).length===1}));
  for(const [a,b] of all.flatMap(a=>all.map(b=>[a,b]))){
    let sum=0n;for(let j=1;j<=r;j++)for(let l=1;l<=r;l++)sum+=((j+l)%2?-1n:1n)*BigInt(j*l)*a.ch[j]*b.ch[l];
    assert.equal(sum,a.one&&b.one?BigInt(r*r):0n);pairChecks++;
  }
}
console.log('passed %d single-permutation signed subset and determinant identities, %d full-cycle pair identities',cycleChecks,pairChecks);
