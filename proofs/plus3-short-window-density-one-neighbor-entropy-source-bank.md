# Short-window same-shift fresh wild entropy bank on density-one actual rows

31 December 2026. Strengthens the audited 11:18:10 original-row neighboring entropy theorem: arbitrary slowly growing short offsets, density-one integer or prime center rows, and square owner p only needs to exceed twice the window radius (not the center index). Key is low-rank distinct-factor count to make almost all prime offsets fresh, and entropy alphabet size bounded by number of offsets (not row magnitude). No original-row singleton exclusion.

Fix any function H=H(X)→∞ with H≤X/3. Then outside o(X) integer center rows n∈(X,2X], or outside o(X/log X) center rows in the prime sampling, the following holds simultaneously for EVERY ordinary actual p²|N_n=2^n+3 with p>2H. There are at least
    ≫ (log H)^3 / [(loglog H)(logloglog H)^3]
distinct primes l, all genuinely fresh l∤N_n, each dividing some actual +3 neighboring row N_(n+r) or N_(n−r) for PRIME H<r≤2H, and satisfying Q_p(l)≠0 and tame order
    d_l > c0 (log H)^2/(logloglog H)^2
with absolute small fixed c0. The liminf constants are uniform in p and in the chosen slowly growing H. As always finite small logs may be truncated. The conclusion is a direct local actual same-family source bank at arbitrary growing window widths. New primes l need not be repeated; no rarity of original high ordinary p² owners is established.

## 1. Almost all short prime offsets avoid all original factors

For an actual original q|N_n, q≥5, q divides either neighboring N_(n±r) iff d_q=ord_q(2) divides r. For prime r this forces d_q=r∈(H,2H], so q≥r+1>H. Let B_n count the bad prime offsets failing coprimality. It is bounded by 1/log H times sum of log q over original primes with H<d_q≤2H.

Supporting prime log inventory from the rank-two box gives
    sum_{q supporting,d_q≤2H} log q ≪ H^(3/2).
In fact in this d-band also sum log q/d_q ≪√H and sum log q/phi(d_q) ≪√H loglog(3H) by d_q>H and elementary totient bound. A fixed q has one tame exponent class n modulo d_q, hence at most 1+X/d_q integer hits. Sum over centers:
    sum_{X<n≤2X} B_n ≪ [H^(3/2)+X sqrt H]/log H.
Relative to X times total prime-offset count ~H/log H, this is O(sqrt H/X+1/sqrt H)=o(1) uniformly. Markov yields almost all center rows having B_n=o(H/logH).

For prime centers, if H≤sqrt X, modulus d_q≤2sqrt X is small enough for BT on (X,2X]; nonreduced classes give zero prime hits once n>d_q. Thus
    sum_{X<n≤2X, n prime} B_n ≪ X sqrt H loglog(3H)/[log X log H],
and relative to (X/log X)(H/log H) is O(loglog(3H)/sqrt H)=o(1). If H>sqrt X use the earlier integer bound, whose relative error on the prime-center denominator is O(log X (sqrt H/X+1/sqrt H))=o(1) under H≤X/3. Again Markov. Thus for almost all centers in either indicated sampling, good prime offsets R have cardinal M=(1−o(1)) H/log H, both actual neighboring row supports disjoint from original N_n. This exceptional family depends only on center rows and H, not on which p is selected.

## 2. Injective source digits for any ordinary p>2H

Fix a retained center n and any actual p²|N_n with ordinary p>2H. For every good prime r∈(H,2H], both neighboring rows are p-units, since gcd with N_n is1. Exactly as in prior note,
    N_(n+r)/N_(n−r) ≡ −2^r modp²,
    Q_p(N_(n+r))−Q_p(N_(n−r)) = r Q_p(2) modp.
As r<p, right sides are distinct on R. Uniform r in R therefore gives entropy log M=(1−o(1))log H for the actual fresh source valuation-difference vector, taking all l with Q_p(l)≠0.

## 3. All entropy estimates transfer with H independent of n

The tame-baseline valuation proof of the previous note works word-for-word on this offset sample using modulus cutoff sqrt H, counting those prime r≤2H in intervals of length H, and M≫H/log H. In detail:
- For a fixed l, contact r lies in one class modulo d_l. On contact valuation is either constant baseline min(s_l,u_l) or equals s_l plus deeper levels with period d_l l^j, from LTE/order lifting, as before.
- For t=d_l l^j≤sqrt H, BT bounds reduced prime-offset hits by O(H/(phi(t)log H)), nonreduced classes at most one. For t>sqrt H integer counting gives O(sqrt H+1) hits. Dividing by M yields the same contact/tail probability bounds x/l^j and b_H=log(2H)/sqrt H as before.
- Important at very short H: the actual valuation magnitudes may be O(n), and cannot simply bound their alphabet by O(H) from sizes. Instead, any random variable depending on r has at most M≤H possible attained values. Thus conditional entropy on a rare tail event is at most log M≤log H (and binary support entropy added); this holds for the upper-modulus tail, and also for a valuation when d_l>sqrt H. The baseline is deterministic and adds no entropy beyond the hit indicator. The geometric tail binary-indicator sum is unchanged.
Consequently per-source coordinate entropy bound remains O(log(2phi(d_l))/phi(d_l)+b_H log H), with high d>sqrt H only O(b_H log H), even if center exponent vastly exceeds window width.

Now repeat the rank-two entropy budget with T=log H,U=loglog H,V=logloglog H. All d≤D0=c0 T²/V² together contribute O(sqrt(D0) loglog D0 + D0^(3/2)b_H log H)≤(.5+o(1))log H for small fixed c0, as in audited prior theorem. Every source l with d_l>D0 contributes ≤O(U V³/T²), using phi(d) lower bound and high-order case. Required remaining entropy ≥(.5−o(1))log H forces the stated count. All these l are actual fixed +3 neighboring factors, outside N_n, and carry Q_p(l)≠0. No assumption on their own base-2 Wieferich status or square depth is made.

This local result holds for each chosen window function H, for both density-one integer and relative-density-one prime center sampling, and all actual ordinary square owners p>2H on retained rows. It remains compatible with an original ordinary singleton in every row.
