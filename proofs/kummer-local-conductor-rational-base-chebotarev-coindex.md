# Uniform local Kummer conductors and unconditional rational-base near-log coindex tails

## Uniform conductor lemma

Let k≥2, E be any number field containing the kth roots of unity, let a_1,...,a_g be fixed nonzero rational numbers, and L=E(a_1^(1/k),...,a_g^(1/k)). The extension L/E is abelian of exponent dividing k. Let S be the finite set of rational primes dividing a numerator or denominator of some a_i. Then every character χ of Gal(L/E) has conductor ideal f_χ satisfying

    log Norm_E/Q f_χ ≤ [E:Q] (2 log k + log rad(k ∏_i num(a_i) den(a_i))).       (1)

Here num,den are reduced rational numerator and positive denominator, with absolute values used for the radical. This bound is independent of the Kummer rank or the number of faithful characters.

Proof: At every finite prime P of E, normalize its discrete valuation v_P(P)=1. If v_P(u−1)>2v_P(k), Hensel applied to X^k−u at X=1 gives u∈E_P^{×k}. Thus the unit congruence subgroup 1+P^(2v_P(k)+1) lies in E_P^{×k}. Local reciprocity into any abelian Galois group of exponent dividing k annihilates kth powers, so f_χ has exponent at most 2v_P(k)+1 at P. If the residue prime ℓ is outside S and ℓ∤k, all a_i are local units and X^k−a_i has simple unit roots after a finite extension of the residue field. Hensel then puts all chosen kth roots in the maximal unramified extension, so the conductor exponent is zero. Consequently f_χ divides ∏_{P|rad(k∏num den)}P^(2v_P(k)+1). Summing logarithmic norms, the 2v_P(k) contribution equals 2[E:Q]log k; the remaining contribution is at most [E:Q]∑_{ℓ|rad(...)}log ℓ since Σ_{P|ℓ}f_P≤[E:Q]. This proves (1). Infinite places impose no finite norm factor.

In particular, for E=Q(ζ_(Cke)) and fixed C and a_i, maximal relative conductor norm satisfies log Qcal≪ [E:Q]log(2k), uniformly in auxiliary e. Cyclotomic discriminant satisfies log D_E≤[E:Q]log(Cke), and [E:Q]≤Cke. Apply Thorner–Zaman 2018 Thm 1.1 (primary https://academic.oup.com/imrn/article/2018/16/4991/3063835): for completely split primes in L/Q,

    π_split,L(x)≪ Li(x)/[L:Q]

provided x≫D_E^246 Qcal^185 + D_E^82 Qcal^130 [E:Q]^(246[E:Q]). This applies since L/Q is Galois (radicands rational), L/E is abelian and the relevant conjugacy class is {1}. The preceding explicit estimates verify the sufficient condition Cke log(2Cke)≤c log x, with sufficiently small positive fixed c depending only on the stated fixed inputs. Thus k e≤c' log x/loglog x suffices uniformly. This removes the unnecessary loglog factor in the previous faithful-character conductor argument, and applies to arbitrary fixed Kummer rank, including noncyclic extensions.

## Rational-base extension of the unconditional near-log native coindex theorem

Fix coprime positive integers a,b with a≠b, and g=a/b (replace g by its reciprocal if wanted). Write g=g_0^G with G≥1 maximal and g_0 a positive rational that is not a proper rational power; equivalently the gcd of nonzero prime valuations of g_0 is 1. Fix a positive integer C. For every p∤ab with ord_p(g)=C d, d odd, p=1+C k d, define k the actual coindex.

For E=Q(ζ_(Ck)), L=E(g^(1/k)), m=[L:E] divides k. The subgroup of μ_k obtained through automorphisms of the chosen radical has exact size m, so g^(m/k)∈E. Express it as g_0^(u/t) with gcd(u,t)=1 and t=k/gcd(k,Gm). The binomial X^t−g_0^u is irreducible over Q: the nonzero rational prime valuations of g_0^u have gcd |u|, hence no prime divisor of t divides them all, and the exceptional Capelli fourth-power case is impossible for this positive radicand. The real field Q(g_0^(u/t)) lies in an abelian extension of Q and is therefore itself Galois. If t>2, the irreducible binomial has nonreal roots but this real field contains only real elements, contradiction. Thus t≤2, implying k≤2 gcd(k,Gm)≤2 G m. Therefore [L:Q]≥k φ(Ck)/(2G).

A prime p∤ab of the stated order splits completely in L: p≡1 mod Ck, and g mod p is a kth power. For y<d≤T, with k≤c_g log y/loglog y, the conductor lemma and Thorner–Zaman give

    S0= #{y<d≤T: 1+Ckd=p prime, ord_p g=Cd}
        ≪_{a,b,C} f(k) T/(k log y),      f(k)=(k/φ(k))².

All the elementary weighted anatomical and Hölder arguments in the native one-base coindex theorem are literally unchanged, since they require only this bound and the fact that 1+Ckd is prime. In particular, for any fixed α<1, uniformly X≥1 and large P0, the number m≤X having any such p>P0 with d|m and k≤(log p)^α is O_{a,b,C,α}(X/(log P0)^γ) for some γ>0. For every fixed C0>(√3+√2)/2 the same count with

    k≤log p · exp(−C0√(loglog p)(logloglog p)^(3/2))

is O_{a,b,C,C0}(X/(loglog P0)^γ), by the same optimized endpoint Hölder choices. Both cutoffs eventually satisfy the new conductor condition. This deduction uses the prior audited Hölder-anatomical proof, not any conjectured zero-free strip.

For fixed dyadic color s and odd m, consider a^(2^s m)±b^(2^s m), with sign fixed. A prime p|ab never divides it. For odd p outside ab, the activated first order ranks are precisely of form C d with fixed C=2^(s+1) for plus, or C among 1,2,4,...,2^s for minus, d odd and dividing m. LTE gives the ordinary-square label p d when the initial rank contact is of depth one, or native-square label d when initial rank contact has depth at least two. For p=2, if a,b have opposite parity there is no contact; if both odd, valuations are constant for odd m in each fixed color/sign (LTE), and hence a squarefree seed rules out any obstructing p=2 contact.

The ordinary label reciprocals are summable since p divides a^(C d)−b^(C d) and therefore d≫_{a,b,C}log p, giving Σ_p 1/(p d)≪Σ_p1/(p log p)<∞. A squarefree seed at m=1 removes every native square label d=1 (ordinary labels p d may still occur with d=1). Uniform tail bounds just proved and the finite CRT/Harris decreasing-event argument consequently yield positive natural density of odd m avoiding every ordinary square and all native squares within either stated low-coindex cutoff. This works simultaneously for any finite menu of fixed rational bases, signs and colors with squarefree seeds. No assertion is made about unrestricted high coindices.

## Sparse-measure limitation

The above removal of the loglog conductor loss does not automatically push the earlier unconditional sparse-product construction beyond k=log p/[loglog p (logloglog p)^(1+ε)]. Indeed applying ordinary weighted θ-thinning on candidate prime linear forms gives per logarithmic band reciprocal weight ≪K exp μ/log y. Combining the full splitting bound with this weighted count by Hölder exponent q≥1, then integrating over ranks in the band, gives ≪q (K/log y)^(1/q) exp(μ/q), where μ is the weighted prime-support harmonic mass. The strongest near-log summability here is q=1. At K proportional to log y/loglog y, loglog y grows linearly in the band index, and no summable bound follows merely by Hölder. A composite-level uniform split upper bound also cannot directly be used as an asymptotic distribution for sieving. This identifies the precise remaining analytic gap rather than inferring a stronger sparse result from the improved conductor.


## Common-order labels for arbitrary fixed multiplicative rank at the full local conductor cutoff

Fix r≥2 multiplicatively independent positive rationals g_1,...,g_r. For unramified p outside their numerator and denominator primes, let D_p be the lcm of their individual orders, equivalently the order of their generated subgroup in F_p^×. Write D_p=C d with d odd and fixed C, and actual joint coindex k=(p−1)/D_p. Then for sufficiently small fixed c>0, uniformly X≥1 and P0 large,

    #{m≤X: some p>P0 with d|m and k≤ c log p/loglog p}
        ≪ X/(log P0)^γ

for some fixed γ>0 dependent on the inputs. This screens common-order activations, not arbitrary individual rank contacts unless they meet this joint-order condition.

Proof: In E=Q(ζ_(Ck)), let V be the fixed integer valuation matrix of g_i at their finitely many rational support primes, of rank r. Choose an r×r minor of determinant Δ≠0. The relation kernel of the Kummer classes represented by exponent vectors e∈(Z/kZ)^r consists of products ∏g_i^e_i that become kth powers in E. Such a product is positive rational, and its positive kth root lies in E since E contains μ_k. As before, its minimal reduced radical denominator is ≤2: divide its rational prime valuation vector by its gcd to obtain a primitive rational base, apply Capelli and the real abelian argument (the product 1 gives all-zero valuations and is harmless). Therefore k divides every coordinate of 2Ve. The adjugate of the minor shows k|2Δ e_i for every i. Thus kernel has cardinality at most (2|Δ|)^r, and the multiradical Kummer degree [L:E] is at least k^r/(2|Δ|)^r by the usual Kummer duality (degree equals size of subgroup the classes generate). The prime p splits completely in L because every g_i is a kth power modulo p.

The preceding local conductor bound applies with this fixed radical menu. Consequently S0 for y<d≤T is now ≪ f(k) T/(k^r log y) whenever k≤c' log y/loglog y. Hölder with a fixed q>r/(r−1) and ordinary weighted linear-prime sieve gives S_t≪f(k)T k^{-r(1−1/q)}/(log y)^{1+(1−t^q)/q}. Since r(1−1/q)>1 and f(k) has bounded average, the sum of f(k)k^{-r(1−1/q)} over all k converges. Exactly the preceding anatomical multiple argument therefore bounds a logarithmic height band union by

    O(X [exp(−Q(1+ε)L_0) + exp(−β_q(t)L_0+ε log(1/t)L_0)]),

where L_0=loglog y, Q(u)=1−u+u logu, β_q(t)=1−t+(1−t^q)/q+logt. For fixed q and t=1−s with s>0 sufficiently small, β_q(t)=s+O_q(s²)>0. Choose small fixed ε>0 so β_q(t)>ε log(1/t). Each term decays exponentially in the logarithmic-band index. The condition k≤c log p/loglog p is within the uniform conductor cutoff for every p∈[y²,y⁴], by choosing c sufficiently small. Summing bands proves the claim. This uses no zero-free strip beyond the established TZ theorem and no growing-rank assumption.



An additional unweighted corollary: for every ε>0 the reciprocal joint-order mass

    Σ_{p: (loglog p)^(1+ε)≤k≤ c log p/loglog p} 1/D_p

converges. Indeed in a dyadic prime-height interval [Y,2Y], fixed k contributes split-prime count ≪Y/[k^r φ(k)log Y] times the reciprocal D_p=k/(p−1), thus ≪f(k)/(k^r log Y). Sum dyadic intervals over a single logarithmic-height band [exp(2^j),exp(2^(j+1))]: Σ1/logY is O(1). Throughout the band k≥c_ε j^(1+ε), and Σ_{k≥K0}f(k)/k^r≪K0^(1−r) by the bounded mean. Hence band total O(j^{−(r−1)(1+ε)}), summable for r≥2. This applies without restriction on the 2-adic valuation of D_p, since one may use C=1 and the complete Kummer field Q(ζ_k,g_1^(1/k),...,g_r^(1/k)) in the splitting proof; the unweighted count needs no odd-rank decomposition.

For a fixed independent positive rational pair (b,c), a prime dividing b^n−c necessarily has c∈⟨b mod p⟩ and hence D_p=ord_p b. For b^n+c the same holds with generators b,c if −1 is already in ⟨b⟩; generally D_p=ord_p⟨b,c⟩ is either ord_p b or twice that order, so its reciprocal differs by at most a factor two. Thus the above convergent reciprocal-period mass implies uniform small tail density within the stated actual joint coindex corridor for repeated contacts whose actual lifted period ≤X: each congruence class of period T≤X has at most 2X/T occurrences among n≤X, and T≥ord_p b≥D_p/2. Isolated periods greater than X are not controlled by this reciprocal argument.

AI-generated proof note building on the classical Thorner–Zaman theorem and the [near-log coindex argument](native-onebase-log-coindex-anatomical-holder-chebotarev-BT.md). An independent internal mathematical check covered the conductor, degree, Hölder and joint reciprocal-order deductions. No claim of peer-reviewed priority or fixed-shift squarefree-infinitude closure.
