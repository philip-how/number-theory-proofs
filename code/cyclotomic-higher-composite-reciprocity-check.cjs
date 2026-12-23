#!/usr/bin/env node
/* Exact finite checks for higher/composite cyclotomic reciprocity.
   Every accepted prime factor is below 2^64, where these seven Miller–
   Rabin bases are deterministic. A provisional larger factor is
   never counted; all accepted factorizations are checked by product.
   No finite test is used in the mathematical proof. */
const abs=x=>x<0n?-x:x;
const mod=(x,m)=>(x%m+m)%m;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function pw(a,e,m){let v=1n;a=mod(a,m);while(e){if(e&1n)v=v*a%m;a=a*a%m;e>>=1n}return v}
function prime(n){if(n<2n)return false;for(const p of [2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n]){if(n%p===0n)return n===p}let d=n-1n,s=0;while(!(d&1n)){d>>=1n;s++}for(let a of [2n,325n,9375n,28178n,450775n,9780504n,1795265022n]){a%=n;if(!a)continue;let x=pw(a,d,n);if(x===1n||x===n-1n)continue;let ok=false;for(let j=1;j<s;j++){x=x*x%n;if(x===n-1n){ok=true;break}}if(!ok)return false}return true}
function rho(n){if(n%2n===0n)return 2n;for(let c=1n;c<100n;c++){let x=2n,y=2n,d=1n;for(let i=0;i<200000;i++){x=(x*x+c)%n;y=(y*y+c)%n;y=(y*y+c)%n;d=gcd(x-y,n);if(d>1n)break}if(d>1n&&d<n)return d}throw Error("rho failed "+n)}
function factor(n){n=abs(n);let a=[];function rec(m){if(m===1n)return;if(prime(m)){a.push(m);return}const d=rho(m);rec(d);rec(m/d)}rec(n);a.sort((a,b)=>a<b?-1:a>b?1:0);const r=[];for(let p of a){if(r.length&&r.at(-1)[0]===p)r.at(-1)[1]++;else r.push([p,1])}return r}
function divisors(n){let out=[1];for(let [p0,e] of factor(BigInt(n))){let p=Number(p0), a=[...out],z=1;for(let j=1;j<=e;j++){z*=p;out.push(...a.map(x=>x*z))}}return out}
function mobius(n){let a=factor(BigInt(n));return a.some(([p,e])=>e>1)?0:(a.length%2===0?1:-1)}
function phi(n){let v=n;for(let [p,e] of factor(BigInt(n)))v=v*(p-1n)/p;return v}
function vord(n,p){if(n===0n)throw Error("valuation of zero");let k=0;while(n%p===0n){k++;n/=p}return k}
let polycache=new Map();
function cyclo2m(m){if(polycache.has(m))return polycache.get(m);let a=Array(m+1).fill(0n);a[0]=a[m]=1n;for(let d of divisors(m).sort((a,b)=>a-b)){if(d===m)continue;let g=cyclo2m(d);let n=a.length-g.length+1,r=a.slice(),q=Array(n).fill(0n);for(let j=n-1;j>=0;j--){q[j]=r[j+g.length-1];for(let k=0;k<g.length;k++)r[j+k]-=q[j]*g[k]}if(r.some(v=>v!==0n))throw Error("poly division");a=q}polycache.set(m,a);return a}
function deriv(x,c,m,l,s){let g=cyclo2m(m),D=g.length-1,f0=0n,f1=0n,f2=0n;for(let j=0;j<=D;j++){let k=BigInt(D-j),v=g[j]*x**BigInt(j)*c**k;f0+=v;f1+=k*v;f2+=k*(k-1n)/2n*v}if(mod(f0,l)!==0n)return mod(BigInt(D)-f1*pw(f0,l-2n,l),l);if(mod(f1,l)===0n)throw Error("singular derivative");let out=BigInt(D)-pw(2n,l-2n,l)-f2*pw(f1,l-2n,l);if(l===3n&&s===1)out+=(f0/3n)*pw(f1,l-2n,l);return mod(out,l)}
function Fval(x,c,M){let num=1n,den=1n;for(let d of divisors(M)){let u=mobius(M/d);const f=x**BigInt(d)+c**BigInt(d);if(u===1)num*=f;else if(u===-1)den*=f}if(num%den!==0n)throw Error("division");return num/den}
function orb(a,m){let b=mod(a,m),f=1;while(b!==1n){b=b*a%m;f++;if(f>Number(m)+1)throw Error("ord")};return f}
function chk(b0,n,c0,l0,s,m,maxBits=64){let b=BigInt(b0),c=BigInt(c0),l=BigInt(l0),x=b**BigInt(n);if(gcd(b,c)>1n||b%l===0n)return null;let h=vord(b**(l-1n)-1n,l);if(s<h)return null;let M=Number(l**BigInt(s))*m,H=l**BigInt(h);let F=Fval(x,c,M);if(F<=0n||F>=2n**BigInt(maxBits))return null;let fac;try{fac=factor(F)}catch(e){return null}if(fac.some(([p,e])=>p>=2n**64n))return null;if(fac.reduce((v,[p,e])=>v*p**BigInt(e),1n)!==F||fac.some(([p])=>!prime(p)))throw Error("unverified factorization");let B=0n;for(let[q,a]of factor(b)){let fs=orb(q,l**BigInt(s)),gs=phi(l**BigInt(s))/BigInt(fs);B+=BigInt(a)*gs*(q**BigInt(fs)-1n)/(l**BigInt(s))}B=mod(B,H);if(B===0n||vord(B,l)!==h-1)throw Error("B val");
let lhs=0n,count=0,qual=0,ramified=0,verbose=[];for(let[p,e]of fac){if(p===l)continue;let mm=BigInt(M);if(mm%p===0n)ramified++;while(mm%p===0n)mm/=p;if((p-1n)%mm!==0n)throw Error("bad p "+[b,n,c,l,s,m,p,F]);
let z=mod(-x*pw(c,p-2n,p),p);if(pw(z,mm,p)!==1n)throw Error("z order");
for(let[q,_]of factor(mm))if(pw(z,mm/q,p)===1n)throw Error("z exact");
let g=pw(z,BigInt(M)/H,p),target=pw(b,(p-1n)/H,p),w=1n,k=0n;while(w!==target&&k<H){w=w*g%p;k++}if(k===H)throw Error("k");
lhs+=BigInt(e)*k;count++;if(mod(BigInt(e)*k,H)!==0n){qual++;verbose.push([p.toString(),e,k.toString()])}}
lhs=mod(BigInt(m)*lhs,H);let coeff=deriv(x,c,m,l,s);let rhs=mod(B*coeff,H);if(lhs!==rhs)throw Error("MISMATCH "+JSON.stringify({b:b0,n,c:c0,l:l0,s,m,h,F:F.toString(),lhs:lhs.toString(),rhs:rhs.toString(),B:B.toString(),verbose}));if(rhs!==0n&&!qual)throw Error("no witness");return{h,count,qual,ramified,m,s,F:F.toString()}}

const stats={tested:0,skipped:0,factors:0,qualifying:0,high:0,composite:0,both:0,ramified:0};
function add(r){
 if(!r){stats.skipped++;return;}
 stats.tested++;stats.factors+=r.count;stats.qualifying+=r.qual;stats.ramified+=r.ramified;
 if(r.h>1)stats.high++;if(r.m>1)stats.composite++;if(r.h>1&&r.m>1)stats.both++;
}
for(let l of [3,5,7,11])for(let b of [2,4,5,7,8,10,11,13,14,17,19,20])if(b%l)
for(let n of [1,2])for(let c of [-7,-5,-3,-1,1,3,5,7]){
 if(gcd(BigInt(b),BigInt(c))>1n)continue;
 let h=vord(BigInt(b)**BigInt(l-1)-1n,BigInt(l));
 for(let s of [h,h+1])for(let m of [1,3,5,7,9,11,13,15,17,21,25,27,33,35])
 if(m%l){if(Number(BigInt(l)**BigInt(s))*m>900){stats.skipped++;continue;}add(chk(b,n,c,l,s,m));}
}
// The following seven large norms have all prime factors below 2^64.
// No large factor itself is certified by the Miller–Rabin routine.
for(let [b,c] of [[8,-1],[8,1],[8,3],[10,-1],[10,1],[10,3],[17,-1]]){
 const r=chk(b,1,c,3,2,5,125);if(!r)throw Error("expected verified larger example");
 add(r);
}
for(let l of [1093n,3511n]){
 let d=orb(2n,l),h=vord(2n**(l-1n)-1n,l);
 if(h!==2)throw Error("native h");
 let arr=[];
 for(let s of [h,h+1,h+2]){
   let L=l**BigInt(s),P=l**BigInt(h),f=BigInt(d)*l**BigInt(s-h),g=phi(L)/f;
   let B=mod(g*((pw(2n,f,L*P)-1n)/L),P);
   if(vord(B,l)!==h-1)throw Error("native coefficient");arr.push(B.toString());
 }
 console.log("base-two Wieferich auxiliary",l.toString(),"B_s modulo l^h",arr);
}
console.log("verified exact identities",stats);
