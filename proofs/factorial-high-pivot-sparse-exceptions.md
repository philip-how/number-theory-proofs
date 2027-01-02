# High-coordinate pivot pruning: much smaller actual exception sets for mixed rational owner tuples

2 January 2027. A transfer improvement for the previously proved global weighted-rank/pivot adaptive systole, segmented bank transition, exact short-prefix bank and harmonic-defect theorems. Requires only one genuinely high prime among the surviving rational constituents, not that the whole support consists of high primes. This is an actual original-row pruning improvement, not a new squarefree conclusion.

## Statement

Fix the finite menu of signed nonzero shifts c, factor L_0=lcm |c|, and epsilon>0 as in the accompanying order theorems. For each dyadic X and threshold P_0>X, all their conclusions for a nontrivial reduced positive rational a=A/B with at least one constituent p>=P_0 can be required after excluding at most

    O_(c,epsilon)(X^epsilon min(X^(2/3), 1 + X log(2X)/log P_0))       (1)

actual physical original rows n in [X,2X], with the same prefix, aggregate height, and any extra fixed-parameter conditions as the corresponding order theorem; constants may also depend on those extra fixed parameters. Every constituent is still required genuinely to divide n_p!+c_p at a retained physical source row with p>n_p, and source rows may differ arbitrarily. The other surviving constituents may have any allowed heights, including primes close to the original rows. For signed cofactor combinations a is the exact net reduced positive rational, and its high constituent must survive cancellation.

In particular one may require the adaptive/segmented combined estimate

    log ord_(j!/L_0)(a) >= j log[(j/h)log X] - O_(c,epsilon)(j)

for h=log(AB)<=j and common prefix j<=min n_p. The corresponding every-divisor primary mass statement is true with cutoff Y=floor((j/h)log X). For h<=Cjlog j, the separate short-prefix bank bound remains

    log ord_(j!/L_0)(a) >= j log[min(j,eta log X)] - h - O_(C,c,epsilon)(j).

Both estimates are unconditional necessary order restrictions. If P_0=exp(X^beta) with fixed 1/3<beta<1, (1) is O(X^(1-beta+epsilon) log X); if P_0=exp(delta X) with fixed delta>0 it is O_delta(X^epsilon log X). This allows particularly small exceptions in the high logarithmic height regime of the segmented and short-bank bounds.

If all high constituents in the specified tuple have a genuine positive depth at least r at their selected physical source rows, for an integer r>=1, one may prune only actual depth-at-least-r contacts at high pivot primes and replace log P_0 in (1) by r log P_0. Without this common depth condition on all high constituents, use r=1: a pivot might hit another surviving high coordinate. All statements concern actual row divisibility by p^r, not symbolic coordinate flags.

## Proof

Revisit the global-bad rank argument at one height/prefix scale. It gives a span U of exponent vectors of the globally bad family, with dimension <=X^(1/M+o(1)) for a fixed integer M>=2 with 1/M<epsilon. Instead of taking pivot coordinates in the entire finite coordinate space, project U first onto the coordinates indexed by primes p>=P_0. Take a full column-rank minor of a row basis of this projected subspace. The resulting pivot prime set E consists entirely of high coordinates and has cardinality <=dim U. Every bad rational with at least one high constituent has a nonzero projection into this subspace, so at least one of its high pivot coordinates is nonzero. Thus deleting rows that have a high pivot as actual exterior factor excludes every such global-bad rational, irrespective of the low coordinates in its support. The entire low-only subfamily is immaterial. This argument applies unchanged to the improved numerator/denominator grid and smaller W threshold T/log X in the harmonic-defect version.

For the segmented-bank transition and short-prefix bank theorems, the counting argument instead directly bounds the number of marked globally bad rationals by X^(4h_0+o(1)), where h_0 is the sufficiently small fixed bank-weight parameter. Ignore marked rationals with no high constituent; from each remaining marked rational choose just one high constituent. Thus again the selected prime set has the same size bound but contains only high primes.

The number of scale choices in these proofs is X^o(1), and their rank/count parameters can be chosen with strict slack below epsilon. Hence the union E of selected high prime coordinates over all scale choices satisfies |E|=O(X^epsilon), uniformly in P_0. It is enough to bound the actual physical rows hit by each high prime.

For each fixed p>=P_0 and c, rows n in [X,2X], n<p, p^r|n!+c have at most O(X^(2/3)) hits by the usual modulo-p gap count: each gap g requires the nonzero monic polynomial product_(i=1)^g(n+i)-1 mod p to vanish at its start, all starts are distinct residues because n<p, hence at most g starts per fixed g, and one optimizes O(K²+X/K). Also, for two consecutive hits n,n+g the factorial n! is a p-unit, so

    p^r | product_(i=1)^g(n+i)-1.

The integer on the right is strictly positive for large X and at most (2X)^g because the last factor is n+g<=2X. Therefore g>=r log p/log(2X)>=r log P_0/log(2X). The sum of all actual hit gaps is at most X, giving at most 1+X log(2X)/(r log P_0) hits. Combining the two bounds and summing over E and the finite menu proves (1) (with r=1 by default). For the r-version all high constituents are genuine contacts at depth >=r, so any selected high pivot excludes its chosen source row under precisely this stronger pruning. No condition on low depths is needed.

Finally the retained tuples with a surviving high constituent avoid their required high pivots and hence are not globally bad. All downstream local-order proofs are unchanged. For the combined adaptive/segmented estimate quoted above, if (j/h)log X<=X^kappa use the segmented theorem; otherwise j/h>=X^(kappa/2) for large X, so log(j/h)>= (kappa/2)log X and the original adaptive cutoff (j/h)log(j/h) is comparable to (j/h)log X. Increasing this cutoff by any fixed factor costs O(j) primary mass by e_q<=j/(q−1) and the Mertens estimate on the intervening primes. Thus both branches give the displayed full-range bound for h<=j, with the common divisor cutoff and union of the corresponding high-pivot exception sets.

All high thresholds P_0 are parameters chosen before constructing the exception set. Uniformity in constants does not assert a single exception set with simultaneously decreasing cardinality for every P_0. If desired finitely or polylogarithmically many threshold scales may be combined by explicit unions, with the corresponding cardinality accounting.
