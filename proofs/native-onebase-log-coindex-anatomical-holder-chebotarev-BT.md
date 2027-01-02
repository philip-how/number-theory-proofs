# Unconditional native coindex tails to almost logarithmic size via Chebotarev BT and Hölder anatomy

This is an unconditional improvement of the previously checked natural-density native low-coindex cutoff exponent 1−log 2 to every exponent α<1, with a near-logarithmic shrinking-margin refinement. It uses only the established Thorner–Zaman 2018 Chebotarev upper bound and the prior elementary weighted anatomical sieve. It does not invoke the announced OpenAI-029 uniform zero-free strip, GRH, EffectiveABC, or any assumption on W primes. The high-index sector beyond the cutoff remains unresolved.

Fix a signed binary color with squarefree seed for the eventual density corollary; first count actual full order C d, d odd, C fixed (for plus-color s, C=2^(s+1); for minus split finitely many possible C). For an actual native prime p=1+C k d, ord_p2=C d, call k the literal coindex. The following holds uniformly all physical multiplier bounds X>=1 and sufficiently large P0:

* For every fixed 0<α<1, the number m≤X with any actual p>P0, d|m and k≤(log p)^α is O_{C,α}(X/(log P0)^γ) for some γ>0.
* Stronger near endpoint: for any fixed C0>(sqrt(3)+sqrt(2))/2, the analogous count with
      k≤ log p · exp(−C0 sqrt(loglog p) (logloglog p)^(3/2))
  is O_{C,C0}(X/(loglog P0)^γ) for some γ>0.

These include actual native squareowners (we need only the first-order constraint). Combining with the ordinary-square tail, finite CRT and Harris as in the earlier theorem yields positive natural density of odd multipliers avoiding ALL ordinary squares and all native W squares below these much stronger actual coindex cutoffs, when the seed is squarefree. Full squarefree infinitude still needs the remaining high-label reciprocal tail or another breakthrough.

## 1. Uniform unconditional splitting upper bound at coindex k up to near log height

Put E=Q(ζ_(Ck)), L=E(2^(1/k)). As in ordinary Kummer theory L/Q is Galois, L/E cyclic degree m with k/2≤m≤k. Indeed 2^(m/k) lies in E; its denominator exponent k/m gives real pure radical field of that degree by Eisenstein on X^(k/m)−2, and a real abelian-over-Q field must contain all conjugates, only possible denominator≤2. Thus [L:Q]≥(k/2)φ(Ck). The maximal relative Hecke conductor norm Qcal=Q(L/E)=max_χ N_E/Q f_χ satisfies the crucial bound

    log Qcal ≤ log N_E/Q(Different-discriminant ideal of L/E)/φ(m)
              ≪_C k log(2k) loglog(3k).                        (1)

Explanation: for cyclic Gal(L/E) of order m, every faithful character has exactly the same local conductor exponent at each prime, since triviality on each local unit image under Artin reciprocity is equivalent to that image being trivial. Every other character's conductor divides their common conductor; hence the maximum norm is attained by every one of φ(m) faithful characters. The conductor-discriminant formula then gives Qcal^φ(m)≤N(RelativeDiscriminant). The cyclic radical minimal polynomial over E is X^m−2^(m/k), constant integral, absolute values at embeddings 2^(m/k). Its discriminant/derivative norm bounds relative discriminant log norm by O(m φ(Ck) log(2k)). Divide by φ(m), use m/φ(m)≪loglog(3m) and φ(Ck)≤Ck. For m=1 conductors trivial. Cyclotomic log D_E≤φ(Ck)log(Ck), and [E:Q]log(2[E:Q])≪_C k log(2k).

Use J. Thorner and A. Zaman, *A Chebotarev Variant of the Brun–Titchmarsh Theorem and Bounds for the Lang–Trotter Conjectures*, IMRN 2018(16), 4991–5027, Theorem 1.1, primary https://academic.oup.com/imrn/article/2018/16/4991/3063835 and PDF https://academic.oup.com/imrn/article-pdf/2018/16/4991/25519003/rnx031.pdf . Their theorem gives an absolute upper bound for split primes
    π_split,L(x)≪ Li(x)/[L:Q]
provided x≫D_E^246 Qcal^185 + D_E^82 Qcal^130 [E:Q]^(246[E:Q]); choose abelian subgroup Gal(L/E) and split conjugacy class {1}. The defining Qcal is exactly the maximal Hecke conductor norm as above. Therefore by (1) and cyclotomic bound it is sufficient that log x≫_C k log(2k) loglog(3k). For L=Q use trivial usual prime upper bound. No increasing-field asymptotic or unproved zero-free strip is invoked.

For actual native p=1+C k d, 2 is a kth power mod p (index k), p≡1 mod Ck, so p splits completely in L. Hence whenever k≤K(y) and K(y) log(2K(y)) loglog(3K(y))=o(log y), uniformly all T≥y we obtain

    S0= #{y<d≤T: p=1+Ckd prime, ord_p2=C d}
        ≪_C (T/(k log y)) · f(k),   f(k)=(k/φ(k))².             (2)

Indeed use x=CkT+1 and degree lower bound, and log x≥log y. Absolute field-uniform implied constant is the strength of the established Cheb BT input. The size condition covers both claimed K profiles (constant factors from p in a logarithmic band harmless).

## 2. Hölder interpolation retains a fractional Kummer saving in the weighted rank sieve

Let Ω_y(d)=Σ_{ℓ≤y}v_ℓ(d). Recall the previously audited elementary weighted one-linear-prime bound (random thinning then bounded-dimension fundamental lemma): uniformly T≥y, A positive integer and 0<u<1,

    Σ_{y<d≤T, Ad+1 prime} u^{Ω_y(d)}
        ≪ (A/φ(A))² T/(log y)^(2−u).

Constants may be taken absolute uniformly all 0≤u≤1: selected primes random zero-residue exclusion with probability 1−u alongside fixed nonzero forbidden residue, each sieve outcome dimension ≤2 and level T^1/4; Mertens expected product exponent 2−u in [1,2] has uniform O(∑ℓ^-2) and deletion correction uniform ≤(1−1/ℓ)^−2 for ℓ≥5. The analogous plain integer weighted count ≪T/(log y)^(1−u) and harmonic bound Σ_{n≤y^5}u^{Ω_y(n)}/n≪(log y)^u likewise uniform by their identical random sieve and Euler product proofs. This uniformity is useful for the endpoint below; no new analytic distribution input in these elementary estimates.

For real q>1 and fixed or moving 0<t<1, Hölder on the ACTUAL native subset gives

    S_t := Σ_actual t^{Ω_y(d)}
      ≤ S0^(1−1/q) · (Σ_{y<d≤T, Ckd+1 prime}(t^q)^{Ω_y(d)})^(1/q)
      ≪_C f(k) T k^(−1+1/q) /(log y)^(1+(1−t^q)/q).             (3)

Crucially the ordinary weighted sieve is applied to ALL candidate primes only in the second Hölder factor, and the first counts genuine Kummer split primes via (2). There is no assumption of distribution in arithmetic progressions of those split primes. The interpolation, rather than applying a degree-limited BV sieve to them, preserves partial splitting density even with no uniform asymptotic.

## 3. Anatomical multiple tail with optimized threshold

Let y²≤p<y⁴ be one logarithmic height band, k≤K satisfying the size condition of (2), so d>y and d≤y⁴ for large y. Physical multipliers m≤X with d|m are represented m=d v. Write L0=loglog y. As in prior proof, the elementary large Ω_y tail is

    #{m≤X: Ω_y(m)>(1+ε)L0} ≪ X exp(−Q(1+ε)L0),
    Q(u)=1−u+u logu,

uniform 0<ε≤1/2, from positive divisor-convolution Markov with 1+ε.

On remaining m, upper count by multiplying weighted witness sum Σ_{k,d,v}t^{Ω_y(d)+Ω_y(v)} by t^{−(1+ε)L0}. Put ρ=(1−t^q)/q. For X≥y⁵, the weighted v count is ≪X/[d (log y)^(1−t)]; partial summation of (3) over y<d≤y⁴ gives reciprocal sum ≪ f(k) k^(−1+1/q) (log y)^(-ρ). For y<X<y⁵ swap d,v, apply (3) with T=X/v≥y to d and uniform weighted harmonic bound ≪(log y)^t to v. Both cases give weighted double sum per k

    ≪ X f(k) k^(−1+1/q) (log y)^(-ρ−1+t).

No witness if X≤y. Use the positive divisor expansion f(k)=Σ_{a|k}g(a), g squarefree with g(ℓ)=O(1/ℓ), to obtain mean Σ_{k≤u}f(k)≪u. Partial summation then gives Σ_{k≤K} f(k) k^(−1+1/q)≪ q K^(1/q), uniformly q>1 (harmonic power integral). Thus the entire band union count is

    ≪ X [exp(−Q(1+ε)L0) + q K^(1/q) exp(−β_q(t)L0 + ε log(1/t)L0)],  (4)
    β_q(t)=1−t+(1−t^q)/q+log t.

For fixed α<1, choose q sufficiently large fixed and t=1−(log q)/q. Then qβ_q(t)=1−t^q+q(1−t+log t)→1 as q→∞, since t^q≤1/q and q(1−t+log t)=−O(log²q/q). Thus choose q with qβ_q(t)>α, then fixed sufficiently small ε>0. If K≪(log y)^α, (4) gives X times exp(−γL0) with γ>0. Sum logarithmic prime bands y=exp(2^(j−1)) to prove uniform tail of the first theorem as in previous classical proof. This reaches every α<1, not only previous 1−log 2, without using variable-field BV asymptotic.

## 4. Near-logarithmic endpoint refinement

Take L=L0→∞, K≪exp(L−C0 sqrt L (log L)^(3/2)), with C0>(sqrt(3)+sqrt(2))/2 fixed. This satisfies K log(2K) loglog(3K)=o(log y), so (2) remains uniform. Set

    c_*=1/(2 sqrt(3)),    q=c_* √(L log L),     t=1−(log q)/q,
    ε=a√(log L/L),   sqrt(2)<a<1.5,

choosing a sufficiently close to sqrt(2) that C0>(sqrt(3)+a)/2.

Then the first term in (4) is O(L^(−a²/2+o(1))), summable on the logarithmic-band index L∼j (a²/2>1). For second term, using s=log q/q, t^q≤1/q and −q(s+log(1−s))≤q s²/(2(1−s)), obtain

    (1−qβ_q(t)) L/q
      ≤ L/q² + L(log q)²/[2q²(1−s)]
      = (1/(8c_*²)+o(1)) log L.

Also ε log(1/t) L=(a/(2c_*)+o(1)) log L, log q=(1/2+o(1))log L, and (logK−L)/q≤−(C0/c_*) log L+o(1). Hence log second term of (4) is

    ≤ (−C0/c_*+1/(8c_*²)+a/(2c_*)+1/2+o(1)) log L,

whose coefficient is <−1 by C0> (3/2)c_*+1/(8c_*)+a/2=(sqrt(3)+a)/2. The chosen c_* minimizes this sufficient bound. Both band contributions summable with tail O(J^-γ), giving the second theorem. All constants remain uniform by the random thinning and Hölder bookkeeping specified above. Restricting actual k by log p rather than log y changes K by at most a fixed multiplicative factor because loglog p=L+O(1) and the subtractive square-root term has derivative o(1); this only adds O(1)/q to the main log. No assertion at the exact numerical threshold.

## 5. Density consequence and limitations

For every fixed plus binary color, native W labels d have squares at all odd multiples, ordinary labels p d, exactly by LTE. Ordinary labels have summable reciprocals from previous elementary proof. If pure-dyadic seed squarefree then no d=1 W label. The uniform tails (first theorem or stronger second) show that all omitted low-W labels past a p-height cutoff have arbitrarily small upper density of activated multiples; finite CRT avoidance decreasing in prime valuations has positive density, and Harris intersection with finite tail avoidances retains fixed positive density. Uniform tail convergence then gives positive natural density of odd multipliers avoiding all ordinary and stated low-W square labels. This same argument works jointly over any finite fixed signed color menu with squarefree seeds. For full squarefree infinitude it would suffice to have summable reciprocal mass of distinct remaining high native labels after discarding any fixed finite small-prime support, as in earlier proof. No such tail above this stronger threshold has been established.

The nontrivial improvement here is unconditional (classical Cheb BT and Hölder) for ACTUAL native order contacts, including all repeated W contacts in the coindex range: one can approach log p up to the displayed subexponential-in-loglog deficit in the ordinary positive-density multiplier theorem, rather than the prior power 1−log2. No claim to exclude generic native high-index isolated owners. This is distinct from, and does not rely on, the much stronger conditional named-ZF stretched-exponential result.


AI-generated mathematical proof note with independent internal checks. No claim of peer-reviewed priority or resolution of either named fixed-shift question of Erdős #1102.
