# Actual trinomial factor obstruction from a moderately short modular relation

This treats non-arithmetic-progression, wrapped reduced supports. It uses an exact sparse resultant, logarithmic forms only at a bounded number of roots, and ordinary (continuous) Mahler-measure convergence. It does not assume a lower bound on a discrete torsion sum, which is the obstruction at generic longer relations.

## 1. Statement

Fix coprime integers 2≤a<c. Let n run through positive integers for which T^n+c is irreducible, and write θ^n=−c, K=Q(θ), α=a−θ. Suppose an integral nonunit, proper divisor of α has the reduced natural-basis representation
```
γ=A+B θ^k+C θ^l,  A,B,C∈Z−{0}, 0<k<l<n,
Q=|N_K/Q γ|>1, gcd(Q,nac)=1.
```
There are constants D0≥1, κ>0 and n0, depending only on a,c, such that for n≥n0 no such γ can have a **primitive modular relation**
```
u k+v l≡0 mod n,   gcd(u,v)=1,
D0≤D=|u|+|v|≤κ (n/(log n)^2)^(1/3).                 (1)
```
This excludes every sequence of unbounded primitive relations with D³ log(2D) log(2n)=o(n), regardless of coefficient heights; the fixed positive constant κ version is also valid. For prime n, the shortest nonzero relation of size <n is automatically primitive (make it primitive by dividing its gcd, which is invertible modulo n). The usual lattice scale sqrt(n) remains outside (1).

Compare the earlier [cyclic trinomial profile theorem](pure-kummer-cyclic-trinomial-factor-profiles.md) for the explicit bounded relations giving arithmetic-progressions, and the [growing-degree monomial-polynomial theorem](pure-kummer-growing-degree-polynomial-profile.md) for integral profiles. The present relation may require wrapping to Laurent polynomials with denominators exponential in D, and does not require an arithmetic progression of the original three exponents.

## 2. Local divisibility, primitive parametrization, and exact weighted resultant

As in the cited earlier notes, each p|Q occurs at the unique simple oriented prime of K above p reducing θ to a. The completion is Q_p, since p∤nc; and v_p(a^n+c) bounds the valuation at that prime of γ. Therefore
```
Q | G(a),   G(T)=A+BT^k+CT^l,
0<|G(a)|≤3M a^l, M=max(|A|,|B|,|C|).
                                                               (2)
```
The evaluation cannot vanish because T−a would then divide G, hence α would divide γ integrally, violating properness. A nonunit γ cannot lie in a proper subfield of K by the local degree-sum argument of the cyclic trinomial note, §5. In particular gcd(k,l,n)=1; otherwise both powers lie in Q(θ^g) of degree at most n/g<n.

For (1) take integers x,y with ux+vy=1 and set t≡yk−xl mod n, 1≤t<n. Then k≡v t, l≡−u t mod n; gcd(t,n)=gcd(k,l,n)=1. The exponents 0,v,−u are distinct and nonzero except for the first: if one of u,v is zero, primitivity and the relation force k or l to vanish modulo n; if v=−u, they force k=l. Put Y=θ^t. There are integer wraps j=(k−v t)/n and j'=(l+u t)/n, both of modulus ≤D+1. Write
```
F(Z)=A+B(−c)^j Z^v+C(−c)^j' Z^(−u),
γ=F(Y).
```
Multiplying by a power c^b and Z^m gives R(Z)=c^b Z^m F(Z)∈Z[Z] with nonzero leading and constant coefficients, 0≤b≤D+1, 0≤m≤D, degree d≤D, and coefficient maximum H≤M c^(2D+2). We may take exact minimal b,m nonnegative, or simply any such choices that make the polynomial have nonzero constant. Let R0=c^(t/n)∈(1,c). Weighted coefficients of the Laurent polynomial on the radius R0 are
```
|A|, |B|c^(k/n), |C|c^(l/n), all in [1,cM].
```
Write m_w for the logarithmic Mahler measure of F(R0 Z), i.e. its mean log modulus on the unit circle (the Laurent monomial does not affect this integration). Let L be the leading coefficient of R and β_1,...,β_d its roots with multiplicity. The conjugates of Y are exactly the n roots of Z^n−(−c)^t by gcd(t,n)=1 and irreducibility of θ. Thus
```
log Q=−bn log c−mt log c+n log|L|
                  +Σ_j log|β_j^n−(−c)^t|,
n m_w=−bn log c−mt log c+n log|L|
                  +Σ_j log max(|β_j|^n,c^t).                  (3)
```
These equalities follow respectively from the resultant and Jensen. Every factor is nonzero since β_j has degree ≤D<n while any root of Z^n−(−c)^t has degree n.

Our task is to bound the aggregate deficit in the first expression relative to the second. Applying a usual complex logarithmic-form theorem at every root could lose D times a costly growing-height bound. The key is that at most four roots, counting multiplicity, can be extremely close to the evaluation circle.

## 3. A bounded count of almost-on-circle roots, uniformly in coefficients

We prove an elementary estimate in the present setting. There exists an absolute exponent E0, with a multiplicative constant depending only on c, such that for
```
ε0=C_c^(-1)(2MD)^(-E0)
```
at most four roots β_j satisfy |log(|β_j|/R0)|≤ε0.

Indeed write β=R0 exp(σ+iφ), |σ|≤ε0, and H0(w)=F(R0 e^w)=A+B1 e^(v w)+C1 e^(−u w). Its three coefficient moduli lie in [1,cM]. At a root H0(σ+iφ)=0, replacing σ by 0 gives
```
|H0(iφ)| ≤ C_c M D ε0 =: ε
```
using |e^z−1|≤2|z| for small z. By multiplying all terms by a sign and translating the two angles by their fixed coefficient phases, this is
```
|a0+b0 e^(i x0)+c0 e^(i y0)|≤ε,
a0,b0,c0∈[1,cM],
x0=vφ+fixed phase, y0=−uφ+fixed phase.
```
The triangle inequality gives ||a0+b0 e^(ix0)|−c0|≤ε. Squaring shows that
```
|cos x0−T| ≤ C_c M ε,
T=(c0²−a0²−b0²)/(2a0b0).
```
Clamp T to [−1,1], obtaining T*. The same bound holds with T*. Thus x0 is within C_c sqrt(M ε) (circular distance) of one of the two targets x*=±arccos T*. This follows from the elementary square-root modulus of continuity of arccos on [−1,1]. For that target define z*=a0+b0 e^(ix*). Its distance from a0+b0 e^(ix0) is O_c(M sqrt(M ε)), so |z*| is within that error plus ε of c0 and is nonzero when ε0 is sufficiently small (c0≥1). The target y*=arg(−z*) therefore satisfies
```
distance(y0,y*) ≤ C_c M^(3/2) sqrt ε.
```
Indeed |c0 e^(iy0)+z*|≤ε+|z*−a0−b0 e^(ix0)|; normalizing the latter vector to modulus c0 costs at most the same error. This covers the possible degenerate triangle, because the clamping step did not assume strict triangle inequalities.

We have at most two fixed target angle pairs, independent of β, from the coefficient data. The angle error in both coordinates is at most δ0=C_c M² sqrt(D ε0). For two roots assigned to the same pair, their angle differences satisfy both ||v Δφ||_(2π) and ||u Δφ||_(2π)≤2δ0. Primitivity gives Bezout coefficients of size at most D, so ||Δφ||_(2π)≤4D δ0. We can choose all logarithms w of these roots in a disk centered at one of them w0 of radius
```
δ=2ε0+4D δ0.
```
This disk can be made smaller than any fixed inverse power of 2MD, up to C_c, by picking E0 sufficiently large.

There cannot be three zeros (including multiplicities) of H0 in that disk. Otherwise let w1,w2,w3 be three and write H0(w)=P3(w)J(w), P3=∏_(j=1)^3(w−wj). On |w−w0|=1/D, if δ≤1/(2D), the denominator P3 has modulus at least (2D)^(-3), and |H0|≤C_c M since |Re w0|≤ε0 and the exponents are ≤D in modulus. The analytic J therefore has maximum modulus ≤C_c M D³ on this disk. Cauchy's estimate gives |J^(j)(w0)|≤C_c M D^(3+j), 0≤j≤2. At the center |P3|≤δ³, |P3'|≤3δ², |P3''|≤6δ, so the product rule yields
```
max_(0≤j≤2)|H0^(j)(w0)| ≤ C_c M D^5 δ.
```
On the other hand the three derivative values are the image of (A,B1 e^(v w0),C1 e^(−u w0)) under the integer Vandermonde matrix on 0,v,−u. Its determinant is a nonzero integer, entries have modulus ≤D² and cofactors ≤2D⁴. Thus the inverse entries are ≤2D⁴, giving
```
max_(0≤j≤2)|H0^(j)(w0)| ≥ 1/(6D⁴)
```
because |A|≥1. These inequalities contradict one another when δ is small enough, as ensured by the fixed E0 and C_c. The exponential change of local variable preserves root multiplicities. At most two roots are associated with each target pair, giving the claimed bound of four. No root-separation theorem is needed.

## 4. Logarithmic forms only at four roots

For a root outside the above radial strip, direct triangle inequality gives
```
|β^n−(−c)^t| / max(|β|^n,c^t) ≥ 1−e^(−n ε0) ≥ ε0/2,
```
since n≥1 and 0<ε0≤1. Its logarithmic deficit is O_c(log(2MD)).

For any root inside the strip use the complex logarithmic-form calculation of the growing-degree profile theorem, §3. Its field degree dβ≤D and the log Mahler measure of its primitive minimal polynomial is ≤log Mahler measure(R)≤log(sqrt(3)H) (factorization over Z and Mahler multiplicativity). Thus the modified height of β in the degree-dβ field is O((log H+1)/dβ), including its principal complex logarithm in modulus; the modified heights of −c and −1 are O_c(1/dβ). If W=β^n/(−c)^t lies within 1/2 of one, the logarithm is the nonzero complex linear form n log β−t log(−c)−2h log(−1) with |h|=O(n). The Baker–Wüstholz theorem in the modified-height form has field-degree dependence dβ^(s+2) log(2dβ) for s≤3 terms, cancelling dβ^s from these heights. Outside that disk a relative lower bound is constant. It follows that each of the at most four strip roots loses at most
```
C_c D² log(2D) log(2n) (D+log(2M))
```
from its logarithmic maximum in (3), using log H=O_c(D+log M). Summing both sets of roots proves
```
log Q ≥ n m_w−C_c D² log(2D) log(2n)(D+log(2M)).
                                                               (4)
```
The nonstrip loss O_c(D log(2MD)) is absorbed here. This is the stronger n^(1/3)-scale loss instead of the n^(1/4)-scale loss from applying logarithmic forms at all roots. Note that this argument only applies after finding a short **primitive** relation and does not apply directly to the n-degree original polynomial.

## 5. Continuous Mahler lower bound, uniformly varying coefficients

We use Dobrowolski's [A Note on Lawton's Theorem, Canadian Mathematical Bulletin 60 (2017), 484–489](https://doi.org/10.4153/CMB-2016-066-x), [open primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D75136DCD0531A0DFC6CF88FA8DB9A18/S0008439500023067a.pdf/note_on_lawtons_theorem.pdf), Theorems 1.1 and 1.4. For a univariate polynomial with at most three nonzero coefficients and coefficient height h, the measure of its unit-circle sublevel |P|≤x h is O(x^(1/2)) for 0<x≤1, uniformly over all exponents and coefficients. The same bound applies to a Laurent polynomial by multiplying by a monomial. In two variables for A+B U+C V, Theorem 1.4 also supplies O(x^(1/2)) (each variable has two terms). Here the normalized logarithmic tail of either mean is bounded by integrating O(e^(−t/2)) for t≥T. In particular m_w≥log M−C for an absolute constant, since its coefficient height is ≥M.

Combining (4) and (2) therefore yields
```
n(log M−C) ≤ log(3M)+n log a
      +C_c D² log(2D) log(2n)(D+log(2M)).
```
For n large and D≤κ(n/(log n)^2)^(1/3), the coefficient of log M on the right after division by n is o(1), and the term independent of M is bounded (uniformly for κ≤1). Thus M is bounded by an absolute constant depending only on a,c, independently of the coefficients, n and D in that range.

Next, for primitive u,v with D→∞, the probability measures of (e^(ivφ),e^(−iuφ)) for uniform φ converge weakly to uniform measure on the two-dimensional torus. Indeed the integral of each fixed nonconstant character (h1,h2) vanishes eventually: h1 v−h2 u=0 forces (h1,h2) an integer multiple of the primitive (u,v), impossible for D> |h1|+|h2|. The truncated logarithm of |A+B1 U+C1 V| has continuous bounded integrand. Because the now-bounded triples (A,B1,C1) lie in a compact set separated from zero (all absolute values ≥1), this truncation converges uniformly in the coefficients by compactness and weak convergence. The uniform sublevel bounds stated above allow removing the truncation. In consequence, uniformly for bounded M,
```
m_w = m_2(A+B1 U+C1 V)+o(1) as D→∞.                       (5)
```
Here m_2 is the ordinary two-variable logarithmic Mahler measure; the result is a moving-coefficient version of continuous Boyd–Lawton convergence proved directly by truncation. No discrete singular convergence is being invoked.

By Jensen in one variable, m_2(A+B1 U+C1 V)≥log|C1|=(l/n)log c+log|C|, and similarly ≥log|B1|. It is also ≥log|A|, integrating the maximum of |C1| and |A+B1 U| and then Jensen for the latter binomial. There is a uniform positive gap
```
m_2(A+B1 U+C1 V)−(l/n)log a ≥ η_(a,c)>0.                  (6)
```
To see this for l/n≥δ>0 use the first Jensen bound and c>a. For l/n<δ and M≥2, use m_2≥log 2 and choose δ small. Otherwise M=1; as l/n→0 both k/n and l/n approach zero, so the coefficient moduli approach (1,1,1); signs do not affect m_2 since rotations of U,V and global multiplication preserve it. The measure m_2(1+U+V)>0 by Jensen, equaling the mean log^+|1+U| which is positive on a set of positive measure. Continuity follows from the same uniform sublevel estimates (or this maximum formula with |C1|≥1). Choosing δ sufficiently small gives a positive gap also in this last case. This proves (6) for all nonzero integer coefficients and all 0<k<l<n.

Choose D0 sufficiently large that the error in (5) for bounded M has absolute value less than η/4 for D≥D0. Choose κ>0 sufficiently small that the term in (4) divided by n is at most η/4 for n sufficiently large whenever D≤κ(n/(log n)^2)^(1/3). These choices are compatible: the bound on M was uniform over κ≤1. Equations (4)–(6) now give log Q≥l log a+η n/2, contradicting (2) since M is bounded. This proves (1).

## 6. Scope and remaining issue

An actual p-power principal generator of p^m at an oriented exterior owner p^h|a^n+c, p∤nac, m≤h, cannot have this trinomial profile whenever its complement is nonunit. This conclusion is independent of the sizes of its three integer coefficients, of the exponent wrap signs and of the relative magnitudes of k,l. For a generic pair of exponent residues, the shortest primitive relation has scale sqrt(n), outside the theorem. There the argument fails because even four complex-form losses can exceed n; a lower bound for the discrete singular terms of the original sparse resultant or a different arithmetic method is needed. This is a genuine non-AP wrapped profile exclusion, not a proof of any fixed-shift squarefree-infinitude assertion.

## Appendix: Height compression strengthens the short-relation resultant theorem

In §§1–6, the proof gives D³ logD logn loss using four strip roots. Here, all their conjugates have global absolute-value profiles uniformly close in aggregate to (t/n) times the fixed c profile. Dirichlet approximation compresses their modified logarithmic heights further, yielding a larger n^(2/5)-scale sector.

## 7. Global weighted radial bound

Keep notation F,R,θ,t,n, degree d≤D and M as in §2, with R=c^b Z^m F. At each rational place v, choose the standard |·|_v on an algebraic closure of Q_v (absolute complex modulus at infinity). Set r_v=|c|_v^(t/n)>0. Denote the roots of R in that closure, with multiplicity, by β_i. Define the local weighted Mahler norm ℳ_v as follows: if v is infinite use the ordinary multiplicative Mahler measure of R(r_v Z); if v is finite use its weighted Gauss norm max_e |R_e|_v r_v^e. For the latter r_v belongs to the algebraic valuation group, so this is the Gauss norm after substitution by an algebraic number of that absolute value; its multiplicativity gives the same root formula as Jensen at infinity. In particular
```
ℳ_v = |L|_v ∏_i max(|β_i|_v,r_v).
```
Writing R(0) for its nonzero constant, this implies the exact formulas
```
Σ_i log^+(|β_i|_v/r_v) = log ℳ_v − log(|L|_v r_v^d),
Σ_i log^+(r_v/|β_i|_v) = log ℳ_v − log|R(0)|_v.
                                                               (7)
```
At every place the three weighted coefficient absolute values in R, at exponents m,m+v,m−u (here v in the exponent denotes the integer relation coordinate, not the place), have common scalar |c|_v^(b+mt/n) multiplied by
```
T_{1,v}=|A|_v,
T_{2,v}=|B|_v |c|_v^(k/n),
T_{3,v}=|C|_v |c|_v^(l/n).
```
This is precisely the wrap identity from §2. At a finite place ℳ_v equals the largest weighted coefficient; at infinity it is at most three times the largest, by pointwise triangle bound and integration. Both |L|_v r_v^d and |R(0)|_v are weighted coefficient sizes. Therefore (7) yields
```
Σ_i |log|β_i|_v − (t/n)log|c|_v|
 ≤ 2(max_j log T_{j,v}−min_j log T_{j,v}) + 2 1_(v=∞) log 3.
```
At infinity 1≤T≤cM. At each finite p, all T≤1 and −min log T≤log p·(v_p(A)+v_p(B)+v_p(C)+v_p(c)), by integrality and 0≤k/n,l/n<1. Sum over all rational places (only finitely many nontrivial):
```
Σ_place v Σ_roots i |log|β_i|_v − (t/n)log|c|_v|
                         ≤ C_c log(2M).                      (8)
```
This is a global estimate over the whole multiset of roots at all places, not over an arbitrarily selected archimedean embedding.

## 8. Compressing the modified height of one root

For any root β of degree dβ≤d≤D and integers q≥1,s, set ξ=β^q/c^s in Q(β). Each local embedding of β is one of the roots of R at the corresponding place (since its primitive minimal polynomial divides R). The degree-normalized height formula and (8) give
```
dβ h(ξ) ≤ C_c q log(2M)+2dβ log c |q t/n−s|.                 (9)
```
Indeed use log^+|β^q/c^s|_v ≤ q|log|β|_v−(t/n)log|c|_v|+|qt/n−s| |log|c|_v|, sum over all dβ embeddings at each place, and use Σ_v |log|c|_v|=2 log c.

Apply Dirichlet's one-dimensional approximation with L0=ceil sqrt D: there are integers 1≤q≤L0, 0≤s≤q and |qt/n−s|≤1/L0. Then
```
dβ h(ξ) ≤ C_c sqrt D log(2M).
                                                               (10)
```
The principal complex logarithm of ξ has modulus at most dβ h(ξ)+π by the product formula for the arch modulus (ξ lies in a field of degree dβ). Its modified height in that field is consequently O_c(sqrt D log(2M)/dβ).

To use this even if ξ has smaller degree or is a root of unity, recall the nonzero small linear form Λ=log(β^n/(−c)^t) whenever the quotient is within 1/2 of one (use principal small logarithm). Multiplying by q and substituting ξ yields the nonzero expression
```
qΛ = n log ξ + (ns−qt) log c + J log(−1)
```
with integer J=O(nq), since the equality of real parts is exact and principal imaginary parts differ by integral multiples of π (the original sign (−c)^t is included). Equivalently exponentiate this expression and choose J to match the imaginary part; the discrepancy is an integral multiple of π. Any zero log terms may be omitted; no multiplicative independence is required for Baker–Wüstholz, only a nonzero linear form. The degree stays dβ even if ξ is in a proper subfield. The two other modified heights are O_c(1/dβ). The coefficient parameter is at most O(nq), whose logarithm is O(log(2n)) since D<n. Hence the same primary complex logarithmic-form theorem in §4 gives
```
log|qΛ| ≥ −C_c dβ² log(2dβ) log(2n) sqrt D log(2M).
```
Dividing by q costs only log q. When the quotient is not near one no logarithmic-form bound is needed. In all cases the relative logarithmic deficit per strip root is at most O_c(D^(5/2) log(2D) log(2n) log(2M)). The geometric four-root lemma of §3 is unchanged.

Combining this with the nonstrip loss (also unchanged) gives the improved exact norm bound
```
log Q ≥ n m_w
        − C_c D^(5/2) log(2D) log(2n) log(2M).                (11)
```

## 9. Final stronger theorem

There exist D0(a,c), κ(a,c)>0 and n0(a,c) such that under the exact hypotheses of §1 the actual divisor cannot have a primitive relation with
```
D0 ≤ D ≤ κ (n/(log n)^2)^(2/5).
```
Indeed for this range D^(5/2) log(2D) log(2n)/n≤C κ^(5/2) for all sufficiently large n. The crude continuous Mahler lower m_w≥log M−C from §5, equation (11) and |G(a)|≤3M a^l give
```
log M−C ≤ (log 3M)/n + log a
                           + C_c κ^(5/2) log(2M).
```
Choose κ0≤1 with C_c κ0^(5/2)<1/4. Thus M is bounded uniformly for every κ≤κ0 and n sufficiently large. The same uniform moving-coefficient Lawton comparison and strictly positive gap η of §5 apply as D→∞, hence choose D0 sufficiently large to make the error <η/4. With the uniform M bound choose κ≤κ0 smaller if necessary so the right loss in (11) divided by n is <η/4. Then log Q≥l log a+η n/2 contradicts local evaluation (2).

More generally the very same argument gives an adaptive height version. Define
```
L_t = min_(1≤q≤ceil sqrt D) (q + D ||qt/n||),
```
where ||·|| is distance to the nearest integer. Instead of (10), choosing the minimizing q and its nearest s in (9) gives dβ h(ξ)≤C_c L_t log(2M). Thus the loss in (11) can be replaced by
```
C_c D² log(2D) log(2n) L_t log(2M).
```
For sufficiently large D≥D0 the same contradiction holds whenever D² log(2D) log(2n) L_t≤κ' n with sufficiently small fixed κ'. In particular if t/n is within O(1/D) of a rational of fixed denominator, L_t is bounded, and the bound can reach D=small constant × sqrt(n)/log n. This is an additional structured radial-ratio sector, not a generic square-root-scale proof.

For arbitrary t, Dirichlet only gives L_t=O(sqrt D), so the new n^(2/5)-scale result still does not control generic relations of length comparable to sqrt n. This remains a theorem about actual three-term principal divisor profiles, not an unrestricted owner exclusion.

AI-assisted research note; no independent human or formal verification is claimed.
