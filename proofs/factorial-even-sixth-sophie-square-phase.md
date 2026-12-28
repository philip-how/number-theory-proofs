# Actual square-depth gate for the even-sixth Sophie factor branch

*AI-assisted unconditional proof, independently checked.* Builds on [even-sixth Sophie carry](factorial-even-sixth-sophie-carry.md) and [all-split gamma phase](factorial-all-split-gamma-square-phase.md). This is an exact p² criterion conditional on an actual ordinary contact, not a generic factorial owner exclusion or phase-distribution theorem.

## Statement

Let p=6m+1 be prime, p≡1 mod12 (m even), and take j=1 or5, n0=jm, n=n0+t physical, 0≤n<p. Fixed nonzero rational target C (for fixed integer shift c use C=−c). Define the offset ratio R_t and signed reciprocal sum T_t as in the all-split gamma phase proof with d=6,j:
 t≥0: R_t=∏_{h=1}^t(6h−j)/6, T_t=Σ_{h=1}^t1/(6h−j);
 t<0: R_t=[∏_{h=t+1}^0(6h−j)/6]^(-1), T_t=−Σ_{h=t+1}^0 1/(6h−j).
All needed p-unit denominators, because the factorial factors are physical. Put U=W_p−H_(n0)−6T_t modp, W_p=((p−1)!+1)/p modp. Assume the anchor target |C/R_t| equals β=2(v/w)^2 in lower sixth j=1, or equals β^(-1) in upper sixth j=5, with v,w fixed coprime positive integers. Define
 A=8v^6, B=4v³w³, C0=w^6;   B²=2 A C0.
Take the cubic unit Jacobi sum J trace L≡1 mod3, norm p, 4p=L²+27M², |L|≤2sqrt p. Assume true ordinary contact n!≡C modp. As in Sophie count, p divides exactly one (for p∤2vw) factor F_σ=A L²+σ B L+C0, σ∈{±1}. Put q=F_σ/p positive integer. For fixed v,w and sufficiently large p, 1≤q≤4A, and q≠2A by fixed Pell zero-norm argument of the linked Sophie carry proof. In particular q small fixed menu. Exclude finitely many primes dividing 2vw or the bounded nonzero quantities q and 2A−q.

Set Z=2σ B(2A−q)L+4 A C0. Then the actual square contact holds iff
      C0² U ≡ Z modp        (j=1),                     (1)
      -5 C0² U ≡ Z modp      (j=5).                    (2)
No assumption of a second factorial contact. If ordinary tame condition unknown, failure of this gate for both candidate branches suffices to exclude square; passing is only sufficient with the actual tame contact.

**Exact norm phase screen.** Let V be the centered integer residue of C0² U for j=1, or of -5 C0² U for j=5. At a true square contact for all sufficiently large p (fixed v,w), one has V=Z exactly, since |Z|=O(v,w)(sqrt p). Furthermore
  (V−2q C0)^2+4 C0²(2A−q)^2 = 8 C0 q (2A−q)^2 p.        (3)
Equivalently necessary Gaussian algebraic phase modulo p:
  (C0 U−2q)^2+4(2A−q)^2≡0 modp (lower),
  (−5 C0 U−2q)^2+4(2A−q)^2≡0 modp (upper).
Thus the Wilson/harmonic phase lies in the finite collection of split reductions of (2q±2i(2A−q))/C0 (and −1/5 times these for upper). Not a finite rational set; the chosen square root of −1 varies with p. In particular every fixed rational phase, or more generally any rational representative U≡a/b modp with p∤b and max(|a|,|b|)=o(sqrt p), is IMPOSSIBLE for a sufficiently large true square in these fixed-β branches: clear the rational denominator in the displayed sum-of-squares congruence; it is strictly positive (2A−q≠0) and o(p). This is a pointwise small-phase singleton exclusion, not a claim such phases occur frequently.

## Exact proof

Let χ=ω^(-m), cubic ψ=χ², quadratic φ=χ³, and use unit cubic Jacobi J=J(ψ,ψ) at chosen p-place. Gross–Koblitz and Hasse–Davenport yield Γ_p(1/3)^3=J and Γ_p(1/6)=barχ(4) Γ_p(1/3)^2 Q, with Q²=−φ(−1)=−1 for m even (these are the prior factorial-cubic-quartic-sextic-anchors.md formulas, same character sign convention). Raising to sixth:
 Γ_p(1/6)^6=−J^4; reflection gives Γ_p(5/6)^6=−1/J^4.
The all-split phase identity says Γ_p(1−j/6)^6≡(n!/R_t)^6 (1+jpU) modp². Under actual ordinary contact write n!/C≡1+p u (u∈F_p), so the right becomes (C/R_t)^6(1+p(jU+6u)). Actual square iff u=0.

For j=1, −1/J^4 ≡ β^6(1+p(U+6u)), hence
 A² J^4≡−C0²(1−p(U+6u)) mod chosen P², since β^6=A²/C0².
For j=5, −J^4 ≡ β^(-6)(1+p(5U+6u)), hence
 A² J^4≡−C0²(1+p(5U+6u)) mod P².

The real trace T4=J^4+bar J^4=L⁴−4pL²+2p² is congruent to J^4 modulo P² because bar J=p/J has P-valuation one. For j=1 this gives
 A²L⁴+C0²−4pA²L² ≡ p C0²(U+6u) mod p².
For j=5 right side is −p C0²(5U+6u). All quantities here are rational integers/p-units after reduction, so modulo P² is equivalent to mod p².

Use exact Sophie factorization F_σ F_(−σ)=A² L⁴+C0² (B²=2AC0). Since F_σ=q p, F_(−σ)≡−2σ B L modp. Divide the displayed congruence by p:
 j=1: C0²(U+6u) ≡ −2σ B L q−4 A² L²;
 j=5: −C0²(5U+6u) ≡ −2σ B L q−4 A² L².
The ordinary factor condition A L²≡−σ B L−C0 reduces common RHS exactly to Z modp. Since 6 C0² unit, (1)/(2) equivalent to u=0. Also q finite positive and p>q, so v_p(F_σ)=1 even for a true square contact. In particular candidate Sophie factor does NOT become divisible by p² merely because n!−C is; p² condition is instead precise phase (1)/(2).

For actual integer equality, note Z−2q C0=2(2A−q)(σ B L+C0), and
 (σ B L+C0)^2+C0² = B²L²+2σB C0 L+2C0²=2C0 F_σ=2 C0 q p.
This gives (3) at V=Z for sufficiently large p. Reduction and division by C0² gives Gaussian phase polynomial above. Positive norm and fixed q imply |V−2q C0| is asymptotic to sqrt(8 C0 q)|2A−q| sqrt p along true squares. No actual distribution of this phase inferred.

## Explicit c=±2, lower central t=0

Here v=w=1,A=8,B=4,C0=1, U=W_p−H_m. The Sophie count showed q∈{5,17,25,29} after modular pruning (p≥13), with σ determined by q mod3. Exact square criterion under true ordinary is
 U≡8σ(16−q)L+32 modp.
For sufficiently large p, the centered integer phase U equals RHS exactly and
 (U−2q)^2+4(16−q)^2 =8q(16−q)^2 p.
This forces |U|≥(2sqrt(34)−o(1))sqrt p (minimum coefficient over q is q=17). In particular W_p=H_m (modp) is impossible at any sufficiently large true square in this branch. Lehmer H_m≡−2q_p(2)−3q_p(3)/2 for m=(p−1)/6 makes the Wilson digit expression explicit. (The shorter −3q_p(3)/2 formula applies to (p−1)/3, not this sixth.) Neither nonzero phase nor this size lower bound proves how often phases match.

All earlier finite candidate p≤10^7 for c=±2 remain as in the linked Sophie carry proof; sole ordinary hit p=13,m=2,c=−2 row exactly zero, so no nonzero true shifts in that finite scope. No extrapolation.

## Independent exact numerical verification

Both lower and upper sixth central anchors j=1,5, all p≡1mod12 below20000, coprime 1≤v,w≤6, lower target ±2(v/w)^2 and upper reciprocal targets, actual ordinary contacts tested against true factorial mod p². This covers true positive square and negative cases and verifies the exact integer norm (3) for Z independently of phase. All PASS 25530 target-bank tests, 50 genuine tame contacts (25 lower,25 upper), 1 actual square lower, 0 upper.
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function mod(a,M){return(a%M+M)%M}
function inv(a,M){let b=M,x=1n,y=0n;for(a=mod(a,M);b;){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}if(a!==1n)throw Error("not unit");return mod(x,M)}
let tests=0,hits=0,squares=0,by={};
for(let p=13;p<20000;p+=12)if(prime(p)){let m=(p-1)/6,L=0,M=0;for(let z=1;27*z*z<4*p;z++){let l=sq(4*p-27*z*z);if(l>=0){L=l%3===1?l:-l;M=z;break}}if(!L)throw Error("trace");
 let P=BigInt(p),pp=P*P,fac=1n,H=0n,f1,h1,f5,h5;for(let i=1;i<p;i++){fac=fac*BigInt(i)%pp;H=mod(H+inv(BigInt(i),P),P);if(i===m){f1=fac;h1=H;}if(i===5*m){f5=fac;h5=H;}}
 let Wq=(fac+1n)/P;
 for(let j of [1,5])for(let v=1;v<=6;v++)for(let w=1;w<=6;w++)if(gcd(v,w)===1&&v%p&&w%p){
  tests++;let V=BigInt(v),W=BigInt(w),f=j===1?f1:f5,h=j===1?h1:h5;
  let Cnum=j===1?2n*V*V:W*W,Cden=j===1?W*W:2n*V*V;
  let C=mod(Cnum*inv(Cden,pp),pp);
  let sgn=1n;if(mod(f-C,P)){sgn=-1n;if(mod(f+C,P))continue;}hits++;
  let A=8n*V**6n,B=4n*V**3n*W**3n,C0=W**6n,X=BigInt(L);
  let ss=1n,F=A*X*X+B*X+C0;if(F%P){ss=-1n;F=A*X*X-B*X+C0}if(F%P)throw Error("factor");
  let q=F/P,U=mod(Wq-h,P),z=2n*ss*B*(2n*A-q)*X+4n*A*C0;
  if((z-2n*q*C0)**2n+4n*C0*C0*(2n*A-q)**2n!==8n*C0*q*(2n*A-q)**2n*P)throw Error("norm");
  let gate=mod((j===1?1n:-5n)*C0*C0*U-z,P)===0n;
  let isSq=mod(f-sgn*C,pp)===0n;
  if(gate!==isSq)throw Error(["phase",p,j,v,w,L,q,U,z,gate,isSq].join(" "));
  if(isSq)squares++;
  by[j]??={hits:0,sq:0};by[j].hits++;if(isSq)by[j].sq++;
 }
}console.log({tests,hits,squares,by})
```

An additional independent exact checker used physical offsets −3≤t≤3 for primes p<5000, both ends, and coprime 1≤v,w≤6. It directly computed n! mod p², W, H and signed R_t,T_t, then tested both congruences and the integer norm: 51,152 target-bank tests, 298 actual ordinary contacts and 7 square contacts, all passed. This tests the reflected and negative-offset signs as well as the central anchors.

## Scope for n!+c near p/6

For fixed signed integer c at n=m+t, β=|c/R_t|. The Sophie phase applies precisely when this β has squareclass2. For fixed c this can occur at only finitely many fixed t (private progression prime argument in the linked Sophie carry proof), including t=0,c=±2v². Thus not a theorem covering a full growing p/6 neighborhood with arbitrary c: outside squareclass2 the ordinary quartic relation is nonfactorable by this method. Inside it we have actual O(log X) singleton ordinary count for odd w (and O(X^1/4) edge for even w), plus exact square-phase rejection above. Generic n!±1 intermediate owner remains open. In particular c=±1 never has squareclass2 at any integer extreme-sixth offset: v2(|C/R_t|)=v3(|C/R_t|)=t, because every anchor-offset numerator factor is coprime to 6, and taking a reciprocal preserves equality. Squareclass2 requires the first valuation odd and the second even. More generally an integer c must have v2(c)−v3(c) odd to enter this Sophie branch. Thus for c=±1 all offsets are outside the theorem; at other shifts and those fixed offsets where squareclass2 holds, the result is valid under stated bounds and genuine tame premise. No phase distribution / fixed-shift squarefree infinitude claim.
