# Uniform fixed-group root-cover exclusion at superpolynomial owner height from the LOTZ zero-density inequality
28 December 2026. AI-assisted proof note; independently checked against the primary article. This is stronger than simply applying LOTZ Theorem 3.7 with fixed ε: use primary inequality (7.2) directly with a shrinking zero-free rectangle, and their smoothing proof before the last η_K minimization. Fixed group only, no growing-degree uniformity claimed.

## Main root-cover theorem
Fix positive c, sign s=±1, F=n!/c, fixed r≥3, h≥1 with gcd(h,r)=1, and a fixed transitive permutation group G≤S_r with **unique minimal nontrivial normal subgroup N which is 2-transitive on the r roots** and satisfies Hypothesis T(G,N) of Lemke Oliver–Thorner–Zaman (LOTZ). In particular this includes every nonsolvable transitive PRIME-degree group (classification + Burnside + their Corollary3.5 and Lemma8.1), as well as actual S_r or A_r for every fixed r≥5. For actual exterior p>n with p^h|F+s, suppose the actual cofactor T=(F+s)/p^h equals P(a) for some integer a and degree-r integral polynomial P with p∤leading coefficient, and the actual irreducible polynomial G_P(U)=p^hP(U)−s has rational Galois group G. No restriction of monodromy or factorization of P, and **no need to bound the number of polynomial coefficient tuples**.

For each fixed 0<γ<1, fixed C>0, suppose on X≤n≤2X
\[
 \log p+\log(2+\|P\|_\infty)\le C(\log X)^{2-\gamma}.
\]
Then for every fixed \(\eta>0\) the number of such eligible rows is O(X^{2/3+\eta}) (with constants depending on fixed data; take η<1/3 for density-zero). Also there exists an explicit positive \(\sigma_0\) in terms of fixed group, r,h and chosen η such that the stronger logarithmic height cap
\[
 \log p+\log(2+\|P\|_\infty)\le \sigma_0\frac{(\log X)^2}{\log\log X}
\]
suffices for the same conclusion. This extends the earlier polynomial-height nonsolvable-profile transfer to a genuine superpolynomial height. It does not cover generic singleton T without a small-height polynomial representation and appropriate actual G. In particular actual solvable transitive group generally has normal subgroup not 2-transitive and the two-moment contradiction is not claimed there.

## 1. Root field ramification and normal-closure discriminant, independent of polynomial multiplicity
Since constant coefficient of \(G_P\) is p^hP(0)−s a p-unit, all nonconstant coefficients divisible p^h, and leading coefficient v_p=h, single Newton polygon slope +h/r (root valuation −h/r) with gcd(h,r)=1 forces irreducibility degree r over Q_p and total ramification at p. Thus its rational root field E has degree r and p ramifies, and its normal closure L over Q also ramifies at p. Coefficients of G_P have log height O_{r,h}(\log p+\log(2+||P||)). Apply monic scaling \(H(W)=A^{r-1}G_P(W/A)\), A=p^h lc(P), to get integral monic equation, same splitting field, log coefficients O_{r,h}(\log p+\log(2+||P||)). Discriminant of H bounded by Sylvester determinant of fixed size O(r), hence log|D_E|≤C_r,h(\log p+\log(2+||P||)). Standard normal-closure bound \(D_L\ll_r D_E^{r!}\) (also explicitly quoted in LOTZ proof of Cor3.8) gives
\[
 \log D_L\le B_{r,h}[\log p+\log(2+\|P\|_\infty)]
\]
for some effectively computable positive constant B_{r,h}. Increase it if needed to absorb fixed additive terms. There is no reliance on bank cardinality. Treat L as a normal extension inside a fixed algebraic closure of Q: isomorphic normal subextensions coincide as fields there. All possible P,a,p producing the same normal closure are counted only once in the analytic exceptional-field theorem; transfer below uses p ramification to avoid any field-value multiplicity bound.

## 2. Exact LOTZ primary zero-density inequality, with no shrinking ε hidden in its constants
Primary article R.J. Lemke Oliver, J. Thorner, A. Zaman, *An approximate form of Artin's holomorphy conjecture and non-vanishing of Artin L-functions*, https://lemkeoliver.github.io/papers/27-ApproximateArtin.pdf, Eq.(7.2) p.32. For fixed G,N over base k=Q, all Q,T and 1/2<β<1 in range, it gives
\[
 \sum_{\substack{L/\mathbb Q:\ {\rm Gal}(L/\mathbb Q)\simeq G\\D_L\le Q}}
 N_{L/L^N}(\beta,T)
 \ll_G m^{G,N}_{\mathbb Q}(Q)\,(Q T^{|G|})^{A_G(1-\beta)}(\log QT)^{C_G},
 \qquad A_G=\left(\frac{25}{3}-\frac{5}{3 C_G}\right)|G|
 \le 9|G|.
\]
Here N counts zeros of the entire quotient ζ_L/ζ_{L^N} with real part≥β and absolute imaginary part≤T. The article obtains (7.2) from Theorem6.1 by choosing internal ε=1/3−5/(3C_G) once for fixed G ([k:Q]=1), hence the implied constant in (7.2) depends only on fixed G and not on β,T,Q; crucially we do NOT reuse Theorem3.1 or3.7 with a shrinking ε and unknown constants. C_G is fixed, may assume C_G≥6 as they do.

Their multiplicity (3.4) is
 \[
 m^{G,N}_{\mathbb Q}(Q)
 =\max_{L_1}\#\{L_2:D_{L_2}\le Q,\ {\rm Gal}(L_2/\mathbb Q)\simeq G,\
 L_1\cap L_2\ne L_1^N\cap L_2^N\}.
 \]
Because N is the unique minimal nontrivial normal subgroup, m=1 as stated in Theorem3.7. Direct check: for distinct same-degree Galois fields L1,L2, their intersection is a proper Galois subfield of each; the corresponding nontrivial normal subgroups contain N, so intersection ⊂ both L_i^N, and equality with L_1^N∩L_2^N follows. L1 itself is the only counted exception. If no fields in the family, trivial. Thus (7.2) is over all distinct normal L with no multiplicity penalty.

Choose a dyadic discriminant cap \(Q=\exp(B M_X)\) with B fixed ≥B_{r,h} times needed coefficient constants, and \(M_X=(\log X)^{2-\gamma}\) for 0<γ<1 (absorbing C). Later put \(M_X=\sigma_0 \log^2X/\log\log X\), B=B_{r,h}. Let \(d=|G|\) fixed. For desired η choose a fixed small ζ>0 with \(9d\zeta<\eta/4\) (e.g. ζ=η/(100d)). Define
 \[
 \delta_X=\zeta\log X/\log Q,\qquad
 T_X=\exp(\delta_X\log X),\qquad \beta_X=1-\delta_X.
 \]
For all large X, δ_X→0 and δ_X log X→∞ in both ranges. Apply (7.2) with β_X,T_X. Its logarithmic main factor ≤
 \[
 9d\,\delta_X(\log Q+d\log T_X)
 =9d\zeta\log X+O_G(\delta_X^2\log X)
 =(9d\zeta+o(1))\log X.
 \]
The log-power factor contributes exp(O_G(loglog Q))=X^{o(1)}. Therefore at most O_G(X^{\eta/3}) fields have even one zero of ζ_L/ζ_{L^N} in the rectangle Re s≥1−δ_X, |Im s|≤T_X. This is a simple Markov count from the zero-density inequality, uniform in growing logQ because parameters (β,T) varied, not the internal ε. All remaining L have that quotient zero-free in the rectangle.

## 3. Transfer rectangular zero-freeness to prime traces, with exact Hecke zero inequality
Hypothesis T(G,N) (LOTZ Theorem3.4/Cor3.5 for prime-degree groups; index≤2 or N=G for actual S_r,A_r) expresses every irreducible character ρ not killing N as a fixed rational linear combination of induced one-dimensional characters Ind_H^G χ with kerχ not containing H∩N. This is their §5.2 precise equivalent formulation and their Eq.(7.4). By Lemma5.5, if ζ_L/ζ_{L^N} is nonvanishing on a region, each of those χ has entire Hecke L-function nonvanishing there; Artin induction identifies L(s,Indχ) with that Hecke L. Thus for the nonexceptional fields, any nontrivial zero \(w=\beta+i\gamma'\) of every induced Hecke L either lies with β<1−δ_X or |γ'|>T_X (the rectangle is zero-free, including boundary by count). Since nontrivial zeros satisfy 0≤β≤1, for every \(y\in[\sqrt X/2,2X]\) and large X,
 \[
 (1-\beta)\log y+\log(|\gamma'|+3)
 \ge \min(\delta_X\log y,\log T_X)
 \ge \tfrac13\delta_X\log X=:E_X .
 \]
This is the ONLY zero-free-dependent inequality needed in the proof of LOTZ Lemma7.3 (pp.34–35), see immediately after Eq.(7.7), where they use \(y^{-(1-\beta)}/(|\gamma'|+3)\le e^{-\eta_L(y)}\). We apply their explicit smoothing proof with constant E_X in place of η_L(y), not the later Lemma7.4 minimizer or fixed-ε zero-free region.

For precision, their Lemma7.2 smooth weight with \(\Delta=y^{-1/4}+\min(1/8,8e^{-E_X/4})\), standard log derivative integral on Re s=−1/2, and estimates for low zeros are uniform solely in [L:Q]=d. Hypothesis \(y\ge(\log D_L)^4\) is automatic for y≥√X/2 and log D_L=polylog X, so Eq.(7.7) holds. For |w|≥1/4 their displayed transform bound gives
 \[
 (\log y)|F(-w\log y)|\ll
 \frac{y^\beta}{|\gamma'|+3}\frac{\Delta^{-2}}{(|\gamma'|+3)^2}
 \ll y e^{-E_X/2}(|\gamma'|+3)^{-2}.
 \]
The last step uses the exact zero inequality above and Δ≥const·e^{-E_X/4} for large E_X. Sum over Hecke zeros (conductor ≤O_d(D_L), local unit-height zero count O_d(log D_L+log(|γ'|+3))) to obtain from their proof of (7.8)
 \[
 |\sum_{j\le y}\Lambda(j)\chi^*(j)|
 \ll_d y e^{-E_X/4}\log(eD_L)+y^{3/4}
 \]
with \(\chi^*=\operatorname{Ind}\chi\) over Q. Low zeros |w|<1/4 are handled by the y^{1/4} y^{1/4} log y bound using (7.7); any trivial zero at s=0 crossed by the contour has contribution O_d(log y) and is included here. Smoothing and the Re s=−1/2 integral are bounded as in that proof. This does not use any quantitative high-height zero-free region: when |γ'|>T_X, the \(\log(|γ'|+3)\) term alone suffices. Partial summation on [X/2,X] directly, and removing prime powers and ramified primes (O_d(√X log X+log D_L) in weighted sums), yields
 \[
 \left|\sum_{X/2<\ell\le X,\ \ell\ {\rm unram}}\chi^*(\operatorname{Frob}_\ell)\right|
 \ll_G \frac X{\log X} e^{-E_X/4}\log(eD_L)+\frac{X^{3/4}}{\log X}.
 \]
Equivalently use Eq.(7.8) for endpoints and integration, all y∈[X/2,X] covered; no sum from y<√X needed. For each fixed irreducible ρ not killing N the same bound follows through the fixed character induction coefficients, independent of the field. This furnishes the prime trace statement needed, without invoking Proposition7.1 with varying parameters.

In the first discriminant range \(E_X=\zeta\log^2X/(3\log Q)\gg(\log X)^\gamma\) so \(e^{-E_X/4}\log(eD_L)=o(1)\) uniformly. In the second \(E_X\ge\zeta/(3B_{r,h}\sigma_0)\log\log X\); choose \(\sigma_0<\zeta/(60 B_{r,h})\), for instance, so E_X/4 coefficient >5 while log(eD_L)≤O(log²X), again \(o(1)\). Thus the desired uniform \(\sum_\ell \chi_\rho(\operatorname{Frob}_\ell)=o(X/\log X)\) holds at all nonexceptional L.

## 4. Actual two-moment contradiction and owner transfer
As before let ρ(ℓ) denote number of distinct roots of G_P modulo good unramified prime ℓ∈[X/2,X], equivalent to permutation character trace. Discard primes dividing leading or polynomial discriminant (their count O(log height) polylog because P,p cap), along with fixed c if needed; M=(1+o(1))X/(2log X). Every such prime ℓ≤n has root since G_P(a)=n!/c, hence ρ(ℓ)≥1. The permutation reps on roots and on ordered pairs of distinct roots each have N-invariant subspace the one-dimensional trivial rep, because N is 2-transitive; every other constituent not killing N. Uniform prime traces therefore give
 \[
 \sum \rho(\ell)=M+o(M),\qquad \sum \rho(\ell)(\rho(\ell)-1)=M+o(M).
 \]
But pointwise \(\rho(\rho-1)\le r(\rho-1)\), contradiction. Thus every actual closure L must be exceptional from rectangle count. There are O(X^{η/3}) such fields. Each has log D_L≤polylog X, so at most log D_L/log X=polylog X possible rational primes p>X dividing D_L. Actual p always ramifies by Newton argument, so total possible owner primes across all profiles is O(X^{η/2}) after polylog absorption. This transfer does not depend on coefficient-tuple enumeration, how many polynomials have a given field, nor how many fields an owner may have. For each such p, all physical contact rows n∈[X,2X], n<p, p|n!/c+s have O(X^{2/3}) size (small-gap degree-j polynomial root count and O(X/H) long gaps), independent of height p. Therefore total actual rows O(X^{2/3+η}). Finite group union (e.g. all nonsolvable prime-degree groups for fixed r) contributes only fixed constants; take min σ0 across finite cases. This establishes the theorem.

## Concrete full-group-only polynomial family
Take h even (not divisible by fixed odd prime r≥5), and fixed P(U)=U^r+U²+s+2 (especially r=5, s=−1 gives P(0)=1). For any odd p, p^hP−s reduces modulo2 to U²(U^{r−2}+1); second factor is squarefree in F2 because r−2 odd and all roots nonzero, coprime U. Over Q2 divide by odd leading p^h to monic, Hensel lifts factorization to a monic quadratic reducing U² and unramified factors. Constant G_P(0)=p^h(s+2)−s≡2 mod8 exactly v_2=1 (h even, p odd), and other factor constant unit, so quadratic constant v_2=1, linear coefficient even, Eisenstein degree2 and totally ramified. Its nontrivial inertia acts as transposition on those two roots, fixing unramified factor roots. Since actual Newton at exterior p gives transitive prime degree, transposition forces S_r (primitive conjugate-edge graph). Thus in this family every actual specialization p gives full S_r, and the uniform root-cover exclusion applies to ALL actual owner p≤exp(log^{2−γ} n) or sufficiently small explicit σ0 log²/loglog cap for this profile, no solvable exception. For s=−1 locally n-rough P(a) possible by a multiple of small-prime product (P(0)=1), not asserting that actual factorial equation has such a. This is an unconditional extension of full-group profile exclusion at superpolynomial height. Other actual groups handled exactly as main theorem, not arbitrary solubles.

Scope: no invocation of conjectural Artin holomorphy, only fixed G zero density and explicit Hecke smoothing. Growing G cannot be inferred without controlling its constants. This is still a polynomial-representation condition on T and 2-transitive-minimal-group assumption; arbitrary actual singleton remains unrestricted, neither fixed-shift case closed.
