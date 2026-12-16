# Large-prime mass and ordinary squares on coprime exponent pairs

*AI-assisted proof note. The ordinary-square truncation and logarithmic-form argument are unconditional. The exact-once logarithmic-mass statement uses the checked effective abc theorem. None proves a fixed-shift case of Erdős #1102.*

Fix **coprime** integers a,b>1, a sign, and X→∞ with 1≤M≤X. Let (n,m) range over coprime positive integer pairs in the rectangle [X,2X]×[M,2M], and put A_{n,m}=|a^n±b^m|. Coprimality of the bases is essential for the “nearly all log mass” phrasing: otherwise primes dividing both bases can account for order X log mass on every row and would need separate normalization. Here primes dividing ab never divide A_{n,m}. Both signs are covered, and no claim is made that A_{n,m} is squarefree.

## Lattice incidence
For each layer (p,j) of a prime p∤ab, let H_{p,j}=|⟨a²,b²⟩ mod p^j|. A hit p^j|A_{n,m} implies a^(2n)b^(−2m)≡1 mod p^j; thus the pair belongs to the homogeneous lattice L_{p,j}=ker[(u,v)↦a^(2u)b^(−2v)], of index H_{p,j} in Z². This reduction by squaring is also what makes the plus sign homogeneous; primitivity would not control the number of points on an affine line.

The number of **positive primitive** pairs in the rectangle and lattice is O(1+XM/H_{p,j}), uniformly. If all such points lie on one line through 0, they are on one positive ray and there is at most one. Otherwise the lattice after scaling coordinates by 1/X and 1/M has two independent vectors of length at most 2√2. Its two successive minima are bounded, and a Gauss-reduced basis has bounded angle away from zero; the integer-coordinate count in a bounded box is O((1+1/λ₁)(1+1/λ₂))=O(1/det)=O(XM/H_{p,j}).

For layers with H_{p,j}≤D, the rank-two log budget is O_{a,b}(D^(3/2)): pigeonhole products (a²)^u(b²)^v with u,v≤ceil sqrt D in the image group, and multiply all nonzero integer numerators of (a²)^s(b²)^t−1 with |s|,|t|≤ceil sqrt D and (s,t)≠0. They are nonzero by independence, and there are O(D) of height O(sqrt D). For each p the cutoff in j is an initial interval (the image orders are nondecreasing), so the largest layer exponent at p bounds the number of log p contributions. This counts supporting layers even if different short relations witness them.

Suppose a given collection of contributing layers has total log weight at most Z. Integrating min(CD^(3/2),Z) against dD/D² gives Σ log p/H_{p,j}≪Z^(1/3) (up to an absolute constant, with small Z harmless). The total actual log incidence in the rectangle is consequently
     O_{a,b}(Z+XM Z^(1/3)).
Whenever Z=o(X²M) this is o(X²M), since M≤X. The sample has ≫XM coprime pairs, uniformly also at bounded M: for fixed m the count is X φ(m)/m+O(τ(m)), and the mean of φ(m)/m over [M,2M] is bounded below. On the minus-sign branch, the excluded near-cancellation strip |n log a−m log b|<1 has O(M) points (O(1) choices of n per m); off it log A_{n,m}=max(n log a,m log b)+O(1)≍X. For plus sign no strip is needed.

## Direct unconditional Yu cutoff
Use the valuation bound from the [optimized Yu envelope](shifted-power-optimized-yu-valuation-envelope.md), now with two coefficients 2n,−2m (put the one of smaller p-adic order last), and the same zero-coefficient auxiliary primes. Their coefficient sizes are O(X), so uniformly for n,m in the rectangle
   v_p(A_{n,m})log p ≪_{a,b} p e^(−J(L))(L^1/2/ell^1/2)[log(2X)+L²/ell],
where L=log p and ell=log L. For finitely many small p take the fixed-prime logarithmic bound. For odd p and primitive exponent pairs, one of the two distinguished coefficients is a p-adic unit; use that coefficient last. The auxiliary coefficients are zero, as permitted by Main Theorem (1.18) of [Kunrui Yu, Acta Math. 211 (2013)](https://projecteuclid.org/journals/acta-mathematica/volume-211/issue-2/p-adic-logarithmic-forms-and-a-problem-of-Erd%C5%91s/10.1007/s11511-013-0106-x.pdf). Taking all contributing layers p≤Y, their total log mass Z is at most Σ_{p≤Y} max_{n,m} v_p(A_{n,m})log p. For log Y≍log X, Chebyshev and dyadic summation (J slope O(1/ell)) bound this by
    Z ≪ Y² e^(−J(L_Y)) L_Y^(3/2)/ell_Y^(3/2).
Choose Y by
    log Y−log(X√M)=J(L_Y)/2−(3/4)log L_Y+κ log ell_Y,   κ<3/4.
Then Z=o(X²M). Markov's inequality gives that on a relative density-one set of coprime pairs, all but o(X) of log A_{n,m} lies in prime factors >Y, counted with multiplicities. For M≈X this is an optimized X^(3/2) cutoff with a positive subpower gain, and c₀=1/(7e²) in J. This part does not use checked abc.

## Checked-abc exact-once cubic-scale cutoff
Take only first layers at primes p≤Y, for which Z≤Σ_{p≤Y}log p≪Y. With Y=X²M/f(X), any f(X)→∞, the incidence bound shows that the mean first-layer log mass there is o(X). The [pinned effective abc theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Main.lean), in the [radical-deficit form derived here](effective-abc-high-square-witnesses.md), applied to the primitive sum/difference triple (coprime bases a,b) gives
    Σ_{v_p(A_{n,m})≥2} v_p(A_{n,m})log p ≪_{a,b} X/L_3 X
uniformly: log of the largest triple coordinate is ≍X, the radical of the triple is ≤ab rad(A_{n,m}), and each repeated factor contributes ≤ twice its defect. Thus on a relative density-one set of coprime pairs, (1−o(1))log A_{n,m} is supplied by genuine valuation-one primes >X²M/f(X). For square boxes M≈X, the cutoff is cubic. For an arbitrary subsample of cardinality ≫XM/(log X)^B, replace Y by X²M/((log X)^(3B) f(X)); the same estimate plus uniform abc defect makes the relative bad proportion tend to zero in that sample, provided the near-cancellation strip is negligible (it automatically is at this size). In particular B=2 covers pairs of distinct prime exponents in a square box. This is a prime-size and logarithmic mass theorem, not a claim that the remaining primes occur once or that any fixed shift has infinitely many squarefree values.
Optional remove the pair-coprimality restriction for the integer rectangle (still require coprime bases). For each fixed gcd q≤K, divide exponents by q and replace the bases by a^q,b^q, which remain coprime. The original Y remains valid at each fixed q: in the direct Yu bound the leading J and the cutoff formula do not depend on fixed bases, and normalizing o(X²M) by the scaled q^−3 height/count changes only a fixed constant; the ABC cutoff uses f(X)/q³→∞ in the scaled box. Pairs with gcd>K number O(XM/K) by the elementary common-multiple sum, and may be discarded. Let X→∞ for each fixed K, then K→∞. This yields relative-density-one assertions on all pairs; no uniform estimate in q is claimed. Thin-rectangle private-prime squareclass consequences already appear in the separate growing-menu proof, using more elaborate distinguished layers, so no priority claim should be made for that observation.

## An unweighted window for ordinary prime squares

Call an odd prime p not dividing ab ordinary if at least one of a^(p−1), b^(p−1) is not 1 modulo p². Its square-map image then has a nontrivial p-kernel, so H_{p,2}=p H_{p,1}. Also H_{p,1} ≥ log(p+1)/log(a²), since a^(2H_{p,1})−1 is a positive multiple of p. The primitive lattice bound therefore gives, for 3≤z<Y,

    #{primitive pairs with an ordinary p² | A for z<p≤Y}
      ≪ π(Y) + XM / log z.

Here the second term follows from Chebyshev's bound by partial summation. In particular, if Y→∞ and Y=o(XM log(XM)), the no-hit density for ordinary p≤Y tends to the limit of the finite CRT laws as their cutoff increases. For unrestricted exponent pairs split gcd(n,m)=d≤K, discard d>K at cost O(XM/K), and apply the argument in the scaled rectangle to a^d,b^d for p>z>K. Ordinariness is unchanged for p∤d. For each fixed finite cutoff its local probability is an ordinary periodic density when both sides of the rectangle tend to infinity. For primitive pairs, the same finite density exists by Möbius inversion with the same uniform large-gcd bound. If M stays fixed, replace the two-variable periodic density by the average of the finitely many one-variable densities. These arguments do not handle common-Wieferich primes or the primes above Y.

For example, in unrestricted rectangles with both sides growing, **more than 88.5%** of pairs for 2^n+3^m and **more than 88%** for |2^n−3^m| avoid every ordinary prime square up to any such Y. No independence is needed. For p≥5 let h=|⟨2,3⟩ mod p|. The exact local square probability for an ordinary prime is 1/(ph) for the minus sign, and for the plus sign is 1/(ph) if h is even and zero otherwise. Neither 2 nor 3 divides a term. For p≤65536, the upper sums below include even common-Wieferich primes as if ordinary; this is just an overestimate of the ordinary probability. For the tail, distinct 2^u3^v<p have distinct residues, so h≥(log p)^2/(2 log 2 log 3), by covering the real triangle u log 2+v log 3<log p with unit squares indexed by its integer points. The elementary binomial estimate θ(t)≤1.387t for t≥65536 follows by iterating θ(N)−θ(ceil(N/2))≤N log 2; the sum of rounded arguments is at most 2N+ceil(log₂ N), and rounding down handles real t. With L=log 65536, integration bounds the remaining union weight by

    (2 log 2 log 3) · 1.387 · (1/(2L²) + 1/L³) < 0.010136.

Here is the finite upper-bound calculation. The integer sums are respectively 104164112009 and 109841647434, in units of 10^−12.

```js
const Z=65536, composite=new Uint8Array(Z+1), scale=10n**12n;
const gcd=(a,b)=>b?gcd(b,a%b):a;
function pow(a,e,p){
  let r=1;
  for(;e;e=Math.floor(e/2),a=a*a%p) if(e%2) r=r*a%p;
  return r;
}
let plus=0n, minus=0n;
for(let p=2;p<=Z;p++) if(!composite[p]){
  for(let j=p*p;j<=Z;j+=p) composite[j]=1;
  if(p<5) continue;
  let n=p-1; const factors=[];
  for(let d=2;d*d<=n;d++) if(n%d===0){
    factors.push(d); do { n/=d; } while(n%d===0);
  }
  if(n>1) factors.push(n);
  function ord(a){
    let d=p-1;
    for(const q of factors) while(d%q===0 && pow(a,d/q,p)===1) d/=q;
    return d;
  }
  const u=ord(2),v=ord(3),h=u/gcd(u,v)*v;
  const D=BigInt(p*h), w=(scale+D-1n)/D;
  minus+=w; if(h%2===0) plus+=w;
}
if(plus!==104164112009n || minus!==109841647434n) throw Error("sum");
```
