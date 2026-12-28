# Signed rank-side truncation forces a large low-splitting product in an actual descendant

AI-assisted proof note, 28 December 2026. The signed polynomial argument and finite table have been separately checked. This is an unconditional arithmetic **profile obstruction along a native prime branch**. It assumes a sufficiently small parent cofactor, and does not prove there is such a square-owner parent or exclude arbitrary high-index Wieferich singletons.

## 1. Actual parent and child, no inherited-factor ambiguity

Let n0>=1, r odd prime with ord_r(2)=2 n0 (genuine native parent, so r>2 n0), and h=v_r(2^{n0}+1)>=2. Set A0=(2^{n0}+1)/r^h, a positive integer coprime to r. Fix a dyadic P=2^s>=1, B=2^P, F=B+1, and assume r∤F. The actual descendant prime-rank limb
   M=(B^r+1)/F
has only native primes of order 2Pr: a divisor of B^r+1 has order with 2-part 2P, and odd part 1 or r. The order-2P factors are exactly the primes of F; they cancel with identical depth by LTE because r∤F. This applies even if F>r. Every factor q_i|M therefore satisfies q_i=1+2Pr t_i, t_i≥1 integer, q_i≠r; write e_i=v_{q_i}(M). No assertion that these e_i equal one is made.

The exact identity, using even integer K0=P(r−1)/n0, is
   M = [B(1−A0 r^h)^{K0}+1]/F .
Indeed (2^{n0})^{K0}=(−1+A0 r^h)^{K0}=(1−A0 r^h)^{K0}=2^{P(r−1)}. Thus M=(B·2^{P(r−1)}+1)/F.

## 2. Signed polynomial truncation

Choose integer L>=1 and J=hL+1, so floor(J/h)=L since h>=2. Put λ=P/n0 and D=n0^L L!. Define the formal series
   H(T)=(1−A0 T^h)^{λ(T−1)}
and G(T)=D(1+B H(T)) truncated at degree J. Explicitly the H coefficients through degree J are obtained by truncating the finite sum j=0..L of
   (-A0)^j T^{hj} binom(P(T−1)/n0,j).
Since
   binom(P(T−1)/n0,j)=prod_{k=0}^{j−1}(P T−P−k n0)/(n0^j j!),
D clears every denominator. Thus G has integral coefficients, constant D F. At T=r, this polynomial satisfies
   G(r) ≡ D F M mod r^{J+1}.                            (1)
Indeed the exponent K0 at T=r is an integer, so all binomial terms j>L contain r^{hj} with hj>=h(L+1)≥J+1 and are divisible by r^{J+1}; the discarded high-degree terms of the first L binomials are also multiples of r^{J+1} after clearing D. If L>K0 the binomial terms past K0 evaluate to zero anyway. No p-adic convergence assumption about the formal-variable substitution is needed.

Write Ψ(U)=−log(1−A0 U), positive formal coefficients in positive degrees. Then
   H(T)=exp(λ Ψ(T^h)) · exp(−λ T Ψ(T^h)).
If h is even, every contribution to a coefficient of degree j has sign (−1)^j, since the second exponential's k-th term has degree parity k, and all its unsigned coefficients and all first exponential coefficients are nonnegative. Thus the coefficient of degree J=hL+1 is strictly negative (the k=1 term is nonzero).

For h odd (and in fact for every h>=2), it suffices to assume
   0<λ≤1,   λ H_L≤1/2,                                   (2)
where H_L=Σ_{j=1}^L 1/j is the harmonic number. Here is the quantitative domination. The contributions to coefficient J arise for k=1+h t, t≥0, and d=L−t≥k; their values are
   (−1)^k λ^k A0^d B_d^{(k)}(λ)/k!,
where B_d(x)=binom(x+d−1,d)=(x/d)prod_{j=1}^{d−1}(1+x/j). This follows by differentiating the formal generating series (1−A0 U)^(-λ) to obtain exp(λΨ(U)) Ψ(U)^k. The t=0, k=1 term is negative, of magnitude λ A0^L B_L'(λ)≥A0^L B_L(λ), since B_L'/B_L≥1/λ.

For t≥1, d=L−t≥k≥1 and d≥hL/(h+1), so when λ≤1,
   B_d(λ)/B_L(λ)=prod_{j=d+1}^L j/(j−1+λ) ≤ L/d ≤ 2.
The coefficient of x^k in B_d(λ+x)/B_d(λ) is the elementary symmetric sum of 1/(λ+j), j=0..d−1. Separating the j=0 term bounds this by H_L^k/k!+λ^(-1)H_L^{k−1}/(k−1)!. Thus the magnitude of the t-th contribution relative to the leading negative term is bounded by
   2[(λ H_L)^k/k! + (λ H_L)^{k−1}/(k−1)!],
since A0^(d−L)≤1. For t≥1, k≥h+1≥3. Summing the bound over all possible distinct k≥3 is at most
   2 Σ_{j≥3} (1/2)^j/j! + 2 Σ_{j≥2}(1/2)^j/j! < 1
(the value <0.35; for instance bound each tail geometrically from first term). Therefore the strictly negative leading contribution dominates. In either the even-h case without (2), or the arbitrary h>=2 case under (2), degree-J coefficient of G is a negative integer, hence ≤−1.

## 3. Explicit coefficient norm and lower product bound

Let K=||G||_1, sum of absolute integer coefficients. Since truncation can only decrease this norm, and
  ||prod_{k=0}^{j−1}(P T−P−kn0)||_1 ≤ prod_{k=0}^{j−1}(2P+kn0) ≤ n0^j(2P+L)^j,
we get
  K ≤ D + D B Σ_{j=0}^L (A0(2P+L))^j/j!
    ≤ F D (L+1)(A0(2P+L))^L
    ≤ F(L+1)[(2P+1)n0 A0 L²]^L .                         (3)
Here F=B+1, A0≥1, L!≤L^L, 2P+L≤(2P+1)L. This is explicit; alternatively one may compute the actual integer coefficient sum K, often much smaller.

Assume K<r/2. Negative leading coefficient gives
  G(r)≤−r^J + K r^{J−1}<0,
and |G(r)|≤K r^J < r^(J+1)/2.

Let Y=∏_{i:r^J∤t_i} q_i^{e_i}, the product of ALL actual factors not splitting in the r^J Kummer sector (nonempty product to be determined, default Y=1). All other t_i divisible r^J, hence q_i≡1 modr^(J+1). Thus M≡Y modr^(J+1). From (1),
   D F Y≡G(r) mod r^(J+1).
Left is positive, right negative in (−r^(J+1)/2,0). Consequently
   D F Y ≥ r^(J+1)+G(r)> r^(J+1)/2 .
The exact lower bound is
   Y > r^(hL+2)/(2 F n0^L L!).                            (4)

No factorization of M beyond conceptual actual factors used. The omitted factors may have arbitrary heights/depths, as long as their actual indices are divisible by r^J. If Y is claimed to contain a small number E=Σ e_i of low-size primes q_i≤r^A, then Y≤r^(A E); (4) is incompatible whenever A E ≤hL+2−log_r(2 F n0^L L!). This is a direct arithmetic exclusion of the stated actual cofactor profile.

## 4. Concrete asymptotic regimes and limitations

For h=2 (isolated exact depth-two native parent), L=3 gives J=7. Suppose n0 A0=o(r^(1/3)) so (3) gives K<r/2 for fixed child P. Suppose actual descendant M=p² Q is singleton and exactly one ordinary companion q and owner p lie outside r^7 splitting, both with t=(prime−1)/(2Pr)<r; every other ordinary companion may be enormous, but its index divisible r^7. Then Y=p²q< (1+2Pr²)^3=O_P(r^6), whereas (4) gives Y>r^8/(12F n0³), with n0³=o(r) under n0A0 hypothesis. Contradiction for large r. This is an explicit excluded two-low-factor descendant profile. More generally fixed E low-index factors, t_i≤r^β, can be excluded for sufficiently large fixed L whenever  E(1+β)<hL+2 and n0^L A0^L=o(r), with a strict denominator margin ensured, for example by E(1+β)≤hL+1.

If n0 A0≤(log r)^C with fixed C>0 and fixed P, take L=floor(c log r/loglog r), 0<c<1/(C+2). Then log K ≤ (c(C+2)+o(1)) log r, so K<r/2. Parent h≥2 implies n0≫log r (from r^h≤2^n0+1), hence λH_L=o(1) and condition (2) also holds even for odd h. In this range (4) supplies log Y≥(hL+2−o(L))log r. In particular if every nonsplitting actual factor q_i≤r^A with fixed A, total valuation mass E there is Ω(log r/loglog r) uniformly h≥2.

The hypothesis n0 A0 subexponential in log r, or the concrete near-root parent n0 A0≤polylog r, is very strong and explicitly conditional on the actual parent. For even parent n0 and a true singleton h=2 with squarefree A0, the earlier exact Pell kernel theorem forces A0≫n0⁴/log² n0, so exponents C too small are already excluded. But that does not rule out all A0 polynomial in n0. The named effective rational abc input used elsewhere would rule out these extreme near-root parent owners; this note itself invokes no abc. No known genuine native W parent satisfying the coefficient bound is asserted: the actual 1093 parent at n0=182,h=2 has enormous A0 and is NOT in this near-root regime. Thus the asymptotic result is conditional on a genuine arithmetic profile, not demonstrated nonvacuity among native W parents. Either branch can have unrestricted intermediate-size owners, or many companions with low rank-splitting depths. No fixed-shift closure.

## 5. Separate exact finite moment sieve for the genuine non-near-root parent r=1093

For comparison, a direct second/third moment obstruction works with arbitrary A0, using only its residue and exact actual M modulo r^4. Let h_parent=2. If child singleton M=p²Q and two low-index factors p,q have 0<t,u<r (q ordinary), all other indices divisible r², then 2t+u=k r for k=1 or2 by first moment, and
   6P t²≡ k−μ modr,  μ=B A0/(2F n0).
This follows by expanding product p²q modulo r³ and using M−1≡ r²(P B/F)f with f≡A0/n0 modr. In particular both roots must fail if (1−μ)/(6P) and (2−μ)/(6P) both nonsquares (r>3 and r∤P F). If remaining indices divisible r³, the finite candidate pairs further must satisfy
   (1+2Prt)²(1+2Pru) ≡ (2^{Pr}+1)/(2^P+1) mod r^4.
For actual parent r=1093,n0=182, exact h=2, A0 modr=101 and f=(2^{r−1}−1)/r² modr²=189576. Direct modular exhaustive t=1..r−1 shows:
 P   μ modr    pairs satisfying r³ condition       pairs after r⁴ check
 1   891       (764,658)                          none
 2   632       (770,646)                          none
 4   1065      none                               none
 8   166       none                               none
 16  300       none                               none
 32  25        (730,726)                          none
 64  950       (1083,20)                          none
 128 391       (516,61),(999,188)                   none
 256 700       none                               none
Every F=2^P+1 is nonzero modulo r in this table. An independent exact modular enumeration reproduced all entries, including all empty survivor sets. These are finite moment tests for an actual native W rank; they do not require factorization of child M and do not assert a new exhaustive Wieferich search (the low-index owner itself can be screened separately). The signed near-root truncation theorem is distinct and is not claimed numerically verified on this non-near-root parent.

No priority claim. Both fixed-shift cases remain open.