// Exact local-coloring certificate for lengths 9 and 10. Node.js, no dependencies.
const directSolver=(function(H=5,limit=1000,cap=18,enumerateUntil=200){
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
 function back(k,x){for(let i=dim-1;i>=0;i--){let r=basis.get(bits[i]);if(r&&((k<0?0:Number(r[1]>>BigInt(k)&1n))^parity(r[0]&x)))x|=bits[i]}return x}
let nulls=[0n];for(let b of free){let z=back(-1,b);nulls=nulls.concat(nulls.map(y=>y^z))}
const ib=new Map(bits.map((b,i)=>[b,i])),packed=Array(dim).fill(0n),parts=Array(ks.length).fill(0n),ab=new Map();
for(let k=0;k<ks.length;k++){let t=1n<<BigInt(k);if(active&t)ab.set(t,k)}
for(let i=dim-1;i>=0;i--){let r=basis.get(bits[i]);if(r){let v=r[0]^bits[i],w=r[1]&active;while(v){let b=v&-v;w^=packed[ib.get(b)];v^=b}packed[i]=w;}}
for(let i=0;i<dim;i++){let v=packed[i];while(v){let b=v&-v;parts[ab.get(b)]|=bits[i];v^=b}}
for(let k=0;k<ks.length;k++)if(active>>BigInt(k)&1n){
  let x0=parts[k];
  for(let z of nulls){
   count++;
   let x=x0^z;
   let C=[],mask=0n,bad=false;
   for(let j=0;j<H-1;j++){let v=x>>BigInt(j*n)&Cmask;if(mask&v){bad=true;break}C.push(v);mask|=v}
   if(bad)continue;C.push(Cmask^mask);
   if(a>enumerateUntil){if(C.filter(x=>x!==0n).length>=2)return true;continue}let d=ks[k].map(BigInt);for(let j=0;j<H;j++)for(let i=0;i<n;i++)if(C[j]>>BigInt(i)&1n)d[j]*=BigInt(D[i]);
   if(a<=enumerateUntil){let key=d.join(',');if(!tuples.has(key))tuples.set(key,{d:d.map(String),a:[a]});else if(!tuples.get(key).a.includes(a))tuples.get(key).a.push(a)}
   if(C.filter(x=>x!==0n).length>=2){found=true;if(a>enumerateUntil)return true}
  }
 }
 return found;
}
for(let a=1;a<=limit;a++){
 let t=a;for(let p of P){if(t===1||p>t)break;while(t%p===0){t/=p;if(support.has(p))support.delete(p);else support.add(p)}}
 let D=[...support].filter(p=>p>=H).sort((a,b)=>a-b),s=SP.reduce((v,p,i)=>v+(support.has(p)?1<<i:0),0);
 let r=process(a,D,s);if(r===null)skips.push(a);if(r===true)possible.push(a);
}
return {H,limit,cap,enumerateUntil,possible,skips,count,maxFree,systems,tupleCount:tuples.size,tuples:[...tuples.values()]};
});
const pairSolver=(function(H=8,limit=1000,cap=18,enumerateUntil=1000){
if(H%2)throw Error("even length only");
const G=H/2,P=[];for(let i=2;i<=limit;i++)if(P.every(p=>i%p))P.push(i);
const SP=P.filter(p=>p<H),LP=P.filter(p=>p>=H),ix=new Map(LP.map((p,i)=>[p,i]));
const QR=LP.map(p=>{let s=new Uint8Array(p);for(let x=1;x<p;x++)s[x*x%p]=1;return s});
function l(z,x){let p=LP[z];return 1-QR[z][(x%p+p)%p]}
const L=LP.map((p,i)=>Uint8Array.from(LP,(q,j)=>i===j?0:l(i,q)));
const shifts=[];for(let h=2**Math.ceil(Math.log2(Math.max(4,(G-1)*LP.length+1)));h>=4;h/=2)shifts.push(BigInt(h));
function par(x){for(let h of shifts)x^=x>>h;return 0x6996>>Number(x&15n)&1}
function patterns(p){let m=p;while(m<=H)m*=p;let S=new Set();for(let N=0;N<m;N++){let r=[0];for(let j=0;j<H;j++){let t=(N+j+1)%m;if(!t)r=r.concat(r.map(x=>x|1<<j));else{let v=0;while(t%p===0){t/=p;v^=1}if(v)r=r.map(x=>x|1<<j)}}r.forEach(v=>S.add(v))}return [...S]}
const pat=SP.map(patterns),small=[];
for(let s=0;s<1<<SP.length;s++){
 let ks=[Array(H).fill(1)];
 for(let i=0;i<SP.length;i++)ks=ks.flatMap(k=>pat[i].filter(t=>par(BigInt(t))===(s>>i&1)).map(t=>k.map((v,j)=>v*(t>>j&1?SP[i]:1))));
 let dict=new Map();
 for(let k of ks){let K=Array.from({length:G},(_,i)=>SP.reduce((v,p)=>v*((k[i]%p===0)!==(k[H-1-i]%p===0)?p:1),1)),id=K.join(',');if(!dict.has(id))dict.set(id,{K,ks:[]});dict.get(id).ks.push(k)}
 small.push([...dict.values()]);
}
let solverCalls=0,skips=[],possible=[],maxFree=0,sv=[0,0],tuples=new Map(),support=new Set();
function packed(rows,n,nrhs,callback){
 solverCalls++;
 const bits=Array.from({length:n},(_,i)=>1n<<BigInt(i)),basis=new Map();
 let active=(1n<<BigInt(nrhs))-1n;
 for(let [v,w] of rows){while(v){let b=v&-v,r=basis.get(b);if(!r){basis.set(b,[v,w]);break}v^=r[0];w^=r[1]}if(!v){active&=~w;if(!active)return false}}
 const free=bits.filter(b=>!basis.has(b));maxFree=Math.max(maxFree,free.length);if(free.length>cap)return null;
 function back(k,x){for(let i=n-1;i>=0;i--){let r=basis.get(bits[i]);if(r&&((k<0?0:Number(r[1]>>BigInt(k)&1n))^par(r[0]&x)))x|=bits[i]}return x}
 let nulls=[0n];for(let b of free){let X=back(-1,b);nulls=nulls.concat(nulls.map(y=>y^X))}
 for(let k=0;k<nrhs;k++)if(active>>BigInt(k)&1n){let x=back(k,0n);for(let y of nulls)if(callback(k,x^y))return true}
 return false;
}
function rhs(values,z,j,offset){let w=0n;for(let k=0;k<values.length;k++)if(l(z,offset)^l(z,values[k][j]))w|=1n<<BigInt(k);return w}
function process(a,D,s){
 let n=D.length,all=(1n<<BigInt(n))-1n,groups=small[s],Gdim=(G-1)*n,ids=D.map(p=>ix.get(p)),bits=Array.from({length:n},(_,i)=>1n<<BigInt(i)),R=ids.map(z=>ids.reduce((v,q,i)=>L[z][q]?v|bits[i]:v,0n));
 let sd=SP.reduce((v,p,i)=>v*(s>>i&1?p:1),1),rows=[];
 const delta=(g,i)=>(g-i)*(H-1-g-i);
 for(let t=0;t<n;t++){
  let z=ids[t],M=par(R[t]);
  for(let g=0;g<G-1;g++){
    let b=l(z,delta(g,G-1)),v=R[t]<<BigInt(g*n);
    for(let i=0;i<G-1;i++){
      let c=i===g?M^l(z,sd)^b:l(z,delta(g,i))^b;
      if(i===g)for(let h=0;h<G;h++)if(h!==g)c^=l(z,delta(h,g));
      if(c)v^=bits[t]<<BigInt(i*n);
    }
    rows.push([v,rhs(groups.map(x=>x.K),z,g,delta(g,G-1))]);
  }
 }
 let skipped=false,found=false;
 let result=packed(rows,Gdim,groups.length,(k,X)=>{
  sv[0]++;
  let C=[],mask=0n;
  for(let j=0;j<G-1;j++){let v=X>>BigInt(j*n)&all;if(mask&v)return false;C.push(v);mask|=v}C.push(all^mask);
  const {K,ks}=groups[k],orows=[];
  for(let t=0;t<n;t++){
   let z=ids[t],i=C.findIndex(v=>v&bits[t]);
   for(let g=0;g<G;g++){
     let v=R[t]&C[g],offset=g-(H-1-i);
     if(g===i){if(par(v)^l(z,-1)^l(z,K[g]))v^=bits[t]}
     else if(l(z,g-i)^l(z,offset))v^=bits[t];
     orows.push([v,rhs(ks,z,g,offset)]);
   }
  }
  let res=packed(orows,n,ks.length,(q,Y)=>{
    sv[1]++;
    let colors=Array(H).fill(0n);for(let j=0;j<G;j++){colors[j]=C[j]&Y;colors[H-1-j]=C[j]&(all^Y)}
    // Check all original symbol equations for each one-hot candidate.
    for(let t=0;t<n;t++){let i=colors.findIndex(v=>v&bits[t]);for(let j=0;j<H;j++)if(j!==i&&(par(R[t]&colors[j])^l(ids[t],ks[q][j]))!==l(ids[t],j-i))throw Error("symbol mismatch")}
    let d=ks[q].map(BigInt);for(let j=0;j<H;j++)for(let t=0;t<n;t++)if(colors[j]&bits[t])d[j]*=BigInt(D[t]);
    if(a<=enumerateUntil){let key=d.join(',');if(!tuples.has(key))tuples.set(key,{d:d.map(String),a:[a]});else if(!tuples.get(key).a.includes(a))tuples.get(key).a.push(a)}
    if(colors.filter(x=>x!==0n).length>=2){found=true;if(a>enumerateUntil)return true}
    return false;
  });
  if(res===null)skipped=true;
  return res===true;
 });
 if(result===null||skipped)return null;return found;
}
for(let a=1;a<=limit;a++){
 let t=a;for(let p of P){if(t===1||p>t)break;while(t%p===0){t/=p;if(support.has(p))support.delete(p);else support.add(p)}}
 let D=[...support].filter(p=>p>=H).sort((a,b)=>a-b),s=SP.reduce((v,p,i)=>v+(support.has(p)?1<<i:0),0);
 let res=process(a,D,s);if(res===null)skips.push(a);else if(res)possible.push(a);
 
}
return {H,limit,possible,skips,maxFree,solverCalls,sv,tupleCount:tuples.size,tuples:[...tuples.values()]};
});

const assert=require("node:assert/strict");
function screen(tuples) {
 const mods=[1024,729,625,343,121,169,289,361];
 for(let q=5;q<=257;q++){let prime=true;for(let d=2;d*d<=q;d++)if(q%d===0){prime=false;break}if(prime)mods.push(q)}
 return tuples.filter(({d})=>mods.every(m=>{
  const residue=d.map(t=>{const a=Number(BigInt(t)%BigInt(m)),r=new Uint8Array(m);for(let x=0;x<m;x++)r[a*x*x%m]=1;return r});
  for(let N=0;N<m;N++)if(residue.every((p,j)=>p[(N+j+1)%m]))return true;
  return false;
 }));
}
function fixedOwners(H,canon) {
 const P=[];for(let n=2;n<=1000;n++)if(P.every(p=>n%p))P.push(n);
 const S=P.filter(p=>p<H),K=Array.from({length:1<<S.length},(_,i)=>S.reduce((v,p,j)=>v*(i>>j&1?p:1),1));
 const Q=new Map(P.filter(p=>p>=H).map(p=>[p,new Set(Array.from({length:(p-1)/2},(_,i)=>(i+1)**2%p))]));
 const valid=S.map(p=>{let m=p**4,z=new Set();for(let N=0;N<m;N++){let masks=[0];for(let j=0;j<H;j++){let t=(N+j+1)%m;if(!t)masks=masks.concat(masks.map(x=>x|1<<j));else{let b=0;while(t%p===0){t/=p;b^=1}if(b)masks=masks.map(x=>x|1<<j)}}masks.forEach(x=>z.add(x))}return z});
 const tuples=new Set();
 for(let a=101;a<=1000;a++){
  const D=P.filter(p=>{let t=a,b=0;while(t){t=Math.floor(t/p);b^=t&1}return b}),L=D.filter(p=>p>=H),s=S.reduce((v,p,i)=>v|(D.includes(p)?1<<i:0),0);
  const owner=L.reduce((v,p)=>v*BigInt(p),1n);
  for(let i=0;i<H;i++){
   const opts=Array.from({length:H},(_,j)=>j===i?[0]:K.map((k,idx)=>({k,idx})).filter(({k})=>L.every(p=>Q.get(p).has(k%p)===Q.get(p).has(((j-i)%p+p)%p))).map(x=>x.idx));
   let choices=[[]];for(let o of opts)choices=choices.flatMap(t=>o.map(x=>[...t,x]));
   for(let b of choices){
    b[i]=b.reduce((v,x)=>v^x,s);
    if(S.some((p,t)=>!valid[t].has(b.reduce((v,x,j)=>v|(x>>t&1?1<<j:0),0))))continue;
    const d=b.map((x,j)=>String(BigInt(K[x])*(j===i?owner:1n)));assert.equal(d.slice(1).join(','),canon);tuples.add(d.join(','));
   }
  }
 }
 assert.equal(tuples.size,879);return tuples.size;
}
const cases=[
 {H:9,possible:[14,15,16],small:17157,canon:"1,2,3,1,5,6,7,2",exceptions:["1,2,3,1,5,6,7,2,1","2,3,1,5,6,7,2,1,10"]},
 {H:10,possible:[14],small:24244,canon:"1,2,3,1,5,6,7,2,1",exceptions:["1,2,3,1,5,6,7,2,1,10","2,3,1,5,6,7,2,1,10,11"]}
];
for(const c of cases){
 const r=directSolver(c.H,1000,18,100);assert.deepEqual(r.possible,c.possible);assert.deepEqual(r.skips,[]);assert.equal(r.tupleCount,c.small);
 const s=screen(r.tuples);assert.equal(s.length,93);assert.deepEqual(s.filter(t=>t.d.slice(1).join(',')!==c.canon).map(t=>t.d.join(',')).sort(),c.exceptions);
 const distinct=fixedOwners(c.H,c.canon);
 console.log(JSON.stringify({...r,tuples:undefined,smallSurvivors:s.length,constantBeyond100:distinct}));
}
const c=cases[1],r=pairSolver(10,1000,18,1000);assert.deepEqual(r.possible,c.possible);assert.deepEqual(r.skips,[]);assert.equal(r.maxFree,3);assert.equal(r.solverCalls,4311);assert.deepEqual(r.sv,[193332,32518]);assert.equal(r.tupleCount,25123);
const s=screen(r.tuples);assert.equal(s.length,972);assert.deepEqual(s.filter(t=>t.d.slice(1).join(',')!==c.canon).map(t=>t.d.join(',')).sort(),c.exceptions);
console.log(JSON.stringify({...r,tuples:undefined,screened:s.length}));
