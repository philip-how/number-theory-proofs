# Universal simultaneous higher-surplus quadratic-and-higher period screens for balanced partial indices
31 December 2026. Addendum to the weighted equal-order hybrid proof (10,413-byte prior pin) whose universal weighted sqrt-index support is <.366. This extends its moderate-index menu substantially, still unconditionally. No unknown-W plateau exclusion outside the earlier high-period slice, and no fixed-shift squarefree infinitude.

Fix odd c>1 and either sign. Put κ=.79, take any finite set of fixed integers E≥1. For each E choose fixed B_E>1 and λ_E>1/[2(E+1)], λ_E≤1. For p∤2c write d=ord_p2, i=(p−1)/d, ν=v_p(2^d−1). The admissible index menu at E consists of i having some divisor j with
  i^{λ_E} ≤ j ≤ log d/(loglog d)^{B_E}.
As usual finitely many small d with undefined logs may be omitted. There is a positive lower relative proportion of prime exponents r≤X simultaneously with no:
* surplus-depth p^(ν+1)|2^r±c at ANY p≤κX (in particular no ordinary square there), both known W squares, and unknown W plateau square at p≤κX with lcm(2,d)>X;
* for ANY chosen E, p^(ν+E)|2^r±c with admissible index and p^E d≤κ^(E+1) X^(E+1).

In particular fix any A<2(E+1) and choose λ_E strictly between 1/[2(E+1)] and min(1,1/A). For sufficiently small fixed δ>0 with A λ_E+δ<1, the index menu includes every i≤(log d)^A with P^+(i)≤(log d)^δ (set P^+(1)=1): greedily multiply prime factors with multiplicities until first product j≥i^λ_E, and j≤i^λ_E P^+(i)≤(log d)^(A λ_E+δ)≪log d/(loglog d)^B_E. Thus E=1 reaches near-fourth-power logarithmic indices under this mild smoothness condition, and increasing the fixed surplus depth raises the index power to near 2(E+1). These cover additional superlinear p up to the corresponding i^{1/(E+1)} X scale, not all large p.

## Proof
Use the existing checked unconditional partial-Kummer index bound [equation (5), section 4](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-moderate-index-actual-phase-cutoffs.md). For exact index k with chosen divisor j, rank dyad D<d≤2D, independent rational bases 2,c² (always supported whenever ±c is, even if the subgroup has odd order) and actual support, it gives
   #{p} ≪ D f(k)/(j² log D),  f(k)=k/φ(k),
provided j≪t/(log t)^B and j log(2kj)=o(t), t=log D. These hold here since k≤j^(1/λ_E)≪(log d)^(1/λ_E), B_E>1, all fixed. (No need for the stronger unweighted menu summability (6) in that paper; we exploit the period cutoff before summing exact indices.)

Since p=kd+1, period bound p^E d≤κ^(E+1)X^(E+1) implies d≤κ X/k^(E/(E+1)). For d≤sqrt X, p≪sqrt X polylog X, negligible as a high-period singleton count. For larger d and k>H fixed, log D comparable to log X, and geometric summation over rank dyads followed by index sum bounds total candidate primes by
  O((X/log X) Σ_(k>H) f(k) / k^(2λ_E+E/(E+1)))
  ≪ (X/log X) H^{1/(E+1)−2λ_E} = o_H(X/log X),
using bounded mean of f and strict λ_E threshold. This is the only added large-index charge beyond universal low/medium graph sieve. All such candidates are charged at most one row if p^E d>2X. If p d≤2X but p^E d>2X, the event is a subset of the low/medium surplus-one contact already screened (whether ordinary or Wieferich). And if p≤κX it is also a subset of the unrestricted height surplus screen. Therefore it suffices in the extra-depth branch to consider p>κX and p^E d>2X; the bounds above apply a fortiori. The finitely many E tail costs can be unioned, then H→∞.

For the remaining i≤H use one common finite Kummer S including every odd prime≤max(H,499). As in previous hybrid, after r≥εX each actual tame order drop is impossible: d≤κX in every extra-depth branch, and r|d⇒d=r s with fixed bounded s forces p to divide fixed nonzero (±c)^s−1. Surplus height branch already has this property. All relevant high candidates with i≤H obey p≤κ i^{1/(E+1)} X+O(1)≤κ sqrt(i)X+O(1). The height-only candidates obey p≤κX regardless of index, and test index i_S≥1. Thus one common weighted finite Kummer charge κ√i_S suffices for union. The tests are those already audited, with support moment <.366 over all c, signs, and finite S. At a given prime, all selected surplus events are nested (powers of p); any one charge covers the union. If a high-period W square is additionally selected at the linear height, its own square-hit class contains all surplus classes and hits at most one prime row, as in the earlier lemma. Low/medium period avoidance uses previous all-prime surplus-one graph and known W squares, so there is no double charge.

Uniform margin >.29081−κ*.366=.00167; let H→∞ and ε→0. All finite E menus can therefore coexist on same positive-proportion prime rows. No actual higher-degree weight test required, since i^{1/(E+1)}≤√i for every E≥1. This completes proof.
