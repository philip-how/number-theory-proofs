let lim=100000000,small=new Uint8Array(10001),ps=[],hits=[],wie=[],count=0;
for(let p=2;p<=10000;p++)if(!small[p]){
 ps.push(p);for(let k=p*p;k<=10000;k+=p)small[k]=1;
}
function pow(a,n,m){let r=1n;while(n){if(n&1n)r=r*a%m;a=a*a%m;n>>=1n;}return r}
for(let lo=2;lo<=lim;lo+=1000000){
 let hi=Math.min(lim+1,lo+1000000),sieve=new Uint8Array(hi-lo);
 for(let p of ps){if(p*p>=hi)break;for(let k=Math.max(p*p,Math.ceil(lo/p)*p);k<hi;k+=p)sieve[k-lo]=1;}
 for(let p=Math.max(5,lo);p<hi;p++)if(!sieve[p-lo]){
  count++;let P=BigInt(p),m=P*P;
  let qa=(pow(2n,P-1n,m)-1n)/P,qb=(pow(3n,P-1n,m)-1n)/P;
  if(qa===0n){if(qb===0n)wie.push(p);continue;}
  let n=Number(qb*pow(qa,P-2n,P)%P);
  if(n&&pow(2n,BigInt(n),m)===m-3n)
   hits.push([p,n,Number((pow(2n,BigInt(n),m*P)+3n)/m%P)]);
 }
}
console.log({lim,count,hits,wie});

if(count!==5761453||wie.length!==0||JSON.stringify(hits)!==JSON.stringify([[937,395,434]])) throw Error('finite scan mismatch');
