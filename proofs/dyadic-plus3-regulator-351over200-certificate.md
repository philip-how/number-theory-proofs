# Exact finite monomial certificate strengthens 12/7 to 351/200
28 December 2026; AI-assisted addendum to the [nonlinear 12/7 theorem](dyadic-plus3-nonlinear-subspace-regulator.md). Uses identical fixed polynomial relation exclusion (classical Subspace + fixed-base Yu) and monomial S-product mechanism of that proof. No new analytic hypotheses. The following finite coefficient certificate is exact integer arithmetic, not numerical sampling.

## Convexity reduction
For a fixed finite menu I of monomials f^i t^j with i+2j≤M, substitute t=f²+2f−s. Coefficient matrix rows are the resulting polynomials in f,s, with columns f^a s^b of weighted degree a+2b≤M. Row rank N=#I because substitution is a polynomial automorphism. At Arch monomial decay weight is a d+2b where d=2+2γ−c. Sort columns ascending weight (ties arbitrary); rational row elimination yields N independent row-combinations whose first nonzero monomial has weight given by the corresponding pivot. Their total guaranteed decay Ω(d) is the sum of pivot weights. This equals the minimum total weight of any full-rank N-column set: greedy choice of each next independent column in ascending order is optimal in a linear matroid, or use that the kth selected pivot weight is the least threshold for which prefix rank reaches k. Because Ω is the minimum of finitely many affine functions of d, Ω is concave. Therefore F_I(c,γ)=M N γ+Σ[i+(2−c)j]−Ω(2+2γ−c) is convex. Verifying F_I<0 at vertices of any convex polygon thus suffices for every point inside.
This uses only *guaranteed* Arch upper bounds: if a pivot weight is w, all its row-combination terms have decay ≥w and cancellations can only improve. The row-combinations are fixed rational forms for any fixed limiting phase d. Subspace theorem then applies exactly as before to raw coordinates B^M f^i t^j. The common denominator coefficient Mγ cost and coordinate valuations at2,3 are precisely those in prior §3.

## Finite coverage polygon
The prior explicit theorem covers c<12/7. It suffices now to cover the compact phase polygon
    12/7≤c≤351/200,   0≤γ≤c−3/2.
Scale rational coordinates by Q=1400 (cLo=2400, cHi=2457, 3/2=2100).
For each band below use the shell menu I_{M,A,Bcut}={(i,j)∈Z_{≥0}²: i≤A, i+j≥Bcut, i+2j≤M}. Here Bcut is not the dynamic B=Zy of prior proof.
Band scaled γ lower/upper | M,A,Bcut | N | exact maximum over clipped vertices of Q·F
0,35 |16,7,1|55|−25746
35,70|16,7,2|53|−20468
70,140|16,6,3|45|−12404
140,210|16,5,4|35|−7028
210,315|16,6,5|36|−812
315,357|24,9,8|69|−308
All strictly negative. Vertices of a band [lo,hi] are (cHi,lo),(cHi,hi),(max(cLo,2100+lo),lo),(max(cLo,2100+hi),hi), and (cLo,cLo−2100) if that kink lies strictly between lo,hi. Duplicated vertices are harmless. The exact checker below reproduces the table.
For any hypothetical c in this polygon choose the band/menu, Arch forms and S-product by §1 and previous proof; F<0 forces a fixed polynomial relation G(f,t) along an infinite subsequence, impossible by the fixed-base p-adic logarithm/resultant lemma. Therefore the regulator-ratio liminf is ≥351/200, both regular and half-step in stated subexponential regimes. No generic owner exclusion.

## Reproducible exact checker (plain JavaScript, no packages)
All polynomial coefficients and eliminations use BigInt. All weights/costs use integers scaled by1400 (small enough for exact Number arithmetic, no floating comparison). At a pivot eliminate by cross-multiplying and divide by gcd to control coefficients; this is exact rational row elimination, not modular rank. Verifies full rank and strict negativity of every vertex.
```js
const Q=1400,cLo=2400,cHi=2457;
const bands=[
 [0,35,16,7,1],[35,70,16,7,2],[70,140,16,6,3],
 [140,210,16,5,4],[210,315,16,6,5],[315,357,24,9,8]
];
function abs(x){return x<0n?-x:x}
function gcd(a,b){a=abs(a);b=abs(b);while(b){let r=a%b;a=b;b=r}return a}
function reduce(r){let g=0n;for(let x of r){g=gcd(g,x);if(g===1n)break}if(g>1n)for(let i=0;i<r.length;i++)r[i]/=g}
function evalExact(c,h,M,A,Bcut){
 let d=2*Q+2*h-c,mon=[];
 for(let j=0;2*j<=M;j++)for(let i=0;i+2*j<=M;i++)mon.push([i,j]);
 let terms=mon.slice().sort(([a,b],[x,y])=>a*d+2*b*Q-x*d-2*y*Q||a-x||b-y),map=new Map;
 terms.forEach(([a,b],i)=>map.set(a+','+b,i));
 let ws=terms.map(([a,b])=>a*d+2*b*Q),piv=[],omega=0,cost=0,N=0;
 for(let [i,j] of mon){
  if(i>A||i+j<Bcut)continue;
  N++;cost+=M*h+i*Q+(2*Q-c)*j;
  let r=Array(mon.length).fill(0n);r[map.get(i+',0')]=1n;
  for(let z=0;z<j;z++){
   let s=Array(mon.length).fill(0n);
   for(let k=0;k<r.length;k++)if(r[k]){
    let [a,b]=terms[k];
    for(let [x,y,v] of [[a+2,b,1n],[a+1,b,2n],[a,b+1,-1n]])
     s[map.get(x+','+y)]+=r[k]*v;
   }
   r=s;
  }
  let done=false;
  for(let k=0;k<r.length;k++)if(r[k]){
   if(piv[k]){
    let a=piv[k][k],b=r[k],g=gcd(a,b);a/=g;b/=g;
    for(let l=k;l<r.length;l++)r[l]=r[l]*a-piv[k][l]*b;
    reduce(r);
   }else{reduce(r);piv[k]=r;omega+=ws[k];done=true;break}
  }
  if(!done)throw Error('rank');
 }
 return {F:cost-omega,N};
}
const expected=[-25746,-20468,-12404,-7028,-812,-308];
for(let i=0;i<bands.length;i++){
 let [lo,hi,M,A,Bcut]=bands[i];
 let vertices=[[cHi,lo],[cHi,hi],[Math.max(cLo,2100+lo),lo],[Math.max(cLo,2100+hi),hi]];
 if(lo<cLo-2100&&hi>cLo-2100)vertices.push([cLo,cLo-2100]);
 let results=vertices.map(([c,h])=>evalExact(c,h,M,A,Bcut));
 let maximum=Math.max(...results.map(x=>x.F));
 if(maximum!==expected[i]||maximum>=0)throw Error('certificate mismatch '+i);
 console.log([lo,hi,M,A,Bcut,results[0].N,maximum]);
}
```
Exact execution verified the six maxima; rank always full. This is a small fixed certificate independent of n (largest vector dimension69), thus classical Subspace theorem applies with fixed constants. No algorithmic assumption about variable-degree ST.

Height detail for these shell menus: every displayed shell has Bcut+1≤floor(M/2), so contains the two distinct coordinates (i,j)=(0,Bcut),(0,Bcut+1). Their ratio is t→0 nonzero. Hence primitive integer vector height tends to infinity (and is ≤exp(O_M(L)) by fixed monomial degrees), exactly as required by Subspace theorem. The fixed nonlinear polynomial relation exclusion is the same as audited §2 of factor12/7 proof.

## Extension: exact 44/25 regulator floor
The certificate above extends with the following replacement parameters, using its identical BigInt polynomial/row-elimination checker and convexity proof. No new mathematical assumptions, no changes to F_I or ST mechanism.

Set Q=1400, cLo=2457, cHi=2464 (351/200≤c≤44/25). Phase region 0≤γ≤c−3/2. Replace bands and expected maxima by:

lo | hi | M | A | Bcut | N | max QF
0|35|16|7|1|55|−24472
35|70|16|7|2|53|−19236
70|140|16|6|3|45|−11368
140|210|16|5|4|35|−6356
210|280|16|6|5|36|−2632
280|364|32|12|11|113|−3752

Use the same vertex formula including possible kink at cLo−2100=357, same exact scaled integer arithmetic. All maxima reproduced by BigInt evaluation, all ranks full. Every menu contains t^{Bcut},t^{Bcut+1}. Thus liminf ratio ≥44/25 in the regular and half-step subexponential regimes. This is a fixed finite proof, no numerical sampling or varying-dimensional Subspace theorem. No generic fixed-shift singleton exclusion.

For the same checker, replace the initial declarations with:
```js
const Q=1400,cLo=2457,cHi=2464;
const bands=[[0,35,16,7,1],[35,70,16,7,2],[70,140,16,6,3],[140,210,16,5,4],[210,280,16,6,5],[280,364,32,12,11]];
const expected=[-24472,-19236,-11368,-6356,-2632,-3752];
```
