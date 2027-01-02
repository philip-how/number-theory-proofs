# Local-global higher-power norm obstruction at all integer normalization powers

2 January 2027. Direct actual owner theorem refining the published pure-norm obstruction for higher-power cofactors. Retains both signs of the fixed shift and of the moving residual. Also gives a rational approximation extension. This cannot establish generic square-owner exclusion.

## 1. Theorem

Fix integers A≥2, c≠0 with gcd(A,c)=1, and r≥3. On actual rows A^n+c=z^r M>0, with z>1, write j∈{0,…,r−1} for n+j≡0 mod r and

    X=A^((n+j)/r),   D=A^j M,   N=−A^j c.

Thus X^r−D z^r=N. For all sufficiently large n the field Q(θ), θ=D^(1/r)>0, has degree r, as proved in the pure-norm companion (if D were a proper dth power for d|r, factor the fixed difference of integer dth powers; otherwise the valuations of the constant coefficient of the minimal polynomial force degree r).

**Integer theorem.** Fix 0<δ≤1/r and 0≤β<min(1,r(r−1)δ). For all sufficiently large n no such actual row has D=u^r+B with integer u≥A^(δ n) and 0<|B|≤u^β. This enlarges the previous β<rδ window by up to a factor r−1. The case B=0 is independently excluded by a fixed difference of integer rth powers.

**Rational theorem.** Fix 0<λ_0≤1, 0≤ν<1/r and

    0<ε<min{1/r−ν/(r−1),
             λ_0(r−1)/r,
             (r+1)/(r−1)^2−rν/(r−1)}.                  (1)

Suppose D≥A^(λ_0 n) and primitive positive u,v satisfy 2≤u≤X, v≤D^ν and 0<b=|Dv^r−u^r|≤D^ε. For all sufficiently large n the only such ratio is (u,v)=(X,z), B=Dv^r−u^r=−N. In particular no such early approximation with v<z occurs. As before v<z automatically implies u≤X at large n, by comparing X^r−u^r=D(z^r−v^r)+N+B. When actual log D/(n log A) tends to λ_1<1/(1+rν), the exact ratio itself is outside the cap, so every such approximation is excluded. The former rational theorem may also be used; neither simple window is asserted optimal.

## 2. Exact local and archimedean alternatives

Let u,v be primitive positive integers with u≥2, B=Dv^r−u^r≠0, b=|B|≤u^r/2. For ANY k≥1 put

    α=X−zθ,   λ=u−vθ,   γ=αλ^−k.
    Q=∏_{l|b} l^floor(k a_l−(k−1)(r−1) min(h_l,a_l/r)),
    a_l=v_l(b), h_l=v_l(u).

The notation v_l is the normalized rational prime valuation. Norm α=N and Norm λ=−B. Exactly as in the pure-norm companion, all power-basis coefficients γ_t have denominators dividing Q. Indeed l∤v for l|b, v_l(D)≥min(rh_l,a_l), and the numerator of λ^−k is the kth power of ∑_{i=0}^{r−1}u^(r−1−i)v^i θ^i, up to sign. Reducing a term of total θ exponent J via θ^r=D yields coefficient valuation ≥(k−1)(r−1)min(h_l,a_l/r). Multiplication by integral α preserves it. In particular b≤Q≤b^k and

    Q≤b^k/gcd(b,u^r)^((k−1)(r−1)/r).                    (2)

The real embedding of α has magnitude ≤|N|/X^(r−1), and that of λ has magnitude ≥b/(C_r u^(r−1)). Other embeddings of α have magnitude O(X), and of λ have magnitude ≥c_r u, since vθ/u is bounded above and below and nontrivial roots of unity stay away from 1. Fourier inversion therefore gives, for 1≤t≤r−1,

    |γ_t|≤H^k v^t [ X/u^(k+t)
                    +u^(k(r−1)−t)/(X^(r−1)b^k) ],       (3)

with effective fixed H depending only on A,c,r. This estimate applies to every k, not merely floor(log X/log u).

Call l|b *locally separating* if

    a_l−r h_l > 2v_l(r)+v_l(N).                          (4)

If such an l exists, the TOP coefficient γ_(r−1) (in fact every coefficient) is nonzero for every k≥1. Proof in a fixed algebraic closure of Q_l: write h=h_l, a'=a_l−rh>0, R=v_l(r), s=v_l(N)≥0. Since v_l(Dv^r/u^r−1)=a'>2R, strong Hensel applied to Y^r−Dv^r/u^r at 1 gives one root ξ with v_l(1−ξ)=a'−R. More explicitly the Hensel root satisfies v_l(ξ−1)>R, and the linear term r(ξ−1) has smaller valuation than all higher terms in (1+(ξ−1))^r−1, giving the asserted equality. For every other root ξζ, where ζ^r=1, ζ≠1, v_l(1−ζ)≤R: all these valuations are nonnegative, and their sum is v_l(r) by ∏_{ζ≠1}(1−ζ)=r. Thus v_l(1−ξζ)=v_l(1−ζ)≤R. The corresponding λ embedding at ξ has valuation h+a'−R, and the other λ embeddings have valuation ≤h+R. All α embeddings are integral at l, with valuations summing to s, hence each in [0,s]. It follows that the special γ embedding has valuation ≤s−k(h+a'−R), while all other γ embeddings have valuation ≥−k(h+R). The former is strictly smaller by (4). Multiplying by roots of unity does not affect valuations, so the Fourier sum for γ_t θ^t cannot vanish, for any t. In particular Qγ_(r−1) is a nonzero integer and (3) forces

    1≤H^k Q v^(r−1)
         [ X/u^(k+r−1)+u^((r−1)(k−1))/(X^(r−1)b^k) ].  (5)

Notice (5) is not a norm-gap estimate; it uses the top degree, gaining r−1 powers relative to the first-degree norm estimate.

If no separating prime exists, then directly

    b/gcd(b,u^r)≤r²|N|,
    Q≤C^k b^((k+r−1)/r),                                (6)

where C depends only on A,c,r. Indeed the first quotient has l-adic exponent max(0,a_l−rh_l)≤2v_l(r)+v_l(N) for every prime. Combining with (2) gives the second.

In this latter case there is the following sufficient exact criterion (valid also without (6)). Increase H if necessary. If

    H^k Q v² [ X/u^(k+2) +
               u^(k(r−1)−2)/(X^(r−1)b^k) ]<1,           (7)
    b u/v+|N| v^r Q^r/b^k < u^(r−1),                    (8)
    0< b/u^r <1/(2·4^(k+1)),                            (9)

then the ratio is the exact (X,z). To see this, use (3), (7) and θ≥1 to force γ_t=0 for all t≥2 (H absorbs fixed powers of comparability). Bound its linear coefficient by |Qγ_1|≤u/v using the same bracket as (7). Write γ=x−yθ with Qx,Qy integers. Norm gives

    (vQx)^r−(uQy)^r=B(Qy)^r+v^r Q^r N/(-B)^k.

If Qy≠0 and the two powers differ, the integer gap is at least (u|Qy|)^(r−1). Divide by |Qy|^(r−1) and use |Qy|≤u/v to contradict (8). Otherwise γ is rational, proportional to λ, or (if r even) proportional to u+vθ. Thus α is proportional to λ^k, λ^(k+1), or λ^k(u+vθ) (even r). As in the published pure-norm proof, each orbit of power degree m≥2 has a nonzero coefficient of degree 2 or 3 (choose degree 3 only for the extra even-r case k=3). Expansion in vθ/u and reduction using (vθ/u)^r=1+B/u^r gives an integer polynomial with a nonzero constant term and shifted coefficient absolute sum≤4^m; factoring its first nonzero power at 1 shows it cannot vanish under (9). Hence only α=sλ is left, and comparing primitive ratios with gcd(X,z)=gcd(u,v)=1 forces s=1. For v=1 this is impossible since z>1.

## 3. Integer window

In the integer setting put v=1 and ρ=log X/log u. Actual rows with b≤u^β, β<1, have X>u for large n and 1≤ρ≤ρ_max+o(1), ρ_max=1/(rδ). It suffices that finitely many k give a strict margin uniformly on this compact limiting interval.

If a separating prime exists, replace Q by b^k in (5). Using only the upper b bound for the first term, and exact cancellation of b^k for the second, the right side tends to zero whenever

    k−1 < ρ < k+r−1−kβ.                                (10)

For β=0 a sufficiently large finite list covers [1,ρ_max]. For 0<β<1 choose K=ceil((r−1)/β). For k=1,…,K the intervals (10) overlap: upper(k)>lower(k+1) exactly when kβ<r−1, which holds for k<K. Last upper endpoint is K(1−β)+r−1≥(r−1)/β. Since β<r(r−1)δ this is larger than ρ_max. First lower endpoint is 0, so we obtain a strict finite cover of [1,ρ_max].

Without a separating prime use (6). For (7) its first term is bounded using Q≤C^k b^((k+r−1)/r), its second using Q/b^k≤C^k b^(-(k−1)(r−1)/r). There is a subtlety: the exponent in the latter is negative, so the actual b may be smaller than the cap. We therefore use the ACTUAL exponent t=log b/log u∈[0,β], and choose k from a bounded menu depending on (ρ,t). With this convention the strict inequalities for (7) are

    k−(k−1)t/r−2/(r−1)<ρ<k+2−(k+r−1)t/r.               (11)

For each t∈[0,β] their overlap width between upper(k) and lower(k+1) is 1+2/(r−1)−(r−1)t/r>0. The first lower endpoint is 1−2/(r−1)<1. Upper endpoints increase without bound at slope 1−t/r>0. A finite list of k covers the whole compact (ρ,t) rectangle with strict uniform margin (the maximum of the finitely many minimum margins is continuous and positive). In (8) the exponents are ≤1+β and (r−1)β, both strictly below r−1 because r≥3 and β<1. Condition (9) holds uniformly for the finite k list. Thus (7)–(9) exclude z>1. The integer theorem follows, including bounded residuals.

## 4. Rational window

Put x=log_D v∈[0,ν], t=log_D b∈[0,ε], a=1/r+x and R=log_D X. Then log_D u=a+o(1) uniformly, and R≤R_max+o(1) where R_max=1/(rλ_0). The early condition gives R≥a+o(1). The compact limiting domain 1/r≤a≤R≤R_max suffices.

With a separating prime, Q=b^k in (5) makes the second term independent of b, while the first is maximized by the cap ε. Hence a strict contradiction holds for any k with

    (k−1)a+x < R < k a+(r−1)/r−kε.                    (12)

For fixed x let T=(r−1)/r−x>0, K=ceil(T/ε). Since ε<1/r≤a, the upper endpoints increase, the first lower endpoint x<a, and consecutive intervals overlap for k<K by kε<T. The last upper endpoint is at least

    T(a−ε)/ε +(r−1)/r = Ta/ε +x.

But Ta=(r−1)/r²+(r−2)x/r−x²≥(r−1)/r² because 0≤x≤ν<1/r, r≥3. Thus (1) gives Ta/ε>R_max. With K uniformly bounded, these intervals cover the compact domain with strict margin.

Without a separating prime, use the actual b exponent t in (6) and (7). The required strict conditions are

    k a−2/[r(r−1)]−(k−1)t/r < R
        < k a+2/r−(k+r−1)t/r.                          (13)

Consecutive intervals overlap: upper(k)−lower(k+1) equals 1/r−x+2/[r(r−1)]−(r−1)t/r, positive by the third bound of (1). The first lower endpoint is strictly below a, and the uppers increase without bound at positive slope a−t/r, uniformly. Thus finitely many k cover the compact (R,x,t) domain with strict positive margin. For (8) the first term has exponent t+1/r+o(1)<2/r≤(r−1)a. The second has exponent ≤r x+(r−1)t+o(1), strictly less than (r−1)a by the first bound in (1). Condition (9) follows from b/u^r=O(D^(ε−1)), bounded k and ε<1/r. This proves the rational theorem.

For completeness in the locally separating case, (5) for k=1 also excludes integer profiles with β≥1 whenever ρ≤ρ_max<r−β and β<r (strict margins); however the nonseparating case was not covered uniformly at β≥1. The theorem explicitly does not claim otherwise.

For continued-fraction convergents to θ the former estimate b≤C_r D^((r−1)/r) v^(r−2)/a_next applies, so a_next≥2C_r D^((r−1)/r−ε) v^(r−2) forces b≤D^ε and is excluded for v<z under (1). This is a constraint on approximants that actually exist, not a theorem asserting such an approximation is always present.

## Scope

Every assertion here is for genuine actual fixed-shift rows with entire cofactor near a compatible higher power or its primitive rational approximation. No arbitrary isolated square-owner exclusion, no generic absence of rth powers, and no fixed-shift squarefree-infinitude conclusion follows.
