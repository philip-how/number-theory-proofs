# Balanced Pell denominator refinement for actual near-square shifted dyadic cofactors

1 January 2027. AI-assisted proof note. This is a strictly quantitative strengthening of published proofs/shifted-dyadic-actual-near-square-cofactor-pell.md, not a new generic owner exclusion. The existing orbit classifications (§§3–4,7,9) are retained; the new norm reduction improves the denominator by one power in odd normalization states, removes a factor b in even states, and gives a second balanced criterion with constant norm at every state. In particular the complete moving-residual window expands from |d|≤t^(δ/2) to every fixed |d|≤t^β with β<2δ/(1+δ), for t≥2^(δ n). The structured residual b|4u² now permits all heights with u>20|N|·(b/gcd(b,2u))² (instead of an extra factor b), and b|2u permits u>20|N| independently of b.

## 1. Set-up and strengthened exact criterion

Let c be any fixed odd nonzero integer, n≥1, e=n mod2, and suppose actual positive integers z,t satisfy

    2^n+c=z²(2^e t²+d)>0, z>1, d a nonzero integer.

Define X=2^((n+e)/2), u=2^e t, B=2^e d, b=|B|, N=−2^e c, D=u²+B. Assume 0<b≤u²/2 and D>0. Then

    X²−D z²=N.

The proof also works after arbitrary dyadic scaling as in §9 of the published note: replace e by any j≥0 of the same parity as n and start with D=2^j(2^n+c)/z²=u²+B, X=2^((n+j)/2), N=−2^j c, with the same quantitative bounds in the actual N. No growing-j fixed-norm estimate is asserted.

If D is square, integer difference-of-squares factorization gives u≤sqrt(2)|N|, so all strict conditions below already fail. Otherwise put λ=u+√D, L=λ/√b>1, E=λ²/b, α=X+z√D, and let

    q=floor(log_L(α/√|N|)), k=floor(q/2),
    q0=b/gcd(b,2u), d0=b/gcd(b,4u²),
    Q_j=1 if j=0, and Q_j=q0 d0^(j−1) if j≥1.

Here q≥0 by α>√|N|. Define Q=Q_k for the first criterion. If ANY of the following strict inequalities holds, then c>0 is impossible; when c<0 the only possible surviving solutions have n even, −c=s² an odd square, and the entire z² already divides the half-index limb 2^(n/2)−sgn(B)s:

    (A) q even and u>20|N| Q_k²;
    (B) q odd and u>20 b|N| Q_k²;
    (C) u>20|N| Q_{ceil(q/2)}².

The earlier denominator b^ceil(q/2) may be replaced by these exact potentially much smaller denominators. Since Q_j≤b^j, (A)–(B) in particular give the single generic sufficient condition

    u>20 |N| b^q.                                      (D)

This is a sharp exponent improvement over the old sufficient condition u>20|N| b^{1+2ceil(q/2)}; no claim of optimality of the new condition is made.

## 2. Exact denominators of powers and normalized elements

Norm λ=−B, Norm E=1. The explicit E and E^-1 lie in (1/q0) Z[√D], because their two coefficients are (2u²+B)/b and ±2u/b, whose common denominator divides b/gcd(b,2u). Their common trace is 4u²/b+2sgn B, of reduced denominator d0. Both E and E^-1 satisfy x²−Tr(E)x+1=0. Induction by this recurrence shows that for all integers j≥1, E^{±j} has both coefficients in (1/Q_j) Z. Indeed the recurrence multiplies the previous denominator by at most d0, and the earlier one divides it; at j=1 the assertion was checked directly.

Take the original half-open normalization. If q=2k, set α_*=α E^−k. If q=2k+1, set α_*=α λ E^−(k+1). In the odd state, crucially λ E^-1=b/λ=−sgn(B) barλ belongs to Z[√D], so the denominator of the entire multiplier divides Q_k, not Q_{k+1}. Write α_*=X_*+Z_*√D, with Q_k X_*,Q_k Z_* integers. Its norm N_* is N for even q and −BN for odd q. Its positive real embedding has

    1≤α_*/√|N_*|<L.

Consequently both X_*,Z_* are nonnegative. Since √D≥u/√2, elementary archimedean bounds yield

    |Z_*|≤√|N_*| (L+1)/(2√D)
          ≤(1+√2) √(|N_*|/b)<3√(|N_*|/b).

In particular the even state gives the improved |Z_*|<3√(|N|/b), and the odd state gives |Z_*|<3√|N|. The exact identity

    (Q_k X_*)²−(u Q_k Z_*)² = Q_k² (B Z_*²+N_*)

has absolute right side <10 |N_*| Q_k². When Z_*≠0, the second square is the square of a nonzero integer of magnitude at least u. Every distinct nonnegative square is at distance at least 2u−1>u for u>1. Hence (A) or (B) forces X_*²=u² Z_*²; since both reduced coordinates are nonnegative, either Z_*=0 (rational) or X_*=u Z_* (λ-line). The λ-line has normalized embedding exactly L, so is excluded by the half-open interval. Thus α_* is positive rational, and the same exact orbit classification as in §§3,7 of the published proof follows. This establishes the improved q-dependent criteria.

## 3. Balanced normalization (constant original norm)

Independently choose j=ceil(q/2) and set η=α E^−j. Then the normalized positive real embedding satisfies

    L^−1≤η/√|N|<L

because q≤log_L(α/√|N|)<q+1; if q even subtract q, if q odd subtract q+1. The norm remains N. Write η=A+C√D. Its conjugate has absolute ≤L√|N|, as does η itself, so

    |C|≤L√|N|/√D <3√(|N|/b).

The same denominator now is Q_j. Thus

    |(Q_j A)²−(u Q_j C)²|=Q_j² |B C²+N|<10|N| Q_j².

Under (C), either C=0 or |A|=u|C|. We must handle both coordinate signs because this balanced normalization permits a negative reduced coordinate (the earlier half-open normalization did not).

If C=0, positivity gives η=√N, requiring N>0 a rational square; α=√N E^j. For nonzero C with |A|=u|C|, its norm is −B C²=N, so B and N have opposite signs. In this case the positive real embedding is either √|N| L or √|N|/L (the other possible signs give a negative embedding). The former is forbidden. At the lower permitted boundary, with s=√(|N|/b)>0 rational, the positive real number is η=s b/λ, hence

    α=s λ E^{j−1}.

Since α/√|N|>1 requires j≥1 at the lower-boundary state, the exponent k'=j−1 is nonnegative. This is exactly the same odd-power orbit as in the previous proof. If the half-open normalization had q even, rational η yields the even-power orbit α=√N E^j, as above. Thus the improved balanced criterion creates no new surviving branch.

For clarity, the existing dyadic actual-orbit eliminations are algebraic and unchanged:

* Odd-power orbit α=s λ E^m, m≥0, with B and N opposite signs. If m=0 then z=s is integer and X=u z; as odd z divides a power of 2, z=1. If m≥1, put k'=2m+1 (odd ≥3). For every odd prime l|c, compare the rational component as in the published equation (10): its binomial numerator has l-adic valuation zero when l|B (D≡u² and u unit), and if l∤B then s itself has positive valuation, impossible. Thus v_l(|c|)=k' v_l(|d|), |c|=C_0^{k'} and |d|=C_0 R² for integers C_0,R>0, with C_0 odd. Substituting V=u/R into the trace equality gives

    2^(e m) X = Σ_{i=0}^m binom(k',2i) V^(k'−2i) (V²+sgn(B) 2^e C_0)^i.

  The polynomial minus the left power of 2 has leading coefficient 2^(k'−1) and nonzero constant a signed power of 2. Rational root theorem gives V=2^r. The assumption b/u²≤1/2 gives V²≥2^(e+1) C_0 and r≥1. The radicand is positive of exact 2-valuation e; the last term has unique minimum 2-valuation r+em (since k' odd), forcing X=2^r=V, contradicted by that positive last term alone after division by 2^(em), which exceeds V. This also covers |c|=1 and both signs.
* Even-power orbit α=√N E^j requires c<0, e=0, −c=s² odd square, j≥1. The identical Chebyshev argument of published §7 (trace at Y=2u²/b+sgn B) excludes even j, then excludes odd j>1 by rational-root theorem and unique lowest 2-adic term, leaving j=1. Its coefficients give X−sgn(B)s=u z and b=2 s u/z. Since z²|X²−s² and z odd coprime to s, the entire z² divides the single half-index limb X−sgn(B)s. These arguments depend only on the exact orbit, not on its preceding normalization.
* For arbitrary dyadic scaling j0 in §9, retain precisely its orbit eliminations: the same trace computation uses 2^j0 instead of 2^e and rational variable V=u/(2^wR) when the power of 2 in b differs. It eliminates odd orbit by 2r>j0; rational even orbit reduces to trace X/(2^(j0/2)s)=2^(n/2)/s. Thus all stated exceptions remain unchanged.

No additional nondegenerate S-unit theorem or irrationality input is used.

## 4. Expanded explicit size windows

For fixed c, minimal parity scaling, let 0<δ≤1/2 and t≥2^(δ n), with 0<|d|≤t^β for a fixed β≥0. If β<2δ/(1+δ), then β<2 and b≤u²/2 eventually, log b/log u≤β+o(1), while

    q≤ log((2X+sqrt(|N|))/sqrt(|N|))/(log u−0.5 log b)
      ≤ 1/[2δ(1−β/2)]+o(1).

Thus q log b/log u ≤ β/[2δ(1−β/2)]+o(1)<1. Condition (D) follows for all large n. This genuinely expands the previous uniform δ/2 exponent, still covering both residual signs and arbitrary removed-square heights. For positive c it excludes the entire profile; negative c retains precisely the known inherited-half-index exception. Zero d is excluded separately by difference-of-squares for large n.

The floor in q gives a sometimes stronger piecewise region. For any fixed integer m≥1, whenever

    β m<1  and  [2δ(1−β/2)]^−1 < m+1,

eventually q≤m and (D) still applies. For example δ=1/4 gives every β<1/2 (the original δ/2 bound was 1/8); δ→1/2 permits β→1 through m=1. In particular if log z=o(n) then log u=(1/2+o(1))n log2, q≤1 for all fixed β<1, and these profiles are excluded (the elementary direct square gap also proves this endpoint). The continuous and discrete branches are uniform for fixed strict margins.

Finally, if b|4u², the trace denominator d0=1, so Q_j≤q0 for every j. Criterion (C) now reduces to

    u>20|N| (b/gcd(b,2u))².

This is independent of the normalization count and removes a whole factor b from the former denominator criterion. Since b|4u² implies q0²≤b, all residuals b|4u² with u>20|N| b are excluded in the positive shift case, or in the negative case except the inherited limb. If b|2u then q0=d0=1 and only u>20|N| is required, with b≤u²/2. The new bound accommodates moving large structured residuals, not just finitely many values.

## Scope

This gives a substantially larger exact near-square residual window of the actual cofactor and improved all-height structured divisibility, with no restrictions on p or z or the squarefreeness of the cofactor. It still does not cover typical unrestricted cofactor residuals of order t when z has substantial exponential height and b has no denominator cancellation. It does not exclude arbitrary isolated prime squares or establish fixed-shift squarefree infinitude.
