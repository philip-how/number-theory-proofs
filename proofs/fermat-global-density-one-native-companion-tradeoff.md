# Global density-one native companion dichotomy with growing index–depth tradeoff

AI-assisted proof, 29 December 2026. This note removes the auxiliary tame-class restriction from the [uniform growing prime-rank profile sieve](fermat-uniform-growing-prime-rank-profile-sieve.md) and the resulting [wild-log companion dichotomy](fermat-unconditional-large-wild-companion-dichotomy.md). Thus the actual companion alternative holds for a set of density one of ALL prime exponents, without selecting an auxiliary progression. A flexible choice of the auxiliary prime also gives an index–depth tradeoff. Throughout, “ordinary companion” means an actual exact-once prime factor of the specified normalized row; no claim about its behavior at other bases is intended. No unrestricted native square owner is excluded.

## 1. Unconditional global growing profile

Fix dyadic P≥1, B=2^P, C=2P. For every sufficiently large prime Q>B+1 the normalized actual plus row is M_Q=(B^Q+1)/(B+1)=∏ r_i^{e_i}, with all r_i genuinely native, ord_{r_i}2=CQ and residual indices r_i=1+CQt_i. As usual the factors of B+1 have unchanged valuation and have been divided out.

In a dyad X<Q≤2X let L_X=log X. Let K=K(X)→∞, choose an auxiliary prime p>2K+1 with pK=o(L_X) (in particular p→∞, p∤B+1 and Q>p for large X), and set E=p−1. Fix 0<θ<1, η>0 with η<θ/2, let
  m=floor(θ L_X/log p),     T≥1 with K² log T≤(θ/2−η)L_X.
Call the actual factor wild-low if v_p(e_i log_p r_i)<m. On a set of 1−o(1) proportion of ALL primes Q in the dyad, the entire wild-low bank cannot have at most K distinct factors, positive total multiplicity at most p−1, and every index≤T. The same theorem holds for the earlier larger low-index bank v_p(t_i)<m, because every omitted weighted log is still deep.

For example, choose K²=o(log X), any prime 2K+1<p<4K+4 (Bertrand, for large K), and T=floor(exp(γ log X/K²)) with fixed γ<θ/2. Then the theorem gives a global growing profile exclusion. The fixed-parameter version from the earlier uniform sieve (D=J=2K+1) also holds on density-one ALL prime ranks at thresholds AK<θ, A(K−1)<θ/J, without the progression restriction (p>J+1 fixed, E<p); the sole-low-factor near-quadratic threshold A<θ follows even globally.

### General tame branches

Write δ=ord_p B, L=log_p B of exact valuation h, ω_B the Teichmüller unit of B at p. There is no reason to restrict Q≡1 modδ. For large prime Q, its residue s modδ is a unit (the δ=1 case is vacuous), because Q>δ. On each such branch the honest analytic interpolation is
  Y_s(Q)=ω_B^s exp(Q L),    M_s(Q)=(1+Y_s(Q))/(B+1).
It agrees with the actual row for integers Q≡s modδ. It is a p-unit at all Q∈Z_p: Y_s(Q)≡B^s modp, of exact order δ, so it cannot be −1 because that would imply δ=2, excluded by p∤B+1. M_s need not be principal; its principal log is still analytic on the disc. For factor logs the same unit residue branches Q=q₀+p z apply.

Every inversion and derivative argument in the earlier uniform sieve §§2 and 4 works with this M_s. To make the points of change precise: its p-adic radical in the inverse is defined as exp(log_p M_s/e₁), so the Teichmüller part causes no issue. On a unit branch M_s(Q)/M_s(q₀)=1+U(exp((Q−q₀)L)−1) with U a p-unit; thus all positive-depth Taylor estimates hold exactly as before. For the derivative separation the normalized logistic moments are instead those of
  f_s(z)=b_s/(e^z+b_s),        b_s=B^s modp is nonzero and not −1.
They satisfy exactly the same truncated Riccati relation f_s'=f_s²−f_s. Matching the first J=2K+1 moments against the proper rational sum Σ e_i u_i/(1−u_i z) gives the same residual polynomial of degree≤2K−1 with vanishing order≥2K, impossible at infinity because its constant value b_s/(1+b_s) is nonzero. The d<h Vandermonde and d>h first-derivative cases are unchanged. This proves the same inverse Gauss min c≤(h+1)J and last minimal degree≤J. We do not use the specialized all-nonunit pole refinement, whose exact constant at Q=0 depended on the tame class s=1; D=J suffices here.

The empty retained tuple requires log_p M_s(Q)≡0 modp^m. On each Q-unit residue branch the difference of log values has exact depth h+v_p(Q−Q'): indeed Y_s(Q')/Y_s(Q)=exp((Q'−Q)L) and the ratio M_s(Q')/M_s(Q) is 1 plus the corresponding exponential difference times a p-unit Y_s(Q)/(1+Y_s(Q)). The exp/log isometries give the stated depth, so for m>h there is at most one residue class modp^(m−h) on each unit branch. This bounds the empty-tuple count by O(p^{h+2}) classes modp^(m+1), uniformly in s, even if log_p M_s never vanishes.

Thus the inverse interval count in the earlier proof gives, for each reduced tame class s, at most
  O(2^E p² [T^K+p²J p^(h+1) T^(K−1) p^(m(1−1/J))]+p^{h+2})
bad classes modulo δ p^(m+1) (we used c/J≤h+1). The selection of low factors uses only the identity that omitted weighted logs are zero modp^m; the wild-low variant therefore works exactly. There are φ(δ) reduced tame classes. Brun–Titchmarsh on modulus δ p^(m+1) and interval [X,2X] yields after summing all those classes, and dividing by the global prime count ~(X/log X), the relative upper bound
  exp(O_{B,θ}(p)) [T^K p^(−m) + T^(K−1) p^(−m/J)] + O(p^(h+2−m)).
Here δ≤p−1, δp^(m+1)≤p² X^θ so the log denominator has size ≥(1−θ−o(1))log X; φ(δ) cancels from numerator and denominator. We do not need Siegel–Walfisz or a uniform AP prime denominator in this global version.

To verify uniform decay, h≤(p−1)log B/log p and pK=o(L_X) imply m≫(h+1)J and exp(O(p)) is exp(o(L_X/K)). The first term has exponent O(K log T)−θ L_X+O(p+log p), tending to −∞; the second has exponent
  (K−1)log T−θ L_X/(2K+1)+O(p+log p)
   ≤ −(η+o(1)) L_X/K+O(p+log p) → −∞.
The empty term also tends to zero since h log p=O_B(p), m log p≈θ L_X. This proves the global assertion. With fixed p,K, the same count at T=X^A proves the fixed-parameter conditions. On dyads, deletion from cutoff m(Q)=ceil(θ log_p Q) to m preserves the bank constraints if that larger cutoff is desired.

## 2. Global large companion or square-mass alternative

Retain the growing parameters, with the additional condition T=o(K L_X) (and T≥1) and K²log T≤(θ/2−η)L_X as above. Put 'small' for t≤T. Since pK=o(L_X) and p>2K, we have K²=o(L_X), hence T≪L_X^(3/2). Apply the [elementary two-linear-form count](fermat-unconditional-large-wild-companion-dichotomy.md) with δ=1. It gives for each t the upper bound
  # {X<Q≤2X : Q and 1+C t Q prime}
     ≪_C X/(log X)² · ∏_{ℓ|Ct,ℓ>2}(ℓ−1)/(ℓ−2)
uniformly in this range, with no Kummer distribution assumption. Its mean over t≤T is O(T), since the product over t has bounded mean by the Euler expansion. Thus the mean distinct small native factor count per prime rank is O_C(T/L_X)=o(K). Markov and the global profile theorem show on a common density-one subset of ALL prime ranks:

(i) an actual native wild-low factor r_i exists with t_i>T (hence r_i>1+CQT and v_p(e_i log_p r_i)<m); OR

(ii) all wild-low factors are small, there are at most K/2 distinct such factors, and they carry total multiplicity≥p, so their excess multiplicity Σ(e_i−1) is ≥p−K/2.

Indeed if (i) fails the distinct small-factor sieve and the global growing theorem exclude total mass≤p−1. On an actual singleton repeated row M_Q=r^e H, H squarefree and coprime to r, either a HIGH wild-low ordinary companion occurs, or the owner itself is wild-low and high, or it is wild-low and small with e−1≥p−K/2. In particular if t_r≤T and e≤p−K/2 (or if its weighted log is deep, irrespective of depth), an actual high ordinary companion is forced with v_p(q^(p−1)−1)<m. This uses no bounded-count/deep-splitting hypotheses on the ordinary companions. When e is an integer and p−K/2 may be half-integral, e≤p−K/2 suffices to rule out e−1≥p−K/2. The alternative does not assert the owner is absent.

### Two explicit growing ranges

(a) Let K=floor(κ√(L_X/log L_X)) for fixed κ>0 with (3/2)κ²<θ/2−η; choose p∈(2K+1,4K+4) by Bertrand. Let g(L_X)→∞ be any slow function with T=floor(K L_X/g(L_X))≥1. The hypotheses are satisfied, and T is of order L_X^(3/2)/(√log L_X ·g(L_X)). Thus for global density-one prime ranks, a small isolated owner with e≤K forces an actual large ordinary wild-log companion beyond this stronger almost-log-three-halves index threshold, with only the displayed slowly growing divisor.

(b) Fix 0<b<1/2 and b≤a<1−b. Choose K=floor(L_X^b), p between 2max(K+1,ceil(L_X^a)) and twice that (Bertrand), so pK=o(L_X), and T=floor(K L_X/g(L_X)) with g→∞ and T≥1. Now K²log T≪L_X^(2b)log L_X=o(L_X), and the small-bank multiplicity alternative has excess ≥p−K/2≫L_X^a. An actual singleton owner with e≤L_X^a and t_r≤T forces the high ordinary wild-log companion. Since T can be as large as L_X^(1+b)/g(L_X), this gives an explicit small-index/higher-owner-depth tradeoff approaching the sum of exponents (1+b)+(1−b)=2. For example, for any fixed α,β with 1<α<3/2 and 0≤β<2−α, choose α−1<b<min(1/2,1−β), max(b,β)≤a<1−b with a>β, and g arbitrarily slowly divergent. Then for density-one prime ranks every genuine singleton with t_r≤L_X^α and e≤L_X^β forces an ordinary wild-log companion of index exceeding L_X^α (indeed beyond T). This makes no assertion outside those ranges.

All arguments are actual integer factorization and unconditional analytic estimates. The new global alternative allows an unconstrained owner itself to be high, or carry large square mass, or coexist with a high ordinary companion. Accordingly no fixed-shift squarefree-infinitude claim is made.
