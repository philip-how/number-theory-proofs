# Exact finite minimax phase optimization and computable universal ordinary-square density

*AI-assisted proof note, 31 December 2026.* A computational supplement to the previously published dyadic ordinary-square sieve. The finite-bank problem is exact, not simulated. It does not bound unrestricted high ordinary singleton owners or unknown Wieferich primes.

## 1. Actual integer and prime-shift minimax characterization

For a finite set B of ordinary odd primes, put L_p=p ord_p(2) for one sign, L_p=p ord_p(2)/gcd(2,ord_p(2)) for the union of the two signs. The actual square events are each either empty or one residue class modulo L_p; any full phase r_p in this period can be realized simultaneously over B by choosing the fixed odd positive c congruent to -2^{r_p} modulo p² for every p. CRT gives a reduced odd residue class, hence even c a positive prime is possible by Dirichlet (pick c outside B). This same statement holds when finitely many specified Wieferich primes are included, with L_p equal to the order modulo p² or its sign-adjusted half.

Let u(B) be the maximum Haar measure of a union of one arbitrarily chosen class for each p∈B, in the finite CRT space modulo lcm of the periods. This is attained, and computable exactly. Let B_Y include all ordinary primes through fixed Y and any finite specified Wieferich bank. The values u(B_Y) increase with Y, and effective upper error from omitting the ordinary tail is at most Σ_(p>Y) 1/L_p (known explicit convergent bound O(1/(√Y logY))). Thus u*=lim_Y u(B_Y) is a computable real via finite enumeration.

For any fixed odd c, actual truncated coverage over ANY N consecutive positive integer exponents with p≤N(log N)^a (0≤a<1), plus the fixed specified Wieferich bank, has uniform-in-origin limit equal to the Haar measure of its full ordinary-plus-specified-W union. Proof: the fixed finite cutoff Y has periodic count with uniform O_Y(1) error; all omitted ordinary p≤P(N) cost at most NΣ_(p>Y)1/L_p + π(P(N))=NΣ_(p>Y)1/L_p+o(N). Let N→∞ then Y→∞. The same proof permits varying c at each N for the lower bound on safe mass (a uniform limiting lower bound of 1−u*). The worst-case limiting safe mass when c is fixed over the sampled rows has infimum EXACTLY 1−u*, even restricting c to positive odd primes: the lower bound follows from the union, and for each finite Y a maximizing choice of phases is realizable by a single prime c via CRT as above. Its full coverage is at least u(B_Y). This is a minimax statement only for truncated ordinary-plus-specified-W avoidance, not full squarefreeness.

## 2. Symmetry-reduced exact maximum coverage solver

The raw sum M=Σ 1/L_i exceeds the union measure by a nonnegative overlap loss. On adding a class E_j, its contribution to this overlap loss is measure of E_j intersecting the existing union, so all later increments are nonnegative. Thus minimizing this loss over finite phases is exact; any partial assignment with overlap loss≥a completed assignment's loss may be pruned.

A residue class modulo L_i chooses one q-adic prefix of length v_q(L_i) at each prime q dividing L_i. Global coordinate permutations of the rooted q-ary tree preserve prefix equality, hence CRT intersection and all relevant Haar measures. At each step for coordinate q, given earlier choices, the possible new prefixes of specified length are exhausted modulo these permutations by following every previously occupied child, or one previously unused child at each node. Once an unused child chosen, its deeper digits can all be set zero. Earlier choices of shorter prefix length do not constrain descendants. This is exactly the recursion reps below. Therefore every phase assignment is represented by some canonical branch.

For a new phase compute mask of earlier events with nonempty pairwise intersection with it, checking agreement modulo gcd of each q-power. By CRT an arbitrary subset intersection is nonempty iff all pairs are compatible, in which case mass is reciprocal lcm of its periods. The recursion stores valid subset masks of previous events, and obtains exact incremental overlap by signed inclusion-exclusion over nonempty previous valid masks contained in the new compatibility mask. The common lcm M0 of all periods in the finite bank is the integer scale. Thus all objective comparisons and pruning are exact BigInt. The enumeration reports whether a timeout occurred; only completed searches (stop false) are certificates.

For ordinary bank p≤67, all odd primes in this band are ordinary (known exact check; may also test 2^(p−1) mod p² directly). Single sign: exact minimum overlap loss
  639203698209894745678981 / 94299858612963204670549080,
raw sum .307410406..., exact maximum union .300631989869..., 3259 nodes. Joint signs: exact minimum overlap loss
  2907434952685427054432019 / 47149929306481602335274540,
raw sum .555872513..., exact maximum union .494208901125..., 5419 nodes. At p≤59 the single-sign exact maximum union exceeds .30015011, so NO uniform safe proportion .70 can hold even for fixed prime shifts, even if no unknown W are considered. An optimizing phase vector is output by the code and realizable by a fixed prime shift as in §1.

The JS implementation uses only exact machine integers for small period factoring and q-adic residues and BigInt for lcm weights. Decimal displays are not used for optimization. This particular compact solver uses 32-bit subset masks, so use only banks of at most 30 events; the general finite enumeration argument has no such cap (switch subset masks to BigInt).

```js

function solve(P,joint=false,seconds=10){
const pp=[];for(let p=3;p<=P;p+=2){let ok=true;for(let q=3;q*q<=p;q+=2)if(p%q===0){ok=false;break}if(ok)pp.push(p)}
const L=pp.map(p=>{let d=1,x=2%p;while(x!==1){x=2*x%p;d++}return p*d/(joint&&d%2===0?2:1)});
const F=L.map(l=>{const r=[];let t=l;for(let q=2;q*q<=t;q++){if(t%q===0){let v=0,m=1;while(t%q===0){t/=q;m*=q;v++}r.push([q,v,m])}}if(t>1)r.push([t,1,t]);return r});
const jN=L.length; if(jN>30)throw new Error('use BigInt subset masks for larger banks'); const bL=L.reduce((a,b)=>lcm(a,BigInt(b)),1n);function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}function lcm(a,b){return a/gcd(a,b)*b}
const cache=new Map([[0,1n]]);function mm(S){if(cache.has(S))return cache.get(S);let bit=S&-S,j=31-Math.clz32(bit);let m=lcm(mm(S^bit),BigInt(L[j]));cache.set(S,m);return m}function w(S){return bL/mm(S)}
const raw=pp.reduce((a,_,j)=>a+w(1<<j),0n);
const phase=Array(jN), compat=Array(jN), val=Array(jN+1);val[0]=[0];let best=bL, nodes=0, solutions=0,bestphase=[],stop=false,start=Date.now();
function reps(q,v,prior){
 let arr=[];
 function rec(depth,prefix,mod,list){
  if(depth===v){arr.push(prefix);return}
  let children=new Map();
  for(const [a,w] of list){if(w<=depth)continue;let digit=Math.floor(a/mod)%q;if(!children.has(digit))children.set(digit,[]);children.get(digit).push([a,w]);}
  for(const [digit,li] of children)rec(depth+1,prefix+digit*mod,mod*q,li);
  if(children.size<q){let digit=0;while(children.has(digit))digit++;arr.push(prefix+digit*mod)}
 }
 rec(0,0,1,prior);return arr;
}
function options(j){
 let out=[];
 const FJ=F[j],priorF=FJ.map(([q,v,m])=>{let pr=[];for(let i=0;i<j;i++){let a=phase[i].get(q);if(a!==undefined){let w=F[i].find(z=>z[0]===q)[1];pr.push([a,w]);}}return reps(q,v,pr)});
 let ph=new Map();
 function rec(i,mask){
  if(i===FJ.length){let hit=0n;for(let S of val[j])if(S&&(S&mask)===S){let par=0,x=S;while(x){x&=x-1;par^=1}hit+=par?w(S|(1<<j)):-w(S|(1<<j))}out.push({mask,hit,ph:new Map(ph)});return;}
  let [q,v,m]=FJ[i];for(let a of priorF[i]){let ma=mask;for(let t=0;t<j;t++)if(ma&(1<<t)){let b=phase[t].get(q);if(b!==undefined){let mod=Math.min(m,F[t].find(z=>z[0]===q)[2]);if((a-b)%mod!==0)ma^=1<<t;}}ph.set(q,a);rec(i+1,ma)}
 }
 rec(0,(1<<j)-1);out.sort((x,y)=>x.hit<y.hit?-1:x.hit>y.hit?1:0);return out;
}
function dfs(j,overlap){
 if(stop)return;nodes++;if(nodes%1024===0&&Date.now()-start>seconds*1000){stop=true;return}
 if(j===jN){solutions++;if(overlap<best){best=overlap;bestphase=phase.map(p=>Object.fromEntries(p));}return;}
 for(let o of options(j)){let cost=overlap+o.hit;if(cost>=best)break;phase[j]=o.ph;compat[j]=o.mask;val[j+1]=val[j].concat(val[j].filter(S=>(S&o.mask)===S).map(S=>S|(1<<j)));dfs(j+1,cost);if(stop)break;}
}
dfs(0,0n);
return {P,L,raw:Number(raw)/Number(bL),forcedOverlap:Number(best)/Number(bL),union:Number(raw-best)/Number(bL),best:String(best),den:String(bL),bestphase,nodes,solutions,stop,seconds:(Date.now()-start)/1000}
}

for (let joint of [false,true]) {
  const r=solve(67,joint,1000);
  if(r.stop) throw new Error("not completed");
  console.log(r);
}
```

## 3. Coprime-tail discount and exact aligned upper avoidance

For a fixed bank B of nonempty phase events with proven minimum safe mass D, consider outside ordinary p and its event of mass w_p=1/L_p, if present. Its intersections with avoidance of B are bounded above by w_p U(T_p), where T_p comprises bank periods coprime to L_p and U(T) is the largest possible avoidance probability of all nonempty phase events in T. Indeed E_p is independent of the entire coprime-modulus bank subsystem, and avoiding all B implies avoiding T_p. Empty bank events may be artificially filled; any resulting safe lower bound is valid because the actual safe set contains the artificial one.

The maximum U(T) is EXACTLY attained by simultaneous all-zero phases, not just bounded by a product from an independent sub-bank. To prove this, treat uniform residues via independent q-adic coordinates. For one q, condition on all other coordinates. Each remaining active event either is whole q-coordinate (no restriction at q), or occupies one q-adic prefix cylinder. The union of cylinders has measure at least the largest constituent measure; replacing all the q-prefixes by zero makes every cylinder nested and attains this lower bound. This operation never increases full union measure after averaging other coordinates, regardless of their phases. Iterate over all q to attain global minimum union (maximum avoidance).

Compute U(T) exactly as proportion of n mod full bank lcm such that L_i∤n for each i∈T. A q-primary variable has depth k=min(v_q(n),e_q), with number of residues q^{e_q-k}−q^{e_q-k−1} for k<e_q, and 1 for k=e_q. Recursively take active event mask S; at coordinate q retain those with required exponent≤k. Count using memoized f(i,S) where i is current coordinate, f(i,empty)=remaining modulus, f(end,S nonempty)=0. If an active event has no remaining q-restriction, the branch already fails. This is exact arithmetic. For outer p≤10^6 other than known Wieferich 1093,3511 the aggregate cost Σ w_p U(T_p) can be rounded UP term-by-term to scale 10^15. For bank p≤67 the scaled sums are 8855594847839 single, 9947234414331 joint; bank p≤200 yields 2711356889826 single, 3514703850843 joint (with corresponding bank D from Shearer bound, not exact maximum optimization). Use the previously verified ordinary tail <.0005 single, <.001 joint above 10^6 and known Wieferich raw masses 1/364+1/1755 single, 2/364+1/1755 joint. Combining p≤67 exact finite bank D gives safe >.68669 single and >.48877 joint. These constants improve the original universal bounds slightly, but more importantly the exact optimizer and minimax characterization are reusable for arbitrary fixed period banks.

For reproducibility, exact aligned DP algorithm:
```js

function aligned(P,joint){
const pairs=getPairs(), bank=pairs.filter(([p])=>p<=P),N=bank.length;
const L=bank.map(([p,d])=>p*(joint?d/(d%2===0?2:1):d)), full=(1n<<BigInt(N))-1n;
const Q=new Map();
for(let i=0;i<N;i++){let t=L[i];for(let q=2;q<=t;q++)if(t%q===0){let v=0;while(t%q===0){t/=q;v++}if(!Q.has(q))Q.set(q,Array(N).fill(0));Q.get(q)[i]=v;}}
let coords=[...Q].map(([q,vs])=>({q,vs,e:Math.max(...vs),count:vs.filter(v=>v>0).length})).sort((a,b)=>b.count-a.count||a.q-b.q);
let modTail=[1n], qmask=[], tr=[];
for(let i=coords.length-1;i>=0;i--){let {q,vs,e}=coords[i],qbig=BigInt(q),m=qbig**BigInt(e);modTail[i]=m*(modTail[i+1]||1n);let msk=0n;for(let j=0;j<N;j++)if(vs[j]>0)msk|=1n<<BigInt(j);qmask[i]=msk;let ar=[];for(let k=0;k<=e;k++){let count=k===e?1n:qbig**BigInt(e-k)-qbig**BigInt(e-k-1);let mask=0n;for(let j=0;j<N;j++)if(vs[j]<=k)mask|=1n<<BigInt(j);ar.push([count,mask]);}tr[i]=ar}
modTail[coords.length]=1n;let need=[full];for(let i=coords.length-1;i>=0;i--)need[i]=(need[i+1]||0n)|qmask[i];need[coords.length]=0n;
let memo=Array.from({length:coords.length},()=>new Map());
function f(i,S){
 if(S===0n)return modTail[i]; if(i===coords.length)return 0n;if((S&need[i])!==S)return 0n;
 if(memo[i].has(S))return memo[i].get(S);
 let v=0n;for(let [cnt,m] of tr[i])v+=cnt*f(i+1,S&m);
 memo[i].set(S,v);return v;
}
let costs=0n,patterns=new Set(), scale=1000000000000000n;
for(let [p,d] of pairs){if(p<=P||p===1093||p===3511)continue;let dd=joint? d/(d%2===0?2:1):d;let T=full;for(let i=0;i<coords.length;i++)if(dd%coords[i].q===0)T&=~qmask[i];
 patterns.add(String(T));let a=f(0,T),b=modTail[0]*BigInt(p)*BigInt(dd);costs+=(a*scale+b-1n)/b;
}
return {P,joint,N,cost:String(costs),patterns:patterns.size,states:memo.reduce((a,m)=>a+m.size,0),mod:String(modTail[0])}
}

```
Use the following full getPairs helper and calls. All modular products here are <10^12<2^53, hence exact machine integers. The known exceptions 1093,3511 are omitted from the ordinary cost; unknown larger Wieferich primes are not excluded.

```js
function getPairs() {
 const X=1000000,s=new Int32Array(X+1);
 for(let p=2;p<=X;p++)if(!s[p])
   for(let j=p;j<=X;j+=p)if(!s[j])s[j]=p;
 function modp(a,n,p){let r=1;while(n){if(n&1)r=r*a%p;
   a=a*a%p;n>>>=1;}return r;}
 let pairs=[];
 for(let p=3;p<=X;p++)if(s[p]===p){
   let d=p-1,t=d;
   while(t>1){let l=s[t];while(d%l===0&&modp(2,d/l,p)===1)d/=l;
     while(t%l===0)t/=l;}
   pairs.push([p,d]);
 }
 return pairs;
}
for(let P of [67,200])for(let joint of [false,true])
 console.log(aligned(P,joint));
```

