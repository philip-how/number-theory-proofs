// Exact local-coloring certificate. Run with Node.js (no dependencies).
const scan=(function(H=5,limit=1000,cap=18,enumerateUntil=200){
let P=[];for(let i=2;i<=limit;i++)if(P.every(p=>i%p!==0))P.push(i);
let SP=P.filter(p=>p<H),LP=P.filter(p=>p>=H),ix=new Map(LP.map((p,i)=>[p,i]));
function qr(p){let s=new Uint8Array(p);for(let x=1;x<p;x++)s[x*x%p]=1;return s}
const Q=LP.map(qr);
function l(pidx,x){let p=LP[pidx];return 1-Q[pidx][((x%p)+p)%p]}
let L=LP.map((p,i)=>Uint8Array.from(LP,(q,j)=>i===j?0:l(i,q)));
const shifts=[]; for(let j=2**Math.ceil(Math.log2(Math.max(4,(H-1)*LP.length+1)));j>=4;j/=2)shifts.push(BigInt(j));function parity(v){for(let j of shifts)v^=v>>j;return (0x6996>>Number(v&15n))&1}
function pat(p){let m=p;while(m<=H)m*=p;let set=new Set();for(let N=0;N<m;N++){let r=[0];for(let j=1;j<=H;j++){let t=(N+j)%m;if(!t)r=r.concat(r.map(x=>x|1<<(j-1)));else {let v=0;while(t%p===0){t/=p;v^=1}if(v)r=r.map(x=>x|1<<(j-1))}}r.forEach(x=>set.add(x))}return [...set]}
const pats=SP.map(pat),small=[];
for(let s=0;s<1<<SP.length;s++){
 let ks=[Array(H).fill(1)];
 for(let i=0;i<SP.length;i++)ks=ks.flatMap(k=>pats[i].filter(t=>parity(BigInt(t))===(s>>i&1)).map(t=>k.map((z,j)=>z*(t>>j&1?SP[i]:1))));
 small.push(ks)
}
const rhsMasks=small.map(ks=>Array.from({length:H-1},(_,j)=>SP.map(p=>ks.reduce((v,k,i)=>k[j]%p===0?v|(1n<<BigInt(i)):v,0n))));
let skips=[],possible=[],count=0,maxFree=0,systems=0,tuples=new Map(),support=new Set();
function process(a,D,s){
 let n=D.length,dim=(H-1)*n,Cmask=(1n<<BigInt(n))-1n,ks=small[s],ALLrhs=(1n<<BigInt(ks.length))-1n,active=ALLrhs;
 let bits=Array.from({length:dim},(_,i)=>1n<<BigInt(i));
 let basis=new Map(),ids=D.map(p=>ix.get(p));
 let sd=SP.reduce((v,p,i)=>v*(s>>i&1?p:1),1);
 for(let t=0;t<n;t++){
  let z=ids[t],v0=0n,M=0;
  for(let r=0;r<n;r++)if(L[z][ids[r]]){v0|=bits[r];M^=1}
  for(let j=0;j<H-1;j++){
   let v=v0<<BigInt(j*n),b=l(z,j-H+1),w=0n;
   for(let i=0;i<H-1;i++){
    let c=i===j?M^l(z,sd)^b:l(z,j-i)^b;
    if(i===j)for(let q=0;q<H;q++)if(q!==j)c^=l(z,q-j);
    if(c)v^=bits[i*n+t];
   }
   if(b)w=ALLrhs;for(let q=0;q<SP.length;q++)if(l(z,SP[q]))w^=rhsMasks[s][j][q];
   while(v){let t=v&-v,r=basis.get(t);if(!r){basis.set(t,[v,w]);break}v^=r[0];w^=r[1]}
   if(!v){active&=~w;if(!active)return false}
  }
 }
 systems++;
 let free=bits.filter(b=>!basis.has(b));maxFree=Math.max(maxFree,free.length);if(free.length>cap)return null;
 let found=false;
 for(let k=0;k<ks.length;k++)if(active>>BigInt(k)&1n){
  for(let f=0;f<2**free.length;f++){
   count++;
   let x=0n;for(let i=0;i<free.length;i++)if(f>>i&1)x|=free[i];
   for(let i=dim-1;i>=0;i--){let r=basis.get(bits[i]);if(r&&(Number(r[1]>>BigInt(k)&1n)^parity(r[0]&x)))x|=bits[i]}
   let C=[],mask=0n,bad=false;
   for(let j=0;j<H-1;j++){let v=x>>BigInt(j*n)&Cmask;if(mask&v){bad=true;break}C.push(v);mask|=v}
   if(bad)continue;C.push(Cmask^mask);
   let d=ks[k].map(BigInt);for(let j=0;j<H;j++)for(let i=0;i<n;i++)if(C[j]>>BigInt(i)&1n)d[j]*=BigInt(D[i]);
   if(a<=enumerateUntil){let key=d.join(',');if(!tuples.has(key))tuples.set(key,{d:d.map(String),a:[a]});else if(!tuples.get(key).a.includes(a))tuples.get(key).a.push(a)}
   if(C.filter(x=>x!==0n).length>=2){found=true;if(a>enumerateUntil)return true}
  }
 }
 return found;
}
for(let a=1;a<=limit;a++){
 let t=a;for(let p of P){if(t===1||p>t)break;while(t%p===0){t/=p;if(support.has(p))support.delete(p);else support.add(p)}}
 let D=[...support].filter(p=>p>=H).sort((a,b)=>a-b),s=SP.reduce((v,p,i)=>v+(support.has(p)?1<<i:0),0);
 let r=process(a,D,s);if(r===null)skips.push(a);if(r===true)possible.push(a)
}
return {H,limit,cap,enumerateUntil,possible,skips,count,maxFree,systems,tupleCount:tuples.size,tuples:[...tuples.values()]};
});

const assert=require("node:assert/strict");
function screen(tuples,H) {
 const mods=[1024,729,625,343,121,169,289,361];
 for(let q=5;q<=257;q++){let prime=true;for(let d=2;d*d<=q;d++)if(q%d===0){prime=false;break}if(prime)mods.push(q)}
 return tuples.filter(({d})=>mods.every(m=>{
  const residue=d.map(t=>{const a=Number(BigInt(t)%BigInt(m)),r=new Uint8Array(m);for(let x=0;x<m;x++)r[a*x*x%m]=1;return r});
  for(let N=0;N<m;N++)if(residue.every((p,j)=>p[(N+j+1)%m]))return true;
  return false;
 }));
}
function coverage(lo,hi){
 const primes=[];for(let p=2;p<=hi;p++)if(primes.every(q=>q*q>p||p%q!==0))primes.push(p);
 for(let a=lo;a<=hi;a++){
  const r=new Set();for(let p of primes){if(p>a)break;if(p<5)continue;let t=a,b=0;while(t){t=Math.floor(t/p);b^=t&1}if(b)r.add(p%24)}
  assert.equal(r.size,8,"missing class at "+a);
 }
}
const checks=[
 {H:4,limit:1000,small:102,possible:[7,8,9,11,12,15,16,17,20,21,28,29,34,41,60,62,87,102],free:7,tuples:154,survivors:97,canonical:"1,2,3",exceptions:["1,2,3,1","2,3,1,5","7,2,1,10","182,1,2,10659"]},
 {H:5,limit:1000,small:200,possible:[7,8,9,11,12,14,18,20,21,28,60,62,87,102],free:3,tuples:269,survivors:190,canonical:"1,2,3,1",exceptions:["1,2,3,1,5","2,3,1,5,6","3,1,5,6,7"]},
 {H:6,limit:1000,small:1000,possible:[11,12,14,15,16,17,18,28],free:7,tuples:1393,survivors:973,canonical:"1,2,3,1,5",exceptions:["1,2,3,1,5,6","2,3,1,5,6,7","3,1,5,6,7,2"]},
 {H:7,limit:1000,small:1000,possible:[11,12,15,16,18,28],free:4,tuples:1681,survivors:973,canonical:"1,2,3,1,5,6",exceptions:["1,2,3,1,5,6,7","2,3,1,5,6,7,2","3,1,5,6,7,2,1"]}
];
for(const c of checks) {
 const r=scan(c.H,c.limit,18,c.small);
 assert.deepEqual(r.skips,[]);
 assert.deepEqual(r.possible,c.possible);
 assert.equal(r.maxFree,c.free);
 assert.equal(r.tupleCount,c.tuples);
 const survivors=screen(r.tuples,c.H);
 assert.equal(survivors.length,c.survivors);
 const exceptions=survivors.filter(x=>x.d.slice(1).join(",")!==c.canonical).map(x=>x.d.join(","));
 assert.deepEqual(exceptions.sort(),c.exceptions.sort());
 if(c.H<=5)coverage(85,c.limit);
 console.log(JSON.stringify({...r,tuples:undefined,screenSurvivors:survivors.length,exceptions}));
}
let t={8:0,32:0};
for(const k of [8,32])for(let x=-7;x<=7;x++)for(let y=-10;y<=10;y++)for(let z=-4;z<=4;z++)if(2*x*x+y*y+k*z*z===91)t[k]++;
assert.deepEqual(t,{8:24,32:8});
console.log("Tunnell counts",t);

function chi(s,n){let b=0;if(n<0){b^=s&1;n=-n}while(n%2===0){b^=s>>1&1;n/=2}while(n%3===0){b^=s>>2&1;n/=3}assert.equal(n,1);return b}
const profiles=[];
for(let j=2;j<=4;j++)for(let k=j+1;k<=4;k++)for(let d of [1,2,3,6])for(let e of [1,2,3,6]){
 let possible=true,forced=[0,0,0,0];
 for(let s=0;s<8;s++){
  let owners=[1,2,3,4].filter(i=>i!==j&&i!==k&&chi(s,d)===chi(s,j-i)&&chi(s,e)===chi(s,k-i));
  if(!owners.length){possible=false;break}
  if(owners.length===1)forced[owners[0]-1]++;
 }
 if(possible)profiles.push([j,k,d,e,...forced]);
}
assert.deepEqual(profiles,[[2,3,1,2,4,0,0,0],[2,4,1,3,6,0,0,0],[3,4,1,2,0,6,0,0],[3,4,2,3,6,0,0,0]]);
console.log("Two-small profiles",profiles);
