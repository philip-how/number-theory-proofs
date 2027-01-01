# Explicit elementary linear gains for every fixed higher owner depth

1 January 2027,  This quantifies the immediately preceding higher-depth inverse-carry theorem (higher-depth pin) without any new approximation theorem. For h=3 it also gives a much larger optimized explicit improvement. These are genuine pointwise actual divisor restrictions for arbitrary residual k and cofactor.

Retain b≥2 fixed, h≥3 fixed, X=b^m, D=1+kX, D^h|b^n+1, N=D^h Q. Define C_h as in the main note:

    C_h=h+min_{integer t≥2} [t+(h−1_{t odd})/t].

**Theorem.** For each fixed h≥3 and b≥2, all sufficiently large m satisfy, uniformly every positive k,n with the actual divisibility,

    n > (C_h + 1/(100 h²)) m.

For h=3 the stronger coefficient is any fixed real value strictly below 263/40=6.575: for each 0<η<3/40, all sufficiently large m have n>(13/2+η)m. Thus the cubic-depth liminf is at least 263/40 unconditionally. No effective threshold is asserted (the proof is elementary and a threshold could be tracked); this is not a generic square-owner exclusion.

## 1. Explicit positive gain for all h≥3

Put η=1/(100h²). Assume a countersequence m→∞ with n/m≤C_h+η. Pass to limiting ratios R=n/m and κ=log_X k as in the main proof. Its baseline argument gives R≥C_h, and excludes κ=0, κ≥1, or t=ceil(1/κ)≥R by the same inverse-residue arguments: in the κ≥1 case R≥2h+1 > C_h+η since C_h≤(3/2)h+2 and h≥3. Thus 0<κ<1, 1/t≤κ<1/(t−1), t<R, and the baseline inequality gives

    R≥C_t:=h+t+(h−1_{t odd})/t.

Both this t and any minimizing t₀ satisfy t,t₀≤2h, because t≤C_h+η−h≤h/2+2+η≤2h. Distinct rational values C_t and C_{t₀} differ by at least 1/(4h²), using their denominators ≤2h. Since η<1/(4h²), t necessarily realizes the minimum C_h. The same lower inverse-residue bound, as a bound linear in κ, then gives

    1/t ≤ κ ≤ 1/t+η/h               if t even,
    1/t ≤ κ ≤ 1/t+η/(h+t−1)         if t odd.

In all estimates below exponents expressed in terms of κ acquire an additional o(1) along the sequence. Put X=b^m. Then k lies between X^(1/t−o(1)) and the respective upper power times X^o(1).

### Even t

Let C_i=binom(h+i−1,i), P=P_{t−1}(k,X) the odd-index inverse truncation as in the main note. Its sign is negative and

    |P| = k^(t−1) X^(t−1) X^o(1)
         ≤ X^(t−1/t+(t−1)η/h+o(1)) < X^t,

where the fixed binomial leading coefficient is absorbed. Since R≥C_h=h+t+h/t>t+1, both congruences modulo X^t,X^(t+1) apply. We obtain the same exact carries

    Q=P+aX^t,        C_t k^t=cX+a,

with a positive integer a≤X^(η+o(1)), since Q≤X^(t+η+o(1)) from lower κ≥1/t. Also c positive integer ≤X^(tη/h+o(1)); positivity follows because C_t k^t≥X^(1−o(1)) dominates the small a. Fix m modt, write X=B₀ Y^t, Y=b^floor(m/t), and j=n−[t(h+t)+h]floor(m/t). Then |j| log b ≤(η+o(1))log X since R∈[C_h,C_h+η].

Define the positive bounded-degree targets exactly as in the main proof:

    U=(cB₀/C_t)^(1/t),
    V=(b^j/(a B₀^(h+t)))^(1/h).

Their logarithmic heights H_U,H_V satisfy

    H_U≤(η/h+o(1))log X,          H_V≤(2η/h+o(1))log X,

from the bounds on c,a and j. Their selected real magnitudes are ≤X^(η/h+o(1)): for V use a≥1, j upper bound. First exact carry gives |k/Y−U|≤X^(−1+η+η/h+o(1)). Exact full product gives |k/Y−V|≤X^(−1/t+tη/h+o(1)), since |P|/(aX^t)≤X^(−1/t+(t−1)η/h+o(1)) and V magnitude upper. The latter exponent is the larger bound. If U≠V, degree≤th and elementary Liouville give

    |U−V|≥X^(−3tη+o(1)).

This contradicts the upper bound because

    η t² (3+1/h) ≤ (4/100)(3+1/h) < 1.

Thus U=V exactly. Set k₀=UY so a k₀^h X^(h+t)=b^n exactly. The product D^h/(k₀^h X^h) differs from 1 by O(X^(−1+η+o(1))) from the carry. But Q/(aX^t)=1−Δ with Δ=|P|/(a X^t)≥X^(−1/t−η+o(1)), using the lower k exponent and a upper. The negative correction dominates because 2η<1−1/t. Hence D^h Q<b^n, contradiction.

### Odd t

Now R≥C_h=(h+t−1)(1+1/t). We have

    Q≤X^(t−1/t+η+o(1))<X^t,
    P_{t−1}(k,X)≤X^(t−1/t+(t−1)η/(h+t−1)+o(1))<X^t,

and the latter is positive. Thus Q=P_{t−1} exactly and next congruence gives X|C_t k^t. Choose fixed offset C as earlier and write Y=b^(floor(m/t)−C), X=B₀Y^t, k=cY with integer c and D=1+K Y^(t+1), K=cB₀. Put w=h+t−1. By κ upper, K≤X^(η/w+o(1)), hence K^w≤X^(η+o(1)). Let j=n−(t+1)w log_b Y, so |j|log b≤(η+o(1))log X. Clear denominator by U=b^max(j,0), V=b^max(−j,0); both ≤X^(η+o(1)). Exactly as in the main note D² divides

    U(−1)^w(1−wD)+V K^w.

Its magnitude is O(D X^(η+o(1))+X^(2η+o(1)))=o(D²), since D≥X^(1+1/t+o(1)) and η tiny. Therefore equality would force V K^w=U|1−wD|≥D, impossible X^(2η+o(1))<D. This completes the explicit uniform gain.

## 2. Optimized h=3 corollary

Let 0<η<3/40. Assume n≤(13/2+η)m for unbounded m, h=3. As usual Q≥X+1. We may assume k<X/12, because k≥X/12 gives D³Q≫X⁷, contradicting n≤(6.5+η)m. Thus the inverse modulo X² gives Q≥X²/2 and k≤C X^(1/2+η/3).

If 6k²<X/2, the inverse residue modulo X³, 1−3kX+6k²X², is positive and less than X³ for large X, giving Q≫k²X². It follows D³Q≫k⁵X⁵ and k≪X^(3/10+η/5). As η<3/40<1/6, this makes 10k³=o(X). The negative inverse residue modulo X⁴ then gives Q≥X⁴/2 and D³Q≫X⁷, impossible. Therefore necessarily k≥√(X/12), giving n≥(13/2)m−O(1) from lower k and Q.

Write exact inverse carries

    Q=1−3kX+a X²,       6k²=c X+a,

with positive integers a≤C X^η, c≤C X^(2η/3), c positive because 6k²≥X/2 dominates a. Put X=B₀Y², Y=b^floor(m/2), B₀ fixed (m parity). Write j=n−13floor(m/2), so j≥−O(1) and j≤η m+O(1). Define

    U=(c B₀/6)^(1/2),        V=(b^j/(a B₀^5))^(1/3).

Their logarithmic height sum is ≤η log X+O(1), since h(U)≤η/3 log X+O(1) and h(V)≤2η/3 log X+O(1). Their degree product is at most6, so if distinct |U−V|≫X^(−6η). But the exact first relation gives |k/Y−U|≪X^(−1+4η/3), and the full exact product gives |k/Y−V|≪X^(−1/2+2η/3), by the same calculation in §1 (here 3kX/(aX²)≤C X^(−1/2+η/3)). Thus distinct targets are impossible when 6η<1/2−2η/3, that is η<3/40. Equality U=V gives exact leading b^n; the relative negative correction Δ≥c X^(−1/2−η) dominates positive O(X^(−1+η)), since η<1/4. Again D³Q<b^n, contradiction.

For actual native primes p with h=3 and large m=v₂(p−1), this gives an explicit asymptotic bound m/n≤40/263. For every h≥3 there is the displayed explicit improved coefficient, independent of residual k and cofactor. It does not settle the depth-two Wieferich singleton which remains the main gap.
