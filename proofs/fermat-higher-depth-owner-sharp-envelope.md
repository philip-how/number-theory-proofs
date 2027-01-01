# Consolidated sharper higher-depth owner envelope from the even/odd carry branches

1 January 2027. This sharpens the [baseline inverse-carry proof](fermat-higher-depth-owner-inverse-carry-positive-gap.md) and [explicit gain](fermat-higher-depth-owner-explicit-linear-gain.md). No generic square-owner exclusion. The rational-carry proof is given in the appendix below.

For each fixed integer h≥3 define, for even t≥2,

    l=lcm(h,t),
    δ(h,t)=min{ h/[t(l+t−1)], (1−1/t)/2 }.

Define

    E_h = min { 2h+1, min_{t≥2} [ h+t+h/t + 1_{t even} δ(h,t) ] }.

Then for any fixed integer b≥2, along arbitrary actual divisibilities

    D=1+k b^m,   D^h | b^n+1,    k positive integer, m→∞,

we have

    liminf n/m ≥ E_h ≥ h+2√h.

In fact E_h>h+2√h unless h is an odd perfect square (when the minimizing odd t=√h gives equality). For example E_3=47/7, E_4=33/4, E_5=29/3, E_6=11; the minimum is finite because the summand grows with t. This improves the earlier baseline h+2√(h−1) and the small explicit positive gap uniformly at every fixed higher depth. Every fixed coefficient below E_h holds eventually pointwise. The proof is elementary and does not assert the optimal true bound.

**Proof.** Take any actual sequence with finite limiting R=n/m and limiting κ=log k/log(b^m). The prior baseline proof gives R≥2h+1 if κ≥1, excludes κ=0 or t≥R, and otherwise for the unique t≥2 with 1/t≤κ<1/(t−1) yields

    R≥C_t=h+t+(h−1_{t odd})/t.

If t is even, put η=R−C_t≥0. The previous exact rational comparison excludes whenever

    η< h/[t(l+t−1)],    η<h/(h+l),    2η<1−1/t.

The middle inequality is redundant because l≥h and t≥2 imply t(l+t−1)≥2l≥h+l. Thus R≥C_t+δ(h,t), as claimed for the even summands.

If t is odd, the exact odd carry excludes the entire range η=R−C_t<1/t. Indeed κ≤1/t+η/(h+t−1), so the positive inverse truncation P_{t−1} and actual Q both lie strictly below X^t for X=b^m large: the exponents are at most t−1/t+(t−1)η/(h+t−1)+o(1) and t−1/t+η+o(1), respectively. Hence Q=P_{t−1}; next carry gives X|C_t' k^t with C_t'=binom(h+t−1,t). As proved before, force Y=b^(floor(m/t)−C) dividing k for fixed C, write X=B₀Y^t, D=1+K Y^(t+1) with K^(h+t−1)≤X^(η+o(1)). Put w=h+t−1, j=n−(t+1)w log_bY, so |j|log b≤(η+o(1))log X. Clearing b^j gives D² divisibility of

    U(−1)^w(1−wD)+V K^w,   U=b^max(j,0), V=b^max(−j,0).

Since η<1/t≤1/3 and D≥X^(1+1/t+o(1)), the magnitude is o(D²), and exact vanishing is impossible because V K^w≤X^(2η+o(1))<D≤U|1−wD|. Thus R≥C_t+1/t=h+t+h/t for odd t.

Taking all regimes proves E_h. AM-GM gives h+t+h/t≥h+2√h, and 2h+1>h+2√h for h≥3. Equality in the integer minimum can occur only if t=√h is integral and odd (the even summand has strictly positive δ); hence the strict statement. All arguments concern arbitrary actual D^h divisor, not a cofactor parametrization. For h=2 the older independent stronger square-owner bounds remain primary; generic h=2 native Wieferich obstruction is unchanged.


## Appendix: stronger rational-carry comparison

1 January 2027. The stronger comparison underlying the envelope.

Retain b≥2 fixed, h≥3 fixed, X=b^m, D=1+kX, D^h|(b^n+1), N=D^h Q. On a sequence with limiting R=n/m, κ=log k/log X, the earlier inverse-residue baseline supplies:

- if κ≥1, R≥2h+1;
- if κ=0, or t=ceil(1/κ)≥R, no bounded R is possible;
- otherwise 1/t≤κ<1/(t−1), R≥C_t=h+t+(h−1_{t odd})/t.

These are unconditional actual divisor inequalities.

## 1. General even-t comparison

Suppose t even and R≤C_t+η for some η≥0, with η sufficiently small for the inequalities below. The baseline gives κ≤1/t+η/h. Under

    (t−1)η/h < 1/t,

the odd inverse truncation P=P_{t−1}(k,X) has negative sign and |P|<X^t. This yields exactly the carries from the prior proof,

    Q=P+aX^t,         C_t' k^t=cX+a,
    C_t'=binom(h+t−1,t),

where a,c are positive integers a≤X^(η+o(1)), c≤X^(tη/h+o(1)); positivity and congruence hold since R≥h+t+h/t>t+1. Fix m modt, write X=B₀Y^t, Y=b^floor(m/t), and j=n−[t(h+t)+h]floor(m/t). We have j log b between −o(log X) and (η+o(1))log X because C_t≤R≤C_t+η. Define

    k₀=(c X/C_t')^(1/t),       U=k₀/Y=(cB₀/C_t')^(1/t),
    V=(b^j/(a B₀^(h+t)))^(1/h).

Let l=lcm(h,t), a fixed integer. Then BOTH U^l and V^l are rational. Consider the rational difference

    W = a^(l/h) (U^l−V^l)
      = a^(l/h) (cB₀/C_t')^(l/t) − (b^j/B₀^(h+t))^(l/h).

If W≠0, it has absolute value ≥X^(-o(1)), because only fixed constants and the subpower denominator b^max(−j,0) occur. In particular no factor a or c appears in its denominator.

The exact product identity gives

    b^n/(a k₀^h X^(h+t))
       = (1+O(a/(cX)+1/(kX))) (1+P/(aX^t)) (1+O(b^(−n))).

Here the sign of the tiny final correction from replacing N by b^n is immaterial. The dominant error bounds are

    |P|/(aX^t) ≤ X^(−1/t+(t−1)η/h+o(1)),
    a/(cX) ≤ X^(−1+η+o(1)).

The ratio on the left is V^h/U^h. Under the smallness conditions these are relative errors tending to zero, and taking the fixed power l/h preserves their order. As

    a^(l/h) V^l = (b^j/B₀^(h+t))^(l/h) ≤ X^(η l/h+o(1)),

we obtain

    |W| ≪ X^(−1/t+η(l+t−1)/h+o(1))
          + X^(−1+η(1+l/h)+o(1)).

Thus W=0 exactly whenever

    η < h/[t(l+t−1)]   and   η < h/(h+l).

The first condition also implies the earlier inverse-residue smallness. Since U,V positive, this gives U=V. Finally compare the exact leading term a k₀^h X^(h+t)=b^n with D^hQ as before. Its negative correction |P|/(aX^t)≥X^(−1/t−η+o(1)) dominates the positive correction O(X^(−1+η+o(1))) provided

    2η < 1−1/t.

Then D^h Q<b^n is impossible. This gives a stronger even-t branch exclusion than full algebraic-degree Liouville, with only exact rational denominators involved.

## 2. Cubic-depth coefficient 47/7

Set h=3. Suppose a sequence has limiting R<47/7. The earlier higher-depth baseline gives R≥13/2. It also excludes κ≥1 (R≥7), κ=0 or t≥R. For t≥4, the candidate C_t≥3+4+2/4=7.5>47/7 (in fact the respective C_4=31/4 is even larger, and t increases). Only t=2,3 can occur.

If t=2, C_t=13/2 and η=R−13/2<3/14, with l=lcm(3,2)=6. The bounds of section 1 are

    h/[t(l+t−1)] = 3/14,
    h/(h+l)=1/3,
    (1−1/t)/2=1/4.

Thus all strict conditions hold. The even branch is excluded. This includes the κ=1/2 boundary; the congruence argument needs only κ≥1/2, not an additional independent lower bound on k beyond its limiting exponent.

If t=3, C_t=20/3 and η=R−20/3<1/21. The baseline gives 1/3≤κ≤1/3+η/5. Apply the elementary ODD-t carry argument of the explicit-gain note directly with this η, not requiring this t to be a minimizer for h=3: Q≤X^(3−1/3+η+o(1))<X³ and P_2≤X^(3−1/3+2η/5+o(1))<X³. Thus Q=P_2 exactly, and X|C_3k³. Force Y=b^(floor(m/3)−C) dividing k with fixed C as before, X=B₀Y³, D=1+K Y⁴, K≤X^(η/5+o(1)). Here w=h+t−1=5 and n=4w log_bY+j, |j|log b≤(η+o(1))log X. Clearing b^j, D² divides signed integer

    U(−1)^5(1−5D)+V K^5,

where U,V≤X^(η+o(1)). Its magnitude o(D²) forces exact vanishing; but V K^5≤X^(2η+o(1)) and U|1−5D|≥D=X^(4/3+o(1)), impossible since η<1/21. This excludes t=3.

All κ regimes are exhausted. Therefore

    liminf_{m→∞, D³|b^n+1, D=1+kb^m} n/m ≥47/7.

Equivalently every fixed coefficient strictly below 47/7 holds eventually for all actual cubic-divisibility owners, arbitrary k and cofactor. For true prime p with exact depth h≥3 this applies since p³ divides the same row, giving limsup v₂(p−1)/n≤7/47 along growing 2-adic depths. The depth-specific general h theorem can be stronger for h≥4.

**Scope.** This is an elementary direct norm-divisibility improvement specifically for actual cubic and higher contacts. It does not exclude a generic depth-two native Wieferich owner, which remains the principal unresolved case.
