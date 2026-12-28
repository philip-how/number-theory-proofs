// Exact finite verification for 2 <= k <= 23.
// Run with Node.js; no npm dependencies.
"use strict";
function isqrt(n) {
  if(n<0n) return -1n;
  if(n<2n) return n;
  let x=1n<<BigInt((n.toString(2).length+1)>>1);
  for(;;) { let y=(x+n/x)>>1n; if(y>=x) return x; x=y; }
}
function factor(n) {
  let a=[];
  for(let p=2n;p*p<=n;p=p===2n?3n:p+2n) {
    if(n%p===0n) {
      let h=0; while(n%p===0n){n/=p;h++} a.push([p,h]);
    }
  }
  if(n>1n) a.push([n,1]);
  return a;
}
let rows=[];
for(let k=2;k<=23;k++){
  let x=1n<<BigInt(k),N=x*x+1n,F=factor(N),D=1n,y=1n;
  for(let [p,h] of F){ if(h%2)D*=p; y*=p**BigInt(h>>1); }
  if(D*y*y!==N)throw Error("factor error");
  let order=k-1,witness=null;
  // A proper principal P^d admits balanced generator
  // (a+b sqrt(D))/2, with b odd and b^2 D <= 12*2^(d+k).
  for(let d=1;d<k-1;d++)if((k-1)%d===0){
    let B=isqrt((12n<<BigInt(d+k))/D);
    search:for(let b=1n;b<=B;b+=2n)for(let sign of [1n,-1n]){
      let aa=D*b*b+sign*(4n<<BigInt(d));
      if(aa<0n)continue;
      let a=isqrt(aa);
      if(a*a===aa && a%2n===1n){
        order=d;witness=[String(a),String(b),Number(sign)];
        break search;
      }
    }
    if(order===d)break;
  }
  if(order!==(k===5?1:k-1))throw Error("unexpected loss at k="+k);
  rows.push({k,D:String(D),y:String(y),order,witness});
}
console.log(JSON.stringify(rows,null,2));
console.log("PASS: 22 exact rows; unique loss k=5, order=1.");
