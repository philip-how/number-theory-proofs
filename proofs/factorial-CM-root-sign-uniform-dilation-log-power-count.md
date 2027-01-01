# Uniform digital dilation and a logarithmic-power lower count of both factorial CM root signs

This extends the [fixed-dilation sign count](factorial-CM-root-sign-fixed-dilation-digital-primes.md). For fixed nonzero integer c, in the notation of the original factorial CM depth-two class obstruction, both root signs occur at least \(\gg_c X/(\log X)^{1/2}\) times among n in [X,2X]. This is not a square-owner count or positive-density result.

## 1. Tracking constants in the Mauduit–Rivat theorem

We use Mauduit–Rivat, Prime numbers along Rudin–Shapiro sequences, JEMS 2015, primary PDF https://ems.press/content/serial-article-files/32075. Fix digital base B. If a function f taking values on the unit circle satisfies their Definition 1 with exception constant C≥1, and Definition 2 with parameter γ and c≥10 (take c=10), their proof of Theorem 1 gives, with a conservative polynomial dependence on C,
\[
 \left|\sum_{u\le y}\Lambda(u)f(u)e(\vartheta u)\right|
 \ll_B C^4(\log(2y))^{O_B(1)} y B^{-\gamma(2\lfloor\log y/(80\log B)\rfloor)/20}.
\]
This statement is the original proof with constants tracked, not an assumption of uniformity in its implicit constant. Here are the locations and bounds. Throughout their paper replace q by B; their other variables are unaltered.

* Definition 1 is (6), page2597. Its applications in Lemmas 8 and 9 (equations (27),(28), pp2603–05) are counts of exceptional sets of integer block indices. Both estimates acquire at most C: in Lemma 8 the pair count is a fixed factor times the size of the exceptional set by Lemma 7; in Lemma 9 both the zero-frequency contribution and the rest of the Fourier expansion (up to p2605) are linear in the exceptional set cardinality, including the one extra wrap residue. No Fourier parameter is changed.
* Proposition 1, Type I, obtains exception count (35) with factor C (p2606). The sole exceptional Fourier part is the transform G_{κ,2} in (36), with coefficients of absolute value ≤2 on that exceptional support. Large sieve on p2609–10 uses its squared coefficient norm, at most 4 times the support cardinality. Equation (44), hence (30), therefore gains at most C^{1/2}. The nonexceptional part (42) is unchanged. The common bound can conservatively carry C.
* Proposition 2, Type II, first replaces S1(r) by its truncation using (27), on p2611: error O_B(C q^{μ+ν−ρ}); after the first Cauchy step the term M⁴N⁴/R² of (52) thus has factor at most O_B(C²). The subsequent shifts, Cauchy, and exponential-sum truncations up to (63) use only coefficients bounded by 1 or combinatorial quantities. Equation (61), the exception count directly from Lemma 9, acquires C; hence the additive error (63) acquires C. In (55) and (86) this contributes linearly. The other Fourier estimates (70),(72),(84),(85) use unit modulus and fixed arithmetic coefficient bounds, except the dependence on Lemma 10 tracked next.
* In Section 7, Lemma 11, exception size (96), p2624, acquires C. The exceptional part G_{μ0,μ2−μ0,λ,2} has coefficients bounded by 2 supported on exactly those exceptional pairs; Parseval on p2627 multiplies the bound by C. The nonexceptional part is unchanged. Combined Fourier mass in Lemma 11 and therefore Lemma 10 gains at most C. In (81) and its use in (84), this mass bound is multiplied only by arithmetic factors independent of f. Thus (86) (including the omitted absorbed first truncation error) has at most O_B(C²) times its original upper bound. Parameter choices (87),(88),(89) depend on γ, μ and base only, not on C. They yield (90), so (47) carries at most C^{1/2} after the fourth root.
* The concluding bilinear-to-von-Mangoldt estimate after (90) uses the standard Vaughan identity estimate [24, Lemma1], linear in the uniform Type I/II bounds with combinatorial logarithmic factors. The final dyadic geometric sum on p2628 preserves that factor. Consequently C^4 is more than enough uniformly. If a parameter involving γ is too small to take a positive truncation size, the corresponding bound follows directly from the trivial absolute-value bound when γ=O(1); alternatively for the application below all nontrivial intervals have γ≫log y and are within the stated parameter ranges.

This accounts for every use of the carry exception constant in the proof: the two preliminary exception lemmas, Type I direct exception count, Type II via the preliminary lemmas, and the direct Fourier distribution exception count. Only f's unit modulus and Fourier parameter γ enter elsewhere. The dependence is polynomial rather than an unrestricted f-dependent implicit constant.

## 2. Uniformly balanced prime dilation

Fix q0 as in the [sign-flip proof](factorial-actual-CM-small-prime-S-ray-root-parity.md) and B=q0². Put f=(-1)^h and f_a(u)=f(au) for positive integers a. Its already proved carry bound is O_B(a B^{λ−ρ}) with linear constant; in detail the two carry exclusions each have O(a) residue classes uniformly, by the interval/gcd count. The uniform initial interval Fourier bound for f is O_B(Y^{1−δ}) for fixed δ∈(0,1/4]. Orthogonality for multiples of a gives
\[
 \sup_t B^{-\lambda}\left|\sum_{u<B^\lambda}f_a(uB^\kappa)e(-tu)\right|
 \le C_B a^{1-\delta} B^{-\delta\lambda}.
\]
This holds for all κ and λ. Indeed the complete block bound and aligned initial-interval decomposition are uniform in Y and phase. The reparametrization x=au and averaging the a additive indicators introduces no further factor. Therefore a valid nondecreasing, divergent Fourier parameter is the integer step function
\[
 \gamma_a(t)=\max(0,\lfloor\delta t-\log_B(C_B a)\rfloor)
\]
after increasing C_B≥1 if needed. It satisfies γ_a(t)≤t/2.

Substitution gives uniformly for a≥1
\[
 \left|\sum_{u\le y}\Lambda(u)f_a(u)e(\vartheta u)\right|
 \ll_B a^{4+1/20}(\log(2y))^{O_B(1)}y^{1-\delta/800},
\]
using \(2\lfloor\log y/(80\log B)\rfloor\ge \log y/(40\log B)-2\). (When γ_a vanishes the RHS is larger than the corresponding trivial bound.) In particular for sufficiently small fixed ε0>0, uniformly a≤y^{ε0}, this sum has a fixed power saving. Prime-power removal, finite additive orthogonality mod48, and partial summation on [Y,2Y] yield, uniformly in such a and any of the finitely many reduced residue classes b mod48,
\[
 \#\{r\in[Y,2Y]:r\ {\rm prime},\ r\equiv b\bmod48,\ h(ar)\ {\rm even}\}
 =\left(\frac1{2\varphi(48)}+o(1)\right)\frac Y{\log Y}.
\]
For partial summation use the uniform von Mangoldt estimate at each t in [Y,2Y], so that both endpoints and all intermediate t retain the power saving. The usual PNT in the fixed progression supplies the unsigned count, uniformly over its finite set of residues.

## 3. Harmonic dilation bank with log exponent 1/2

Choose ε>0 sufficiently small that ε<1/3 and a≤X^ε implies a≤((X+1)/(q0²a))^{ε0} for large X. Let a run over squarefree products of primes congruent 1 mod4, with every prime ≤z=X^{ε/8}, and retain a≤X^ε. Put b=a^{-1} mod48 (all prime factors >3). Choose r in [(X+1)/(q0²a),2X/(q0²a)] prime congruent b mod48 with even h(ar). Then r≡1 mod4, since a≡1 mod4. Also m=ar≡1 mod48, so n=q0²m≡1 mod16 and mod3. These are exactly the unit fourth-power conditions at 2 and 3: at 2 an odd unit is a fourth power iff 1 mod16; at 3 an integer unit is a fourth power iff 1 mod3 by the pro-3 automorphism and reduction mod3. Every prime factor q of m is 1 mod4. By the same Desjardins formula, at any such prime the root sign is 1 for even coefficient valuation and (2/q) for odd valuation (because (−1/q)=1). Consequently an increment v_q(m) changes the root sign by (2/q)^{v_q(m)}, independently of the initial valuation. The product of these changes over all q|m is the Jacobi symbol (2/m)=1 because m≡1 mod16. Thus the total multiplier from these primes is neutral even though an individual prime congruent 5 mod8 may flip its sign. q0 is coprime to m; even h(m) flips the q0 root sign. Thus opposite signs at n−1,n, both in [X,2X]. Since r≫X^{1−ε} >a for large X, the largest prime r uniquely identifies the decomposition m=ar, and odd n guarantee disjoint pairs.

The full harmonic weight is
\[
 Z=\prod_{\substack{p\le z\\p\equiv1\bmod4}}(1+1/p)\asymp(\log z)^{1/2}\asymp_\epsilon(\log X)^{1/2}.
\]
This uses Mertens for the fixed prime progression, or PNT in AP with the usual convergent Mertens error. Under probability weight (1/a)/Z on those squarefree products, the expected log a is \(\sum_{p\le z,p\equiv1\bmod4}\log p/(p+1)\le 2\log z\) for large z by elementary Mertens. Hence Markov inequality leaves at least 3/4 of Z among a≤X^ε. For each retained a, the uniform prime parity count of §2 is \(\gg X/(a\log X)\) (the lower endpoint changes by O(1/a), immaterial). Sum over the retained a; disjoint pairs show that each sign occurs at least
\[
 \gg_c (X/\log X)(\log X)^{1/2}=X/(\log X)^{1/2}.
\]
This is stronger than fixed-dilation unbounded enhancement, and uses only fixed-base digital estimates with explicitly polynomial carry dependence. It pertains to ordinary CM root parity, which constrains every actual exact-depth-two owner through the separately proved Selmer identity; it does not establish occurrence or absence of such owners.