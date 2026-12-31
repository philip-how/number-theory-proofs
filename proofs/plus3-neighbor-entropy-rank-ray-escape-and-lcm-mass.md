# Geometric tame-rank menu escape and lcm mass for actual neighboring wild source primes

31 December 2026. Addendum to the audited 11:18:10 entropy theorem. Direct actual +3 neighboring rows, not projection primes. Original ordinary p>n square owner unchanged. Write T=log n,U=loglog n,V=logloglog n, D0=c0 T²/V² as there. Source primes are actual l with Q_p(l)≠0 in good prime-offset neighbors, all outside N_n.

## Weighted log mass and lcm

The entropy proof forces ≥(1/2−o(1))T entropy from source primes l with d_l>D0. Its per-prime bound can be written in a weighted form
    H(E_l) ≪ (loglog(3D0)/D0) log l
uniformly in that high bank. For d≤sqrt n, divide Psi(d)=log(2phi(d))/phi(d)≪log(2d)loglog(3d)/d by log l≥log d, and use monotonicity of loglog(3d)/d for d>D0. The uniform high-modulus error b_n log n≪T²/sqrt n divided by log l is negligible against loglog D0/D0; for d>sqrt n the same error is the full per-prime entropy (and log l≥(1/2)log n). Therefore the actual fresh high-rank rational prime bank obeys
    sum_{l high source} log l ≫ T D0/loglog D0 ≍ T³/V³.
In particular if B_p is the lcm of the actual tame base-2 orders d_l of this bank, every l divides BOTH 2^B_p−1 and 3^(2B_p)−1, since -3 is in <2 modl>; hence all divide gcd(2^(2B_p)−1,3^(2B_p)−1). Bugeaud–Corvaja–Zannier (An upper bound for the G.C.D. of a^n−1 and b^n−1, Math. Z.243 (2003), 79–84, https://doi.org/10.1007/s00209-002-0449-z ) gives log gcd=o(B_p) for independent bases 2,3. Since the forced bank log mass→∞, B_p→∞, and
    B_p / (T³/V³) → infinity.
This is a necessary lower bound on the common tame period inventory of the actual fresh high-rank source, not on original p's own order.

## Escape from any fixed finite union of geometric rank rays

Fix an arbitrary finite set of pairs (b_i,q_i) with b_i≥1 integers and q_i rational primes, and let Menu=union of b_i q_i^j, j≥0. For each exact d, every supporting prime l with d_l=d divides gcd(2^(2d)−1,3^(2d)−1). BCZ as above bounds total log weight by o(d), hence number of such primes, since l≥d+1, is o(d/log d). On the geometric menu, d/phi(d) is bounded depending only on the fixed menu, and the entropy bound for the actual source coordinates of such d≤sqrt n is
    H(E_l) ≪ (log(2d))/d + b_n log n.
Summing the first term over all supporting primes of one exact menu order gives o(1) as d→∞. There are O(log n) orders in the menu through sqrt n, so by elementary Cesaro the total is o(log n), even without requiring which supporting primes occur in the actual neighbors (a fixed finite initial segment contributes O(1)). For the uniform high-layer entropy error: over each geometric ray up to sqrt n the number of supporting primes is o(sqrt n/log n), by summing o(d/log d) on the geometric progression (split small d≤n^1/4, and use uniform o(1) in the rest). Thus times b_n log n=O((log n)²/sqrt n) gives o(log n).

Consequently all actual source primes whose orders lie in this fixed geometric menu AND are ≤sqrt n carry total entropy o(log n). The full source entropy must be ≥(1−o)log n; removing both this menu portion and all d≤D0 as in prior theorem still leaves ≥(1/2−o)log n. Every remaining source prime has per-prime entropy ≤O(U V³/T²). Thus at least ≫T³/(U V³) genuine fresh source primes of rank>d0=D0 either escape the prescribed geometric menu or have d_l>sqrt n. In the special case when EVERY source prime lies in this fixed menu, the entire entropy must come from d_l>sqrt n, where the stronger per-prime bound O(T²/sqrt n) holds; hence at least ≫sqrt n/T such fresh high-order source primes are required. This is an actual-source rank-menu escape dichotomy, not a hypothesis of independence of Fermat quotients.

Only the BCZ step uses the classical unconditional Subspace theorem; the preceding entropy and source theorem did not require it. Neither conclusion makes a new source prime a repeated owner or solves fixed-shift squarefree infinitude.
