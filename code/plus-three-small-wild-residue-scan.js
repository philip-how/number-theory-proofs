// Exact scan of small Fermat-quotient residues for 2^n+3.
// Run with Node.js: node code/plus-three-small-wild-residue-scan.js
"use strict";
const N=20_000_000, MIN=-3, MAX=3;
const composite=new Uint8Array(N+1);
for(let p=2;p*p<=N;p++) if(!composite[p])
  for(let j=p*p;j<=N;j+=p) composite[j]=1;
function bigPow(b,e,m) {
  let x=1n;
  for(;e;e>>=1n,b=b*b%m) if(e&1n)x=x*b%m;
  return x;
}
// The remaining operations use integer-valued binary64 numbers of
// magnitude strictly below N^2+4N < 2^53.
function pow(b,e,p){
  let x=1;
  for(;e;e=Math.floor(e/2),b=b*b%p) if(e%2)x=x*b%p;
  return x;
}
function factors(n){
  const f=[];
  for(let q=2;q*q<=n;q++)if(n%q===0){
    f.push(q);while(n%q===0)n/=q;
  }
  if(n>1)f.push(n);
  return f;
}
function ord(p){
  let d=p-1;
  for(const q of factors(d))while(d%q===0&&pow(2,d/q,p)===1)d/=q;
  return d;
}
function tame(p,d){
  const h=Math.ceil(Math.sqrt(d)), tbl=new Map;
  let g=1;
  for(let i=0;i<h;i++){if(!tbl.has(g))tbl.set(g,i);g=2*g%p;}
  const inv=pow(g,p-2,p);
  let z=p-3;
  for(let j=0;j<=h;j++){
    if(tbl.has(z))return (j*h+tbl.get(z))%d;
    z=z*inv%p;
  }
  return null;
}
const rows=[], common=[];
let scanned=0;
for(let p=5;p<=N;p+=2)if(!composite[p]){
  scanned++;
  const P=BigInt(p), mod=P*P;
  const q2=(bigPow(2n,P-1n,mod)-1n)/P;
  const q3=(bigPow(3n,P-1n,mod)-1n)/P;
  if(q2===0n&&q3===0n)common.push(p);
  for(let m=MIN;m<=MAX;m++)if((q3-BigInt(m)*q2)%P===0n){
    const d=ord(p), a=tame(p,d);
    let first=null;
    if(a!==null){
      if(pow(2,a,p)!==p-3)throw new Error("bad tame logarithm");
      const k=((m-a)*pow(d,p-2,p)%p+p)%p;
      first=a+d*k;
      if((bigPow(2n,BigInt(first),mod)+3n)%mod!==0n)throw new Error("bad lift");
    }
    rows.push({m,p,d,a,first,period:p*d});
  }
}
rows.sort((a,b)=>a.m-b.m||a.p-b.p);
console.log(JSON.stringify({N,scanned,common,rows},null,2));
