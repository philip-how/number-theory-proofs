# Superpolynomial actual power-free kernels for growing moving polynomial menus

2 January 2027. This extends the [moving shifted-power theorem](moving-menu-arbitrary-power-superpolynomial-joint-kernel.md) and its [adaptive version](adaptive-moving-menu-arbitrary-power-kernel.md) to arbitrary growing polynomial menus with overlapping roots, subject only to a detectable nonstructural condition. It uses the same checked fixed-one smooth-predecessor progression adaptation and Kummer dual sieve, not a new Lean formalization.

## Statement

Fix integers b,m≥2, rational A,C>0 and 0<ε,θ<1. In each dyadic interval n∈[X,2X], let 1≤L≤(log X)^A and choose nonzero integer polynomials P_i, with positive leading coefficient, degree at most d=max(1,floor((log X)^A)), and coefficient magnitudes ≤exp(X^θ). Let ℰ_X be any deterministic family of at most X^(1−ε) vectors e∈{0,...,m−1}^L. For each tested e require that F_e(x)=∏P_i(x)^{e_i} has a nonzero complex root whose multiplicity is not divisible by m. Equivalently F_e is not of the form constant times x^v times the mth power of a complex polynomial. This condition can be checked by polynomial factoring or squarefree factor decomposition; pairwise coprime nonconstant squarefree P_i with nonzero constant terms suffice for all nonzero e. The P_i themselves need not be irreducible or squarefree.

Put U_e(n)=F_e(b^n), positive for all n in the interval for large X. Uniformly in the menus and test families,
    pf_m(U_e(n))>X^C
simultaneously for all tested e on all but o(X/log X) rows. Here pf_m is the true m-power-free part, not the radical. The same conclusion holds with X^C replaced by X^{j(r)}, where X=2^r and j(r) is explicitly computable, tends to infinity, and is at most sqrt(log_2 r); the exceptional count is O(X/r²). For either palette, actual U_e=H z^m with H≤cutoff and fewer than t/3 of the t palette primes dividing z have a power-saving exceptional count O(X^(1−ε/3)) uniformly in the union over e (adaptive version O(X^(1−ε/2))).

If all nonstructural vectors are tested, any relation among the actual valuation vectors modulo m after erasing prime coordinates of product ≤X^{C/(m−1)} (or X^{j(r)/(m−1)}) must already be a structural relation on the nonzero polynomial-root multiplicity vectors modulo m. In particular a full log-sized squarefree pairwise-coprime menu has retained injectivity, as before. For prime m, more generally the actual retained rank is at least the rank of the polynomial multiplicity matrix. This does not claim that all structural relations vanish numerically; scalar and monomial contributions can give extra actual rank.

## 1. Uniform actual multiplicity

Fix a tested e and T≥1. Write s=deg F_e≤(m−1)Ld and A_e>0 for its leading coefficient, and list its s roots with multiplicity. Cauchy's root bound gives |ρ|≤1+exp(X^θ) for roots of each P_i and hence F_e. For n=mj+r0, 0≤r0<m, an actual F_e(b^n)=T z^m, z positive integral, satisfies
    z = (A_e b^{r0 s}/T)^{1/m} b^{s j} G(b^{−mj}),
    G(w)=∏_{ρ}(1−ρ b^{−r0}w)^{1/m},
with analytic branches at w=0; the product is positive real at the small positive argument by conjugation and positivity. As in the [moving-menu determinant lemma](moving-menu-shifted-power-superpolynomial-joint-kernel.md), Cauchy's Taylor bound on |w|≤1/(2D), D=max(1,max|ρ|), gives after J=floor(s/m):
    z=∑_{h=0}^J B_h(T)b^{(s−mh)j}+O(exp(o(X))b^{−j}).
The o(X) is uniform, since log A_e≤O_m(L X^θ), log D=O(X^θ+1), and s≤(m−1)Ld=log^{O(1)} X. The prefactor is bounded independently of T≥1; zero roots do not affect G. All bases b^{s−mh} are distinct positive integers. On j∈[N,N+W] with W≤N/(10(s+1)^2), each J+2-row integral augmented determinant (columns b^{(s−mh)v}, z at offsets v=j−N) vanishes by subtracting the real expansion and bounding its absolute value by (J+2)! exp(o(X)) b^{−N+W(s+1)^2}<1. If there are J+1 points, invert their exponential evaluation matrix to interpolate rational coefficients l_h; every solution then gives a root x=b^v of
    F_e(b^{mN+r0} x^m)−T(∑_{h=0}^J l_h x^{s−mh})^m.
This polynomial is nonzero: each nonzero root ρ of F_e lifts to m distinct nonzero roots under the scaled x^m map, keeping its multiplicity, and some multiplicity is not divisible by m. Degree ≤ms, hence at most ms solutions in the window (fewer than J+1 already trivial). O_m((s+1)^2) windows and m residue classes give total O_m((s+1)^3)=X^{o(1)} solutions for each T, uniformly over coefficients and T.

## 2. Uniform zero-rich polynomial lemma

Write g_i=content(P_i)>0 and R_i=P_i/g_i primitive. For any rational prime q, R_i is nonzero modulo q; it has at most d roots in F_q. Use any palette of t rational primes q∤b each >Q, with a frozen common order modulus M. Call n bad for label i if at least t/(4L) palette primes divide R_i(b^n). Consider K=8Ld distinct bad exponents for that label. Their incidences (n,q) number ≥2dt. Bucket each incidence by (q, b^n mod q); there are at most dt occupied buckets because each value is a root of R_i mod q. Sum of unordered pairs within buckets is at least the number of incidences minus occupied buckets, hence ≥dt. Some pair of exponents shares the SAME root value mod q for at least dt/binom(K,2)≥t/(32L²d) distinct primes q. All these primes divide the nonzero b^{|n−n'|}−1. Thus that pair has gap ≥t log Q/(32 L²d log b). Partitioning [X,2X] into shorter intervals gives at most O(Ld + L³d²X/(t log Q)) bad exponents for each label, and
    O(L²d + L⁴d² X/(t log Q))
for the entire menu. The estimate is uniform even if the polynomial roots or coefficients vary with X and are reducible, or numerous polynomials share roots; primitivity is exactly what prevents a mod-q identically-zero polynomial.

## 3. Kummer counting and adaptation

Let J_e=pf_m(∏g_i^{e_i}) and V_e(n)=J_e∏R_i(b^n)^{e_i}; U_e/V_e is a fixed integral mth power. Outside the common bad rows fewer than t/4 palette primes divide any R_i(b^n). If T=pf_m(U_e(n))≤B, every palette prime dividing J_e but no primitive factor divides T. At most log B/log Q=o(t) primes divide T, so J_e has <t/3 palette divisors; at least t/2 primes remain units of V_e. Their prescribed mth symbols for T are frozen by n mod M, since V_e=T y^m. This is exactly the good-profile setup of the [Kummer dual theorem](kummer-dual-arbitrary-power-superpolynomial-kernel.md).

For fixed C put B=X^C, D=B^{K0}, K0=φ(m)(2+2φ(m)(m−1)). Choose Q=(log X)^α, σ>0 with α(1−σ)>6A+4 and C K0(σ+1/α)<ε/2, and δ<min(1/4,1/α). The fixed-one smooth-predecessor supply q in a fixed multiple of Q, q≡1 mod lcm(2,m), all prime factors q−1≤Q^δ, gives t≳Q^{1−σ}, M=X^{o(1)}. The preceding bad-row bound is o(X/log X). Kummer box orthogonality and entropy of principal ideal products give O_m(D/G)=X^{ε/2+o(1)} candidates per good vector/profile, as in the cited proof. Multiplicity in §1, M, and |ℰ_X| yield O(X^{1−ε/3}) good exceptions.

For the adaptive statement use exactly the finite computable palette test in the cited adaptive moving-menu theorem, now choosing R0>6A+4 rather than 4A+4, J0>8/ε. For each candidate j≤sqrt(log_2 r), the palette enumeration and integer entropy test, eventual pass, and uniform M=X^{o(1)} remain unchanged. At selected j(r) the tested t≥r^{R0}, and the polynomial zero-rich bound is O(X/r²) since L⁴d²≤O(r^{6A}). Also log B=j(r)log X=o(t log Q). The good-profile count remains O(X^{1−ε/2}), since the determinant multiplicity remains fixed-polylogarithmic. This proves the adaptive conclusion.

Rough-root power saving follows independently of the common bad-row set: if U_e=H z^m, H≤B and fewer than t/3 palette primes divide z, then fewer than t/3+o(t)<t/2 divide V_e, so its actual profile is good. Its true kernel divides H. Finally a retained-coordinate relation from any nonstructural vector e would have true m-free kernel supported only on erased coordinates, thus ≤(∏_{p erased}p)^{m−1}≤B, contradiction. For prime m, the kernel of the actual linear valuation map is contained in the kernel of the polynomial multiplicity linear map, giving the stated rank bound.

Neither named fixed-shift squarefree-infinitude problem of Erdős #1102 is resolved. These are robust power-class exclusions, not a theorem excluding arbitrary single repeated primes.
