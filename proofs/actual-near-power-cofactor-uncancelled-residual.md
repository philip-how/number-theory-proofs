# Actual near-power cofactors must have large uncancelled residuals

2 January 2027. New higher-power top-coefficient noncoincidence and a direct depth-two application. The conclusions are necessary restrictions on actual fixed-shift rows, not unrestricted square-owner exclusion.

## 1. Setting and statements

For r≥3, retain fixed integers A≥2 and c≠0 coprime to A, actual A^n+c=z^r M>0, z>1, and j∈{0,…,r−1} with r|n+j. Write X=A^((n+j)/r), D=A^j M, N=−A^j c; thus X^r−D z^r=N, gcd(X,z)=1, and θ=D^(1/r)>0 has degree r for large n by the previous pure-norm proof. For r=2 use the published dyadic shift setting A=2, fixed odd c≠0, j=n mod2. In that case retain the already classified negative-square half-index exception; outside it the following applies. Positive odd c has no such exception.

For a primitive positive rational approximant u/v to θ, write B=Dv^r−u^r≠0, b=|B|≤u^r/2, G=gcd(b,u^r), E=b/G. The exact actual ratio (u,v)=(X,z) is always exempted. In the integer-center case v=1 it cannot occur since z>1.

**Integer-center theorem.** Fix 0<δ≤1/r, 0≤β<r and write σ=1−β/r. For actual integer centers D=u^r+B, u≥A^(δ n), 0<b≤u^β, the uncancelled residual satisfies

    log E / log u ≥ min{σ, rδ(r−1)σ²}−o(1).            (1)

Precisely, for every positive fixed η smaller than the displayed minimum the profile E≤u^η is impossible at all sufficiently large n. In particular at depth two (positive odd c) this is min{1−β/2,2δ(1−β/2)²}. This extends structured b|u^r exclusion to large residuals of any power size β<r, without requiring b bounded or a perfect power. For nearest-square centers with b=O(u), the theorem forces E≥u^(δ/2−o(1)) (apply with β=1+ε then let ε decrease). It does NOT claim a generic residual must have small E.

**Effective subexponential variant.** For integer centers, write L=log(u/G^(1/r)), M_0=log X. There is effective C=C_{A,c,r}>0 so that for all sufficiently large n the simultaneous conditions

    L≥C sqrt(M_0),   log E≤L²/(16 M_0)                   (2)

are impossible, outside the same old r=2 exception. Thus b|u^r is excluded already if u/b^(1/r)≥exp(C sqrt(log X)). These conditions need not hold at generic centers.

**Rational theorem.** Fix 0<λ_0≤1, 0≤ε<1, ν≥0. For r≥3 require ν<(r−2)(1−ε)/(2r); for r=2 require ν<(1−ε)/2. On actual D≥A^(λ_0 n), primitive 2≤u≤X, v≤D^ν, 0<b≤D^ε, every fixed

    0<η<min{ (1−ε)/r,
             λ_0(1−ε)[(r−1)(1−ε)/r−ν] }              (3)

excludes E≤D^η, outside the exact ratio and r=2 old negative exception. Early u≤X is explicit; as before v<z guarantees it for large D. In particular for r≥3 the whole no-separating-prime case (B/G bounded) is excluded for b≤D^ε with the given ν, regardless of λ_0>0.

## 2. Top coefficient and noncoincidence

For integer k≥1 put α=X−zθ, λ=u−vθ, γ=αλ^−k. Write

    Q=∏_{l|b} l^floor(k v_l(b)−(k−1)(r−1) min(v_l(u),v_l(b)/r)).
    Q≤b^k/G^((k−1)(r−1)/r).

The denominator proof in the previous higher-power local normalization applies also for r=2: all coefficients of Qγ in the power basis are integers. Its top coefficient obeys

    |Qγ_(r−1)| ≤ H^k Q v^(r−1)
        [ X/u^(k+r−1)+u^((r−1)(k−1))/(X^(r−1)b^k) ],   (4)

by the same embedding and Fourier estimate, with fixed effective H>1. When r=2 this is the ordinary difference of the two embeddings divided by 2θ. The estimate is valid at every integer k, not just a chosen balanced k.

For r=2 the top coefficient is NONZERO outside the already classified exact and negative inherited branches: if γ is rational, then α=sλ^k and the old exact rational Pell orbit elimination applies (including the arbitrary-k version). In particular positive c, primitive u,v and odd k≥3 are excluded by the published trace argument; k=1 forces exact ratio; even k force negative square inherited limbs. This argument does not depend on a bound for k. Thus when r=2 the inequality 1≤|Qγ_1| holds for every k outside the exceptions.

For r≥3 the previous local normalization proves the same nonvanishing at all k if some prime l|b satisfies

    v_l(b)−r v_l(u)>2v_l(r)+v_l(N).                     (5)

In the remaining case E≤r²|N| directly. We now introduce an alternative nonvanishing argument that applies even without any such local prime, and gives an effective growing-k version.

Write T=vθ/u, q=Dv^r/u^r=1+B/u^r (q≠1), Z=zu/v. Then

    γ=u^−k(X−Z T)(1−T)^−k

in the r-dimensional algebra Q[T]/(T^r−q) (a field for the actual D). Let A_k(q) and B_k(q) be the coefficients of T^(r−1) in (1−T)^−k and T(1−T)^−k respectively. They are rational functions of q, since

    (1−T)^−k=(1+T+…+T^(r−1))^k/(1−q)^k.

The numerator polynomials after reduction modulo T^r=q have integer coefficients, coefficient absolute sum ≤r^k, and degree ≤k (including T multiplication for B_k). At q=0 one obtains, by nilpotent formal expansion,

    A_k(0)=binom(k+r−2,r−1),
    B_k(0)=binom(k+r−3,r−2),
    B_k(0)/A_k(0)=(r−1)/(k+r−2).

These ratios are distinct for every two distinct positive integers k,l. Therefore the cross determinant A_k B_l−A_l B_k is a nonzero rational function. Its numerator after clearing (1−q)^(k+l) is a nonzero integer polynomial of degree ≤k+l and coefficient absolute sum≤2r^(k+l). After substituting q=1+e, shifted coefficient absolute sum≤2(2r)^(k+l). Factoring its lowest nonzero power of e gives a polynomial whose constant term has magnitude≥1. For

    0<|q−1|<1/[4(2r)^(k+l)]                             (6)

the remaining tail has absolute magnitude<1/2, so the determinant cannot vanish. If two distinct k,l both had zero top coefficient of γ, one would have X A_k−Z B_k=X A_l−Z B_l=0 with X,Z nonzero, forcing the forbidden determinant zero. Consequently at most one of any finite menu of k has zero top coefficient when q is sufficiently near 1, and (6) quantifies this even for growing k. For k=1 specifically, A_1=B_1=1/(1−q). Thus its top coefficient vanishes only when X=Z, forcing the exact primitive ratio. The basis rescaling T=vθ/u never affects the vanishing statement.

## 3. Integer polynomial-height theorem

Put g=log G/log u, d=log E/log u, s=1−g/r, ρ=log X/log u. Under β<r we have 0≤g≤β, s≥σ>0, and actual 1≤ρ≤ρ_max+o(1), ρ_max=1/(rδ). From the denominator bound in (4), its right side tends to zero with uniform strict margin wherever

    (k−1)s < ρ < (k+r−1)s−k d.                          (7)

The lower condition comes from exact use of Q/b^k: no substitution of an upper cap into a negative exponent. The upper uses Q itself. For r=2, or r≥3 with (5), the top coefficient is nonzero for every k (outside stated exceptions). If d≤η<min(σ,(r−1)σ²/ρ_max), divide (7) by s and write μ=η/σ<1; it suffices that

    k−1<ρ/s<k+r−1−kμ.

Consecutive intervals overlap while kμ<r−1; choose K=ceil((r−1)/μ). The first lower endpoint is 0, last upper endpoint K(1−μ)+r−1≥(r−1)/μ>ρ_max/σ. Finitely many strict intervals cover the full compact limiting range. This forces |Qγ_(r−1)|<1, contradiction.

For r≥3 without (5), E≤r²|N| and d=O(1/log u) tends to zero. In the compact limiting range, (7) becomes k−1<ρ/s<k+r−1. These intervals have width r and consecutive starting points spaced by 1. Every y in the compact range y=ρ/s≥1 is covered either by k=1 (whose coefficient is nonzero outside exact ratio) or by two distinct positive k, both strictly: for y≥r take the two neighboring integers below/at y if y is integral, and floor(y), ceil(y) if not. With r≥3 both lower and upper margins are strict. The menu is bounded since s≥σ. The sets where k=1 satisfies its inequalities or two distinct k satisfy their inequalities form an open cover of the compact domain with a positive uniform margin. The actual d=o(1) perturbation preserves it. Because q−1=B/u^r→0 exponentially, noncoincidence (6) ensures at least one of the two chosen top coefficients is nonzero. Contradiction again. This proves (1).

In fact this removes the entire bounded-E branch for every fixed β<r, not merely β<1. Another direct consequence: k=1 has nonzero top coefficient outside exact ratio for every r, and Q=b. With b≤u^β, (4) then contradicts whenever ρ_max<r−β. Hence for integer profiles at high center exponent δ, the previous unconditional full residual window β<min(1,r(r−1)δ) can additionally be replaced by β<r−1/(rδ) where that is larger. This follows without any local splitting hypothesis.

## 4. Effective subexponential theorem

Keep v=1 and now use L=log(u/G^(1/r)), M_0=log X, e_0=log E. Since 1≤G≤b≤u^r/2, L>0. Also X>u for large n (actual z>1 and D≥u^r/2) so L≤log u<M_0. The two terms in (4), after the denominator bound, are at most

    H^k exp(M_0−(k+r−1)L+k e_0),
    H^k exp((r−1)[(k−1)L−M_0]).

Let M_0/L=m+f with m≥1 integer and 0≤f<1. Then for any k chosen from m−1,m,m+1 positive we have k≤2M_0/L. Under e_0≤L²/(16M_0), k e_0≤L/8.

For r=2 choose k=m if f≤1/2 and k=m+1 otherwise. The first exponent excluding k log H is ≤−3L/8, and the second ≤−L/2. Its nonzero top coefficient gives contradiction once L≥C sqrt(M_0) for C sufficiently large, because k log H≤2M_0 log H/L≤L/8 and L→∞.

For r≥3 use k=m, giving first exponent ≤−7L/8 and second ≤−L. If m=1 this coefficient cannot vanish. If m≥2, choose a second k: m−1 for f≤1/2, m+1 otherwise. For that k the first exponent is ≤−3L/8 and the second ≤−L/2. Again the exponential bounds in (4) tend to zero uniformly under L≥C sqrt(M_0). At most one of the two top coefficients can vanish: indeed

    log|q−1|=log(b/u^r)=−rL+e_0≤−(r−1/16)L,

while the two exponents k,l sum ≤4 M_0/L. Increasing fixed C ensures (r−1/16)L>log4+4(M_0/L)log(2r), hence (6). Therefore a nonzero coefficient has |Qγ_(r−1)|<1, contradiction. This proves (2), with no dependence on the existence of a local separating prime.

## 5. Rational quotient window

Put x=log_D v∈[0,ν], t=log_D b∈[0,ε], g=log_D G, d=log_D E=t−g, a=1/r+x, s=a−g/r. Uniformly log_D u=a+o(1) because b≤D^ε, ε<1. Put R=log_D X≤R_max+o(1) where R_max=1/(rλ_0); early condition gives R≥a+o(1). Let y=R−x, so y≥1/r+o(1). The strict inequalities making (4) tend to zero are

    (k−1)s < y < k s+T−k d,
    T=(r−1)s−r x.                                      (8)

Again actual g,d are used in the exponents of Q and Q/b^k. We have s≥s_min=(1−ε)/r and T≥T_min=(r−1)(1−ε)/r−ν>0 under the stated ν assumptions. The upper endpoints increase at positive slope when d≤η<s_min, and consecutive intervals overlap if kη<T. For fixed s,T choose K=ceil(T/η). Then intervals with d replaced by its upper bound η cover from first lower endpoint 0 through last upper endpoint K(s−η)+T≥T s/η≥T_min s_min/η>R_max by (3). Since K is uniformly bounded, compactness gives a uniform strict margin. This proves rational exclusion whenever the top coefficient is nonzero at every k, i.e. r=2 outside the old branches, or r≥3 with (5).

For r≥3 without (5), d=o(1). In the compact limiting domain g=t, so (8) has step s=(1−t)/r+x and width W=r s−r x=1−t. The hypothesis ν<(r−2)(1−ε)/(2r) gives W>2s uniformly. With starts at (k−1)s for positive k, every y≥1/r is covered either by k=1 if y<W or strictly by two distinct positive k if y≥W: for y/s integral choose the preceding two starts, otherwise choose the immediately preceding start and its predecessor. Their distances from y are positive and ≤2s<W. Again a finite menu and compactness provide uniform strict margins, preserved at the actual d=o(1). Because q−1=B/u^r tends to zero, (6) prevents both top coefficients from vanishing; k=1 is nonzero outside exact ratio. Thus (4) contradicts integrality and proves (3).

As in earlier rational approximation theorems, no existence of an approximant within these residual bounds is claimed. The exact ratio is excluded by v<z, or by an exponential lower bound on actual z relative to the denominator cap. For r=2 with negative odd c the inherited square-shift exceptions are identical to the already classified ones, with no new branch.

## Scope

The quotient bounds concern actual fixed-shift cofactor residuals and are particularly informative when residual primes are mostly already supported to high depth in their power center, including genuine depth-two owners. They do not assert that all residuals have this property and do not solve arbitrary owner exclusion or squarefree infinitude.
