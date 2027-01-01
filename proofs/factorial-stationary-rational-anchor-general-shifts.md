# General signed rational target stationary-square exclusions at cubic, quartic and sextic factorial anchors

AI-assisted partial theorem, 1 January 2027. These are exact scope-limited restrictions on actual exterior repeated contacts, not arbitrary singleton exclusions. In particular the fixed-shift squarefree-infinitude question remains open. The concept of a stationary contact is used because it exactly characterizes a second square at the Wilson-reflected reciprocal target.

## Theorems

Let p be an odd prime, d in {3,4,6}, p≡1 mod d, c a fixed nonzero rational number, and t an integer displacement. The lower row is n=(p−1)/d+t and the upper row is n=(d−1)(p−1)/d+t. Always require 0≤n<p and p prime to the numerator and denominator of c. A genuine square contact means n!≡−c mod p² (unit reduction of rational c); it is stationary if W_p=H_n mod p, where W_p=((p−1)!+1)/p and H_n=Σ_{j=1}^n 1/j mod p. For any fixed c,t all bounds are understood for sufficiently large p.

1. For d=3 or d=4, both the lower and upper rows admit NO stationary square contact for any fixed rational c,t. Uniform growing versions, write L=log p/loglog p and t_+=max(t,0), t_−=max(−t,0). For each fixed ε>0 below the relevant constants, the exclusions hold for lower:
   - d=3, t_+≤(1/3−ε)L and t_−≤(1/6−ε)L;
   - d=4, t_+≤(1/2−ε)L and t_−≤(1/4−ε)L.
   For upper reverse the two constants in each line.

2. For d=6 and p≡1 mod4, both rows admit NO stationary square for any fixed rational c,t. An effective uniform growing version is |t|≤κ loglog p/logloglog p for every fixed κ<1/153600. This uses the classical hyperelliptic integral-point bound of Bérczes–Evertse–Győry, Theorem 2.2, no conjecture.

3. For d=6 and p≡3 mod4, both rows satisfy an exact fixed rational-target Pell screen described below. For any fixed rational c there are only O_c(log X) distinct candidate p≤X for stationary square contacts in the entire lower window t_+≤(2/3−ε)L, t_−≤(1/3−ε)L, or upper with the two constants interchanged (constant may depend on ε). For lower with ANY fixed nonzero integer c, there are NO stationary square contacts for sufficiently large p throughout this window, not just c=±1. This combined with (2) excludes all sufficiently large stationary square contacts at each fixed signed displacement from the lower sextic anchor for every fixed nonzero integer shift. Upper sextic in the p≡3mod4 case is left subject to its explicit Pell screen, not asserted wholly excluded.

These statements generalize the repository's earlier unit/particular-trace stationary anchor exclusions. They only exclude same-p *paired reflected square* contacts or stationary configurations. A nonstationary actual p² divisor may still occur at each individual row.

## 1. Exact reflection criterion and reduction to a rational p-adic gamma value

For any n<p put r=p−1−n. From the product of the final n factors of (p−1)!,
  (p−1)! ≡ (−1)^n n!r!(1−pH_n) mod p².
Thus if n!≡−c mod p², the genuine ordinary reciprocal contact at r is r!≡−c' mod p, c'=(−1)^(n+1)/c. It is square iff W_p=H_n mod p, by substituting the Wilson quotient in the congruence. This is an exact condition at a given input square; all rational denominators are p-units. No existence of the paired square is assumed.

For the gamma reduction allow any rational x=j/d∈(0,1) with p≡1 mod d, and m=x(p−1), n=m+t. Define rational function of x
  Ψ_t(x)=∏_(i=1)^t(i−x) for t≥0 (empty product 1),
  Ψ_−u(x)=∏_(i=0)^(u−1)(−x−i)^−1 for u≥1.
Let A_t=Ψ_t(x), B_t=Ψ'_t(x)/Ψ_t(x), and R=A_t/(−c). Here B_t is a logarithmic derivative, not the reduced rational denominator used later. The factorial ratio is the exact identity n!/m!=Ψ_t(x−xp). Its expansion modulo p² is A_t(1−xp B_t), because all actual factorial factors involved and their evaluations at −x are p-units whenever 0≤n,m<p. Also H_n−H_m≡−B_t mod p, including negative offsets by reversing the interval.

For completeness, use Morita's gamma Γ_p on Z_p with continuity from Γ_p(k)=(-1)^k∏_{1≤i<k,p∤i}i for positive integers. Its recurrence quotient Γ_p(z+1)/Γ_p(z) is −z for p-adic units z and −1 for z∈pZ_p. Its reflection is Γ_p(z)Γ_p(1−z)=(-1)^{a_0(z)} with a_0 the least positive residue mod p: this follows on integer arguments because the ratio of consecutive reflected products is −1 for unit z and 1 at z∈pZ_p, starting with Γ_p(0)Γ_p(1)=−1, and then continuity. The value Γ_p(0)=1 follows by the positive integer definition along p^k and the block argument (or standard Morita normalization).

The exact first-order lift
  Γ_p(j+1+up)/Γ_p(j+1) ≡ 1+up(H_j−W_p) mod p²
for 0≤j<p and u∈Z_p follows for nonnegative integral u by full p-blocks: each contributes −(p−1)!≡1−pW_p because H_{p−1}≡0 mod p. The j remaining factors contribute 1+upH_j relative to the unshifted j factors. Continuity extends to all u. Since 1−x=m+1−xp, use the lift with u=−x and reflection at x. The reflection sign equals (-1)^{p−m}=(-1)^{m+1}, the sign of Γ_p(m+1), giving
  Γ_p(x) ≡ (m!)^−1 [1+xp(H_m−W_p)] mod p².
At an actual square n!≡−c this yields exactly
  Γ_p(x) ≡ R [1+xp(H_m−W_p−B_t)] = R [1+xp(H_n−W_p)] mod p².
In particular at a stationary square Γ_p(x)≡R mod p². Conversely at a known tame contact, this congruence alone does not ensure stationarity without the actual square premise; only the necessary direction is needed here.

For the lower row x=1/d apply the Gauss identities below directly. For the upper row x=1−1/d, reflection gives Γ_p(1/d)≡ε/R mod p² with ε=±1. Thus the subsequent tests apply to the signed reciprocal of R at the upper row. The sign merely enlarges a fixed finite candidate set.

## 2. Exact normalized Gauss identities

Use ω the Teichmüller character at the selected p-adic embedding, Gauss sum g(χ)=Σ_{z∈F_p} χ(z)ζ_p^z (characters zero at zero), and J(χ,η)=Σ χ(z)η(1−z). For π^(p−1)=−p chosen π≡ζ_p−1 mod (ζ_p−1)^2, Gross–Koblitz gives
  g(ω^{-k}) = −π^k Γ_p(k/(p−1)), 0≤k<p−1.
Primary source: Gross and Koblitz, Gauss sums and the p-adic Γ-function, Annals of Mathematics 109 (1979), 569–581, https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf. We use only its prime-field specialization. Standard identities g(χ)g(χ^{-1})=χ(−1)p for nontrivial χ, J(χ,η)=g(χ)g(η)/g(χη) when product nontrivial, and Jacobi magnitudes sqrt p are the same conventions as Evans–Greene, Evaluations of hypergeometric functions over finite fields, Hiroshima Math J 39 (2009) 217–235, https://mathweb.ucsd.edu/~revans/EG_Hiroshima.pdf, formulas (1.2)–(1.5) on printed pp.217–218, verified directly. The duplication identity (1.5) is χ(4)g(χ)g(χφ)=g(χ²)g(φ), where φ=ω^{-(p−1)/2}; χ(4) is a root of unity. All algebraic congruences are interpreted in the selected p-adic embedding; bar means complex/Galois conjugation, not p-adic conjugation of rationals.

d=3: m=(p−1)/3 even, ψ=ω^{-m}, J=J(ψ,ψ)∈Z[ζ_3], U=Γ_p(1/3). Since ψ(−1)=1,
  J=g(ψ)^3/p=−π^{3m} U³/p=U³.
N(J)=J barJ=p, so J is a p-unit at the chosen place (U is a unit) and barJ has valuation exactly 1. Its trace T integer satisfies |T|≤2√p and T≡1 mod3. To see the latter, put λ=1−ζ_3, λ²=−3ζ_3. For the p−2 nonzero Jacobi terms ζ_3^e≡1−eλ modλ²; exponent sum is 0 mod3 since the product of ψ(z(1−z)), z≠0,1, is ψ(((p−1)!)²)=1. Hence J≡p−2≡−1 mod3 in Z[ζ_3], and T≡−2≡1 mod3. Writing J=(T+3M√−3)/2 gives 4p=T²+27M²: divisibility of the √−3 coordinate by3 follows from J≡−1 mod3. For M integrality, write J=a+bζ_3; T=2a−b, coefficient of √−3 is b/2, and 3|b.

d=4: m=(p−1)/4, ψ=ω^{-m}, φ=ψ² quadratic, J=J(ψ,ψ)∈Z[i], U=Γ_p(1/4), V=Γ_p(1/2). Then J=g(ψ)^2/g(φ)=−U²/V. Since g(φ)²=p and π^(4m)=−p, V²=−1. Thus U⁴=−J². Again JbarJ=p and J p-unit, barJ exact valuation1. Write J=u+iv, u,v∈Z, p=u²+v².

d=6: k=(p−1)/6, χ=ω^{-k}, ψ=χ² cubic, φ=χ³ quadratic, J=J(ψ,ψ) as in d=3, V=Γ_p(1/3), U=Γ_p(1/6), Q=g(φ)/π^{3k}. Duplication gives χ(4)g(χ)g(ψ^{-1})=g(ψ)g(φ). Since g(ψ)g(ψ^{-1})=p, substitute Gross–Koblitz to get U=χ(4)^−1 V² Q. The character cube χ(4)^3=φ(4)=1, so
  U³=J² Q³,  Q²=−φ(−1),  U⁶=−φ(−1)J⁴.
This is exact, with J p-unit and barJ valuation1 from V³=J, and T≡1 mod3 and p=(T²+27M²)/4 as above.

## 3. Cubic and quartic stationary exclusions

In the following, R denotes the reduced signed rational after upper reflection if needed; write R=A/B, gcd(A,B)=1, B>0, A≠0. At actual stationary contact Γ_p(1/d)≡R mod p².

For d=3, J≡R³ modp². Already modulo p trace T≡R³ since barJ v_p=1. If 2 B³ √p+|A|³<p, this congruence forces integer equality B³T=A³. Then J−R³=−barJ has exact valuation1, contradicting the stationary depth two. Fixed R satisfies bound eventually.

For d=4, J²≡−R⁴ modp². Since barJ² is divisible by p², trace Z_2=J²+barJ²=2(u²−v²)≡−R⁴ modp². If 2p B⁴+|A|⁴<p², integer equality 2(u²−v²)=−R⁴ follows. Hence R⁴ integer and R integer, and factoring (u−v)(u+v)=−R⁴/2 gives only finitely many u,v for any fixed nonzero R (or immediately none if RHS nonintegral). In the growing windows below, R being integer restricts t to a finite set independent of p for each fixed c and chosen side. Indeed for x=j/d in lowest terms (j=1 or d−1), the products ∏(di−j) and ∏(di+j) are coprime to d; for t≥0 Ψ_t(x) has denominator d^t, whereas for t<0 its denominator is ∏_(i=0)^(u−1)(di+j), which grows to infinity. Multiplying by a fixed rational can only cancel bounded factors, so Ψ_t(x)/(−c) is integral only finitely often. In upper case the inverse of that rational has denominator tending to infinity as well: positive t gives denominator the growing coprime-to-d product, negative t gives denominator d^u. Thus the finite fixed trace argument is uniform in the moving windows.

Explicit height estimates for lower: for positive t, log|A|≤(1+o(1))t log(t+2)+O_c(1), log B=O_d(t+1)+O_c(1); for negative t the roles reverse. At fixed t the heights are constants. Therefore cubic bound holds in t_+≤(1/3−ε)L, t_−≤(1/6−ε)L; quartic in t_+≤(1/2−ε)L, t_−≤(1/4−ε)L. Upper invert A/B, reversing constants. These are exactly the claimed growing ranges.

## 4. Sextic stationary exclusions in the p≡1 mod4 case

Now Q²=−1, U⁶=−J⁴. If stationary U≡R modp², J⁴≡−R⁶ modp². Since barJ⁴ is p²-divisible, put Z=J²+barJ²=T²−2p (integer, |Z|≤2p); then J⁴+barJ⁴=Z²−2p². Consequently
  B⁶ Z²+A⁶ = k p²,
where k is a positive integer with k≤4B⁶ whenever |A|⁶<p² (since k≤4B⁶+A⁶/p²). Both fixed and the stated growing windows satisfy this. For k=4B⁶, (2p−Z)(2p+Z)=R⁶, both positive integers, so p≤(1+R⁶)/4 up to an absolute factor (indeed their sum is 4p and product R⁶), impossible for fixed or logarithmically growing H=max(2,|A|,B).

For 1≤k<4B⁶ eliminate p=(T²−Z)/2 and set V=(4B⁶−k)Z+kT². Completing the square yields
  V²=4 k B⁶ T⁴−4(4B⁶−k)A⁶.                                      (★)
Here both T,V integers. The quartic polynomial on RHS has four distinct roots over C, as leading and constant coefficients are nonzero; its derivative vanishes only at zero, which is not a root. For fixed rational R (hence finitely many k), classical Siegel integral-point finiteness on this genus-one hyperelliptic curve gives bounded T,V and then bounded p. Alternatively use the explicit hyperelliptic bound below, which also proves moving offset range.

Use primary Bérczes, Evertse and Győry, Effective results for hyper- and superelliptic equations over number fields, arXiv:1301.7168v1 (2013), Theorem 2.2, equation (2.6), printed p.4, https://arxiv.org/pdf/1301.7168 (verified PDF formula). Specialize their degree n=4, K=Q, S={∞}, b=1. For separable quartic f∈Z[X], integral f(T)=V² gives
  log max(1,|T|), log max(1,|V|) ≤ 16^(212·4⁴) exp(50·4⁴ · log max(1,||f||∞)).
The coefficient max of (★) is ≤16 H^12 since k≤4B⁶. Thus the logs of T,V are O(H^153600) with absolute (huge) constant, using exponent 12·50·4⁴=153600. From Z=(V−kT²)/(4B⁶−k) with denominator at least 1 and p=(T²−Z)/2, log p=O(H^153600). This is an effective unconditional contradiction whenever H≤(log p)^δ for fixed δ<1/153600 and large p. The elementary k=4B⁶ alternative then also impossible.
For fixed rational c and any κ<1/153600, |t|≤κ loglog p/logloglog p implies log H≤(κ+o(1))loglog p for lower or upper because of the product height estimates and reciprocal symmetry. Thus δ chosen strictly between κ and 1/153600 supplies the effective growing window. No claim stronger than this explicit tiny logarithmic scale.

## 5. Sextic p≡3 mod4 Pell screen and full lower-integer exclusion

Here Q=±1, U³=±J². Then J²≡±R³ modp², and barJ² p²-divisible, so Z=T²−2p≡±R³ modp². Under 2p B³+|A|³<p² integer equality forces R³ integral hence R integral, and
  K=±R³=T²−2p,   T²−27M²=2K.
As before integrality restricts t to a finite set for fixed rational c on either side. The size condition holds lower t_+≤(2/3−ε)L, t_−≤(1/3−ε)L, and upper with constants reversed. Thus for general fixed rational shifts the only surviving stationary candidates in these windows satisfy a finite collection of fixed Pell-type equations and exact integer K. For each nonzero K equation T²−3(3M)²=2K has O_K(log X) integer pairs of magnitude O(√X): regard T+3M√3 as integer of norm 2K in Q√3, its principal ideal belongs to the finite set dividing (2K), and the units are ±(2+√3)^j, j∈Z. Both embedding magnitudes O(√X), their product fixed, force j in interval O_K(log X). This standard Pell estimate suffices for count of primes p≤X via p=(T²−K)/2. In the growing windows when p is bounded, t is bounded, so fixed initial range contributes O(1). This proves the claimed O_c(log X) candidate count, not assertion of primality or actual square.

Additional necessary conditions are 3∤R (K≡T²−2p≡2 mod3 since T≡1 mod3, p≡1 mod3), R odd (if even, cube K≡0 mod8 but T²−2p≡2,3 or6 mod8), and K≡3 mod8 (for R odd, T odd and 2p≡6 mod8). In particular R≡±3 mod8 with choice of sign fixed by K≡3.

For lower x=1/6 and fixed nonzero integer c, R=Ψ_t(1/6)/(−c). If t≥1, numerator ∏(6i−1) prime to 6 and denominator includes 6^t, so R is not integral even after division by c. If t=−u≤−2, denominator ∏_{i=0}^{u−1}(6i+1) contains 7, coprime to numerator 6^u, so again not integral. If t=0, only |c|=1 gives integral R, namely ±1, forbidden by K≡3 mod8. If t=−1, Ψ=−6 and R=6/c, integral only for |c|∈{1,2,3,6}; |R|∈{6,3,2,1}. Even entries forbidden, |R|=3 forbidden modulo3, |R|=1 forbidden modulo8. This eliminates every lower stationary square in stated growing window, irrespective sign of integer c. Upper side general integer c does not necessarily reduce to this list after reciprocal, and is left subject to Pell screen. No unpaired generic owner inference.

## Scope and relation to prior work
The input is a genuine square contact plus stationarity W_p=H_n (equivalently a further actual square at reflected reciprocal row). All exclusions retain the possibility of an isolated actual square contact with W_p≠H_n. In all excluded cases a true p² owner transfers by Wilson to an exact-once reciprocal rational contact, not to a wholly squarefree row. Cubic/quartic/even-sextic signed/offset variants extend the earlier unit-target and particular trace results of factorial-cubic-quartic-sextic-anchors.md and factorial-reflected-cubic-sixth-parity-transfer.md; the effective sextic logarithmic window uses named primary Bérczes–Evertse–Győry Theorem 2.2. No priority claim and no fixed-shift closure.
