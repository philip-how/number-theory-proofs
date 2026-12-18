'use strict';
const assert = (b,msg) => { if (!b) throw Error(JSON.stringify(msg)); };
const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a;};
const mod=(x,m)=>(x%m+m)%m;
function inv(x,m) {
 let a=mod(x,m),b=m,u=1n,v=0n;
 while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}
 if(a!==1n)throw Error('nonunit');
 return mod(u,m);
}
function pow(x,k,m){
 if(k<0){k=-k;x=inv(x,m);}
 let y=1n;
 while(k){if(k%2)y=y*x%m;x=x*x%m;k=Math.floor(k/2);}
 return y;
}
function choose(n,k){let a=1;for(let i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
const fact=(n)=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a;};
function gadget(p,k,a,m){
 let D=1;for(let j=1;j<=k;j++)D=D*j/gcd(D,j);
 let P=BigInt(p),v=1n;
 for(let j=1;j<=k;j++){
  const x=BigInt(D*a/j),eta2=pow(mod((P-x)*inv(x,m),m),2,m);
  v=v*pow(eta2,((k-j)%2?-1:1)*choose(k,j),m)%m;
 }
 return [v,D];
}
function prime(p){for(let d=2;d*d<=p;d++)if(p%d===0)return false;return p>1;}
let digits=0,exact=0,primeGroups=0,ninePairFibers=0,ninePairSmallFailures=[];
for(let p=3;p<=97;p+=2)if(prime(p)){
 let P=BigInt(p),p2=P*P,p3=p2*P,fs=[1n];
 for(let n=1;n<p;n++)fs.push(fs[n-1]*BigInt(n)%p3);
 let S=fs.map((x,i)=>x*fs[p-1-i]%p3);
 for(let k=1;k<=4;k++){
  let D=1;for(let j=1;j<=k;j++)D=D*j/gcd(D,j);
  if(p<=2*D+1)continue;
  const m=P**BigInt(k+1), scale=P**BigInt(k);
  for(let a=1;a<=Math.floor((p-1)/D);a++){
   const [v]=gadget(p,k,a,m);
   const coeff=mod(-2n*fact(k-1)*pow(inv(BigInt(D*a),P),k,P),P);
   assert(v===mod(1n+scale*coeff,m),{p,k,a});digits++;
  }
 }
 if(p<=47){
  let G=new Set([1n]);
  for(let i=0;i<9;i++){
   let next=new Set();
   for(const x of G)for(const y of S)next.add(x*y%p3);
   G=next;
  }
  let counts=new Map();
  for(const x of G){const r=x%p2;counts.set(r,(counts.get(r)||0)+1);}
  assert(counts.size===2*p,{p,ninePairFibers:counts.size});
  const misses=Array.from(counts.values()).filter(x=>x<2).length;
  if(misses)ninePairSmallFailures.push([p,misses]);
  ninePairFibers+=counts.size-misses;
 }
 let lifts=new Map([[1n,1n]]);
 for(let k=1;k<=7;k++){
  const next=new Map();
  for(const x of lifts.values())for(const g of S){const y=x*g%p3,r=y%p2;if(!next.has(r))next.set(r,y);}
  lifts=next;
 }
 assert(lifts.size===2*p,{p,lowerSize:lifts.size});primeGroups++;
 const A8=new Map();let collision=null;
 for(const a of lifts.values())for(const g of S){
  const y=a*g%p3,r=y%p2;
  if(!A8.has(r))A8.set(r,y);
  else if(A8.get(r)!==y)collision=[r,A8.get(r),y];
 }
 assert(collision!==null,{p,collisions:0});
 for(const r of lifts.keys()){
  const a=lifts.get(r*inv(collision[0],p2)%p2);
  const x=a*collision[1]%p3,y=a*collision[2]%p3;
  assert(x!==y&&x%p2===r&&y%p2===r,{p,r:String(r)});exact++;
 }
}
console.log({digits,primeGroups,positiveExactLiftFibersVia15Pairs:exact,ninePairFibers,ninePairSmallFailures});
