// Deterministic sample for proofs/factorial-image-inverse-gap-criterion.md.
// Run: node checks/factorial-image-gap-sample.cjs
// All factorial residues use exact BigInt modular arithmetic.
"use strict";
const limit = 131072;
const composite = new Uint8Array(limit + 1);
for (let p=2;p*p<=limit;p++) if (!composite[p])
  for (let k=p*p;k<=limit;k+=p) composite[k]=1;
const primes=[];
for (let p=2;p<=limit;p++) if (!composite[p]) primes.push(p);
const rows=[], histogram={};
let totalPrimes=0,totalRows=0,totalPairs=0,totalDeficit=0;
for (let k=8;k<17;k++) {
  const lo=2**k, hi=2**(k+1);
  const block=primes.filter(p=>p>=lo && p<hi);
  const sample=block.length<=128?block:Array.from({length:128},(_,j)=>block[Math.floor((j+0.5)*block.length/128)]);
  let img1=0,img2=0,W1=0,W2=0,pairs2=0,maxW2=0;
  for (const p of sample) {
    const P=BigInt(p), Q=P*P;
    let f=1n, c2=0,w1=0,w2=0;
    const seen1=new Map(), seen2=new Map();
    for (let n=1;n<p;n++) {
      f=f*BigInt(n)%Q;
      const res2=Number(f); // Q<2^34, exact conversion
      const res1=res2%p;
      let prev=seen1.get(res1);
      if (prev) { for (const i of prev) w1+=1/(n-i); prev.push(n); }
      else seen1.set(res1,[n]);
      prev=seen2.get(res2);
      if (prev) { for (const i of prev) {w2+=1/(n-i);c2++;} prev.push(n); }
      else seen2.set(res2,[n]);
    }
    img1+=seen1.size/(p-1);img2+=seen2.size/(p-1);
    W1+=w1;W2+=w2;pairs2+=c2;maxW2=Math.max(maxW2,w2);
    histogram[c2]=(histogram[c2]||0)+1;
    totalPrimes++;totalRows+=p-1;totalPairs+=c2;totalDeficit+=p-1-seen2.size;
  }
  const N=sample.length;
  rows.push({lo,hi,N,img1:img1/N,img2:img2/N,W1:W1/N,W2:W2/N,avgColl2:pairs2/N,maxW2});
}
console.log(JSON.stringify({rows,histogram,totalPrimes,totalRows,totalPairs,totalDeficit},null,2));
