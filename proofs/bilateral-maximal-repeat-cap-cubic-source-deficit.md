# Actual maximal repeat portfolios force a cubic ordinary-simplex mass deficit

1 January 2027. Builds on exact high-order bilateral W source theorem from 03:30 pass. This strengthens conditional exclusion of an eventual globally bounded count, not direct exclusion of one unrestricted squareowner.

## 1. Deterministic cubic deficit on a genuinely maximal row

Let N_n=2^n+3 (n≥1). Suppose there is a fixed global eventual upper bound B on the number of distinct repeated odd prime divisors of N_n, and take an actual sufficiently large row n attaining B. Write the actual repeated owner primes as p_i with exact depths e_i≥2, i=1,...,B. Put
    D=lcm_i ord_{p_i^(e_i+1)}(2).
The full exact old profile is preserved by exponents ≡n modD. Let q be any ordinary-to-2 simplex factor of N_n, meaning v_q(N_n)=1 and v_q(2^(q−1)−1)=1. In particular q is odd, coprime to2 and3, and differs from the old p_i. Let d_q=ord_q(2). If q∤D, then the congruences
    m≡n modD, m≡n mod d_q
are compatible and their combined modulus lcm(D,d_q) is coprime to q. Ordinary order lifting then permits an actual exact depth h≥2 at q along a progression of these m, without altering any old depths. Arbitrarily large positive m result, contradicting the global eventual bound B. Thus q|D.

More precisely q|d_{p_i} for some i, because ord_{p_i^(e_i+1)}(2) has only the tame prime factors of d_{p_i} and possibly p_i, and q differs from every p_i. Let S be the product of ALL ordinary-to-2 simplex factors of this row (or any subset product). Then
    S | lcm_i d_{p_i} | ∏_i (p_i−1).
Since the p_i are disjoint from S and each repeats at depth at least two,
    S ≤ ∏_i(p_i−1) < ∏_i p_i,
    N_n ≥ S ∏_i p_i² > S³
for B≥1 (when B=0, S=1 and N_n>1). Consequently S<N_n^(1/3), not merely that each individual simple factor is bounded by an existing repeat height. If all e_i≥h≥2, similarly S<N_n^(1/(h+1)). If n=r is prime and k of the old repeat owners are quotient-private (r|d_{p_i}), then r∤N_r at all r>5 and S coprime r. In this case S | (∏_i d_{p_i})/r^k and hence N_r>S³ r^(2k); with depth h replace 3 by h+1 and 2k by hk. This uses the actual tame order and exact depths, not merely p_i−1 eligibility.

Without the global cap, the same proof is an explicit augmentation alternative: either there is an ordinary2 simplex q outside the period bank and an arbitrarily late row with more repeats at arbitrary exact new depth, or every such q divides the tame bank and the stated mass inequalities follow. In particular the cubic deficit also holds for any row on which no such augmentation is possible. It is not a restriction on an arbitrary isolated owner elsewhere.

## 2. Sparse reciprocal square bank and quantitative maximal-row cap obstruction

Use the definitions from the bilateral target-native note: K(Y) counts the global repeating-square sources of 3^t+2, W(Y) true bilateral sources native-to-3 and ordinary-to-2. For r≡3 mod4 prime, B_r is the full reciprocal part of 2^r+3; B_r≡5 modr and B_r≥r+5. Let G(X)=(logX)^3/[(loglogX)(logloglogX)^3].

Assume K(Y)=o(G(logY)). Under any fixed power-log envelope W(Y)≪(logY)^γ with γ<2, the previous theorem and 4339-byte addendum prove that density-one of the mismatch prime rows have a genuine W exact-one source with d_q>X^δ in (X,2X], any fixed 1<δ<2/γ. Thus for any fixed θ>0, apart from o(X/logX) prime r in [θX,X], r≡3 mod4, such sources exist with d_q>X, by finitely many dyadic intervals. Their chosen q are pairwise DISTINCT throughout the interval.

Assume additionally a global eventual repeat cap B, with every sufficiently large mismatch prime row attaining B (in particular any eventual globally singleton regime with exactly one repeated prime on every integer row). By section 1 every selected q is ≤(2^X+3)^(1/3) across the prefix, giving
    W((2^X+3)^(1/3)) ≥ (1−θ−o(1)) X/(2logX).
Let θ→0, set arbitrary Y=(2^X+3)^(1/3), and conclude
    liminf W(Y) loglogY/logY ≥ 3/(2log2).
If all repeat owners in the maximal rows have depth≥h≥2, replace 3 by h+1. Without W envelope the respective limsup conclusions still hold, by applying the result with γ=1 if that limsup is finite. Under the same hypotheses but with a fixed asymptotic lower proportion λ of mismatch prime rows attaining global B (count from the full prefix), replace the coefficients by λ times their values. Indeed the density-one high-order source property covers the whole fixed [θX,X] and the omitted prefix has at most (θ+o(1))X/(2logX) rows.

Thus in particular the combined hypothesis K sparse and
    limsup W(Y) loglogY/logY < 3/(2log2)
excludes eventual global singleton repeat count. Unlike the earlier sublinear-log W hypothesis, this hypothesis need not be incompatible with the previous mandatory source bound 1/(2log2). No unconditional assertion on this W envelope.

## 3. Larger W envelopes with named actual owner-height estimates

The repository's already checked abc-derived actual owner-height statements (shifted-power-polynomial-cofactor-ridout.md section 5, plus-three-dyadic-early-hit-mass.md) are, respectively, log p=o(n) from named classical rational abc and log p≪ n/log_3 n from named effective abc, uniformly for all actual p²|2^n+3. Here these remain named non-elementary inputs, not new proofs.

Under K sparse, W(Y)=O(logY/loglogY), and the first input, almost every mismatch prime row in (X,2X] carries a W simplex q larger than EVERY actual repeat owner on that row. Indeed for any fixed ε>0 and large X, all such owners have height ≤exp(ε X) uniformly. The selected pairwise distinct high-order W primes with smaller height occur on at most W(exp(ε X))=O(ε X/logX) rows, with constant independent of fixed ε. Their relative upper loss can be made arbitrarily small by ε→0. Thus almost every row admits such q, and the deterministic CRT augmentation preserves every actual repeat profile irrespective of its size. In particular, if there is any eventual finite global cap B, the mismatch prime rows attaining it have relative density zero (no assumption of boundedness on prime rows alone is sufficient to infer this).

Using instead the effective bound, the same density-one augmentation holds under the wider envelope, for fixed 0≤β<1,
    W(Y)≪ (logY/loglogY)(log_4Y)^β.
This is a power-log envelope with γ any fixed value in (1,2), so high-order W sources remain pairwise distinct within the dyad. The owner-height cutoff now exp(CX/log_3X) with fixed C. Its W count is O((X/logX)(log_3X)^(β−1))=o(X/logX), because log_4(exp(CX/log_3X))∼log_3X. Discard these candidates. The same augmentation and maximal-row density-zero conclusion follows. No assertion the named abc input or actual W sparseness follows from the elementary arguments; if one does not use the named input, section 2 remains valid.

All statements concern actual ordinary simplex factors of actual rows and compatible exact-depth promotion. None prohibits one arbitrary private repeated prime from coexisting with those simplex factors. In particular no squarefree infinitude is established.

The stipulated global cap B=1 is already false for the full integer +3 sequence, by the two simultaneous square factors at n=17 and periodic recurrence. The new obstruction applies to general nonaugmentable portfolios and rows attaining a putative larger global cap; it is not a new proof of the B=1 special case.
