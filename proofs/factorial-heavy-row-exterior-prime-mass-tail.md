# Heavy-row concentration for actual exterior prime mass of fixed shifted factorials

1 January 2027,  Unconditional, direct original fixed-shift support. Improves the previously published average weighted incidence bound (factorial-large-exact-once-prime-mass.md) by grouping only the heavy selected rows instead of all rows in equal physical windows. In particular gives a stronger zero-density rate for smooth true cofactors under an actual sole-square profile. It does not exclude arbitrary isolated square owners.

## 1. Exact selected-row inequality

Fix nonzero integer c, X large, integer r>=1, real Y>0. Define the distinct exterior prime logmass
    M_r(n;Y)=Σ_{X<q<=Y, q prime, q∤c, q^r|n!+c} log q,
for X<=n<=2X. Equivalently one may include all primes and subtract O_c(1) per row, since a prime <=n dividing n!+c divides c. For r=1 this is ordinary distinct prime mass; for r>=2 it counts repeated prime support once, not full multiplicity.

Let E be ANY selected set of K physical rows in [X,2X], and s>=1 any integer block size (number of selected rows, not elapsed row span). Then
    Σ_{n∈E} M_r(n;Y)
      <= (K/s+1) θ(Y) + (s²/(4r)) X log(2X),              (1)
where θ(Y)=Σ_{q<=Y} log q. No hypothesis of uniform spacing, bounded multiplicity or any prime height range.

Proof: order the K selected rows, group into successive sets of at most s selected rows. For a prime q, in each group charge its first appearance at depth r at most once. All these charges contribute <=ceil(K/s) θ(Y). Charge every subsequent appearance to one preceding occurrence in that group. For a pair i<j, q shared at depth r implies
    q^r | j!/i! − 1
since q∤c and subtracting the two actual congruences eliminates i!. The integer marker is positive and its logarithm <=(j−i)log(2X). Thus all shared prime charges of one pair contribute <=(j−i)log(2X)/r, by summing q-adic divisibility weights in that single actual marker. A given prime may charge the same pair at most once; repeated primes elsewhere do not invalidate the upper bound.

For any group of sorted positions n_1<...<n_u with u<=s, sum of pair gaps is exactly
    Σ_{i<j}(n_j−n_i)=Σ_{d=1}^{u−1} d(u−d)(n_{d+1}−n_d)
                        <= (s²/4)(n_u−n_1).
The extreme spans of the disjoint ordered groups sum to at most X, so all pair charges across the chosen set contribute <=(s²/(4r)) X log(2X). This proves (1), including groups with one label.

## 2. Quadratic heavy-tail bound rather than Markov's power 2/3

For fixed η>0 (or a positive moving η), let E consist of rows with M_r(n;Y)>=η X log X, and put
    Z=θ(Y)/(η X log X).
Then (1) gives
    K(1−Z/s) <= Z + [log(2X)/log X] s²/(4rη).          (2)
Choose s=ceil(3Z/2) if Z>=1, and s=2 if Z<1. Thus uniformly
    K << Z + (Z+1)²/(rη),                              (3)
with an absolute constant, or take the trivial K<=X+1 if the bound is larger. If Z→∞, preserving the leading constant gives
    K <= (27/(16rη)+o(1)/(rη)) Z² + 3Z,                (4)
where the o(1) is from s/Z→3/2 and log(2X)/log X→1, independent of η,r. If θ(Y)<η X log X then no heavy row exists at all by the trivial bound M_r<=θ(Y), so the very small-Z regime of (3) is avoidable. The fixed-shift occurrence of primes dividing c is harmless: for full prime logmass lower threshold replace η by η−O_c(1/(X log X)).

At Y=X^(3/2) log X/J with J→∞ and Y→∞, θ(Y)~Y (if Y too small use trivial zero). Thus for fixed η and r,
    K << X/(r η³ J²) + √X/(η J)+1/(rη)
in the useful range; more tightly use (3) when Z bounded. This is a quadratic exceptional tail in J, instead of the J^(−2/3) from Markov applied to the older unrestricted average incidence bound. It is a statement about number of genuinely heavy physical rows, not a uniform upper bound on individual prime multiplicity or repeated-owner count.

## 3. Direct actual original cofactor consequence (no moving shifts, no abc needed under profile)

Let c0=|c|, sgn c=s0, F=n!/c0 for n large. At any actual exterior square owner p² of F+s0, put Q=(F+s0)/p². Suppose Q is squarefree (exact singleton, with p not dividing Q if the owner depth is exactly two). Allow any p-height range satisfying log p=o(n log n), or more generally log Q>=(η0+o(1))n log n for fixed η0>0. Every prime divisor of Q is exterior to n and divides the original shifted factorial. Its logarithmic mass is exactly log Q. Thus on such actual profile rows, the log mass of Q at primes q<=Y is bounded above by M_1(n;Y) regardless of whether p itself is included in the latter. If all simple cofactor primes <=Y and η<η0, then the row is heavy. The number of such actual singleton rows in a dyad is at most
    O_{η0}((Y/(X log X))²+Y/(X log X)+1).
For Y=X^A with 1<A<3/2 this is O(X^(2A−2)/(log X)^2+1), a power-saving exception among ALL rows. The profile assumption need not hold on the other rows. At Y=o(X^(3/2)log X), on density-one rows with the exact singleton profile, nearly all their simple cofactor logmass lies above Y, provided logp=o(log n!) so logQ~nlogn. For any fixed η0 and proportion threshold use (3); for the full o(1) logmass statement choose a slowly decreasing η with (Y/(X^(3/2)log X))² /η³→0. This is unconditional within the actual profile, and stronger quantitative exceptional counting than applying the existing average bound directly.

At a fixed critical height Y~C X^(3/2) log X, if η≈1 (moderate actual singleton squarepart), (4) gives limsup fraction of such rows with all simple factors <=Y bounded by min(1,27 C²/16). For smaller C this explicit quadratic dependence improves the coarse all-row block bound. No conclusion that a singleton profile occurs in positive density, or that any p is absent.

For a single true exact singleton with moderate p, the simpler pointwise argument θ(P_simple)>=logQ already gives largest simple prime at least (1-o(1)) n log n. The selected-row argument above is genuinely an averaged stronger restriction at exponent 3/2, on the original true Q and fixed c.

## 4. Optional combination with the named verified abc input, not used for (1)–(4)

The published pointwise radical-deficit-checked-abc theorem gives repeated-prime full logmass ≤(24log2+o(1)) nlogn/loglog n for every late fixed-shift row. For those using this named input, combine (3) at r=1 with Y=X^(3/2)log X/(loglog X)^(3/2+ε) and η=(loglog X)^(-1−ε/3). Then K/X << J^(-2) η^(-3)= (loglog X)^(-ε) (lower-order terms negligible), and the small distinct-prime mass is o(nlogn/loglog n) on all other rows. Subtracting both small-prime and repeated-prime mass yields exact-once prime mass ≥ nlogn−(24log2+o(1))nlogn/loglog n above this sharper threshold. The previous published version took denominator (loglog n)^2 and Markov on unconditional mean. This paragraph is an application of its explicit named radical inequality; the selected-row theorem itself is unconditional.

## 5. Scope

No inference that the heavy prime mass is carried by or excludes the actual repeated prime p. A true singleton p² with even a single huge simple companion is compatible with the bounds. The main new content is arbitrary selected-row concentration, improving tail exponents for original (not moved) actual simple-cofactor prime support, not a proof of fixed-shift squarefree infinitude.
