# Computable adaptive superpolynomial joint kernel cutoff for moving menus

2 January 2027. This strengthens the [fixed-cutoff moving-menu theorem](moving-menu-arbitrary-power-superpolynomial-joint-kernel.md) to an explicitly computable, unbounded adaptive exponent, by extending the [single-recurrence adaptive palette test](adaptive-computable-growing-kernel-exponent.md). It uses the mathematical fixed-one smooth predecessor source adaptation and elementary Kummer dual sieve; it does not claim that these extensions are already Lean formalized or that the cutoff grows at a practical known rate.

## Statement

Fix integers b≥2 and m≥2 and rational parameters A>0, 0<ε,θ<1 (real fixed parameters are covered by enlarging A and θ and reducing ε to rational constants). On each dyadic interval X=2^r, choose any deterministic menu L≤(log X)^A of positive a_i and nonzero signed c_i, |a_i|,|c_i|≤exp(X^θ), with pairwise distinct nonzero c_i/a_i. Choose any family ℰ_r of at most X^(1−ε) nonzero coefficient vectors e with entries in {0,...,m−1}. Write U_e(n)=∏ (a_i b^n+c_i)^{e_i} and let pf_m denote the actual m-power-free kernel.

There is a single explicitly computable integer j(r) depending only on b,m,A,ε, with j(r)→∞ and j(r)≤sqrt(log_2 r), for which outside an exceptional set O(X/r²) we have pf_m(U_e(n))>X^{j(r)} simultaneously for all e∈ℰ_r, uniformly in the menu. This implies relative density one for integer and prime exponents. No monotonicity or simple numerical lower rate for j(r) is asserted. It is computed by finite palette prime enumeration and exact integer comparisons; a guaranteed finite runtime for computing it at each scale is not a guarantee of practicality.

For the adaptive palette Q selected below, actual U_e(n)=H z^m with positive integers H,z and H≤X^{j(r)} has a union of O(X^(1−ε/2)) exceptional rows over ℰ_r whenever z has no prime factor ≤c_m Q (or fewer than one third of the retained palette primes divide z). If the entire vector menu is tested (m^L−1≤X^(1−ε)), actual valuation vectors retain their injectivity as a (Z/m)^L map after deleting any set of prime coordinates whose product is at most X^[j(r)/(m−1)]. For prime m this is full rank; for all m it is injectivity of the additive module. It is a statement about actual kernels and net valuation residues, not arbitrary squareowner rarity.

## 1. Exact finite adaptive palette test

Let d=φ(m), K0=d(2+2d(m−1)), A0=lcm(2,m), c_m=2A0+2, and h the fixed class number of Q(ζ_m). It is legitimate to compute h by a finite standard number-field class-group algorithm, or take a computable bound on the class number and a common multiple of all possible class orders, at a fixed constant loss. Choose fixed positive integers J0, R0 satisfying
    J0>8/ε,    R0>4A+4.
For every positive integer j with 2^(j²)≤r define
    α_j = 8 J0 K0 j + 2 R0 + 10,    Q_j=r^α_j,
    B_j=X^j,    D_j=B_j^K0.
Enumerate all rational primes q in (A0Q_j,2A0Q_j+1] such that q≡1 mod A0, q∤2bm, and every prime factor of q−1 is ≤floor(sqrt r). This is a finite exact procedure, by primality and finite factorization; call its size t_j. Let t'_j=floor(t_j/(2h)), and k_j be the largest nonnegative multiple of h with (c_m Q_j)^k_j≤D_j. Put G_j=binom(t'_j,k_j) when k_j≤t'_j. Say j passes at scale r if all the following hold:
    t_j≥r^R0,
    1≤k_j≤t'_j,
    G_j^J0 X≥D_j^J0.
These are integer comparisons. Choose j(r) to be the largest passing j, or zero if none. The case j=0 is irrelevant for all sufficiently large r.

For each fixed j, take δ=1/(2α_j) and σ>0 sufficiently small, with α_j(1−σ)>R0 and jK0(σ+1/α_j)<1/(2J0). The fixed-one progression supply gives t_j≥Q_j^(1−σ) up to a fixed factor, with smooth predecessor cutoff Q_j^δ=√r. Thus the first test eventually holds, and k_j∼log D_j/log Q_j≪t'_j gives the second. The same binomial estimate as in the fixed-cutoff theorem gives
    log(D_j/G_j)/log X ≤ j K0(σ+1/α_j)+o(1) < 1/(2J0)
eventually, proving the third. Every fixed j is eventually permitted by the cap and passes on every sufficiently large r. Therefore j(r) tends to infinity, although we have not supplied the thresholds. This bypasses any need for a uniform effective convergence rate of the original smooth predecessor theorem in δ.

## 2. Uniform bound for the chosen scale

Use the passing j=j(r), Q=Q_j, B=B_j, D=D_j, t=t_j. All q−1 are supported on primes ≤√r, with q≤c_m Q. Their common period M has
    log M ≤ π(√r) log(c_m Q)=O(α_j √r)=O(√(r log r))=o(r)
uniformly, by the elementary prime upper bound and the cap on j. Consequently M=X^o(1). Also t≥r^R0, log B=j r log 2=O(r√log r), so the number of palette primes dividing any T≤B is at most log B/log Q=o(t), uniformly.

For each product U_e, divide out the maximal fixed mth-power content of its coefficients as in the moving-menu theorem: choose g_i=gcd(a_i,|c_i|), let J_e=pf_m(∏g_i^{e_i}), and V_e(n)=J_e∏((a_i b^n+c_i)/g_i)^{e_i}. The true kernels of V_e and U_e coincide. Each primitive label has unit coefficients whenever it vanishes mod a palette prime. The zero-rich shared-gap argument gives total bad rows for any label O(L²+L⁴ X/(t log Q))=O(X/r²). On non-bad rows a prospective small T implies that <t/3 palette primes divide J_e, because <t/4 divide primitive factors and only o(t) divide T. Thus at least t/2 nonzero palette primes remain for V_e. This uniform bad-row cost is paid once, not for each vector.

For any fixed vector and good residue profile, the Kummer lattice operator with conductor bound B gives candidates ≤O_m(D/G_j)≤O_m(X^(1/J0)) by the third exact test. The denominator G_j is a lower bound on the count of admissible distinct ideal products after retaining at least t/2 nonzero primes and one ideal class. The Gram constant is uniform in B. The growing-menu higher-depth determinant lemma gives multiplicity O_m((1+Σe_i)^3)=X^o(1) per candidate T; its constants are independent of T and B. Summing over M=X^o(1) exponent profiles and |ℰ_r|≤X^(1−ε) gives at most X^(1−ε+1/J0+o(1))=O(X^(1−ε/2)) good small-kernel rows. Adding the uniform O(X/r²) bad set proves the main bound.

For the rough-root assertion, if U_e=H z^m and H≤B, the total palette zeros of V_e (which divides U_e) are bounded by the o(t) primes dividing H and fewer than t/3 dividing z. Thus this particular vector's residue is good even if other labels vanish. Apply the good-profile estimate without the bad-set union.

For the full-vector erasure statement, any nonzero relation in the projected valuation coordinates would have its true m-free kernel supported only on the deleted prime set P. Since its valuations are at most m−1, the kernel is ≤(∏_(p∈P)p)^(m−1)≤B, contradiction. No arbitrary support-price or valuation-one claim is made.

## 3. Proper scope

The adaptive exponent tends to infinity by eventual passage of every fixed j, but even computing the first passing scale may be astronomically expensive; no practical numerical growth rate follows. The argument holds at every sufficiently large dyadic X independent of the chosen coefficient menu. The theorem does not show that a single factor is squarefree and does not solve either fixed-shift case of Erdős #1102. 
