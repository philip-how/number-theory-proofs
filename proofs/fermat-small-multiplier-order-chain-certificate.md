# Finite modular bounds for prime-order chains with small multipliers

These certificates bound the length of chains of primes linked by exact base-2 orders and small multipliers. They apply whether or not the primes are Wieferich, but impose no bound on unrestricted prime-order chains and do not prove squarefreeness.

A prime-owner edge means primes p<q and ord_q(2)=2^(s+1)p for some s≥0. If q=2^t p+1, with p,q>3, then q≡−1 mod3; every subsequent edge of this form must have t odd. For t=1, quadratic reciprocity forces p≡1 mod4, otherwise q≡7 mod8 and 2 is a square of odd order. Valid t=1 edges end at q≡3 mod4, so no consecutive t=1. If t≥3, q≡1 mod8 and 2 is a square, hence s+1≤t−1. For t=2 the order has 2-adic exponent exactly 2, but it cannot occur after the initial mod-3 normalization.

## Analytic t∈{1,3} case

Modulo 5 on x=1,2,3,4, the transitions for t=1 are (3,0,2,4), for t=3 are (4,2,0,3). Using no consecutive t=1, every path that continues sufficiently long reaches x=2, and only t=3 is allowed thereafter. Then 8≡1 mod7, so it adds one mod7 and hits a forbidden zero. More generally, mod 5 any odd t≡1 mod4 uses the first transition, and t≡3 mod4 uses the second. Every infinite path must eventually choose only one class mod4 (state4 or state2).

## Exact certificate up to t=7 and for fixed low cofactors

Take M=5·7·11·13·17·19=1,616,615. Store p as state (x,b), x=p mod M and b=0 for p≡1 mod4, b=1 for p≡3 mod4. For an interior path prime p>19, x≠0,1 mod every ℓ|M: x=0 impossible by primality, and x=1 impossible from p−1 a power of two times its preceding prime >19. The t-arrow from (x,b) is to ((2^t x+1) mod M, 1_{t=1}), subject to the same state restrictions, and t=1 requires b=0.

Delete states recursively if they have no arrows into the surviving set. Then compute the strongly connected components (SCCs) of the surviving graph. The checked results are:

palette t | live states | largest deletion depth | cyclic SCC word types up to rotation and taking a primitive period | maximal core path length bound
{1,3} | 0 | 7 | none | 0
{1,3,5} | 2615 | 48 | (5) only | 56
{1,3,5,7} | 5955 | 263 | (5), (7), (3,3,7) | 24607
{3,5} | 648 | 17 | (5) | 32
{5,7} | 800 | 27 | (5), (7) | 129
{7,9} | 126 | 17 | (7) | 128
{9,11} | 120 | 17 | (11) | 24
{11,13} | 144 | 19 | (11), (13) | 8192
{13,15} | 72 | 17 | (13) | 8192

Every cyclic SCC has precisely one internal arrow at each vertex. For pure letter t, if an odd prime ℓ|2^t−1 then each edge is +1 mod ℓ: use ℓ=31 for t=5, 127 for t=7, 23 for t=11, and 8191 for t=13. For (3,3,7), the three-step return is x↦8192x+1153, hence a nonzero translation mod prime 8191. Rotation conjugates by an invertible affine map modulo 8191, preserving nonzero translation. If path starts above all markers it cannot remain in any such cycle for the full translation period. Assign a pure-letter SCC weight ℓ and a mixed SCC weight 3·8191, and other SCCs weight 0. On the SCC DAG, add one per intercomponent edge; maximum weighted path gives the last column. A path can then exit once into the deleted set with at most the stated maximal deletion depth additional edges, or originate there. Hence at most 104 or 24870 edges for palettes {1,3,5} and {1,3,5,7}, respectively, after mod3 normalization and starting above 31 or 8191. Cyclic counts by primitive word on {1,3,5,7}: 28 pure-5, four pure-7, one mixed. There are 5972 surviving edges and 17 branches, all branches external to any given SCC. On {1,3,5} there are 28 pure-5 cycles only and 2615 surviving edges.

For colors s≤5 and normalized cofactors m∈{1,2}, multiplier 2^(s+1)m has t≤7 and fits the second palette. For any FIXED certified color s≤11 and m∈{1,2,4,8}, mod3 and Legendre leave t∈{1,3} if s=0, the single type t=s+3 for even s≥2, and the tabulated adjacent pair {s+2,s+4} for odd s. Single-type paths hit 0 modulo an odd divisor of 2^t−1 in uniformly bounded time; markers ≤8191 suffice (t=5,7,9,11,13). Thus every fixed-color pure-dyadic cofactor ceiling 8 is ruled out along an infinite path, with uniform numerical bound from the displayed rows. For s=0 this extends to arbitrary m≤4: m=2 has incompatible rank; m=3 gives multiplier 6 and moves to p≡1 mod3, then only m=3 allowed forever, adding one mod5; m=1,4 before that fit t=1,3. For s≥2 arbitrary m≤4 are either m=2,4 or eliminated by quadratic reciprocity (m odd).

Reproducible compact pseudocode: construct two layers of states of size M. For each valid state store its outgoing degree, queue zero-outdegree states with death depth 1. For each removed destination y, its incoming edge for letter t has x=(y−1)·(2^t)^(-1) mod M, and both source bits if t≥3 or source bit 0 only if t=1; destination bit must equal 1_{t=1}. Decrement surviving predecessor degree and update death depth to max(previous, 1+depth[y]); queue on reaching zero. For remaining states use Tarjan SCC, check every component has at most one internal outgoing edge at each vertex, extract cycle labels, reduce primitive periods, and weight SCC DAG as above. All counts used exact integer arithmetic; x*2^t and inverse times x are below 2^53. Cf. prior recurrence obstruction for arbitrary recurrent paths. No claim excluding larger or non-dyadic cofactors or a solution for squarefree +1 rows.

## Reproducible exact JavaScript certificate

Run the JavaScript below with Node.js to reproduce the table. It verifies all claimed cycle marker translations directly.

```js
function cert(ps,ts){const M=ps.reduce((a,b)=>a*b,1),N=2*M, bs=BigInt(M);const allowed=new Uint8Array(N),deg=new Uint8Array(N),depth=new Uint16Array(N),queue=new Int32Array(N),inv=ts.map(t=>Number((((bs+1n)/2n)**BigInt(t))%bs)),ord=ts.map(t=>Number((2n**BigInt(t))%bs));let head=0,tail=0;
for(let x=2;x<M;x++){if(ps.some(p=>x%p===0||x%p===1))continue; allowed[x]=allowed[x+M]=1;}
for(let z=0;z<N;z++)if(allowed[z]){const x=z%M,b=(z>=M);for(let j=0;j<ts.length;j++){const t=ts[j];if(t===1&&b)continue;const y=(ord[j]*x+1)%M+(t===1?M:0);deg[z]+=allowed[y];}if(!deg[z]){depth[z]=1;queue[tail++]=z;}}
while(head<tail){const y0=queue[head++],y=y0%M,b=y0>=M;allowed[y0]=0;for(let j=0;j<ts.length;j++){const t=ts[j];if((t===1)!==b)continue;const x=((y+M-1)*inv[j])%M;for(const w of t===1?[x]:[x,x+M])if(allowed[w]&&deg[w]>0){depth[w]=Math.max(depth[w],depth[y0]+1);if(!--deg[w])queue[tail++]=w;}}}
let live=0,branch=0,multi=0;for(let z=0;z<N;z++)if(allowed[z]){live++;branch+=deg[z]>1;multi+=deg[z];}return {M,live,branch,multi,removed:tail,dmax:depth.reduce((m,x)=>Math.max(m,x),0),allowed,ord};}
function scc(adj){const N=adj.length,idx=new Int32Array(N).fill(-1),low=new Int32Array(N),on=new Uint8Array(N),stk=[],comp=new Int32Array(N).fill(-1),sizes=[];let count=0;function visit(v){idx[v]=low[v]=count++;stk.push(v);on[v]=1;for(const [w] of adj[v]){if(idx[w]<0){visit(w);low[v]=Math.min(low[v],low[w]);}else if(on[w])low[v]=Math.min(low[v],idx[w]);}if(low[v]===idx[v]){let w,n=0;do{w=stk.pop();on[w]=0;comp[w]=sizes.length;n++;}while(w!==v);sizes.push(n);}}for(let x=0;x<N;x++)if(idx[x]<0)visit(x);let branching=0, cycles=0, mx=0;for(let x=0;x<N;x++){let n=adj[x].filter(([w])=>comp[w]===comp[x]).length;if(n>1)branching++;if(n)cycles++;mx=Math.max(mx,sizes[comp[x]]);}return {branching,cycles,mx,comp,sizes};}
function run(ts) {
  let {M,allowed,ord,live,dmax} = cert([5,7,11,13,17,19],ts);
  const id=new Int32Array(2*M).fill(-1), v=[];
  for(let x=0;x<2*M;x++) if(allowed[x]) {id[x]=v.length;v.push(x);}
  const adj=v.map(x=>ts.flatMap((t,j)=>{
    if(t===1&&x>=M)return [];
    const y=(ord[j]*(x%M)+1)%M+(t===1?M:0);
    return allowed[y]?[[id[y],t]]:[];
  }));
  let {comp,sizes,branching}=scc(adj);
  if(branching)throw Error("cyclic internal branching");
  const C=sizes.map(()=>new Set()), w=new Int32Array(sizes.length), seen=new Set(), types={};
  for(let x=0;x<adj.length;x++) for(let [y,t] of adj[x]){
    const j=comp[x], l=comp[y];
    if(j!==l){C[j].add(l);continue;}
    if(seen.has(j))continue;
    seen.add(j);
    let z=x,word=[];
    do{const a=adj[z].filter(([u])=>comp[u]===j);if(a.length!==1)throw Error("not a cycle");word.push(a[0][1]);z=a[0][0];}while(z!==x);
    for(let n=1;n<word.length;n++)if(word.length%n===0&&word.every((t,i)=>t===word[i%n])){word=word.slice(0,n);break;}
    const wd=word.map((t,i)=>word.slice(i).concat(word.slice(0,i)).join(",")).sort()[0], q=({"5":31,"7":127,"11":23,"13":8191,"3,3,7":8191})[wd];
    if(!q)throw Error("unexpected cyclic word "+wd);
    let A=1n,B=0n;
    for(const t of word){const a=2n**BigInt(t);A*=a;B=a*B+1n;}
    if((A-1n)%BigInt(q)!==0n||B%BigInt(q)===0n)throw Error("failed translation");
    w[j]=word.length*q;
    types[wd]=(types[wd]||0)+1;
  }
  const h=new Int32Array(C.length);
  for(let j=0;j<C.length;j++){h[j]=w[j];for(const l of C[j]){if(l>=j)throw Error("SCC order");h[j]=Math.max(h[j],w[j]+1+h[l]);}}
  return {ts,live,dmax,core:h.reduce((m,x)=>Math.max(m,x),0),types};
}
const rows=[[1,3],[1,3,5],[1,3,5,7],[3,5],[5,7],[7,9],[9,11],[11,13],[13,15]].map(run);
console.log(rows);
```

## Last fixed-color case for arbitrary m≤4 (s=1)

Use odd-prime residue x mod M as before; replace the parity bit by p mod3 in {1,2}. The four multipliers are a∈{4,8,12,16}; update both residues and reject target p mod3=0 or any x=0,1 modulo the marker primes. The reverse predecessor modulo M remains unique because every multiplier is coprime to M; modulo3 it has zero, one or two valid input classes. Exact queue pruning leaves 28 live nodes, with zero branching, maximum dead depth 42. There are 3 cyclic SCCs, all with primitive word (4,8,12), where A=384, B=109; thus the mixed map is a nonzero translation modulo prime 383. Core bound is 1150 edges, total 1192 after discarding the initial normalization edge and with p>383. Combining with the other colors, arbitrary m∈{1,2,3,4} cannot support any infinite prime-owner path for any fixed certified color. This does not cover the generic cofactor ranges.

Exact certificate:

```js
function gen(ps,as){const M=ps.reduce((a,b)=>a*b,1),N=2*M;const a=new Uint8Array(N),dg=new Uint8Array(N),dep=new Uint16Array(N),q=new Int32Array(N),inv=as.map(t=>{let r=M,s=t%M,u=0,v=1;while(s){let Q=Math.floor(r/s);[r,s]=[s,r-Q*s];[u,v]=[v,u-Q*v];}if(r!==1)throw Error("nonunit");return(u%M+M)%M;});let i=0,j=0;
for(let x=2;x<M;x++){if(ps.some(p=>x%p===0||x%p===1))continue;a[x]=a[x+M]=1;}
for(let z=0;z<N;z++)if(a[z]){const x=z%M,b=1+(z>=M);for(let t of as){let c=(t*b+1)%3;if(!c)continue;const y=(t*x+1)%M+(c-1)*M;dg[z]+=a[y];}if(!dg[z]){q[j++]=z;dep[z]=1;}}
while(i<j){const z=q[i++],y=z%M,b=1+(z>=M);a[z]=0;for(let h=0;h<as.length;h++){let t=as[h],x=((y+M-1)*inv[h])%M;for(let c=1;c<=2;c++){if((t*c+1)%3!==b)continue;let w=x+(c-1)*M;if(a[w]&&dg[w]){dep[w]=Math.max(dep[w],dep[z]+1);if(!--dg[w])q[j++]=w;}}}}
let live=0,branch=0;for(let z=0;z<N;z++)if(a[z]){live++;branch+=dg[z]>1;}return {M,a,live,branch,dmax:dep.reduce((x,y)=>Math.max(x,y),0)};}
function scc(adj){const N=adj.length,idx=new Int32Array(N).fill(-1),low=new Int32Array(N),on=new Uint8Array(N),stk=[],comp=new Int32Array(N).fill(-1),sizes=[];let count=0;function visit(v){idx[v]=low[v]=count++;stk.push(v);on[v]=1;for(const [w] of adj[v]){if(idx[w]<0){visit(w);low[v]=Math.min(low[v],low[w]);}else if(on[w])low[v]=Math.min(low[v],idx[w]);}if(low[v]===idx[v]){let w,n=0;do{w=stk.pop();on[w]=0;comp[w]=sizes.length;n++;}while(w!==v);sizes.push(n);}}for(let x=0;x<N;x++)if(idx[x]<0)visit(x);let branching=0, cycles=0, mx=0;for(let x=0;x<N;x++){let n=adj[x].filter(([w])=>comp[w]===comp[x]).length;if(n>1)branching++;if(n)cycles++;mx=Math.max(mx,sizes[comp[x]]);}return {branching,cycles,mx,comp,sizes};}
const as=[4,8,12,16], P=[5,7,11,13,17,19];
let {M,a,live,branch,dmax}=gen(P,as), vs=[], id=new Int32Array(2*M).fill(-1);
for(let z=0;z<2*M;z++)if(a[z]){id[z]=vs.length;vs.push(z);}
let adj=vs.map(z=>as.flatMap(t=>{let b=(z>=M)?2:1,c=(t*b+1)%3;if(!c)return [];let y=(t*(z%M)+1)%M+(c-1)*M;return a[y]?[[id[y],t]]:[];}));
let {comp,sizes,branching}=scc(adj),seen=new Set(),C=sizes.map(()=>new Set()),w=new Int32Array(sizes.length),types=[];
for(let x=0;x<adj.length;x++)for(const [y,t] of adj[x]){
 let j=comp[x],l=comp[y];if(j!==l){C[j].add(l);continue;}
 if(seen.has(j))continue;seen.add(j);let z=x,word=[];
 do{let aa=adj[z].filter(([p])=>comp[p]===j);if(aa.length!==1)throw Error();word.push(aa[0][1]);z=aa[0][0];}while(z!==x);
 for(let n=1;n<word.length;n++)if(word.length%n===0&&word.every((t,i)=>t===word[i%n])){word=word.slice(0,n);break;}
 let A=1,B=0;for(const t of word){A*=t;B=t*B+1;}if((A-1)%383||B%383===0)throw Error();
 w[j]=383*word.length;types.push({word,A,B});
}
let h=new Int32Array(C.length);
for(let i=0;i<C.length;i++){h[i]=w[i];for(const j of C[i])h[i]=Math.max(h[i],w[i]+1+h[j]);}
const result={live,branch,dmax,types,core:Math.max(...h)};
console.log(result);
```

## Three further arbitrary cofactor ceilings (m≤8, fixed colors 4, 6, 8)

As odd cofactors are eliminated for s≥2 by the quadratic order condition, use multipliers 2Q,4Q,6Q,8Q in the preceding mod-3-bit graph. Exact SCCs have no internal branching, and every cycle has an explicit translation marker in the finite set in the code below. Results: [{"s":4,"live":1228,"branch":2,"dmax":32,"cyclic":76,"wordTypes":3,"maxMarker":191,"maxWord":2,"core":196},{"s":6,"live":8146,"branch":10,"dmax":274,"cyclic":13,"wordTypes":5,"maxMarker":36527,"maxWord":92,"core":3361458},{"s":8,"live":4399,"branch":6,"dmax":79,"cyclic":20,"wordTypes":2,"maxMarker":37,"maxWord":1,"core":78}] . The same upper bound is core plus deleted-tail depth once above the largest marker. No claim about general m≤8 on the other colors.

```js
function gen(ps,as){const M=ps.reduce((a,b)=>a*b,1),N=2*M;const a=new Uint8Array(N),dg=new Uint8Array(N),dep=new Uint16Array(N),q=new Int32Array(N),inv=as.map(t=>{let r=M,s=t%M,u=0,v=1;while(s){let Q=Math.floor(r/s);[r,s]=[s,r-Q*s];[u,v]=[v,u-Q*v];}if(r!==1)throw Error("nonunit");return(u%M+M)%M;});let i=0,j=0;
for(let x=2;x<M;x++){if(ps.some(p=>x%p===0||x%p===1))continue;a[x]=a[x+M]=1;}
for(let z=0;z<N;z++)if(a[z]){const x=z%M,b=1+(z>=M);for(let t of as){let c=(t*b+1)%3;if(!c)continue;const y=(t*x+1)%M+(c-1)*M;dg[z]+=a[y];}if(!dg[z]){q[j++]=z;dep[z]=1;}}
while(i<j){const z=q[i++],y=z%M,b=1+(z>=M);a[z]=0;for(let h=0;h<as.length;h++){let t=as[h],x=((y+M-1)*inv[h])%M;for(let c=1;c<=2;c++){if((t*c+1)%3!==b)continue;let w=x+(c-1)*M;if(a[w]&&dg[w]){dep[w]=Math.max(dep[w],dep[z]+1);if(!--dg[w])q[j++]=w;}}}}
let live=0,branch=0;for(let z=0;z<N;z++)if(a[z]){live++;branch+=dg[z]>1;}return {M,a,live,branch,dmax:dep.reduce((x,y)=>Math.max(x,y),0)};}
function scc(adj){const N=adj.length,idx=new Int32Array(N).fill(-1),low=new Int32Array(N),on=new Uint8Array(N),stk=[],comp=new Int32Array(N).fill(-1),sizes=[];let count=0;function visit(v){idx[v]=low[v]=count++;stk.push(v);on[v]=1;for(const [w] of adj[v]){if(idx[w]<0){visit(w);low[v]=Math.min(low[v],low[w]);}else if(on[w])low[v]=Math.min(low[v],idx[w]);}if(low[v]===idx[v]){let w,n=0;do{w=stk.pop();on[w]=0;comp[w]=sizes.length;n++;}while(w!==v);sizes.push(n);}}for(let x=0;x<N;x++)if(idx[x]<0)visit(x);let branching=0, cycles=0, mx=0;for(let x=0;x<N;x++){let n=adj[x].filter(([w])=>comp[w]===comp[x]).length;if(n>1)branching++;if(n)cycles++;mx=Math.max(mx,sizes[comp[x]]);}return {branching,cycles,mx,comp,sizes};}
function color(s){
 const Q=2**(s+1), as=[2*Q,4*Q,6*Q,8*Q], P=[5,7,11,13,17,19];
 let {M,a,live,branch,dmax}=gen(P,as), vs=[],id=new Int32Array(2*M).fill(-1);
 for(let z=0;z<2*M;z++)if(a[z]){id[z]=vs.length;vs.push(z);}
 const adj=vs.map(z=>as.flatMap(t=>{let c=(t*(z>=M?2:1)+1)%3;if(!c)return [];let y=(t*(z%M)+1)%M+(c-1)*M;return a[y]?[[id[y],t]]:[];}));
 let {comp,sizes,branching}=scc(adj);if(branching)throw Error();
 const C=sizes.map(()=>new Set()), w=new Int32Array(sizes.length),seen=new Set(),memo=new Map();
 const marks=[23,37,127,191,421,941,10343,36527].filter(p=>{for(let d=2;d*d<=p;d++)if(p%d===0)throw Error("bad prime");return true;});
 for(let x=0;x<adj.length;x++)for(const [y,t] of adj[x]){
   const j=comp[x],l=comp[y];
   if(j!==l){C[j].add(l);continue;} if(seen.has(j))continue;seen.add(j);
   let z=x,word=[];do{const vv=adj[z].filter(([v])=>comp[v]===j);if(vv.length!==1)throw Error();word.push(vv[0][1]);z=vv[0][0];}while(z!==x);
   for(let n=1;n<word.length;n++)if(word.length%n===0&&word.every((v,i)=>v===word[i%n])){word=word.slice(0,n);break;}
   const wd=word.map((v,i)=>word.slice(i).concat(word.slice(0,i)).join(",")).sort()[0];let marker=memo.get(wd);
   if(!marker){let A=1n,B=0n;for(let v of word){A*=BigInt(v);B=B*BigInt(v)+1n;}marker=marks.find(p=>(A-1n)%BigInt(p)===0n&&B%BigInt(p)!==0n);if(!marker)throw Error("no marker");memo.set(wd,marker);}
   w[j]=word.length*marker;
 }
 let h=new Int32Array(C.length);for(let i=0;i<C.length;i++){h[i]=w[i];for(let j of C[i]){if(j>=i)throw Error();h[i]=Math.max(h[i],w[i]+1+h[j]);}}
 return {s,live,branch,dmax,cyclic:seen.size,wordTypes:memo.size,maxMarker:Math.max(...memo.values()),maxWord:Math.max(...[...memo.keys()].map(x=>x.split(",").length)),core:h.reduce((x,y)=>Math.max(x,y),0)};
}
const extra=[4,6,8].map(color);
console.log(extra);
```
