# Elementary additive bank bounds under finite fixed-depth owners

This extends the [elementary high-rank packing](dyadic-eventual-squarefree-elementary-superlinear-rank-matching.md) and the all-cohort additive matching to a strictly weaker premise, without invoking ABC. It still does not exclude a hypothetical shift or prove squarefree infinitude.

Let \(\mathcal C\) denote a fixed finite nonempty set of distinct odd integers greater than 1. Fix an integer (e\ge2). Suppose that, for every (c\in\mathcal C), only finitely many primes p satisfy
\[
p^e\mid 2^n+c\quad\text{for some } n\ge1.
\tag{1}
\]
The finite exceptional set can depend on c. Eventual e-power-freeness implies (1) with empty set, by periodicity. Hypothesis (1) does not assume eventual squarefreeness even for e=2.

Write each c uniquely (c=d^{2^\nu k}), with d primitive (not a proper perfect power), odd exponent k, and \(\nu\ge0\). Group by (d,ν), with menu of odd k denoted K. Define
\[
\Lambda(a,K)=
(1+\tfrac34\mathbf1_{a\,\text{fourth power}})
\sum_{BE\mid k\ \text{for some }k\in K}
\frac{\varphi(B)}{B\varphi(E)}.
\]
Then the union of actual prime banks for the designated shifts satisfies
\[
\boxed{\displaystyle\liminf_{X\to\infty}
\frac{W_2^{\rm actual}(X)}{\log_2 X}
\ge 2\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu})
\ge 2|\mathcal C|.}\tag{2}
\]
Here \(W_2^{\rm actual}\) counts distinct base-2 Wieferich primes which are actual divisors of at least one of the designated original rows. The same result holds for the total W2 count, but the actual version is stronger.

For a single group (d,ν) or a fixed core d with any finite collection of ν menus, the elementary power-saving error from the original matching applies:
\[
W_2^{\rm actual}(X)\ge
2\sum_\nu\Lambda(d^{2^\nu},K_{d,\nu})\log_2X
-O_{\mathcal C,e,\epsilon}((\log X)^{1-3\epsilon/4}),\quad 0<\epsilon<1/3.
\tag{3}
\]
Only the distinct primitive core separation in (2) uses Corvaja–Zannier's named S-unit theorem from the all-cohort note; the single-core assertion (3) is entirely elementary.

## 1. Removing the genuinely deep fixed-prime bank

Take the union F of the finite exceptional sets in (1), and also include all prime divisors of 2c for the finite menu, zero-phase primes dividing c+1, and the finitely many fixed denominator and resultant primes used in the factor-slot construction. For odd p not dividing c, a reciprocal contact of depth j in (c2^s+1) transfers to an original contact of depth j by using positive exponent (n\equiv-s\pmod{\operatorname{ord}_{p^j}(2)}). Thus every p outside F has all original and reciprocal depths at most e−1. Such p is base-2 Wieferich if it is actual: otherwise every original tame contact lifts to depth e because \(\operatorname{ord}_{p^j}(2)=d_p p^{j-1}\), contradicting (1). More precisely its tame-order ramification depth \(w_p=v_p(2^{d_p}-1)\) exceeds the valuation of each of its actual occurrences. Indeed if a contact has depth h≥w_p but h<e, it is a contact modulo \(p^{w_p}\), and the full ordinary lifting sequence beginning at level w_p gives a contact at depth e. This follows from LTE and the order formula: \(2^{d_p}\) generates the group of principal residues congruent to 1 mod \(p^{w_p}\) in \((\mathbb Z/p^e)^*\). Consequently for these permitted high primes every occurrence has an exact tame contact depth between 1 and e−1 and is strictly below the native ramification depth. This exact valuation is constant across an original period and transfers to reciprocal exponents by reflection. This is not a claim that every selected p occurs to valuation one.

For each fixed p in F and any fixed shift, its total logarithmic valuation mass over either side through exponent N is \(O_{c,p}(N)\). If p divides 2c it cannot divide either row, since c is odd and rows are odd. Otherwise (v_p(2^n+c)\le C_{c,p}N) by the integer size bound. For any depth j, occurrence exponents form either no class or one class modulo (d_{p,j}=\operatorname{ord}_{p^j}(2)). By LTE,
\[
d_{p,j}=d_p p^{\max(0,j-w_p)}.
\]
Consequently
\[
\sum_{n\le N}v_p(2^n+c)
\le \sum_{1\le j\le C_{c,p}N}(N/d_{p,j}+1)=O_{c,p}(N).
\]
The same estimate holds for reciprocal rows (c2^n+1\). Summing over the fixed finite F and finite menu gives O(N). This step is essential: non-squarefree rows can have arbitrarily high multiplicity at the exceptional primes, but their *aggregate* contribution is negligible.

## 2. Bounded multiplicities replace squarefreeness

For each fixed c, the rank-two collision estimate from the elementary companion reads
\[
\sum_{p\nmid2c,\,-c\in\langle2\rangle,\ d_p\le D}\log p\ll_c D^{3/2},
\qquad
\sum_{p\nmid2c,\,-c\in\langle2\rangle,\ d_p\le D}\frac{\log p}{d_p}\ll_c D^{1/2}.
\]
Outside F, every contact has multiplicity at most e−1. Therefore total mass of all valuations at low-order primes \(d_p\le D\), or any prime in F, across both sides and all menu shifts is
\[
O_{\mathcal C,F}(N)+(e-1)O_\mathcal C(N\sqrt D+D^{3/2}).
\]
For fixed e and \(D=N^{4/3-\epsilon}\), this is \(O(N^{2-3\epsilon/2})\). The factor-slot missing estimate is unchanged: the sum of valuations across the factors of an integer is its full valuation, regardless of overlaps, so missing slots charge no more than this full mass. Remove the first \(N^{1-3\epsilon/4}\) rows and then all bad slots, obtaining \(O(N^{1-3\epsilon/4})\) missing-slot error. For different slots in the same row, the fixed resultant exclusions in F ensure that a selected high prime lies in at most one slot. These include any split factors of the fourth-power exceptional case: fixed integer polynomial factors in a fixed integer evaluation variable have nonzero fixed resultant. Cyclotomic slot factors across the fixed menus likewise meet only fixed primes, beyond the common reduced labels treated by the earlier all-cohort proof. Thus permitted higher valuation does not cause extra matching overlap.

Choose one p outside F from each remaining slot, all with d_p>D. Every selected p is actual W2 (reciprocal contacts reflect to original contacts), with depth between 1 and e−1. All same-side distinct row matching and cross-side disjointness follow exactly from large-order divisibility as before. Across shifts within one common primitive core, the high-order rank matching proves equality of signed reduced exponents in the same-side case and excludes opposite sides; disjoint cyclotomic labels or distinct 2-adic factor degrees disallow all additional sharing. Hence the same packing coefficient and error (3), now under (1).

## 3. Distinct primitive cores and restricted high-rank inventories

For genuinely distinct primitive cores, use the Corvaja–Zannier primary theorem cited in the all-cohort note (Monatsh. Math. 144 (2005), 203–224; arXiv:math/0311030v2, Corollary 1). Across any fixed pair of distinct cores, the gcd log of an original or reciprocal row on each core is o(N), uniformly over both row exponents ≤N. This is independent of squarefreeness and depends only on multiplicative independence of the two S-units and the fixed menu.

For any fixed sufficiently large K0 depending on the menu, perform both-side matching through (N=\lfloor K_0\log_2 X\rfloor\), choosing eligible factor slots of size ≤X. Let A(X) count the distinct primes p≤X, p outside F, actual to some original or reciprocal row in the menu through N, with d_p>D. This is a *restricted actual high-rank inventory*, not the total Wieferich count. If A(X)/log₂X has infinite liminf the desired bound on it is trivial; otherwise take a subsequence attaining its finite liminf. On this subsequence there are O(N) such primes. Each p occurs at most once per side per shift, because d_p>N. Any shared prime occurring in two distinct primitive cores has log p=o(N), uniformly by the gcd theorem, and its valuation in any occurrence is bounded by e−1. Therefore removing **all** shared high primes from the eligible factors costs only o(N²) total logarithmic mass. Outside an initial o(N) rows, every fixed-weight factor slot has enough mass to contain an unshared admissible high prime except for o(N) missing slots (choose a vanishing cutoff fraction slowly enough). The same disjoint factor-height packing within each core now joins across distinct cores, giving
\[
\liminf\frac{A(X)}{\log_2X}\ge2\sum_{d,\nu}\Lambda(d^{2^\nu},K_{d,\nu}).
\]
This is stronger than the unrestricted actual-bank conclusion (2). Because A(X) is defined using a cutoff D, no global bound on other Wieferich primes enters the proof.

The inequality \(\sum\Lambda\ge |\mathcal C|\) follows as in the all-cohort note by retaining only disjoint labels BE=k for each distinct k in its own menu. For fixed k the corresponding sum is \(\prod_{\ell\mid k}(1+1/[\ell(\ell-1)])\ge1\).

Optionally, on any subsequence with A(X)=O(N) the rank cutoff D can be upgraded to \(N^{2-\epsilon'}\) for any fixed \(\epsilon'>0\): the individual rank-two collision gives \(\log p\ll_{\mathcal C}\sqrt{d_p}\). For each p in A(X) with D<d_p≤N^{2−ε′}, there are O(1) eligible row contacts, each of capped valuation, with log p=O(N^{1−ε′/2}). Their total mass on the subsequence is o(N²), so the same argument leaves the full additive coefficient. To assert this for the *more narrowly restricted inventory itself* would require additional control of primes in the intervening ranks, because a narrow inventory of O(N) need not control A(X); we make no such claim.

**Scope.** Hypothesis (1) is stronger than merely saying finitely many ordinary prime factors: the latter permits repeated factors of unbounded depth at infinitely many Wieferich primes. But (1) can hold even if every row is nonsquarefree, and for e>2 even if infinitely many distinct square owners occur. The bound (2) has no harmonic loss in e, improves the coefficient over the earlier full depth/cohort occurrence bound, and removes the named ABC input in the finite-depth setting. It is a necessary Wieferich-bank obstruction, not a contradiction or the resolution of either fixed-shift squarefree question.