# Second-order shared-kernel gap for factorial cubic, sixth and twelfth classes

31 December 2026. Elementary refinement of factorial-higher-kernel-recurrence-gaps.md and the audited rational growing-normalization extension. In the remaining critical exponents k=3,6,12 the leading dyadic recurrence coefficient is 3/2. Retaining the ramified-prime masses and the signed character constants proves a positive second-order gap beyond 1.5n. No singleton exclusion.

Fix k∈{3,6,12}, n≤m in [X,2X] (or any comparable fixed range), nonzero integer shifts c_i,c_j with |c_i|,|c_j|≤Z and log Z=o(X). Suppose the positive normalized rational values n!/|c_i|+sgn(c_i)=D y_i^k and m!/|c_j|+sgn(c_j)=D y_j^k share canonical k-power-free D. Exclude identical normalized labels/signs. Then there is a fixed δ_k>0 such that, for all sufficiently large X, m−(3/2)n≥δ_k n/log n, uniformly across the shift menu and D. This strengthens the earlier (3/2−o(1))n separation and retains at most two distinct normalized values per dyad.

## Local full depths including 2 and 3

Use d=1 at k=3, d=2 at k=6,12 and the prior common-kernel local lifting proof. Write ℓ_p=v_p(n!), e_p=max(v_p(c_i),v_p(c_j)), C0=∑e_p log p≤2log Z. For a good p where e_p<ℓ_p, y_i,y_j,D are p-units; the kth difference (or odd opposite-sign sum) has valuation ≥ℓ_p−e_p. Opposite signs for even k excluded by any good p≡3 mod4, as before. For k=3,6 and p≡2 mod3, cube powering on units is an automorphism (apply to the signed ratio at k3, its square at k6). In particular this includes p=2 with no loss. At p=3 the cube congruence forces the relevant unit ratio u≡1 mod3, and LTE gives v_3(u³−1)=v_3(u−1)+1; hence lose at most one 3-adic digit rather than discarding v_3(n!) mass.

For k=12, the good unramified classes are p≡11 mod12: the ratio squared lies in the odd-order square subgroup modulo p with no factor 3, so the exponent 6 is invertible there and on principal units. At 2 and 3 the squared ratio u lies in 1+8Z_2 and 1+3Z_3, respectively, so LTE v_p(u^6−1)=v_p(u−1)+v_p(6) loses at most one digit. Thus keep all factorial valuation mass at 2,3 up to O(1) at both.

The previous rational-denominator bookkeeping (with L=lcm(den y_i,den y_j), v_p(L)≤(e_p−ℓ_p)_+) still gives, if W is full factorial log mass in these selected classes before excluding bad p,
log m!−log D ≥ (k/d)W−k C0−O_k(1).
At a bad prime including 2/3 charge its entire lost mass to e_p; at a good ramified prime the extra LTE loss is only a fixed additive O(1). Same-sign nonzero difference of powers excludes identical normalized labels, odd opposite-sign uses positive sum.

## Signed valuation masses and constants

Let χ_3 be the odd primitive character mod3, χ_4 the odd primitive mod4 and χ_12=χ_3χ_4 their even primitive product mod12. Write C_χ=∑_{p}χ(p)log p/(p−1)=−L'(1,χ)/L(1,χ)−∑_{χ(p)=−1}2 log p/(p²−1). As in the earlier k4/8 proof, PNT in fixed progressions, the floor-error estimate by splitting at εn, and summable higher powers give signed full mass ∑ χ(p)v_p(n!)log p=C_χ n+o(n). Also v_2(n!) log2=(log2)n+O(log n), v_3(n!)log3=(log3/2)n+O(log n).

C_4<0 was proved in earlier k4/8 note. C_3<0 similarly: let f(x)=log x/x. The Dirichlet series derivative at 1 grouped by conductor blocks is L'(1,χ3)=f(2)+Σ_{m≥1}[f(3m+2)−f(3m+1)]. For x≥4, f strictly decreases, and total absolute negative terms is strictly less than the telescoping sum over all adjacent integer decrements starting at 4, equal f(4)=f(2). Hence L'>0, L(1)>0, and C_3<0.

For χ12, let f as above. In blocks with m≥1, derivative contribution f(12m+5)+f(12m+7)−f(12m+1)−f(12m+11)≤0, since f''(x)=(2log x−3)/x³>0 there and inner and outer pairs have equal sum of arguments. Thus L'(1,χ12)≤f(5)+f(7)−f(11)<.6. The same convexity of 1/x gives each L(1) block nonnegative, so L(1,χ12)≥1−1/5−1/7+1/11>.7. Its inert prime correction is at most Σ_{u≥5}2log u/(u²−1)<1.3: use (25/24)·2log u/u² and the decreasing integral bound with first value at 5 plus integral from 5. Therefore C_12>−3. Only these coarse elementary bounds are needed.

## The resulting gaps

For k=3,6 the selected prime set p≡2 mod3 plus p=3 gives
W=½log n!+½(log3/2−C_3)n+o(n).
Thus log m!−log D≥1.5log n!+1.5(log3/2−C_3)n−o(n), as log Z=o(n). Stirling gives log(floor(1.5n)!)=1.5log n!+1.5log(1.5)n+O(log n). The correction coefficient is strictly larger since log3/2>log(1.5) and C3<0. Hence log m!−log(floor(1.5n)!)≫n, which implies the claimed additive gap by bounding each intervening logarithm by O(log n).

For k=12 the character expansion 1_{p≡11 mod12}=¼(1−χ4)(1−χ3) for p∤6, then adding the masses of 2,3, gives
W=¼log n!+¼[3(log2+log3/2)−C_4−C_3+C_12]n+o(n).
The bracket exceeds log(1.5): it is >3(log2+log3/2)−3>log(1.5), equivalently 4log2+½log3>3 (e.g. log2>2/3, log3>1). Multiplying by k/d=6 gives leading 1.5log n! and second correction strictly above Stirling's at 1.5n. Thus the same positive n/logn gap follows. This does not upgrade the global fixed-kernel count below two in a dyad; it improves exact recurrence spacing. No fresh square-owner exclusion follows.
