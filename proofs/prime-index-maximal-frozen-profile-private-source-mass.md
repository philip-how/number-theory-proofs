# Maximal reduced prime-index profile forces an almost-every-row private escape source

1 January 2027. Addendum to the exact 11,653-byte frozen prime-index portfolio/source trichotomy. Stronger unconditional counting once the compatible augmentation alternative is excluded by an actual maximal prime-index-compatible profile. Uses elementary rank-two log-mass pruning rather than the local-character entropy, and forces private escape factors on almost every actual prime row. No blanket bound on the maximal compatible profile count asserted.

Retain fixed a,c,D,u as in the preceding proof, gcd(u,D)=1, and a fixed finite exact-depth target profile compatible with actual prime exponents m≡u modD. Fix a finite palette of already selected primes and primes dividing 2acD. Suppose there is NO new source l outside this palette in the sampled actual prime rows

    R={prime m:X<m≤2X, m≡u modD}

that is both reduced phase (gcd(m,d_l)=1, d_l=ord_l(a)) and prime-index square-capable as defined in the preceding note (ordinary Q_l(a)Q_l(c)≠0, or common-native both Q's zero). This no-new-source premise follows, in particular, if the selected profile is maximal among reduced-compatible prime-index repeat portfolios refining the original reduced AP: every qualifying source could otherwise be imposed as a new repeat with all old depths by the already proved reduced CRT+Dirichlet argument. We need only the premise for the displayed sample, not any arbitrary pointwise no-singleton hypothesis.

Then outside O_(a,c,D,palette)(sqrt X) actual prime rows of R, there exists a genuinely new prime factor l with d_l>X, private throughout the ENTIRE integer exponent interval (X,2X], of one of these two kinds:

- rank drop: m|d_l;
- prime-index-unliftable: either native base/non-native target, or ordinary base/native target, i.e. Q_l(a)=0,Q_l(c)≠0 or Q_l(a)≠0,Q_l(c)=0. Every such actual prime-index factor has exact depth1 at all sufficiently large prime exponents (the finitely many self-index contacts l=m|a+c excluded).

One of these kinds occurs on at least (1/2−o(1))|R| rows, with selected source primes distinct between rows. In the rank-drop branch one can additionally insist d_l/m=ord_l(−c)>sqrt X/F and l>X^(3/2)/F for any F→∞ arbitrarily slowly, as in the preceding note.

## Proof

Any supporting l outside the finite palette is either rank drop (m prime and m|d_l), hence d_l≥m>X and already has the asserted high private period, or is reduced phase. In the latter case the assumed absence of any new square-capable reduced source forces exactly the prime-index-unliftable alternatives. Thus if d_l≤X, EVERY nonpalette contact at a sampled prime row has depth exactly one; the alternative rank drop is impossible in such a period range. This is the essential actual-source distinction; no estimate for arbitrary high valuation of an ordinary square owner is being assumed.

For each such l of d_l≤X, the tame exponent class is single modulo d_l, so it hits at most X/d_l+1≤2X/d_l integers in (X,2X], and no more sampled prime rows. Its logmass contribution is at most 2X log l/d_l, as its sampled contacts are all exact-one.

The standard fixed-base rank-two box argument gives sum_(d_l≤Y, supporting) log l ≪_(a,c) Y^(3/2). By summing dyadic d_l bands (or partial summation), we obtain

    sum_(d_l≤X,supporting) log l/d_l ≪_(a,c) sqrt X.

Hence every low-order nonpalette factor combined contributes total O_(a,c)(X^(3/2)) logmass to all sampled rows. There is NO distinct-source count hypothesis and no need to use BT here. The finite palette contributes O_(a,c,palette)(X): for each fixed prime, valuation level periods grow geometrically by the prime after a fixed initial baseline (also 2 with LTE on a²), all attained levels at most O(X) by row size, so summing O(X/period+1) per level gives O(X).

Every actual sampled row without a new factor of d_l>X must consume its entire log size from this limited low-order and palette mass. Each row has log size ≫_(a,c) X. Therefore at most O_(a,c,palette)(sqrt X) such rows exist. Fixed reduced AP PNT gives |R|∼X/[phi(D)logX], so this is o(|R|). On each remaining row select one high-order nonpalette l. No two chosen rows can share l because any two tame contacts in the integer window require d_l dividing their nonzero difference less than X. Split these distinct chosen sources into rank-drop and prime-index-unliftable; either type provides at least half the rows, with the stated o(1). Rank-drop refinement deletes at most o(|R|) primes with target order≤sqrt X/F by the fixed-target order inventory, exactly as prior proof.

## A concrete conditional restriction

Suppose the total count of actual supporting primes l≤Y at which EITHER base a OR target c is Wieferich is o(log Y/loglog Y). This is a hypothesis, not established. All prime-index-unliftable primes belong to that union (and are genuine supporting primes). The menu's prime heights are ≤Y_X=exp(2X log a+O_(a,c)(1)), so there are o(X/logX)=o(|R|) possible prime-index-unliftable primes at this height. Since the newly extracted high-order sources are distinct private primes, unliftable sources can account for only o(|R|) of the qualifying rows. Thus under this sparseness hypothesis and no compatible augmentation, ALMOST EVERY actual prime exponent in the fixed reduced progression has a genuine rank-drop prime factor l with d_l multiple m, and by the same deletion l>X^(3/2)/F, ord_l(−c)>sqrt X/F. This is an actual massive rank-drop demand, not a proof that such sources are impossible.

In particular even a sparse ordinary/base-native count alone is insufficient to conclude compatible prime-index augmentation from this argument, because the target-native and rank-drop branches must be addressed. The actual rank-drop branch remains admissible even if all native supporting primes were absent. No general prime-index squarefree infinitude or arbitrary first-hit owner exclusion follows.
