// Exact independent length-four upper-index extension. Node.js, no dependencies.
const assert=require('node:assert/strict');
const triangular=(function (Amax=1000, cap=20, start=1) {
const primes=[];for(let p=2;p<=Amax;p++)if(primes.every(q=>q*q>p||p%q!==0))primes.push(p);
const U=primes.filter(p=>p>=5),idx=new Map(U.map((p,i)=>[p,i]));
function leg(x,p){x=((x%p)+p)%p;let t=1,b=x,k=(p-1)/2;while(k){if(k%2)t=t*b%p;b=b*b%p;k=Math.floor(k/2)}return t===1?0:1}
const Q=U.map(p=>Uint8Array.from(U,q=>p===q?0:leg(q,p)));
const L=U.map(p=>Object.fromEntries([-3,-2,-1,1,2,3,6].map(q=>[q,leg(q,p)])));
const maxShift=2**Math.ceil(Math.log2(U.length+1));const shifts=[];for(let j=maxShift;j>=4;j>>=1)shifts.push(BigInt(j));
function par(v){for(let j of shifts)v^=v>>j;return (0x6996>>(Number(v&15n)))&1}
function pat(p,k){let pk=p**k,s=new Set();for(let N=0;N<pk;N++){let masks=[0];for(let j=1;j<=4;j++){let r=(N+j)%pk,v=0;if(!r){masks=masks.flatMap(t=>[t,t|(1<<(j-1))]);continue}while(r%p===0){r/=p;v^=1}if(v)masks=masks.map(t=>t|(1<<(j-1)))}masks.forEach(t=>s.add(t))}return [...s]}
const P2=pat(2,3),P3=pat(3,2),small=[];
for(let s=0;s<4;s++){small[s]=[];for(let u of P2)for(let v of P3)if((par(BigInt(u))|2*par(BigInt(v)))===s)small[s].push(Array.from({length:4},(_,i)=>2**((u>>i)&1)*3**((v>>i)&1)))}
let rankHistogram={},maxnull=0,states=0,systems=0;
function each(D,s){
 const m=D.length,ks=small[s],bits=Array.from({length:m},(_,i)=>1n<<BigInt(i)),ALL=(1n<<BigInt(m))-1n,ids=D.map(p=>idx.get(p));
 let A=0n,B=0n,C=0n,T=[],F=[];
 for(let i=0;i<m;i++){
 let t=ids[i],p=D[i],l=L[t],R=0n,M=0;
 for(let h=0;h<m;h++)if(Q[t][ids[h]]){R|=bits[h];M^=1}
 if(l[-1])A|=bits[i];if(l[2])B|=bits[i];if(l[3])C|=bits[i];
 if(M^leg((s&1?2:1)*(s&2?3:1),p))R|=bits[i];
 T.push(R);F.push(R^(l[-1]?bits[i]:0n));
 }
 function factor(rows){
 const pivots=new Map(),constraints=[];
 for(let i=0;i<m;i++){let v=rows[i],r=bits[i];while(v){let b=v&-v,old=pivots.get(b);if(!old){pivots.set(b,[v,r]);break}v^=old[0];r^=old[1]}if(!v)constraints.push(r)}
 const free=bits.filter(b=>!pivots.has(b));
 function back(rhs,x){for(let i=m-1;i>=0;i--){let old=pivots.get(bits[i]);if(old){let [v,r]=old;if(par(r&rhs)^par(v&x))x|=bits[i]}}return x}
 const nullBasis=free.map(b=>back(0n,b));
 function sols(rhs){if(constraints.some(r=>par(r&rhs)))return [];let out=[back(rhs,0n)];for(let x of nullBasis)out=out.concat(out.map(y=>y^x));return out;}
 return {nullity:free.length,sols};
 }
 const ff=factor(F),gg=factor(T);const nullity=2*ff.nullity+gg.nullity;
 maxnull=Math.max(maxnull,nullity);rankHistogram[nullity]=(rankHistogram[nullity]??0)+1;systems++;
 if(nullity>cap)return 'skip';
 for(let k of ks){
 let b1=0n,b2=0n,b3=0n;
 for(let i=0;i<m;i++){let l=L[ids[i]];if(l[-3]^l[k[0]])b1|=bits[i];if(l[-2]^l[k[1]])b2|=bits[i];if(l[-1]^l[k[2]])b3|=bits[i]}
 for(let w of ff.sols(b2^b3))for(let v of gg.sols(b1^b3^((A^C)&w)))for(let u of ff.sols(b3^((A^B)&v)^(A&w))){
 states++;let c1=u^v,c2=u^w,c3=u;if((c1&c2)||(c1&c3)||(c2&c3))continue;let c4=ALL^(c1|c2|c3);
 if([c1,c2,c3,c4].filter(x=>x!==0n).length>=2)return 'possible';
 }
 }
 return 'excluded';
}
let cache=new Map(),possibleA=[],excludedA=[],skipA=[],residueFail=[];
for(let a=start;a<=Amax;a++){
let d=[];for(let p of primes){if(p>a)break;let v=0,t=a;while(t){t=Math.floor(t/p);v^=t&1}if(v)d.push(p)}
let s=(d.includes(2)?1:0)|(d.includes(3)?2:0),D=d.filter(p=>p>=5);if(new Set(D.map(p=>p%24)).size!==8)residueFail.push(a);
let key=d.join(','),r=cache.get(key);if(!r){r=each(D,s);cache.set(key,r)}
(r==='possible'?possibleA:r==='excluded'?excludedA:skipA).push(a)
}
return {start,Amax,cap,systems,states,maxnull,rankHistogram,excluded:excludedA.length,possible:possibleA.length,skips:skipA.length,possibleA,skipA,residueFail};
});
const quadratic=(function (Amax=1000, cap=20, start=1) {
const primes=[];for(let p=2;p<=Amax;p++)if(primes.every(q=>q*q>p||p%q!==0))primes.push(p);
const U=primes.filter(p=>p>=5),idx=new Map(U.map((p,i)=>[p,i]));
function leg(x,p){x=((x%p)+p)%p;let t=1,b=x,k=(p-1)/2;while(k){if(k%2)t=t*b%p;b=b*b%p;k=Math.floor(k/2)}return t===1?0:1}
const Q=U.map(p=>Uint8Array.from(U,q=>p===q?0:leg(q,p)));
const L=U.map(p=>Object.fromEntries([-3,-2,-1,1,2,3,6].map(q=>[q,leg(q,p)])));
const maxShift=2**Math.ceil(Math.log2(U.length+1));const shifts=[];for(let j=maxShift;j>=4;j>>=1)shifts.push(BigInt(j));
function par(v){for(let j of shifts)v^=v>>j;return (0x6996>>(Number(v&15n)))&1}
function pat(p,k){let pk=p**k,s=new Set();for(let N=0;N<pk;N++){let masks=[0];for(let j=1;j<=4;j++){let r=(N+j)%pk,v=0;if(!r){masks=masks.flatMap(t=>[t,t|(1<<(j-1))]);continue}while(r%p===0){r/=p;v^=1}if(v)masks=masks.map(t=>t|(1<<(j-1)))}masks.forEach(t=>s.add(t))}return [...s]}
const P2=pat(2,3),P3=pat(3,2),small=[];
for(let s=0;s<4;s++){small[s]=[];for(let u of P2)for(let v of P3)if((par(BigInt(u))|2*par(BigInt(v)))===s)small[s].push(Array.from({length:4},(_,i)=>2**((u>>i)&1)*3**((v>>i)&1)))}
let rankHistogram={},maxnull=0,states=0,systems=0;
function each(D,s){
 const m=D.length,ks=small[s],bits=Array.from({length:m},(_,i)=>1n<<BigInt(i)),ALL=(1n<<BigInt(m))-1n,ids=D.map(p=>idx.get(p));
 let A=0n,B=0n,C=0n,T=[],F=[];
 for(let i=0;i<m;i++){
 let t=ids[i],p=D[i],l=L[t],R=0n,M=0;
 for(let h=0;h<m;h++)if(Q[t][ids[h]]){R|=bits[h];M^=1}
 if(l[-1])A|=bits[i];if(l[2])B|=bits[i];if(l[3])C|=bits[i];
 if(M^leg((s&1?2:1)*(s&2?3:1),p))R|=bits[i];
 T.push(R);F.push(R^(l[-1]?bits[i]:0n));
 }
 function factor(rows){
 const pivots=new Map(),constraints=[];
 for(let i=0;i<m;i++){let v=rows[i],r=bits[i];while(v){let b=v&-v,old=pivots.get(b);if(!old){pivots.set(b,[v,r]);break}v^=old[0];r^=old[1]}if(!v)constraints.push(r)}
 const free=bits.filter(b=>!pivots.has(b));
 function back(rhs,x){for(let i=m-1;i>=0;i--){let old=pivots.get(bits[i]);if(old){let [v,r]=old;if(par(r&rhs)^par(v&x))x|=bits[i]}}return x}
 const nullBasis=free.map(b=>back(0n,b));
 function sols(rhs){if(constraints.some(r=>par(r&rhs)))return [];let out=[back(rhs,0n)];for(let x of nullBasis)out=out.concat(out.map(y=>y^x));return out;}
 return {nullity:free.length,sols};
 }
 const ff=factor(F),gg=factor(T);const nullity=ff.nullity+gg.nullity;
 maxnull=Math.max(maxnull,nullity);rankHistogram[nullity]=(rankHistogram[nullity]??0)+1;systems++;
 if(nullity>cap)return 'skip';
 for(let k of ks){
 let b1=0n,b2=0n,b3=0n;
 for(let i=0;i<m;i++){let l=L[ids[i]];if(l[-3]^l[k[0]])b1|=bits[i];if(l[-2]^l[k[1]])b2|=bits[i];if(l[-1]^l[k[2]])b3|=bits[i]}
 for(let w of ff.sols(b2^b3))for(let v of gg.sols(b1^b3^((A^C)&w))){
 states++;let u=v&w,rhs=b3^((A^B)&v)^(A&w);let ok=true;for(let i=0;i<m;i++)if(par(F[i]&u)!==((rhs&bits[i])?1:0)){ok=false;break}if(!ok)continue;
 let c1=u^v,c2=u^w,c3=u,c4=ALL^(c1|c2|c3);
 if([c1,c2,c3,c4].filter(x=>x!==0n).length>=2)return 'possible';
 }
 }
 return 'excluded';
}
let cache=new Map(),possibleA=[],excludedA=[],skipA=[],residueFail=[];
for(let a=start;a<=Amax;a++){
let d=[];for(let p of primes){if(p>a)break;let v=0,t=a;while(t){t=Math.floor(t/p);v^=t&1}if(v)d.push(p)}
let s=(d.includes(2)?1:0)|(d.includes(3)?2:0),D=d.filter(p=>p>=5);if(new Set(D.map(p=>p%24)).size!==8)residueFail.push(a);
let key=d.join(','),r=cache.get(key);if(!r){r=each(D,s);cache.set(key,r)}
(r==='possible'?possibleA:r==='excluded'?excludedA:skipA).push(a)
}
return {start,Amax,cap,systems,states,maxnull,rankHistogram,excluded:excludedA.length,possible:possibleA.length,skips:skipA.length,possibleA,skipA,residueFail};
});
const transpose=(function (Amax=1000, cap=20, start=1) {
const primes=[];for(let p=2;p<=Amax;p++)if(primes.every(q=>q*q>p||p%q!==0))primes.push(p);
const U=primes.filter(p=>p>=5),idx=new Map(U.map((p,i)=>[p,i]));
function leg(x,p){x=((x%p)+p)%p;let t=1,b=x,k=(p-1)/2;while(k){if(k%2)t=t*b%p;b=b*b%p;k=Math.floor(k/2)}return t===1?0:1}
const Q=U.map(p=>Uint8Array.from(U,q=>p===q?0:leg(q,p)));
const L=U.map(p=>Object.fromEntries([-3,-2,-1,1,2,3,6].map(q=>[q,leg(q,p)])));
const maxShift=2**Math.ceil(Math.log2(U.length+1));const shifts=[];for(let j=maxShift;j>=4;j>>=1)shifts.push(BigInt(j));
function par(v){for(let j of shifts)v^=v>>j;return (0x6996>>(Number(v&15n)))&1}
function pat(p,k){let pk=p**k,s=new Set();for(let N=0;N<pk;N++){let masks=[0];for(let j=1;j<=4;j++){let r=(N+j)%pk,v=0;if(!r){masks=masks.flatMap(t=>[t,t|(1<<(j-1))]);continue}while(r%p===0){r/=p;v^=1}if(v)masks=masks.map(t=>t|(1<<(j-1)))}masks.forEach(t=>s.add(t))}return [...s]}
const P2=pat(2,3),P3=pat(3,2),small=[];
for(let s=0;s<4;s++){small[s]=[];for(let u of P2)for(let v of P3)if((par(BigInt(u))|2*par(BigInt(v)))===s)small[s].push(Array.from({length:4},(_,i)=>2**((u>>i)&1)*3**((v>>i)&1)))}
let rankHistogram={},maxnull=0,states=0,systems=0;
function each(D,s){
 const m=D.length,ks=small[s],bits=Array.from({length:m},(_,i)=>1n<<BigInt(i)),ALL=(1n<<BigInt(m))-1n,ids=D.map(p=>idx.get(p));
 let A=0n,B=0n,C=0n,T=[],F=[];
 for(let i=0;i<m;i++){
 let t=ids[i],p=D[i],l=L[t],R=0n,M=0;
 for(let h=0;h<m;h++)if(Q[t][ids[h]]){R|=bits[h];M^=1}
 if(l[-1])A|=bits[i];if(l[2])B|=bits[i];if(l[3])C|=bits[i];
 if(M^leg((s&1?2:1)*(s&2?3:1),p))R|=bits[i];
 T.push(R);F.push(R^(l[-1]?bits[i]:0n));
 }
 function factor(rows){
 const pivots=new Map(),constraints=[];
 for(let i=0;i<m;i++){let v=rows[i],r=bits[i];while(v){let b=v&-v,old=pivots.get(b);if(!old){pivots.set(b,[v,r]);break}v^=old[0];r^=old[1]}if(!v)constraints.push(r)}
 const free=bits.filter(b=>!pivots.has(b));
 function back(rhs,x){for(let i=m-1;i>=0;i--){let old=pivots.get(bits[i]);if(old){let [v,r]=old;if(par(r&rhs)^par(v&x))x|=bits[i]}}return x}
 const nullBasis=free.map(b=>back(0n,b));
 function sols(rhs){if(constraints.some(r=>par(r&rhs)))return [];let out=[back(rhs,0n)];for(let x of nullBasis)out=out.concat(out.map(y=>y^x));return out;}
 function trans(rhs){let x=0n;while(rhs){let b=rhs&-rhs,old=pivots.get(b);if(!old)return [];rhs^=old[0];x^=old[1]}let out=[x];for(let c of constraints)out=out.concat(out.map(y=>y^c));return out}
 return {nullity:free.length,sols,trans};
 }
 const gg=factor(T);if(2*gg.nullity-1>cap)return 'skip';
 function fsols(rhs){return [...gg.trans(rhs).filter(x=>!par(A&x)),...gg.trans(rhs^A).filter(x=>par(A&x))]}
 const ff={nullity:Math.log2(fsols(0n).length),sols:fsols};const nullity=ff.nullity+gg.nullity;
 maxnull=Math.max(maxnull,nullity);rankHistogram[nullity]=(rankHistogram[nullity]??0)+1;systems++;
 if(nullity>cap)return 'skip';
 for(let k of ks){
 let b1=0n,b2=0n,b3=0n;
 for(let i=0;i<m;i++){let l=L[ids[i]];if(l[-3]^l[k[0]])b1|=bits[i];if(l[-2]^l[k[1]])b2|=bits[i];if(l[-1]^l[k[2]])b3|=bits[i]}
 for(let w of ff.sols(b2^b3))for(let v of gg.sols(b1^b3^((A^C)&w))){
 states++;let u=v&w,rhs=b3^((A^B)&v)^(A&w);let ok=true;for(let i=0;i<m;i++)if(par(F[i]&u)!==((rhs&bits[i])?1:0)){ok=false;break}if(!ok)continue;
 let c1=u^v,c2=u^w,c3=u,c4=ALL^(c1|c2|c3);
 if([c1,c2,c3,c4].filter(x=>x!==0n).length>=2)return 'possible';
 }
 }
 return 'excluded';
}
let cache=new Map(),possibleA=[],excludedA=[],skipA=[],residueFail=[];
for(let a=start;a<=Amax;a++){
let d=[];for(let p of primes){if(p>a)break;let v=0,t=a;while(t){t=Math.floor(t/p);v^=t&1}if(v)d.push(p)}
let s=(d.includes(2)?1:0)|(d.includes(3)?2:0),D=d.filter(p=>p>=5);if(new Set(D.map(p=>p%24)).size!==8)residueFail.push(a);
let key=d.join(','),r=cache.get(key);if(!r){r=each(D,s);cache.set(key,r)}
(r==='possible'?possibleA:r==='excluded'?excludedA:skipA).push(a)
}
return {start,Amax,cap,systems,states,maxnull,rankHistogram,excluded:excludedA.length,possible:possibleA.length,skips:skipA.length,possibleA,skipA,residueFail};
});
const blocked=(function (Amax=1000, cap=20, start=1) {
const primes=[];for(let p=2;p<=Amax;p++)if(primes.every(q=>q*q>p||p%q!==0))primes.push(p);
const U=primes.filter(p=>p>=5),idx=new Map(U.map((p,i)=>[p,i]));
function leg(x,p){x=((x%p)+p)%p;let t=1,b=x,k=(p-1)/2;while(k){if(k%2)t=t*b%p;b=b*b%p;k=Math.floor(k/2)}return t===1?0:1}
const Q=U.map(p=>Uint8Array.from(U,q=>p===q?0:leg(q,p)));
const L=U.map(p=>Object.fromEntries([-3,-2,-1,1,2,3,6].map(q=>[q,leg(q,p)])));
const maxShift=2**Math.ceil(Math.log2(U.length+1));const shifts=[];for(let j=maxShift;j>=4;j>>=1)shifts.push(BigInt(j));
function par(v){for(let j of shifts)v^=v>>j;return (0x6996>>(Number(v&15n)))&1}
function pat(p,k){let pk=p**k,s=new Set();for(let N=0;N<pk;N++){let masks=[0];for(let j=1;j<=4;j++){let r=(N+j)%pk,v=0;if(!r){masks=masks.flatMap(t=>[t,t|(1<<(j-1))]);continue}while(r%p===0){r/=p;v^=1}if(v)masks=masks.map(t=>t|(1<<(j-1)))}masks.forEach(t=>s.add(t))}return [...s]}
const P2=pat(2,3),P3=pat(3,2),small=[];
for(let s=0;s<4;s++){small[s]=[];for(let u of P2)for(let v of P3)if((par(BigInt(u))|2*par(BigInt(v)))===s)small[s].push(Array.from({length:4},(_,i)=>2**((u>>i)&1)*3**((v>>i)&1)))}
let rankHistogram={},maxnull=0,states=0,systems=0;
function each(D,s){
 const m=D.length,ks=small[s],bits=Array.from({length:m},(_,i)=>1n<<BigInt(i)),ALL=(1n<<BigInt(m))-1n,ids=D.map(p=>idx.get(p));
 let A=0n,B=0n,C=0n,T=[],F=[];
 for(let i=0;i<m;i++){
 let t=ids[i],p=D[i],l=L[t],R=0n,M=0;
 for(let h=0;h<m;h++)if(Q[t][ids[h]]){R|=bits[h];M^=1}
 if(l[-1])A|=bits[i];if(l[2])B|=bits[i];if(l[3])C|=bits[i];
 if(M^leg((s&1?2:1)*(s&2?3:1),p))R|=bits[i];
 T.push(R);F.push(R^(l[-1]?bits[i]:0n));
 }
 function factor(rows){
 const pivots=new Map(),constraints=[],V=rows.slice(),E=bits.slice();let pos=0;
 const block=6;
 for(let start=0;start<m&&pos<m;start+=block){
  const len=Math.min(block,m-start),mask=(1n<<BigInt(len))-1n,sh=BigInt(start),P=new Uint16Array(m),comb=new Uint16Array(m);
  const tabV=[0n],tabE=[0n];let nblock=0;
  for(let j=pos;j<m;j++)P[j]=Number((V[j]>>sh)&mask);
  for(let i=0;i<len;i++){
   const b=1<<i;let j=pos;while(j<m&&!(P[j]&b))j++;
   if(j===m)continue;
   if(j!==pos){[V[j],V[pos]]=[V[pos],V[j]];[E[j],E[pos]]=[E[pos],E[j]];[P[j],P[pos]]=[P[pos],P[j]];[comb[j],comb[pos]]=[comb[pos],comb[j]]}
   V[pos]^=tabV[comb[pos]];E[pos]^=tabE[comb[pos]];
   pivots.set(bits[start+i],[V[pos],E[pos]]);
   let q=P[pos],oldlen=tabV.length;for(let k=0;k<oldlen;k++){tabV.push(tabV[k]^V[pos]);tabE.push(tabE[k]^E[pos])}
   const cb=1<<nblock;nblock++;pos++;
   for(let j=pos;j<m;j++)if(P[j]&b){P[j]^=q;comb[j]^=cb}
  }
  for(let j=pos;j<m;j++)if(comb[j]){V[j]^=tabV[comb[j]];E[j]^=tabE[comb[j]]}
 }
 for(let j=pos;j<m;j++){if(V[j])throw Error('nonzero dependent row');constraints.push(E[j])}
 const free=bits.filter(b=>!pivots.has(b));
 function back(rhs,x){for(let i=m-1;i>=0;i--){let old=pivots.get(bits[i]);if(old){let [v,r]=old;if(par(r&rhs)^par(v&x))x|=bits[i]}}return x}
 const nullBasis=free.map(b=>back(0n,b));
 function sols(rhs){if(constraints.some(r=>par(r&rhs)))return [];let out=[back(rhs,0n)];for(let x of nullBasis)out=out.concat(out.map(y=>y^x));return out;}
 function trans(rhs){let x=0n;while(rhs){let b=rhs&-rhs,old=pivots.get(b);if(!old)return [];rhs^=old[0];x^=old[1]}let out=[x];for(let c of constraints)out=out.concat(out.map(y=>y^c));return out}
 return {nullity:free.length,sols,trans};
 }
 const gg=factor(T);if(2*gg.nullity-1>cap)return 'skip';
 function fsols(rhs){return [...gg.trans(rhs).filter(x=>!par(A&x)),...gg.trans(rhs^A).filter(x=>par(A&x))]}
 const ff={nullity:Math.log2(fsols(0n).length),sols:fsols};const nullity=ff.nullity+gg.nullity;
 maxnull=Math.max(maxnull,nullity);rankHistogram[nullity]=(rankHistogram[nullity]??0)+1;systems++;
 if(nullity>cap)return 'skip';
 for(let k of ks){
 let b1=0n,b2=0n,b3=0n;
 for(let i=0;i<m;i++){let l=L[ids[i]];if(l[-3]^l[k[0]])b1|=bits[i];if(l[-2]^l[k[1]])b2|=bits[i];if(l[-1]^l[k[2]])b3|=bits[i]}
 for(let w of ff.sols(b2^b3))for(let v of gg.sols(b1^b3^((A^C)&w))){
 states++;let u=v&w,rhs=b3^((A^B)&v)^(A&w);let ok=true;for(let i=0;i<m;i++)if(par(F[i]&u)!==((rhs&bits[i])?1:0)){ok=false;break}if(!ok)continue;
 let c1=u^v,c2=u^w,c3=u,c4=ALL^(c1|c2|c3);
 if([c1,c2,c3,c4].filter(x=>x!==0n).length>=2)return 'possible';
 }
 }
 return 'excluded';
}
let cache=new Map(),possibleA=[],excludedA=[],skipA=[],residueFail=[];
for(let a=start;a<=Amax;a++){
let d=[];for(let p of primes){if(p>a)break;let v=0,t=a;while(t){t=Math.floor(t/p);v^=t&1}if(v)d.push(p)}
let s=(d.includes(2)?1:0)|(d.includes(3)?2:0),D=d.filter(p=>p>=5);if(new Set(D.map(p=>p%24)).size!==8)residueFail.push(a);
let key=d.join(','),r=cache.get(key);if(!r){r=each(D,s);cache.set(key,r)}
(r==='possible'?possibleA:r==='excluded'?excludedA:skipA).push(a)
}
return {start,Amax,cap,systems,states,maxnull,rankHistogram,excluded:excludedA.length,possible:possibleA.length,skips:skipA.length,possibleA,skipA,residueFail};
});
const first=triangular(5000,20,1001);
assert.equal(first.excluded,4000);assert.equal(first.possible,0);assert.equal(first.skips,0);assert.deepEqual(first.residueFail,[]);assert.equal(first.systems,3961);assert.equal(first.states,88268);assert.equal(first.maxnull,11);
console.log(JSON.stringify(first));
const second=quadratic(5000,20,3001);
assert.equal(second.excluded,2000);assert.equal(second.possible,0);assert.equal(second.skips,0);assert.deepEqual(second.residueFail,[]);assert.equal(second.systems,1984);assert.equal(second.states,39148);assert.equal(second.maxnull,7);
console.log(JSON.stringify(second));

const third=quadratic(8000,20,5001),fourth=transpose(8000,20,5001);
assert.equal(third.excluded,3000);assert.equal(third.possible,0);assert.equal(third.skips,0);assert.deepEqual(third.residueFail,[]);assert.equal(third.systems,2981);assert.equal(third.states,58860);assert.equal(third.maxnull,7);
assert.deepEqual(fourth,third);
console.log(JSON.stringify(third));
console.log(JSON.stringify(fourth));

const fifth=transpose(11000,20,8001),sixth=blocked(11000,20,8001);
assert.equal(fifth.excluded,3000);assert.equal(fifth.possible,0);assert.equal(fifth.skips,0);assert.deepEqual(fifth.residueFail,[]);assert.equal(fifth.systems,2985);assert.equal(fifth.states,60128);assert.equal(fifth.maxnull,6);
assert.deepEqual(sixth,fifth);
console.log(JSON.stringify(fifth));
console.log(JSON.stringify(sixth));
