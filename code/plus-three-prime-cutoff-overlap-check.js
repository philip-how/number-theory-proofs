'use strict';
const Pmax=5000,scale=10n**18n;
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
function pow(a,n,m){let r=1;while(n){if(n%2)r=r*a%m;a=a*a%m;n=Math.floor(n/2);}return r;}
const primes=[];
for(let p=2;p<=Pmax;p++)if(!primes.some(q=>q*q<=p&&p%q===0))primes.push(p);
function factor(x){const f={};for(const p of primes){if(p*p>x)break;while(x%p===0){f[p]=(f[p]||0)+1;x/=p;}}if(x>1)f[x]=(f[x]||0)+1;return f;}
function phiUnion(x,y){const m={...x};for(const k of Object.keys(y))m[k]=Math.max(m[k]||0,y[k]);let n=1;for(const [ks,a] of Object.entries(m)){const p=Number(ks);n*=(p-1)*p**(a-1);}return n;}
const events=[];
for(const p of primes)if(p>=5){
 let d=1;for(let x=2;x!==1;x=x*2%p)d++;
 const p2=p*p,g=pow(2,d,p2);if(g===1)continue;
 let n=-1; for(let e=0,x=1;e<d;e++,x=x*2%p)if(x===p-3){n=e;break;}
 if(n<0)continue;
 let e=n,step=pow(2,n,p2);
 for(let j=0;j<p&&step!==p2-3;j++){step=step*g%p2;e+=d;}
 if(step!==p2-3)throw Error('missing unique wild lift');
 if(gcd(e,p*d)>1)continue;
 events.push({p,d,e,mod:p*d,fac:factor(p*d)});
}
const edges=[];
for(let i=0;i<events.length;i++)for(let j=0;j<i;j++){
 const a=events[i],b=events[j];
 if((a.e-b.e)%gcd(a.mod,b.mod)===0)edges.push({i,j,w:phiUnion(a.fac,b.fac)});
}
edges.sort((a,b)=>a.w-b.w||a.i-b.i||a.j-b.j);
const find=new Int32Array(events.length);
for(let i=0;i<find.length;i++)find[i]=i;
function parent(i){while(i!==find[i]){i=find[i]=find[find[i]];}return i;}
let sum=0n,numEdges=0;
for(const e of edges){const i=parent(e.i),j=parent(e.j);if(i!==j){find[i]=j;sum+=scale/BigInt(e.w);numEdges++;}}
if(sum<10924808n*10n**9n)throw Error('forest bound not certified');

const adj=events.map(()=>new Set());
let pair=0n;
for(const {i,j,w} of edges){adj[i].add(j);adj[j].add(i);pair+=scale/BigInt(w);}
function phiThree(i,j,k){
 let f={...events[i].fac};
 for(const h of [j,k])for(const [p,e] of Object.entries(events[h].fac))f[p]=Math.max(f[p]||0,e);
 let ans=1n;
 for(const [p,e] of Object.entries(f)){const z=BigInt(p);ans*=(z-1n)*z**BigInt(e-1);}
 return ans;
}
let triple=0n,numTriples=0;
for(let i=0;i<events.length;i++)for(const j of adj[i])if(j<i)for(const k of adj[j])if(k<j&&adj[i].has(k)){
 const w=phiThree(i,j,k);
 triple+=(scale+w-1n)/w;
 numTriples++;
}
console.log({primes:events.length,numEdges,sum:sum.toString(),denominator:scale.toString(),pair:pair.toString(),triple:triple.toString(),numTriples,bonferroni:(pair-triple).toString()});


const lim=2000000, composite=new Uint8Array(lim+1);
for(let p=2;p*p<=lim;p++)if(!composite[p])for(let j=p*p;j<=lim;j+=p)composite[j]=1;
let prod=scale;
for(let p=5;p<=lim;p++)if(!composite[p]){
 const l=BigInt(p), d=l**3n-1n, n=d-2n*l;
 prod=(prod*n+d-1n)/d;
}
const G=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
function rat(n,d=1n){const g=G(n,d);return [n/g,d/g];}
function add(a,b){return rat(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);}
function mul(a,b){return rat(a[0]*b[0],a[1]*b[1]);}
function neg(a){return [-a[0],a[1]];}
function D_over_f(l){return rat(l,l**3n-1n-2n*l);}
const D5=D_over_f(5n),D7=D_over_f(7n);
const E=add(rat(1n,4n),rat(133n,1456n));
const E5=mul(add(rat(1n,16n),rat(7n,56n*13n)),D5);
const E7=mul(rat(19n*3n,112n*13n),D7);
const E57=mul(rat(3n,56n*13n),mul(D5,D7));
const k=add(add(E,neg(E5)),add(neg(E7),E57));
const upper=(prod*k[0]+k[1]-1n)/k[1];
if(upper>=279640280n*10n**9n)throw Error('Haar bound not certified');
if(pair-triple<11072247145n*10n**6n)throw Error('Bonferroni correction not certified');
console.log({haarUpperNumerator:upper.toString(),factorUpperNumerator:prod.toString()});
