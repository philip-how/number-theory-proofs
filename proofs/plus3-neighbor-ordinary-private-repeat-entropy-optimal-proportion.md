# Private ordinary repeated-neighbor entropy: sharp offset proportion and simultaneous rank floors

31 December 2026. Addendum to exact https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus3-pointwise-neighbor-exact-once-ordinary-native-repeat-entropy-trichotomy.md (11,653 bytes @11:39:34). Strengthens branch 1 from an unspecified Ω(H/log H) count to the corresponding exact entropy proportion of distinct genuine PRIVATE ordinary square owners, with simultaneous rank and height floors. The preceding pointwise hypotheses, source labels and A_l/B_l decomposition stay unchanged. This is an actual local neighboring-square incidence theorem, not generic exclusion of the original p.

Use notation N_m=2^m+3, H→∞, arbitrary integer n>2H, ordinary actual p²|N_n with p>2H, permitted prime offset set R of cardinal M∼H/log H (all except at most r=d_p), T=log H. The ordinary repeated entropy in (1) of the preceding note is

    E_ord = sum_(ordinary l) ENT(B_l).

For any fixed γ>0, if E_ord≥γT, then there are at least

    (γ−o(1)) M

distinct ordinary sources l with Q_p(l)≠0 and ACTUAL l² incidence at one of the indicated neighboring rows, having PRIVATE square period d_l l>4H. Moreover all those counted may be required, for any arbitrarily slowly diverging F=H^o(1), to satisfy simultaneously

    l > H/F,
    d_l=ord_l(2) > H^(2/3)/F,
    ord_l(−3) > sqrt(H)/F.

The o(1) is uniform in n,p for chosen F and fixed γ. Every such l² can divide at most one of ALL actual rows with exponent in [n−2H,n+2H], not just one sampled prime offset. No assertion of uniqueness of the square owner within its own row is made.

## 1. All ordinary repeated sources of nonprivate square periods contribute only bounded entropy

A nonprivate ordinary square period is d_l l≤4H. Since l>d_l, these have d_l≤2 sqrt H. The elementary rank-two inventory established in the preceding proof yields O(H^(3/4)/log H) distinct supporting l of this type, uniformly including every center and all prime heights.

Repeat the encoding of ordinary repeated valuations in preceding §2, but choose cutoff L=H^(7/8). For every t_(l,k)=d_l l^(k−1)≤L, k≥2, Brun–Titchmarsh now has denominator log(H/t)≥(1/8)log H, giving probability O(1/phi(t)) after division by M. Hence the sum of their binary entropies, all ordinary l and k≥2, both signs, is bounded by an absolute constant from preceding (2),

    sum_(l supporting) sum_(k≥2) log(2phi(t_(l,k)))/phi(t_(l,k)) < ∞.

For each ordinary l with t_(l,2)≤4H, encode all remaining levels beyond cutoff by v 1_(v≥k0) where k0 is the first k≥2 with t_(l,k)>L. Its event probability is O((H/L+1)/M)=O(H^(−7/8)log H) and its conditional alphabet has size ≤M. Thus each sign tail entropy is O(H^(−7/8)(log H)^2). The number of these l is O(H^(3/4)/log H), so summed over all small-square-period ordinary l and both signs the tail contribution is

    O(H^(−1/8) log H)=o(1).

The preceding encoding determines both fresh and old versions of B_l. We conclude

    sum_(ordinary l, d_l l≤4H) ENT(B_l) = O(1).      (A)

No count of prime heights or valuation magnitude at huge n entered (A). The upper cutoff 4H is the full actual exponent-window length.

## 2. A private ordinary repeated source carries at most one offset symbol

For ordinary l with d_l l>4H, the depth-two congruence class (if nonempty) can hit at most one integer exponent in the whole interval [n−2H,n+2H]. Therefore if B_l is nonzero anywhere then at exactly one sampled r it has one fixed nonzero value (the positive or negative repeated contribution from that single row), and for all other r it vanishes.

This holds also for old l: the definition B_l=(v^+ − 1)_+−(v^− − 1)_+ (old-source tame indicators cancel) is nonzero only at a repeated contact. In the fresh definition B_l=v^+ 1_(v^+≥2)−v^− 1_(v^−≥2), the same observation applies. Thus each active private ordinary B_l has exactly binary entropy h(1/M), which is

    h(1/M) = [log M+1+o(1)]/M = (1+o(1))T/M.

By (A), if E_ord≥γT, the count of active private ordinary B_l is therefore at least (γT−O(1))/h(1/M)=(γ−o(1))M. Every such source is actual repeated and has Q_p(l)≠0 by definition; p itself did not divide any permitted neighbor.

## 3. Delete low height and both low-order palettes

The following finite candidate counts are independent of n,p:
- l≤H/F: O((H/F)/log(H/F))=o(M) by prime density.
- d_l≤H^(2/3)/F: O((H^(2/3)/F)^(3/2)/log(H^(2/3)/F))=o(M) by the rank-two supporting inventory.
- m_l=ord_l(−3)≤sqrt H/F: every l in a fixed m_l=m divides the nonzero numerator of (−3)^m−1. Its logarithm is O(m); also l≥m+1. Over dyadic m-bands, this supplies O(Y²/log(2Y)) distinct l of m_l≤Y. Taking Y=sqrt H/F gives o(M).

These three deletions remove only o(M) actual ordinary repeat sources, preserving the proportional count and true private-period property. If desired, the retained d_l*l exceeds H^(5/3)/F², much stronger numerically than the window bound for slowly growing F.

Consequently in the pointwise trichotomy, whenever the ordinary repeated contribution is ≥T/4, branch 1 may be strengthened to (1/4−o(1))M distinct genuine PRIVATE ordinary square owners with the simultaneous lower floors. More generally the coefficient is γ for any fixed positive entropy share γ.

## 4. Scope

This is not a new sieve of the original high owner: its ordinary source p has been used to extract an injective neighbor signature. The alternative fresh exact-once entropy branch still permits the original p to be an isolated square owner. The pointwise theorem does not say every center has positive local repeat density; it does force that density (counted as distinct private repeated prime witnesses, possibly more than one per row) whenever its symmetric digit entropy is supplied by ordinary repeated valuations. No conditional prime distribution input.