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
$
 v\lambda(c^v)Q_m(b)=\sum_{d\mid v}dS_d(b)\pmod m.
$
Indeed the label for a factor coming from $d$ is multiplied by $(v/d)^{-1}\bmod m$ under the change of root. The possible prime $r$ is omitted on both sides. Inverting gives
$
 S_v(b)=\frac{Q_m(b)}{v}\sum_{d\mid v}\mu(v/d)d\lambda(c^d)\pmod m .
$
The seeds supported on $c^2-1$ are valid for every $c^d$. If $r\nmid c(c^2-1)$ and each prime divisor of $v$ is $1\bmod\operatorname{ord}_r(c)$, then $\lambda(c^d)=\lambda(c)$ for every $d\mid v$, since $c^{r^{u-1}}$ is the corresponding Teichmüller lift modulo $m$. Thus $S_v(b)=\lambda(c)Q_m(b)\varphi(v)/v$, and $\lambda(c)$ is a unit. For $b\ne\pm1$ and $u>w_b+v_r(\varphi(v))$, at least one $q$ on this layer satisfies
$
 v_r(\operatorname{ord}_q b)\ \ge\ u-w_b-v_r(\varphi(v)).
$
For each fixed $v$ all of these $q\ne r$ are primitive for sufficiently large $u$: an imprimitive one would divide $v$ and nevertheless be $1\bmod m$.


## A separate quartic identity for next dyadic color

Let A≥2 be an even integer, m=r^u as above, C=Φ_(2m)(A²), and r∤A²+1. In Z[i] set Z=(A^m+i^m)/(A^R+i^R)=i^(m−R)Φ_(2m)(A/i), with Norm C. Every q|C has ord_q(A)=4m, so q splits in Q(i); exactly one prime π_q above it divides Z, with exponent e_q. It is selected by i≡(−1)^((m+1)/2) A^m mod q. Numerator and its conjugate cannot both vanish at odd q, and the denominator is nonzero at q by exact order. Z≡±1 mod (1+i)^3 and therefore needs only a primary twist ±1: powers A^j with j≥3 vanish modulo (1+i)^3, and if R=1 and A≡2 mod 4 the denominator A+i≡−i still gives ±1 since m−R is even.

For any rational seed prime ℓ|A²+1, let λ_ℓ be the Gaussian prime above ℓ selected by i≡−A mod ℓ. Then
∏_{q|C}(ℓ/π_q)_4^{e_q}=(r/λ_ℓ)_4.
Indeed quartic reciprocity for rational ℓ≡1 mod4 gives the symbol of the primary twist of Z modulo ℓ. The input A/i to Φ_(2m) reduces to +1 at the other prime and −1 at λ_ℓ, giving values 1 and r. The common rational ±1 unit (including i^(m−R)) contributes trivial product in the split denominator. Thus if p^2 is an isolated actual repeated factor and all other q have trivial quartic symbols, (ℓ/p)=(r/λ_ℓ)_4. A nonreal RHS excludes even the scenario in which the other q have merely real symbols; that weaker parity exclusion also follows rational Jacobi. A real RHS pins an actual quadratic residue class of p that ordinary quadratic product formulas erase at e=2. No reason is known why all other factor symbols should be tame in generic rows.

There is also a formula for an odd prime ℓ dividing A²−1. In this case Z modulo ℓ is 1 when r≡1 mod 4, and ±i when r≡3 mod 4: reduce A to ±1 in the ratio defining Z. The symbol (i/ℓ)₄ is (2/ℓ), by the degree-one or degree-two Euler criterion according as ℓ splits or is inert. Apply rational quartic reciprocity to the primary rational integer ℓ*=(-1)^((ℓ−1)/2)ℓ. Replacing ℓ* by ℓ gives the extra factor (−1/Z)₄ if ℓ≡3 mod 4. The latter is (-1)^((C−1)/4), because each q is 1 mod 4. Thus the valuation-weighted quartic product for ℓ is (2/ℓ)^{[r≡3 mod 4]} times −1 exactly when ℓ≡3 mod 4, A≡2 mod 4, and u=1; there is no sign correction otherwise. Here the exponent in the first factor is the indicator of the displayed congruence.

In addition to the contaminated checks, independent bounded computations checked 54 unramified odd-order identities and 23 quartic identities using complete factorizations. These are checks on the formulas, not a squarefreeness census.
