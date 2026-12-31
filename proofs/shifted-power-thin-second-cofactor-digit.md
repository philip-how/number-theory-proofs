# Actual shifted-power owner exclusion for a thin second cofactor digit

AI-assisted mathematical note, 31 December 2026. Extends the [linear cofactor/root-completion window](shifted-power-exponential-root-window-ridout.md) to arbitrary removed depth and cofactor degree. All variables below are actual divisors or actual cofactors.

## Theorem
Fix integers A≥2, c≠0, e≥2, j≥1, and set k=e+j. Fix positive rational r, positive integer D, constants C>0 and 0<ε<1/(j+1). For all sufficiently large n, if B is a positive integer with B^e | A^n+c, and J=(A^n+c)/B^e, then there is no rational s with denominator dividing D such that both
```
|s| ≤ C B^(1/(j+1)−ε),
|J−r B^j−s B^(j−1)| ≤ C B^(j−1−ε).
```
A finite fixed menu of r,D is uniform. In particular fixed rational s is excluded, even with a growing cofactor error of order B^(j−1−ε) for j≥2. The result also excludes, for actual B, windows |B+(s/(kr))−(A^n/r)^(1/k)|≤C B^(−ε) with the same digit-size and denominator conditions. These are specific thin cofactor profiles, not a generic exclusion of square owners.

## Proof
Assume a sequence of counterexamples n→∞. The displayed bounds give J=rB^j+o(B^j) once B grows. B must grow, since bounded B would bound s,J and hence A^n+c. Thus B is comparable to P_n=(A^n/r)^(1/k).

Put w=B+s/(kr). Its denominator divides a fixed integer depending on r,D,k and w~B. By binomial expansion,
r w^k = r B^k+s B^(k−1)+O_{k,r}(B^(k−2)s²)
      = A^n+c+O(B^(k−1−ε)+B^(k−2)s²).
The mean-value theorem, with w and P_n comparable to B, gives
|w−P_n| ≪ B^(−(k−1))+B^(−ε)+B^(−1)s² ≪ B^(−ε).
The final inequality holds since j≥1 and −1+2/(j+1)−2ε≤−ε.

Write n=km+t with 0≤t<k, P_n=α_t A^m for α_t=(A^t/r)^(1/k). As in the linear cofactor window proof, the reduced denominator Q of w/A^m divides a fixed multiple of A^m; its part coprime to the prime support of A is bounded. Ridout's theorem (D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182) therefore gives |w−P_n|≫B^(−ξ) for irrational α_t and any fixed ξ>0. Take 0<ξ<ε. For rational α_t, unequal w and P_n have a separation bounded below by a fixed positive constant because their denominators divide fixed integers. Hence in all remaining counterexamples w=P_n exactly. This uses only finitely many t and has an ineffective threshold.

Choose a fixed positive integer L such that for all s∈D^(-1) Z the polynomial
G_s(Z)=L[r(Z+s/(kr))^k+c]
has integer coefficients. Equality implies G_s(B)=L(A^n+c), so B^e divides G_s(B). Write G_s(Z)=Σ_{i=0}^k g_i(s) Z^i, where g_i(s)=Lr binom(k,i)(s/(kr))^(k−i) for i≥1 and g_0(s)=Lr(s/(kr))^k+Lc. Truncate at e terms:
T_s(B)=Σ_{i=0}^{e−1} g_i(s) B^i.
Then B^e divides T_s(B). If s=0, T_s(B)=Lc≠0, which is incompatible with growing B. Otherwise |s|≥1/D. The term at i=e−1 is nonzero, with magnitude comparable to B^(e−1)|s|^(k−e+1)=B^(e−1)|s|^(j+1). All lower binomial terms have total magnitude O(|s|/B) times its magnitude, and the fixed term Lc is negligible. Consequently T_s(B) is nonzero and
|T_s(B)| ≪ B^(e−1)|s|^(j+1) + 1
          ≪ B^(e−(j+1)ε)+1 = o(B^e).
This contradicts its exact B^e divisibility. Using all e removed powers yields the digit threshold 1/(j+1), stronger than merely reducing modulo B then B² and requiring |s|^k=o(B).

For the owner-center formulation the root-approximation contradiction and exact-equality congruence are identical; the cofactor bounds were used only to obtain |w−P_n|≪B^(−ε). Conversely the cofactor theorem's digit estimates imply this bound. No primality of B or assumption on the remaining cofactor is used. The window excludes only actual owners satisfying the quantitative thin-digit constraints; it does not solve Erdős #1102.

## Consequence for clusters of actual cofactor factors
For fixed j and fixed positive rationals r_1,...,r_j, suppose the actual cofactor factors as J=∏_{i=1}^j Q_i, Q_i positive integers, Q_i=r_i B+d_i. If max_i |d_i|≤C B^(1/2−η) and the weighted sum |Σ_i d_i/r_i|≤C B^(1/(j+1)−η') for fixed η,η'>0, this is impossible for large n. Indeed let r=∏ r_i and s=rΣ_i d_i/r_i, with denominator bounded independently of B. Expand the product: its remainder after r B^j+sB^(j−1) is O(B^(j−2+2(1/2−η)))=O(B^(j−1−2η)), using j fixed. For j=1 the remainder is zero. Take ε>0 smaller than η',2η,1/(j+1). This applies in particular to actual singleton prime-square owners B=p with fixed j distinct ordinary cofactor primes clustered near p and a small signed sum of their offsets. Neither all actual cofactor profiles nor all singleton owners have to satisfy these conditions.


---

## Padé refinement of the actual thin second cofactor digit

Root completion uses classical Ridout as before; the new ingredient is an exact bounded-denominator Padé congruence with a provably nonzero first error.

## Theorem
Fix A≥2, nonzero signed integer c, integers e≥2, j≥1, k=e+j, positive rational r, positive integer D and fixed C>0. Choose any fixed integer M satisfying
0≤M≤e−2,       H:=2M+2 < e(j+1)/j.
Set θ_M=(M+2)/(j+2M+3)≤1/2. For every fixed 0<ε<θ_M, for all sufficiently large n no actual B^e|A^n+c with J=(A^n+c)/B^e satisfies
|s|≤C B^(θ_M−ε),       |J−rB^j−sB^(j−1)|≤C B^(j−1−ε)
for rational s of denominator dividing D. Same for owner-center window |B+s/(kr)−(A^n/r)^(1/k)|≤C B^(−ε) under these digit-size/denominator conditions. The allowed M include every 0≤M≤floor((e−2)/2); in some cases larger M qualify by the displayed strict bound. For j>1 the exponent θ_M increases with M and approaches 1/2 for growing fixed e. M=0 gives the 2/(j+3) second-congruence improvement over 1/(j+1). This is ineffective in irrational root phase due Ridout. It is a thin owner/cofactor profile exclusion, not a generic singleton theorem.

## Root completion and exact integer congruence
As in the previous notes, on a counterexample sequence B→∞ and B≍(A^n/r)^(1/k)=P. Put t=s/(kr), denominator bounded, |t|≪B^(θ_M−ε). Binomial completion of root w=B+t yields |w−P|≪B^(−ε)+t²/B≪B^(−ε), since θ_M≤1/2. Divide by A^floor(n/k), use fixed-denominator classical Ridout with finite target family or rational spacing to force w=P exactly eventually. The same conclusion follows directly from the owner-center hypothesis. This repeatedly used root-completion lemma is justified in the prior audited notes.

Choose fixed L clearing all coefficients of G_t(Z)=L[r(Z+t)^k+c] for every allowed bounded-denominator t. Put a_i=Lr binom(k,i). Since G_t(B)=L(A^n+c) divisible by B^e, define integer
h=B^(−e)[Σ_(i=0)^(e−1) a_i t^(k−i)B^i+Lc].
If t bounded along an infinite subsequence, its bounded denominator gives a finite menu; its truncated numerator then is a nonzero polynomial of degree e−1 for t≠0, or constant Lc≠0 for t=0, so cannot be divisible by B^e for arbitrarily large B. Assume henceforth |t|→∞. Set z=t/B, b=a_(e−1)t^(j+1) (integer), and
F(Z)=Σ_(i=0)^(e−1) A_i Z^i,    A_i=binom(k,e−1−i)/binom(k,e−1),
with A_i zero outside 0≤i≤e−1. The exact relation is
h B = b F(z) + Lc/B^(e−1).                         (1)
As z→0 and |t|→∞, hB=b(1+o(1)), so h≠0 and |b|/B≈|h|≥1 up to a fixed constant. In particular |t|≫B^{1/(j+1)}; this lower bound will extend the Padé degree range.

## Padé existence and exact first residual order
There exist rational polynomials Q,P with deg Q≤M+1, deg P≤M, Q(0)=P(0)=1, and QF−P has zero at 0 of EXACT order H=2M+2. All their coefficients depend only e,j,M. Here is an elementary determinant proof to avoid assumptions on Padé normality.

First note the binomial Toeplitz square matrix M_{i,l}=binom(k,λ+i−l), 0≤i,l<R, is nonsingular whenever λ≥0 and λ+R−1≤k. Convention binomial coefficient outside [0,k] is zero. Put x_i=λ+i. Multiply row i by x_i!(k−x_i+R−1)!/k! (nonzero). Its lth entry becomes the polynomial
P_l(x_i)=(x_i)_(fall,l) (k−x_i+R−1)_(fall,R−1−l),
where (x)_(fall,d)=x(x−1)...(x−d+1). This identity remains valid when x_i<l because both binomial and falling factorial are zero. All x_i≤k so other factorial arguments are nonnegative. Each P_l has degree at most R−1. The R polynomials are independent: at x=0,1,...,R−1 their evaluation matrix is triangular (zero whenever x<l), and the diagonal P_l(l)=l! (k−l+R−1)_(fall,R−1−l) is nonzero since its smallest factor in the second product is k+1. Thus they form a basis of the polynomials of degree≤R−1, whose evaluation matrix at any R distinct x_i is nonsingular (Vandermonde). This proves the Toeplitz assertion.

Now Q(Z)=1+Σ_(ν=1)^(M+1) q_ν Z^ν, and impose [Z^ℓ]QF=0 for ℓ=M+1,...,2M+1. The square coefficient matrix with unknown q_ν, after transposition and common scalar binom(k,e−1), has precisely the binomial Toeplitz form with λ=e−1−M, R=M+1. Since M≤e−2, λ≥0 and λ+R−1=e−1≤k. Hence the system uniquely solves in rational numbers. Let P be the truncation of QF through degree M, giving P(0)=1. If [Z^(2M+2)]QF also vanished, the augmented homogeneous system over q_0,...,q_(M+1) (with q_0=1) would have rows ℓ=M+1,...,2M+2. Its transpose after scalar normalization is Toeplitz with λ=e−2−M≥0, R=M+2, and λ+R−1=e−1≤k. Nonzero determinant gives contradiction. Thus QF−P has exact order H=2M+2, including cases with some A_i=0 beyond degree e−1.

## Exact Padé congruence and contradiction
Multiply (1) by Q(z), subtract bP(z), then multiply by B^M:
B^M[hB Q(z)−b P(z)] = b B^M(QF−P)(z) + Lc B^(M−e+1) Q(z).
The left side is rational of FIXED bounded denominator: Q degree≤M+1, so hB^{M+1}Q(t/B) is a polynomial in integer h,B and bounded-denominator t with fixed rational coefficients and all powers of B nonnegative. Likewise b B^M P(t/B) (degree≤M). The right side has absolute value
O(|t|^(j+1+H) / B^(H−M) + B^(M−e+1))
=O(|t|^(j+2M+3)/B^(M+2) + B^(M−e+1))=o(1)
by θ_M and M≤e−2. Hence the left side is EXACTLY zero eventually, so hB Q(z)=bP(z).

Return to (1): now b(QF−P)(z) + Lc Q(z)/B^(e−1)=0. Since Q(0)=1 and QF−P has exact order H with nonzero rational leading coefficient, and z≠0→0, this implies
|Lc| ≍ |b| B^(e−1)|z|^H ≍ B^(e−1−H)|t|^(j+1+H).
The lower bound |t|≫B^{1/(j+1)} from h≠0 makes the right side ≫B^{e−H j/(j+1)}, tending to infinity by the strict hypothesis H<e(j+1)/j. This contradicts fixed finite nonzero c. The proof allows signs t,h,b of either kind, since comparability and nonzero coefficient arguments use absolute magnitudes. No primality of B is needed.

## Scope and direct factor corollary
For fixed j ordinary squarefree companion primes q_i close to fixed rational multiples r_i p of an actual square-owner prime p, write q_i=r_i p+d_i with max|d_i|≤C p^(1/2−η) and s=(∏r_i)Σ d_i/r_i. Then J=(∏r_i)p^j+s p^(j−1)+O(p^(j−1−2η)). Its first displacement and bounded denominator are literal because p,q_i integral and r_i fixed. The corollary only applies if the weighted displacement satisfies the theorem's bound |s|≤C p^(θ_M−ε), and ε≤2η for the remainder. For e=2 the largest M is 0 and θ_M=2/(j+3), recovering the previous new square-owner cluster exclusion. For higher removed depths e, larger M can be used in this theorem. A genuine singleton of square depth two with arbitrary ordinary cofactor need not have such clustered factors; no generic owner exclusion or fixed-shift squarefree-infinitude theorem follows.


---

## Square-owner quadratic-cofactor digit improvement to 3/7

This specifically strengthens the actual square-depth case e=2, cofactor degree j=2, where the general Padé family has only M=0 and threshold 2/5.

## Theorem
Fix A≥2, signed integer c≠0, positive rational r, positive integer D, fixed C>0 and 0<ε<3/7. For all sufficiently large n, no actual square divisor B²|A^n+c with J=(A^n+c)/B² satisfies
|s|≤C B^(3/7−ε),      |J−r B²−s B|≤C B^(1−ε),
where s rational of denominator dividing D. Equivalently no such actual B in the owner-center window |B+s/(4r)−(A^n/r)^(1/4)|≤C B^(−ε) under the digit-size/denominator condition. The root completion uses classical Ridout and is generally ineffective. No assumption on primality of B or squarefreeness of J.

## Root completion and discriminant
On counterexamples B→∞, B≍P=(A^n/r)^(1/4). Put t=s/(4r), fixed bounded rational denominator. Since |t|≪B^(3/7−ε)=o(B^(1/2)), the binomial completion gives |B+t−P|≪B^(−ε)+t²/B=O(B^(−ε)) (because -1+6/7-2ε<−ε). Classical fixed-target Ridout after normalization by A^floor(n/4), or rational spacing, forces B+t=P exactly for large n, as proved in previous owner-window notes.

Choose fixed positive integer L clearing all coefficients of G_t(Z)=L[r(Z+t)^4+c] for allowed t. Put β=Lr>0, b=4β t³, d=β t⁴+Lc, both integers. Modulo B², G_t(B)=L(A^n+c) gives bB+d divisible by B². Write
h=(b B+d)/B²∈Z.
If t bounded along a subsequence, finite possibilities: t=0 gives d=Lc≠0, otherwise b≠0 and fixed bB+d has magnitude between0 and B² for large B. Thus assume |t|→∞. Since t=o(B), d/(bB)=O(t/B)→0, so h≈b/B≠0 and |h|≫1 (integer), and h=O(|t|³/B).

The signed discriminant
S=2hB−b = b+2d/B
is integer, has same sign as b for large B, and S²=b²+4h d. Moreover hd/b²=O(t/B)→0. The signed Taylor square root expansion gives
S=b+2h d/b−2h²d²/b³+O(|h|³|d|³/|b|⁵).
All estimates use absolute magnitudes for signed t,h,b. Compute first two corrections:
2h d/b = (h/2)t + O(|h|/|t|³) = (h/2)t + O(1/B),
2h²d²/b³ = γ h²/t + O(h²/|t|⁵) = γ h²/t + O(|t|/B²),
where γ=1/(32β)>0. The Taylor error is O(|h|³/|t|³)=O(|t|⁶/B³). Thus
S=b+(h/2)t−γ h²/t+O(1/B+|t|/B²+|t|⁶/B³).             (1)

The leading rational expression on the right has denominator O(|t|) uniformly: t has fixed denominator dividing an integer, h,b integers and γ fixed rational, while 1/t's denominator divides the absolute numerator of reduced t. Hence a nonzero difference from integer S is ≫1/|t|. Multiplying the error in (1) by |t| gives O(|t|/B+t²/B²+|t|⁷/B³)=o(1) under |t|≤C' B^(3/7−ε). Therefore equality is forced:
S=b+(h/2)t−γ h²/t.

Square this and compare to b²+4h d. Since b=4βt³ and γ=1/(32β), the cross term bht=4β h t⁴ matches the main part of 4h d; the term −2bγh²/t cancels h²t²/4. The remaining identity is
−γ h³+γ² h⁴/t²=4h Lc,
or since h≠0,
−γ h²+γ² h³/t²=4Lc.
Here h/t²=O(t/B)→0, so left magnitude ≍ h². Consequently h is bounded. Pass to a subsequence with fixed nonzero integer h. Taking |t|→∞ now forces −γ h²=4Lc, but then the exact equation would give γ² h³/t²=0, impossible. This final contradiction proves the theorem.

## True singleton geometry
For actual p²T=A^n+c with exactly two distinct ordinary companion primes T=q_1q_2, fix positive rational multipliers r_i and write q_i=r_i p+d_i. If max|d_i|≤C p^{1/2−η}, then
T=r_1r_2 p²+(r_1 d_2+r_2 d_1)p+d_1d_2,
with remaining error O(p^{1−2η}). The second digit has fixed bounded denominator (r_i fixed, all primes integral). If its magnitude ≤C p^{3/7−η'} for any fixed η'>0, theorem applies with ε below min(η',2η,3/7). Thus this balanced two-companion cluster profile is excluded even with displacement exponent 3/7, stronger than the preceding 2/5 theorem. This does not require generic singleton cofactors to exhibit such clustering and does not close Erdős #1102.
