// Exact finite positivity and containment checks; mathematical tail argument in
// proofs/factorial-weighted-all-tier-densities.md. Run with Node.js.
(()=>{
const P=[];for(let p=2;p<=1000;p++)if(P.every(q=>p%q))P.push(p)
const Ws=[{r:4,s:1,p:2,e:1,L:[2],b:3},{r:4,s:2,p:5,e:1,L:[6,6],b:2},{r:5,s:1,p:2,e:1,L:[2],b:4},{r:5,s:2,p:3,e:1,L:[2,4],b:4},{r:5,s:3,p:5,e:1,L:[4,4,6],b:4},{r:5,s:4,p:13,e:2,L:[2,5,11,13],b:2}]
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
let out=[]
for(let o of Ws){
 let {r,s,p,e,L,b}=o,limit=BigInt(p)**BigInt(r),A=0
 for(let a=2;a<=1000;a++){let K=1n;for(let q of P)if(q>a/2&&q<=a)K*=BigInt(q);if(K<limit)A=a}
 let ps=P.filter(q=>q<=A),R=Array.from({length:A+1},(_,a)=>ps.map(q=>{let t=a,v=0;while(t=Math.floor(t/q))v+=t;return v%r}))
 let tests=0,cands=0,bad=[],v=ps.map(()=>0),idx=ps.indexOf(p)
 function Kfor(v,b){let g=gcd(b,r),d=r/g,h=1;while((b/g)*h%d!==1)h++;if(v.some(e=>e%g))return null;let kv=v.map(e=>e/g*h%d),K=kv.reduce((x,e,i)=>x*BigInt(ps[i])**BigInt(e),1n);return {d,K,kp:kv[idx],h}}
 function test(list){cands++;for(let b=1;b<r;b++){tests++;let z=Kfor(v,b);if(z&&e+z.kp>=z.d&&BigInt(p)**BigInt(z.d)>z.K)bad.push({list:[...list],b,K:String(z.K)})}}
 function rec(left,start,list){if(!left){test(list);return}for(let a=start;a<=A;a++){for(let i=0;i<ps.length;i++)v[i]=(v[i]+R[a][i])%r;list.push(a);rec(left-1,a,list);list.pop();for(let i=0;i<ps.length;i++)v[i]=(v[i]-R[a][i]+r)%r}}
 for(let j=1;j<s;j++)rec(j,2,[])
 for(let a of L)for(let i=0;i<ps.length;i++)v[i]=(v[i]+R[a][i])%r
 let z=Kfor(v,b);if(bad.length||!z||e+z.kp<z.d||BigInt(p)**BigInt(z.d)<=z.K)throw Error(JSON.stringify(o))
 out.push({...o,A,cands,tests,K:String(z.K),d:z.d,h:z.h,kp:z.kp})
}
console.log(JSON.stringify(out,null,2))
})();
(()=>{
const A=80,P=[];for(let p=2;p<=A;p++)if(P.every(q=>p%q))P.push(p)
let R=Array.from({length:A+1},(_,a)=>P.map(p=>{let e=0,t=a;while(t=Math.floor(t/p))e+=t;return e%4}))
let v=P.map(()=>0),cands=[],base=[],seen=new Set
function leaf(s){for(let [b,g,d,h]of [[1,1,4,1],[2,2,2,1],[3,1,4,3]]){let K=1n,T=1n,mask=0,valid=true;for(let i=0;i<P.length;i++){if(v[i]%g){valid=false;break}let e=v[i]/g*h%d;if(e)K*=BigInt(P[i])**BigInt(e);if(e===d-1){T*=BigInt(P[i]);mask|=1<<i}}if(!valid||T**BigInt(d)<=K)continue;let key=d+":"+K+":"+mask;if(seen.has(key))continue;seen.add(key);(s<3?base:cands).push({d,K,mask})}}
function rec(s,left,start){if(!left){leaf(s);return}for(let a=start;a<=A;a++){for(let i=0;i<P.length;i++)v[i]=(v[i]+R[a][i])%4;rec(s,left-1,a);for(let i=0;i<P.length;i++)v[i]=(v[i]-R[a][i]+4)%4}}
for(let s=1;s<=3;s++)rec(s,s,2)
if(base.length!==1520||cands.length!==23738)throw Error("candidate count")
const cache=new Map([[0,1n]]),sq=new Map,fo=new Map
function prod(mask){if(cache.has(mask))return cache.get(mask);let m=mask&-mask,i=31-Math.clz32(m),z=prod(mask^m)*BigInt(P[i]);cache.set(mask,z);return z}
function pp(mask,d){let cc=d===2?sq:fo;if(cc.has(mask))return cc.get(mask);let z=prod(mask)**BigInt(d);cc.set(mask,z);return z}
let nodes=0,tries=0
for(let c of cands){let bs=base.filter(b=>pp(b.mask&c.mask,b.d)>b.K),memo=new Set
 function search(m){nodes++;if(pp(m,c.d)<=c.K||memo.has(m))return 0;memo.add(m);let bad=bs.find(b=>pp(b.mask&m,b.d)>b.K);if(!bad)return m;let t=bad.mask&m;for(let x=t;x;x&=x-1){let p=x&-x;if(pp(t^p,bad.d)>bad.K)t^=p}for(let x=t;x;x&=x-1){let p=x&-x,g=search(m^p);if(g)return g}return 0}
 let m=search(c.mask);tries++;if(m)throw Error("uncovered support "+m)
}
console.log({tries,nodes,cache:cache.size}) // 23738,332217,13979
})();