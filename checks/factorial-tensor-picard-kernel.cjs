'use strict';
// Exact finite checks for local tensor-order conductor kernels and odd norms.
// Run: node checks/factorial-tensor-picard-kernel.cjs
const assert=require('node:assert/strict');
const mod=(x,m)=>(x%m+m)%m;
const pow=(a,e,m)=>{let z=1n;a=mod(a,m);while(e){if(e&1n)z=z*a%m;a=a*a%m;e>>=1n;}return z;};
const phi=(p,k)=>(p-1n)*p**BigInt(k-1);
const pop=x=>{let n=0;while(x){n++;x&=x-1;}return n;};
const chi=(e,I)=>pop(e&I)%2?-1n:1n;
const oddpart=x=>{while(x%2n===0n)x/=2n;return x;};
const primitiveRoot=(p,N)=>{
  const m=p**BigInt(N),order=phi(p,N);
  for(let g=2n;g<m;g++){
    if(g%p===0n)continue;
    let z=g,v=1n;while(z!==1n){z=z*g%m;v++;}
    if(v===order)return g;
  }
  throw Error('missing primitive root');
};
const cases=[[3,1,1],[3,3,1],[5,2,1],[3,1,2],[5,1,2],[7,1,2],[3,2,2],[5,2,2],[3,1,3],[5,1,3]];
let norms=0,oddCombinations=0,localEnumerations=0,signImages=0;
for(const [p0,k,h] of cases){
  const p=BigInt(p0),d=1<<h,N=k*h,u=p**BigInt(k),m=p**BigInt(N),generator=primitiveRoot(p,N);
  // In split coordinates the weighted Walsh coefficients are integral exactly
  // when the unnormalized transforms are divisible by u^|I| (d is a p-unit).
  const inSmall=x=>{
    if(x.some(a=>a%p===0n))return false;
    for(let I=1;I<d;I++){
      let sum=0n;for(let e=0;e<d;e++)sum+=chi(e,I)*x[e];
      if(sum%(u**BigInt(pop(I))))return false;
    }
    return true;
  };
  const localIndex=p**BigInt(k*h*d/2-(d-1))*(p-1n)**BigInt(d-1);
  const productIndices=Array.from({length:d-1},(_,i)=>phi(p,k*pop(i+1))).reduce((x,y)=>x*y,1n);
  assert.equal(localIndex,productIndices);
  if(h>=2){
    const x=Array(d).fill(1n);x[0]=1n+u;
    assert(x.every(v=>v%u===1n));
    assert(!inSmall(x),'ordinary congruence modulo u does not characterize the tensor order');
  }
  // Exhaust additive quotient representatives for moderate size.
  const additiveSize=p**BigInt(k*h*d/2);
  if(additiveSize<=500000n){
    let units=0n,total=0n;
    const visit=(I,x)=>{
      if(I===d){total++;if(x.every(a=>a%p!==0n)){assert(inSmall(x));units++;}return;}
      const weight=u**BigInt(pop(I)),lim=m/weight;
      for(let b=0n;b<lim;b++)visit(I+1,x.map((v,e)=>mod(v+b*weight*chi(e,I),m)));
    };
    visit(0,Array(d).fill(0n));
    assert.equal(total,additiveSize);
    assert.equal(units,total*(p-1n)/p);
    assert.equal(phi(p,N)**BigInt(d)/units,localIndex);
    localEnumerations++;
  }
  const localNorm=(x,I)=>Array.from({length:d},(_,e)=>{
    let z=1n;for(let f=0;f<d;f++)if(chi(e,I)===chi(f,I))z=z*x[f]%m;return z;
  });
  for(let v=0;v<20;v++){
    const x=Array.from({length:d},(_,e)=>pow(generator,BigInt((v+3)*(e+7)*(e+v+1)),m));
    const all=x.reduce((z,a)=>z*a%m,1n);
    for(let e=0;e<d;e++){
      let lhs=1n;for(let I=1;I<d;I++)lhs=lhs*localNorm(x,I)[e]%m;
      const rhs=pow(x[e],BigInt(d/2),m)*pow(all,BigInt(d/2-1),m)%m;
      assert.equal(lhs,rhs);norms++;
    }
  }
  for(let I=1;I<d;I++){
    const x=Array.from({length:d},(_,e)=>chi(e,I)===1n?generator:1n);
    for(let J=1;J<d;J++){
      const norm=localNorm(x,J),plus=norm[0],minus=norm.find((_,e)=>chi(e,J)===-1n);
      const modJ=u**BigInt(pop(J)); // relative quadratic conductor u^|J|
      assert.equal(mod(plus,modJ),mod(minus*(I===J?pow(generator,BigInt(d/2),modJ):1n),modJ));
      norms++;
    }
  }
  const oddOrders=Array.from({length:d-1},(_,i)=>oddpart(phi(p,k*pop(i+1))));
  assert.equal(oddOrders.reduce((x,y)=>x*y,1n),oddpart(localIndex));
  const genTuples=oddOrders.map((r,i)=>{
    const I=i+1,step=phi(p,k*pop(I))/r,g=pow(generator,step,m);
    return Array.from({length:d},(_,e)=>chi(e,I)===1n?g:1n);
  });
  let seen=0n;
  const combinations=(i,x,nonzero)=>{
    if(i===oddOrders.length){assert.equal(inSmall(x),!nonzero);seen++;return;}
    let y=x;
    for(let a=0n;a<oddOrders[i];a++){
      combinations(i+1,y,nonzero||a!==0n);
      y=y.map((v,e)=>v*genTuples[i][e]%m);
    }
  };
  combinations(0,Array(d).fill(1n),false);
  assert.equal(seen,oddpart(localIndex));oddCombinations+=Number(seen);
  // Exact singleton sign image in cyclic exponent coordinates.
  const m0=Number(phi(p,k)),gens=Array.from({length:d},(_,e)=>Array.from({length:h},(_,j)=>chi(e,1<<j)===1n?1%m0:(m0-1)%m0));
  const zero=Array(h).fill(0),queue=[zero],keys=new Set([zero.join(',')]);
  for(let i=0;i<queue.length;i++)for(const g of gens){
    const x=queue[i].map((a,j)=>(a+g[j])%m0),key=x.join(',');
    if(!keys.has(key)){keys.add(key);queue.push(x);}
  }
  assert.equal(keys.size,m0**h/2**(h-1));signImages++;
  console.log('p=%d k=%d h=%d local index=%s odd=%s sign image=%d',p0,k,h,String(localIndex),String(seen),keys.size);
}
console.log('passed %d additive unit-index enumerations, %d norm assertions, %d odd combinations, %d sign-image cases',localEnumerations,norms,oddCombinations,signImages);
