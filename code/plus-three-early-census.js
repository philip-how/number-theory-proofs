// Reproduce pair (p,h), 1<=h<p, with p^2 | 2^h+3.
// Usage: node plus-three-early-census.js [exclusive-from=3] [inclusive-to=1000000001]
// The lower endpoint must be odd and at least 3. Upper endpoint must be below 2^30.
// 32-bit modular multiply: the rounded quotient is at most one off;
// subtract low 32-bit products and recover the signed true remainder in (-p,2p).
function m(a,b,p){let q=Math.floor((a*b)/p);let r=(Math.imul(a,b)-Math.imul(q,p))|0;return r<0?r+p:r>=p?r-p:r;}
function p1(base,p){let a=1,b=0,k=31-Math.clz32(p-1);for(;k>=0;k--){
 let q=Math.floor((a*a)/p),r=(Math.imul(a,a)-Math.imul(q,p))|0;
 if(r<0){r+=p;q--;}else if(r>=p){r-=p;q++;}
 b=q+2*m(a,b,p); if(b>=p){b-=p;if(b>=p)b-=p;} a=r;
 if((p-1)&(1<<k)){const z=base*a,r=z%p;b=(base*b+(z-r)/p)%p;a=r;}
 } if(a!==1)throw Error('fermat');return b;}
function inv(a,p){let b=p,x=1,y=0;while(b){const r=a%b,q=(a-r)/b;let t=x-q*y;a=b;b=r;x=y;y=t;}return x<0?x+p:x;}
function pm(a,k,p){let z=1;for(;k;k>>=1,a=m(a,a,p))if(k&1)z=m(z,a,p);return z;}
function bi(a,k,p){a=BigInt(a); k=BigInt(k);p=BigInt(p);let z=1n;for(;k;k>>=1n,a=(a*a)%p)if(k&1n)z=z*a%p;return z;}
function run(A,N){let lim=Math.floor(Math.sqrt(N))+1,plist=[];for(let a=3;a<=lim;a+=2){let good=true;for(let p of plist){if(p*p>a)break;if(a%p===0){good=false;break;}}if(good)plist.push(a);}
let out=[], W=[], stats=[], num=0,samp=0,hash=0;
for(let lo=A+1+(A%2);lo<=N;lo+=10000000){let hi=Math.min(lo+9999998,N),sieve=new Uint8Array(((hi-lo)>>1)+1);
for(let p of plist){if(p*p>hi)break;let j=Math.max(lo+(p-lo%p)%p,p*p);if(j%2===0)j+=p;for(;j<=hi;j+=2*p)sieve[(j-lo)>>1]=1;}
for(let p=lo;p<=hi;p+=2){if(sieve[(p-lo)>>1])continue;let a=p1(2,p),b=p1(3,p),h=-1;
if(a===0)W.push({p,b});else{h=m(inv(a,p),b,p);if(pm(2,h,p)===p-3){
 let bp=BigInt(p); if(bi(2,h,bp*bp)!==bp*bp-3n)throw Error('first hit');out.push([p,h]);}}
 if((++num&4095)===0||a===0){let bp=BigInt(p);if(Number((bi(2,p-1,bp*bp)-1n)/bp)!==a||Number((bi(3,p-1,bp*bp)-1n)/bp)!==b)throw Error('float fail '+p);if(h>=0&&(BigInt(h)*BigInt(a)%bp!==BigInt(b)||BigInt(pm(2,h,p))!==bi(2,h,bp)))throw Error('test2 '+p);samp++;}
 hash=(Math.imul(hash^p,16777619)^a^Math.imul(b,911))|0;
}
stats.push([hi,num,hash]);
}
console.log({A,N,num,samp,W,out,hash,stats});}

const A=Number(process.argv[2]||3), N=Number(process.argv[3]||1000000001);
if(!Number.isInteger(A)||!Number.isInteger(N)||A<3||A%2===0||N<=A||N>=2**30) throw Error('bad range');
run(A,N);
