# Joint repeated-source entropy forces a positive proportion of actual private square-hit offsets

31 December 2026. Strengthens the exact pointwise trichotomy and proportional private-bank addendum:
- https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus3-pointwise-neighbor-exact-once-ordinary-native-repeat-entropy-trichotomy.md, 11,653 bytes @11:39:34;
- https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus3-neighbor-ordinary-private-repeat-entropy-optimal-proportion.md, 5,906 bytes @11:41:18.

The distinction is important: summing coordinate entropies can overcount many repeated primes on one row. Keeping the entire ordinary repeat vector joint eliminates this and forces Ω(H/log H) *different actual neighboring exponents* in the repeated branch.

Retain all notation and hypotheses of those two notes. Let A denote the vector of fresh exact-once coordinates A_l, B_o the vector of ordinary repeated coordinates B_l (over all ordinary actual source primes), and B_W the vector from nonordinary repeated coordinates. Coordinates identically zero may be omitted. The joint vector (A,B_o,B_W) determines the injective symmetric Q_p difference, hence by subadditivity

    log M ≤ ENT(A)+ENT(B_o)+ENT(B_W).       (1)

The key change is that ENT(B_o) is JOINT, not its sum over l. We show, for every fixed γ>0, whenever ENT(B_o)≥γ log H, at least (γ−o(1))M distinct permitted prime offsets r∈R have one of the two genuine neighboring rows N_(n+r), N_(n−r) admitting an ordinary repeated prime l with all the properties:

    Q_p(l)≠0,
    l>H/F,
    d_l=ord_l(2)>H^(2/3)/F,
    ord_l(−3)>sqrt H/F,

where F→∞ arbitrarily slowly, F=H^o(1). These l's may be chosen distinct, one witness per selected offset, and each l² hits only one actual exponent in the entire integer window [n−2H,n+2H]. Thus the selected repeated rows are genuinely distinct exponents and their designated witnesses cannot be shared between them.

## Proof

Split B_o into low-period vector C and private-period vector P at d_l l=4H. The previous addendum gives

    ENT(C) ≤ sum_(ordinary l, d_l l≤4H) ENT(B_l)=O(1),

so ENT(B_o)≤O(1)+ENT(P).

For every active private l, its depth-two hit class has period d_l l>4H; therefore B_l is nonzero at exactly one offset (and possibly is everywhere zero, in which case it is omitted). Consequently for distinct offsets r,s, any nonzero vectors P(r),P(s) have disjoint nonempty coordinate supports and hence are unequal. Let J be the number of offsets r with P(r)≠0. Under uniform r∈R, the distribution consists of J distinct nonzero values each of probability 1/M and zero of probability 1−J/M (omitted if J=M). Exactly,

    ENT(P) = (J/M) log M − (1−J/M) log(1−J/M)
           ≤ (J/M) log M + 1/e.

If ENT(B_o)≥γ log H, this forces J≥(γ−o(1))M because log M∼log H→∞. Each such r has an active private coordinate B_l(r)≠0, which by the exact definitions entails l²|N_(n+r) or l²|N_(n−r). Select one witness and its repeated neighbor at each active r. Two different r cannot share the same witness (private class), and the corresponding actual exponents n±r are distinct. The low height and two low-order candidate deletions from the private-bank addendum remove only o(M) l's total, each affecting at most one possible selected offset; the stronger simultaneous floors therefore lose only o(M) offsets.

This proves the joint-entropy assertion.

## Strengthened pointwise trichotomy

In (1), if ENT(B_o)≥T/4, the preceding argument gives at least (1/4−o(1))M distinct actual prime offsets, each with a true ordinary private repeated witness in its corresponding actual neighboring exponent, all cross-wild Q_p(l)≠0 and with the three stated floors.

Otherwise ENT(A)+ENT(B_W)≥(3/4−o(1))T. Upper-bound these two joint entropies by their coordinate sums and apply the exact previous rank-two entropy argument; the low rank aggregate through D0=c0 T²/V² is ≤T/4, and the uniform high-rank coordinate entropy bound is O(U V³/T²), with T=log H,U=loglog H,V=logloglog H. Thus one of the two previous alternatives holds:
- ≫T³/(U V³) distinct genuine common-W repeated sources l with d_l>D0 and Q_p(l)≠0 in the actual window, or
- ≫T³/(U V³) distinct genuine fresh exact-once sources l∤N_n with d_l>D0 and Q_p(l)≠0 in the actual window.

Hence the ordinary branch is not merely a distinct-prime inventory but a proportional genuine private-square incidence theorem in actual neighboring rows. It still need not occur, due to the other two branches. No unrestricted singleton exclusion or squarefree infinitude follows.
