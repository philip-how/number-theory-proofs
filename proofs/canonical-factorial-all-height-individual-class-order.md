# Linear-in-n class order at arbitrary-height fixed-depth simple exterior owners

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

Addendum to the [uniform canonical normal form](canonical-factorial-natural-order-uniform-signed-class-box.md) and [actual block ideals](canonical-factorial-all-actual-block-ideal-class-box.md). Same c=±1, E=Q(α), P_n(α)+c=0, O=Z[α]. Suppose actual p>n+1 is a simple root contact \(p\mid n!+c,\ H_n\not\equiv0\bmod p\), with fixed exact depth e=v_p(n!+c)≥2. Assume n!+c has some rational prime factor other than p. Let P=(p,α) be its invertible natural-order ideal of norm p.

For every fixed \(\kappa<\min(e/6,e/(e+4))\), sufficiently large n, the class order of P in Pic(O) exceeds κn, uniformly in all actual prime heights. In particular for exact square depth two it exceeds \((1/3-\epsilon)n\) for every fixed ε>0. For c=−1 and even e the nontrivial-cofactor assumption is automatic, since n!−1≡3 mod4 cannot be an even power of odd p. For c=+1 exact square depth two the pure p² row would have P²=(α), so the exception is necessary without independent Brocard-type exclusion.

Proof. As usual suppose P^k principal with \(1\le k\le\kappa n\), generator of norm N=p^k. If \(\log p\le n\sqrt{\log n}\), uniform C=o(n) theorem applies with C=max(1,k logp/(n logn)), proving directly constant coefficient divisible by p and of magnitude <p unless zero (since d=o(n), \(\log |g(0)|\le k\logp/(n-d)+O(d)\le(\kappa+o(1))\log p\)). Here κ<1 and d=O(logp/logn). Hence α divides g(α) in O, forcing \(|n!+c|\mid p^k\), contradictory by another prime factor.

Otherwise logp>n√logn≫n. Actual depth gives \(\log p\le \log(n!+c)/e=(1/e+o(1))n\log n\). Thus \(\log N\le(\kappa/e+o(1))n^2\log n\). Choose fixed σ slightly above κ/e such that σ<1/6 and \(\kappa+4\sigma<1\); possible by the strict κ hypothesis. Run explicit linear-size normal form proof with T=n^(2σn), at least (.5−o(1))n bounded integer nodes, B degree ≤(2σ+η)n for arbitrary small fixed η>0 by integer divided differences, and mismatch set ≤(2σ+o(1))n. The polynomial g0=W B−cA (W product of mismatch-node factors) is unit-equivalent to the principal generator, degree ≤(4σ+η+o(1))n, house exp((.5+3σ+o(1))nlogn) by initial unit balance/removal and multiplying W. The strict σ<1/6 ensures this house exponent below 1. Remove integer-node factors one last time (exp(O(n)) interpolation cost) to get g of degree d≤(4σ+η+o(1))n, all g(-j) nonzero, with \(Q'=\prod|g(-j)|=(1+o(1))N\) by near-identity interpolation.

The weighted coefficient inequality from the root-distance argument, valid whenever remaining m≥n−d≫n, gives \(\log|g(0)|\le\log Q'/(n-d)+O(d)\) for a nonzero constant. Indeed its geometric mean proof with κ₀·max(n,|β|) still works with κ₀ an absolute small constant for fixed m/n bounded away zero, and coefficient combinatorial factor exp(O(d)). Choose η so \(\kappa/(1-4\sigma-\eta)<1\). Then
\[
 \log|g(0)|\le(\kappa/(1-4\sigma-\eta)+o(1))\log p+O(n)<\log p,
\]
since logp≫n. But p divides g(0) at the simple positive branch, so constant zero, and α divides g(α), again forcing \(|n!+c|\mid p^k\), contradiction. Thus class order >κn. No assertion that large class order is impossible, or about maximal order.
