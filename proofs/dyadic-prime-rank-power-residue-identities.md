# Power-residue identities for primitive factors of shifted powers

This note establishes exact identities at odd prime-power and composite ranks, and a separate quartic identity. They constrain actual primitive factors but do not control generic repeated factors or settle Erdős #1102. The research and proof drafting were AI-assisted.

## Odd prime-power symbols, both signs

Let r be an odd prime, m=r^u, R=m/r, and A≥2 an integer. Set c=σA where σ=+1 for plus, σ=−1 for minus, Y=c^R, C=Φ_(2m)(c). Thus C=Φ_(2m)(A) in plus and Φ_m(A) in minus. Write C_prim=C if r∤c+1; otherwise C_prim=C/r (the sole imprimitive prime r has exponent one by LTE). For each q|C_prim, −c has exact order m mod q, q splits completely in Q(ζ_m), and exactly one prime above q divides c+ζ_m, namely ζ_m≡−c. Define L_q(b) modulo m by b^((q−1)/m)=(−c)^{L_q(b)} mod q. Write Q_m(b)=(b^φ(m)−1)/m mod m, the rational r-adic Fermat quotient, for rational b prime to r. Let b have support among primes dividing A²−1, excluding r. Such b is coprime to C_prim.

Then the exact weighted sum Σ_{q|C_prim} e_q L_q(b) modulo m equals:

* If r∤c+1: [(Y−1)/(2(Y+1))] Q_m(b).
* If r|c+1 and r≥5: zero.
* If r=3 and r|c+1: R h Q_m(b), h=(c+1)/r.

Using c=−A transforms the unramified minus coefficient into (X+1)/(2(X−1)) for X=A^R, and its discrete-log base into A. The minus primitive condition here refers to A; for A=2 the exact order is m for 2 itself. For A=2 and r≥5 neither sign is contaminated: for b=3 the exact weighted minus/plus ratio is [(X+1)/(X−1)]² in Z/m.

### Unit case: full prime-power primary twist from Coleman

Use arithmetic local reciprocity, so Hilbert (a,b)_m is the action of rec(b) on an mth root of a. The source is [Coleman's explicit reciprocity law](https://numdam.org/item/10.24033/bsmf.1946.pdf). Write ζ=ζ_m, T=ζ−1. For rational r-unit b the second input to [Coleman's explicit formula, Benois survey, Theorem 3, p.11](https://www.math.u-bordeaux.fr/~dbenoua/Documents/vostokov-volume.pdf) is the constant b; thus its logarithmic derivative vanishes and ℓ_cyc(b)=(1−1/r)log_r b is constant. Compare lifts a(T)=c+1+T with a(T)=1+T for ζ. The relative coefficient is the ratio of annular residues of dlog(a(T))/((1+T)^m−1). Expand partial fractions at each T=ξ−1 (ξ^m=1) as 1/(T−(ξ−1)) in negative powers of T; the extra pole T=−(c+1) is a unit and expands in nonnegative powers. This is the residue in the r-adically completed Laurent ring, NOT the single ordinary residue at 0. The numerator residue sum is (1/m)Σ ξ/(c+ξ)=1/(c^m+1); the reference ζ sum is 1. Since c^m≡Y mod m, twist by ζ^(−1/(Y+1)) to kill the local symbol with every rational b. Global Hilbert reciprocity then gives (b/α')_m=(α'/b)_m for that twist α'. At ℓ|c±1, α' reduces to ±ζ^d(1±ζ); conjugation implies (1±ζ/ℓ)_m=(ζ/ℓ)_m^(1/2), with no appeal to a further supplement, and (ζ/ℓ)_m=ζ^{Q_m(ℓ)} by multiplying the residue-degree factors (if f=ord_mℓ, g=φ(m)/f, then g(ℓ^f−1)/m≡(ℓ^φ(m)−1)/m mod m). Thus the coefficient is d+1/2. This derivation works with no non-Wieferich assumption on r. The ordinary local Artin image of rational b acts on ζ_(m²) by b^(−φ(m)), giving the sign for the ζ reference, but the primary-twist comparison is independent of sign conventions.

### Contaminated case: explicit Laurent coefficient and arithmetic

Let h=(c+1)/r, t=Y+1, P(T)=Φ_m(1+T), and V(T)=−1+h(P(T)−r)/T. This is a polynomial unit series with value β=(c+ζ)/(1−ζ) at T=ζ−1, having norm C/r. In particular V(0)=−1+h m(r−1)/2≡−1 mod r. Coleman's coefficient relative to ζ is κ=(1/m)Σ_{ξ^m=1} ξ V'(ξ−1)/V(ξ−1); no extra pole inside unit disc because V is a power series unit. Reduction at ℓ|c±1 gives either −1 or (1+ζ)/(1−ζ), with trivial symbol by the two half-supplements. Thus global reciprocity of the twist ζ^(−κ)β yields weighted sum −κ Q_m(b).

For verification of κ, put D(t)=d log[Φ_(2r)(−1+t)]/dt = d log[((−1+t)^r+1)/t]/dt, and b2/m=R(r−1)(2r−1)/12−(r−1)/4. The residue decomposes as
κ = h R c^(R−1) [D(t)+(r−1)/2]/t
    + [ (r−1)/2 − Y D(t)]/r
    + h(r−1)(R−1)/4
    + h(b2/m)/(−1+h m(r−1)/2).
The first two terms come from ξ primitive of order m: P' at ξ−1 is m/[ξ(ξ^R−1)], group by η=ξ^R first, and sum 1/(c+ξ), or split ξ/((ξ−1)(c+ξ)) into partial fractions. The third comes from nontrivial ξ with ξ^R=1, using Σ 1/(ξ−1)=−(R−1)/2. The last is ξ=1, from V'(0)=h P''(0)/2.

For r≥5, D(t)=−(r−1)/2+γ t+error, γ=(r−1)(r−5)/12. The error has valuation at least min(2v_r(t),(r−2)v_r(t)−1): divide Φ_(2r)(−1+t) by r, then its only nonintegral coefficient is t^(r−1)/r. Here v_r(t)≥u, t≡m h mod r^(u+1), and c^(R−1)≡1 mod r. Terms 1–4 respectively reduce modulo m to
h R γ, h R(r²−1)/12, h(r−1)(R−1)/4, −h R(r−1)(2r−1)/12+h(r−1)/4.
They cancel to zero.

For r=3, put F=1−t+t²/3, so D(t)=−1+t(t−1)/(3F). For u≥2, the first two terms reduce modulo 3R to −h R c^(R−1)/3 and 2t/9. The last two reduce to −hR/3; their denominator correction is divisible by m because (5R−3)/6 is 3-integral. Thus κ≡[2t−3hR(c^(R−1)+1)]/9. Writing a=3h, c=−(1−a), binomial expansion through a³ modulo 3^(u+2) cancels the first two powers; division by 9 leaves R(R−1)(R−2)h³≡−Rh mod m. At u=1, V=h(2+ξ)−1 on the roots and the residue is h³/[(2h−1)^3+h³]≡−h mod3 (the h=0 case has zero derivative). This handles the possibly nonintegral individual terms. Independent finite checks compared both sides in 68 factored contaminated cases, including u=1,2,3 for r=3, and u=2 for r=5.

### Consequence on actual rays

When r does not divide c(c²−1), Y is a Teichmüller lift modulo r^u, the coefficient (Y−1)/(2(Y+1)) is a unit, and Q_m(b)≡(r−1)log_r(b)/r mod m. Thus every layer gives compatible truncations of one fixed r-adic constant. If w_b=v_r(b^(r−1)−1)−1 and u>w_b, some primitive q has v_r(L_q(b))≤w_b and so v_r(ord_q b)≥v_r(q−1)−w_b≥u−w_b. This applies even if r is Wieferich for the independent b, which mod-r reciprocity could not see. If the only repeated prime is actual p^2 and all other r-symbols are divisible by r^(w_b+1), then v_r(L_p)=w_b (since 2 is invertible), pinning this depth at that square. This is conditional isolation, not a count of where the other factors are tame.


## Composite odd ranks

The prime-power law also gives an exact formula at composite ranks. Keep $m=r^u$ and write $z=-c$. For odd $v$ prime to $r$, define $S_v(b)$ by summing the valuation-weighted $m$-th power symbols over all primes $q\ne r$ of $\Phi_{mv}(z)$, labeling the symbols by the root $z^v\bmod q$ of order $m$. Include primes dividing $v$ if they occur: their order is $mv/q^a$ for an exponent $a\le v_q(v)$, so $z^v$ still has order $m$. Let $\lambda(c)$ denote the coefficient of $Q_m(b)$ in the three cases of the theorem.

Since $\Phi_m(z^v)=\prod_{d\mid v}\Phi_{md}(z)$, the prime-power law applied to $c^v$ yields
$$
 v\lambda(c^v)Q_m(b)=\sum_{d\mid v}dS_d(b)\pmod m.
$$
Indeed the label for a factor coming from $d$ is multiplied by $(v/d)^{-1}\bmod m$ under the change of root. The possible prime $r$ is omitted on both sides. Inverting gives
$$
 S_v(b)=\frac{Q_m(b)}{v}\sum_{d\mid v}\mu(v/d)d\lambda(c^d)\pmod m .
$$
The seeds supported on $c^2-1$ are valid for every $c^d$. If $r\nmid c(c^2-1)$ and each prime divisor of $v$ is $1\bmod\operatorname{ord}_r(c)$, then $\lambda(c^d)=\lambda(c)$ for every $d\mid v$, since $c^{r^{u-1}}$ is the corresponding Teichmüller lift modulo $m$. Thus $S_v(b)=\lambda(c)Q_m(b)\varphi(v)/v$, and $\lambda(c)$ is a unit. For $b\ne\pm1$ and $u>w_b+v_r(\varphi(v))$, at least one $q$ on this layer satisfies
$$
 v_r(\operatorname{ord}_q b)\ \ge\ u-w_b-v_r(\varphi(v)).
$$
For each fixed $v$ all of these $q\ne r$ are primitive for sufficiently large $u$: an imprimitive one would divide $v$ and nevertheless be $1\bmod m$.


## A separate quartic identity for next dyadic color

Let A≥2 be an even integer, m=r^u as above, C=Φ_(2m)(A²), and r∤A²+1. In Z[i] set Z=(A^m+i^m)/(A^R+i^R)=i^(m−R)Φ_(2m)(A/i), with Norm C. Every q|C has ord_q(A)=4m, so q splits in Q(i); exactly one prime π_q above it divides Z, with exponent e_q. It is selected by i≡(−1)^((m+1)/2) A^m mod q. Numerator and its conjugate cannot both vanish at odd q, and the denominator is nonzero at q by exact order. Z≡±1 mod (1+i)^3 and therefore needs only a primary twist ±1: powers A^j with j≥3 vanish modulo (1+i)^3, and if R=1 and A≡2 mod 4 the denominator A+i≡−i still gives ±1 since m−R is even.

For any rational seed prime ℓ|A²+1, let λ_ℓ be the Gaussian prime above ℓ selected by i≡−A mod ℓ. Then
∏_{q|C}(ℓ/π_q)_4^{e_q}=(r/λ_ℓ)_4.
Indeed quartic reciprocity for rational ℓ≡1 mod4 gives the symbol of the primary twist of Z modulo ℓ. The input A/i to Φ_(2m) reduces to +1 at the other prime and −1 at λ_ℓ, giving values 1 and r. The common rational ±1 unit (including i^(m−R)) contributes trivial product in the split denominator. Thus if p^2 is an isolated actual repeated factor and all other q have trivial quartic symbols, (ℓ/p)=(r/λ_ℓ)_4. A nonreal RHS excludes even the scenario in which the other q have merely real symbols; that weaker parity exclusion also follows rational Jacobi. A real RHS pins an actual quadratic residue class of p that ordinary quadratic product formulas erase at e=2. No reason is known why all other factor symbols should be tame in generic rows.

There is also a formula for an odd prime ℓ dividing A²−1. In this case Z modulo ℓ is 1 when r≡1 mod 4, and ±i when r≡3 mod 4: reduce A to ±1 in the ratio defining Z. The symbol (i/ℓ)₄ is (2/ℓ), by the degree-one or degree-two Euler criterion according as ℓ splits or is inert. Apply rational quartic reciprocity to the primary rational integer ℓ*=(-1)^((ℓ−1)/2)ℓ. Replacing ℓ* by ℓ gives the extra factor (−1/Z)₄ if ℓ≡3 mod 4. The latter is (-1)^((C−1)/4), because each q is 1 mod 4. Thus the valuation-weighted quartic product for ℓ is (2/ℓ)^{[r≡3 mod 4]} times −1 exactly when ℓ≡3 mod 4, A≡2 mod 4, and u=1; there is no sign correction otherwise. Here the exponent in the first factor is the indicator of the displayed congruence.

In addition to the contaminated checks, independent bounded computations checked 54 unramified odd-order identities and 23 quartic identities using complete factorizations. These are checks on the formulas, not a squarefreeness census.

## Higher even-order identities

### Setup and factor selection

Let M=2^k, k≥2, N=M/2, K=Q(ζ_M), m=r^u an odd prime power, A≥2 even, B=v₂(A), and v odd coprime to r. For each d|v put G_d=Φ_(2md)(A/ζ_M). Its rational norm is Φ_(Mmd)(A)=Φ_(2md)(A^N). Indeed, multiplying primitive 2md roots by the primitive M roots makes exactly all primitive Mmd roots: their odd components give primitive md roots, and their 2-component is −ζ_M^j=ζ_M^(j+M/2), odd because k≥2. The product of leading ζ factors is one.

Every odd q dividing this norm has ord_q(A)=M·(md)_{q′} (cyclotomic reduction modulo q when q|md, and usual exact order otherwise), hence q splits in K. Decompose A mod q into its exact M-primary component a_M and its odd component. Exactly one prime of K over q divides G_d: ζ_M reduces to −a_M, the unique choice making A/ζ_M have 2-primary component −1. Its valuation equals the rational norm valuation. This holds even for imprimitive q; the large m/clean case simply removes them.

For local reciprocity at 2, cyclotomic substitution gives Φ_(2md)(x)=Φ_(2rd)(x^(r^(u−1))), so v₂(G_d−1)≥B r^(u−1). If this is at least k+2, log(G_d)/M has v₂≥2, and convergent log/exp prove G_d is an Mth power at each place above 2. Thus tame symbols and global Hilbert reciprocity give (b/G_d)_M=(G_d/b)_M for any odd rational b coprime to all relevant norms; no primary twist here.

### Current seed and arbitrary seed vanishing

For ℓ|A^N+1, ℓ≠r, A has order M mod ℓ, ℓ splits, and ζ_M reduces to A^j (j odd), so x=A/ζ_M has order dividing N. If every prime factor of v is 1 modulo N, then for all d|v, x^d=x modulo every prime over ℓ. The exact product Π_(a|d)G_a=Φ_(2m)((A/ζ_M)^d) thus has a constant reciprocal symbol across these d. Coprimality holds because x has 2-power order and Φ_(2m)(x)≠0 in characteristic ℓ≠r, including x=−1 where the value is r. Möbius inversion yields (ℓ/G_v)_M=1 for v>1. If exactly one actual p has e=2 and all other factor symbols are trivial, its selected symbol squares to 1, so ℓ is an (M/2)th power mod p. At v=1 the parity of the reciprocal RHS is Legendre(r/ℓ): the embedding label weights j^(−1) are all odd, so modulo 2 they drop out; the unweighted product over x in μ_N of Φ_(2m)(x) is r (the x=−1 value; numerator and denominator over all other x permute). A non-square RHS requires an odd-valuation ordinary factor with odd symbol and hence excludes only when those factors cannot contribute.

More generally any fixed seed menu b (odd, coprime to norms) works via choosing every prime factor of v congruent to 1 modulo M and modulo ord_ℓ(A) for each ℓ|b not dividing A. Then x^d=x at all primes above ℓ, even without splitting (or x=0 if ℓ|A), and the same Möbius argument applies. This supplies fixed independent bases in the higher power residue subgroup of p under the tame-other-factor condition.

### Exact earlier-seed formula without a CRT condition

For any odd prime ℓ|A±1 and ℓ coprime to the norms, the product Π_(a|d)G_a mod ℓ is the Galois conjugate by σ_d of Φ_(2m)(±ζ_M^(−1)). Rational denominator covariance makes its residue symbol equal J^d, where J is the d=1 value. The ratio at d=1 is (1±ζ_M^(−m))/(1±ζ_M^(−R)), R=m/r; this holds since ζ powers involved all have order M≥4, so there is no zero denominator. The plus or minus symbol of 1±ζ satisfies χ²=(ζ/ℓ)_M by conjugation; the rational sign −1 has trivial symbol at ℓ since Q_M(ℓ)=(ℓ^φ(M)−1)/M is even by LTE. Raising χ to the even exponent R−m therefore gives J=(ζ/ℓ)_M^((R−m)/2). Also (ζ/ℓ)_M=ζ^{Q_M(ℓ)} by multiplying residue-degree factors. Möbius inversion proves
(ℓ/G_v)_M = ζ_M^[Q_M(ℓ)·R(1−r)φ(v)/2].
For an isolated e=2 witness with all others trivial, this pins the selected symbol exponent modulo M/2; generally it is not zero. If k exceeds the fixed 2-valuation of the displayed exponent by at least one, the corresponding 2-part of ord_p(ℓ) is determined relative to v₂(p−1), rather than forced to be small.

### Why the tested routes do not give an unconditional exclusion

Ordinary exact-once factors can contribute every parity appearing on the right. The current-seed non-square RHS is exactly the quadratic reciprocity parity r/ℓ, not evidence a square is impossible unless the ordinary factors are known tame. The higher-order vanishing gives a residue restriction on p only after imposing the same tameness. In the present unconditional CRT constructions v>1 has v≥M/2+1 (arbitrary seed branch even v≥M+1), and a primitive p is ≥Mmv+1. Hence M≤√(2p/m), and the order D=(p−1)/(M/2) of the allowable higher-power subgroup is ≫√(pm). Having any fixed seed menu inside a group of at most this order does not contradict the S-unit bound (which could help only if the ACTUAL generated subgroup has order much smaller, on a polylog scale), nor the elementary size inequality p≤b^D. Earlier seeds avoid large v but have generally nonzero prescribed symbols, not a corresponding vanishing family of large fixed order. No unconditional isolated-square exclusion for actual primitive Wieferich witnesses was established.

### Collective 2-adic vanishing budget for the current seed

The condition for all primes of v to be 1 modulo N is sufficient but not necessary for the proof. Let s0=v₂(r−1) and a(v)=Σ_{l prime|v}v₂(l−1), v>1. Then the M-symbol exponent for a current seed prime ℓ is divisible by 2^min(k,a(v)+s0+1), without further congruence conditions on v.

Proof: index primes above ℓ by ζ_M→A^j, j odd modulo M. Let t=j−1 and x=A^(1−j), and write L_j=ind_A(Φ_(2m)(x)^((ℓ−1)/M)) mod M. For the product through divisors of d, x^d has new label 1+d(j−1), and the Gaussian/cyclotomic symbol over that prime is evaluated using the old ζ→A^j. On relabeling, its exponent is Σ_j L_j d/(d+j−1). Thus after Möbius the weight at t is
W_v(t)=Σ_(d|v) μ(v/d) d/(d+t)=Σ_(h≥1) (−t)^h v^(−h) Π_(l|v)(1−l^h) mod M.
Each coefficient contains 2^a(v) and the series converges because t even. Group labels t by t mod 2^(s0+1) (singleton classes if modulus exceeds M). For any such class excluding t=N (x=−1), the numerator and denominator of Φ_(2m)(x)=(1+x^m)/(1+x^R) have equal products: m=rR, and r multiplication fixes every exponent class modulo 2^s0 of x=A^(−t), with the factor 2 in t. Hence Σ L_j=0 mod M within each class excluding that exceptional label. Differences W_v(t)-W_v(t0) within a class contain 2^(a(v)+s0+1). At t=N, d/(d+N)≡1−N mod M independent of d, so W_v(N)=0 for v>1; no restriction on r's own symbol needed. This proves the collective budget.

For an isolated e=2 witness with other M-symbols trivial, each current ℓ must be a K'=2^min(k−1,a(v)+s0)-th power modulo p. This conditional conclusion still only places it in an allowable subgroup of size ≥√(2(p−1)) in EVERY budget regime: K'≤M/2 and K'≤2^(a+s0)≤(r−1)Π(l−1)<rv; since p−1≥Mmv, K'^2 < M rv/2 ≤(p−1)/2. Thus neither the full collective vanishing nor partial depth by itself gives a size contradiction using the established small-subgroup S-unit theorem. There is no unconditional control forcing ordinary exact-once factors to have tame symbols.
