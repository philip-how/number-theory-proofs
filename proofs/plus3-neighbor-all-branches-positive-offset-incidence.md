# Every branch of the pointwise +3 trichotomy has proportional actual neighboring offset incidence

31 December 2026. A short strengthening of the [pointwise neighbor entropy](plus3-pointwise-neighbor-exact-once-ordinary-native-repeat-entropy-trichotomy.md), [private ordinary repeat](plus3-neighbor-ordinary-private-repeat-entropy-optimal-proportion.md), and [joint ordinary repeat](plus3-neighbor-joint-repeat-entropy-positive-offset-density.md) proofs. Keep their notation and hypotheses. No new assumptions, no generic singleton exclusion.

The previous joint ordinary repeat theorem gives the first branch as at least (1/4−o(1))M distinct permitted prime offsets r∈R, each admitting in an actual +3 neighboring exponent n±r one genuine PRIVATE ordinary square owner l with Q_p(l)≠0, and the simultaneous height/rank floors. The remaining two branches can ALSO be required to occupy at least (1/4−o(1))M distinct offsets, in addition to the already proved polylogarithmic lower bound on their distinct qualifying source primes.

Indeed if the ordinary repeat vector jointly contributes <T/4 entropy (T=log H), then the other two joint vectors A,B_W (fresh exact-once and common-native repeat) contribute ≥(3/4−o(1))T by subadditivity and injectivity. Split each of those vectors into low-rank d_l≤D0 and high-rank d_l>D0 pieces, where D0=c0 T²/V² and c0 is the same sufficiently small absolute constant; V=logloglog H. Low-rank combined joint entropy is bounded above by the previously checked coordinate-sum estimate ≤T/4. Therefore

    ENT(A_high)+ENT(B_W,high) ≥ (1/2−o(1))T.

At least one of these actual source vectors has JOINT entropy ≥(1/4−o(1))T. Let J count the prime offsets r∈R on which that vector is nonzero. Regardless of any collisions between values at nonzero offsets, its distribution is supported on zero outside that J-set, and on at most J distinct nonzero values within. Thus

    ENT ≤ h(J/M)+(J/M) log J ≤ log 2+(J/M)log M.

Since log M∼T, necessarily J≥(1/4−o(1))M. Each selected high-rank coordinate is actual: for A_high nonzero there exists a fresh exact-once l dividing one of n±r; for B_W,high nonzero there exists a genuinely repeated common-native l in one of those rows. All satisfy Q_p(l)≠0 and d_l>D0, with actual corresponding exponents distinct between distinct positive r (select either qualifying sign). In addition, by upper bounding the same joint entropy by its coordinate sum and using the already established uniform per-source entropy O(U V³/T²), where U=loglog H, either type supplies ≫T³/(U V³) distinct qualifying prime sources.

Hence in every branch the stated qualifying kind of actual neighbors occurs on at least a positive one-quarter asymptotic proportion of all permitted prime offsets, not merely in some very sparse subset. In the common-native repeat branch these rows are nonsquarefree, but their owner primes may recur between rows. In the ordinary repeat branch the witnesses remain distinct and private throughout the whole integer exponent-window. In the third branch the assertion concerns exact-once factors, not the squarefreeness of those rows.

This is a real pointwise offset-incidence amplification and respects the exact depth distinction. The fresh exact-once alternative remains a sufficient escape route for the original isolated square owner, so no fixed-shift squarefree-infinitude conclusion is claimed.
