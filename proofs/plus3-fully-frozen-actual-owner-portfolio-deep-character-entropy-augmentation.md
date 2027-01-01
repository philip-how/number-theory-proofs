# Deep local-character entropy with the entire actual +3 owner portfolio frozen

1 January 2027. This extends the [three-forward downgrade](plus3-forward-downgrade-actual-simultaneous-owner-source-trichotomy.md) and [portfolio-rotation](plus3-forward-downgrade-finite-growing-actual-owner-portfolio.md) notes, but requires NO downgrade of the original owner. Freezing its exact depth suppresses the first wild digit; the full local principal-unit group at increasing precision recovers injectivity. The resulting dichotomy gives genuinely compatible actual repeated-prime augmentation or a large bank of native primes that are provably unliftable in the entire fixed +3 family. No claim that the latter alternative is impossible.

Fix a genuine actual row N_n=2^n+3 and any finite selected list of prime factors q_i, with their actual exact depths h_i≥1 (the selected list may contain repeated primes and simple primes). Choose any fixed auxiliary odd prime p≥5, with h=v_p(N_n)≥0; if selected already, retain its natural depth. Put D equal to a positive multiple of ord_{q_i^(h_i+1)}(2) for all selected primes and ord_{p^(h+1)}(2). Thus every exponent congruent to n modulo D preserves all these exact valuations, including p depth h. No ordinary assumption on p is needed. Write a=v_p(2^D−1)≥h+1.

Fix any epsilon>0 sufficiently small. Let H→∞, T=log H,U=loglog H,V=logloglog H, prime k∈(H,2H], M∼H/T. Set s=ceil(log_p(2H)), K=a−h+s, b=floor(delta s) for small fixed delta>0 chosen in terms of epsilon. Two quantitative alternative banks exist with the following additional properties:
- at least (1/2−epsilon−o(1))M distinct prime offsets k have a qualifying source prime l on the ACTUAL row N_(n+Dk);
- the bank has ≫_epsilon T³/(D³ U V³) distinct such primes;
- every l is outside the selected portfolio and pD, has reduced tame order rho_l=ord_l(2^D)>c_epsilon T²/(D³ V²), and its principal p-primary order (the order of l^(p−1) modulo p^K) exceeds p^b.

The alternatives are:
(A) every such l is a NEW compatible square-capable prime. Each can be made an actual repeated prime in infinitely many rows simultaneously with all original selected exact depths and p exact h. For ordinary l, any desired exact depth e≥2 can be imposed; for native l, its own displayed exact repeated depth can be preserved.
(B) every such l is nonordinary at base 2 and unliftable at target 3, i.e. Q_l(2)=0, Q_l(3)≠0. Every displayed contact, and indeed every contact of l in any actual +3 row, has exact depth ONE.

Constants uniform for fixed epsilon, and fixed p,D; the estimates also permit moving p,D,n and portfolio provided log p=o(T), D≤T^eta for any fixed eta<2/3 (then T²/(D³ V²)→∞), with the same absolute entropy/count constants. The pointwise theorem does not need chosen n small or ordinary p.

## 1. Exact injection despite every original depth being frozen

Let U_k=N_(n+Dk)/p^h, a p-unit for all k because the selected local depth h is fixed. For distinct integers k,j,

    v_p(U_k−U_j)=a−h+v_p(k−j).

This is exactly LTE applied to the difference 2^(n+Dj)(2^(D(k−j))−1), divided by p^h, and is valid for either order of k,j. All units U_k have the same reduction modulo p because a−h≥1. Raising to exponent p−1 preserves the valuation of differences of two such p-units (factor sum congruent (p−1)U_j^(p−2) nonzero modp); hence

    v_p(U_k^(p−1)−U_j^(p−1))=a−h+v_p(k−j).

The principal-unit residues W_k=U_k^(p−1) modulo p^(K−b) coincide if and only if k≡j mod p^(s−b). An interval of length H contains at most 1+H/p^(s−b)≤2 p^b representatives per class. Therefore uniform prime k∈(H,2H] gives entropy

    ENT(W_k) ≥ log M−log(2p^b)
             ≥ (1−delta−o(1))T.

Here delta s log p≤delta(T+O(log p)), which is harmless for fixed p or log p=o(T).

For any prime l≠p the unit l^(p−1) modulo p^K lies in the cyclic principal-unit group. Those with order ≤p^b are congruent to 1 modulo p^(K−b), by the exact filtration in this cyclic group for odd p. Thus the W_k residue is determined by the factorization valuation vector consisting only of primes l with principal-unit order >p^b. Already selected q_i have constant valuations on this entire progression, so their contributions can be removed without loss of entropy; p itself was divided out in U_k. Include only the finite union of actual supporting primes of the sampled rows, so the (possibly large) vector is a finite random variable. Its entropy is at least ENT(W_k). This is a true high-precision local order signature; the first p-Fermat digit need not vary when the owner is frozen.

## 2. Per-source entropy and low reduced-rank budget

For actual supporting l≥5, write d_l=ord_l(2), rho_l=ord_l(2^D)=d_l/gcd(d_l,D). The tame contact class of k modulo l is one class modulo rho_l. Let k0 be a positive representative, s_l=v_l(2^(D rho_l)−1), w_l=v_l(N_(n+D k0)). On its contact class the valuation has fixed baseline min(s_l,w_l). If w_l<s_l it never rises above this baseline; otherwise the excess≥j requires one class modulo rho_l l^j, by LTE/order lifting. This is the same exact local entropy description as in the previous neighbor notes, now for a one-position frozen progression rather than the three-forward downgrade.

On prime k∈(H,2H], Brun–Titchmarsh up to modulus sqrt H gives probabilities O(1/phi(rho_l)) for the tame class and O(1/[phi(rho_l) l^j]) for extra levels (nonreduced class has no prime hit because modulus<k). Binary indicator entropy summed geometrically is O(Psi(rho_l)), Psi(x)=log(2phi(x))/phi(x). Beyond this modulus cutoff, integer count gives event probability O(log H/sqrt H), attained-value alphabet ≤M, hence tail entropy O(T²/sqrt H); if rho_l>sqrt H the full valuation has only this rare-event entropy. Thus uniformly

    ENT(v_l(N_(n+Dk))) ≪ Psi(rho_l)+T²/sqrt H,
    ENT(v_l(N_(n+Dk))) ≪ T²/sqrt H if rho_l>sqrt H.

In particular all per-prime entropies are O(1), independent of n,D,p and local valuations. The primes l|D cost O(omega(D)) total entropy and may be deleted since this is o(T) under the stated range (or D fixed).

For any actual supporting l, multiplicatively independent bases 2,−3 both lie in the same cyclic subgroup generated by 2 modulo l, of order d_l. The standard rank-two collision inventory gives sum log l≪Y^(3/2) for all supporting l of d_l≤Y, because each divides a nonzero relation numerator from a side-sqrt Y exponent box (O(Y) markers of log size O(sqrt Y)). Since d_l≤D rho_l, the number of l with reduced rank R≤rho_l<2R is O(D^(3/2)R^(3/2)/log(2R)): use the log-mass bound at 2DR, and l>d_l≥R.

The totient bound Psi(rho)≪log(2rho)loglog(3rho)/rho therefore yields total coordinate entropy over rho_l≤Y

    ≪ D^(3/2) sqrt Y loglog(3Y)
        + D^(3/2)Y^(3/2)T²/sqrt H.

Choose Y=c_epsilon T²/(D³V²)>1, small absolute c_epsilon. In the given D range loglog(3Y)≤(1+o(1))V, so the first term is ≤epsilon T after reducing c_epsilon; second is o(1). For rho>Y, each coordinate has entropy at most

    O(log(2Y)loglog(3Y)/Y + T²/sqrt H) ≪_epsilon D³ U V³/T².

This is the concrete rank/height-sensitive gain over a bare finite-support S-unit argument.

## 3. Compatible repeated-source versus genuinely unliftable native split

Every remaining source l is outside the frozen selected bank and pD.

If ordinary to base 2, there is some displayed true tame hit m0=n+D k. The exact depth e≥2 lift lies in an exponent class m_e≡m0 mod d_l with modulus d_l l^e (choose a lift mod d_l l^(e−1), excluding the one next-level digit). Since l∤D, gcd(D,d_l l^e)=gcd(D,d_l), and this divides m_e−n because m0≡n mod D. CRT therefore enforces m≡n mod D and the chosen exact l depth e on infinitely many positive exponents. The entire original portfolio, including p, retains its exact depths.

If native to base 2, a true tame hit is repeated iff Q_l(3)=0: both 2^m and −3 then lie in the Teichmüller subgroup modulo l² and agree modulo l, whereas Q_l(3)≠0 rules out all depth-two hits. Thus common-native l is already repeated at its actual displayed m0. Preserving its exact repeated depth v on that row together with m≡n mod D is possible by imposing the class of m0 modulo ord_(l^(v+1))(2); the two congruences already hold at the same genuine exponent m0. Noncommon native l is wholly unliftable at every exponent and remains exact1 at each tame hit.

Hence there are only the two alternatives A=compatible square-capable (ordinary or common-native) and B=unliftable native. Select the high reduced-rank sources (rho>Y) and form the two corresponding vectors of actual valuations. The joint entropy lower bound from §1, minus the negligible l|D deletion and ≤epsilon T low-rank coordinate budget, forces these two high vectors to have total joint entropy at least (1−delta−epsilon−o(1))T. At least one vector has entropy ≥(1/2−epsilon−o(1))T by choosing delta and the low-rank budget sufficiently small in terms of the final epsilon (rename epsilon constants).

A vector nonzero on only J of M offsets has entropy ≤log2+(J/M)log M, regardless of coincidences, so this selected branch has ≥(1/2−epsilon−o(1))M offsets each with an actual qualifying source. Upper-bound its entropy by its coordinate sum and the high-rank per-prime bound of §2; its distinct source count is ≫_epsilon T³/(D³ U V³). All l have the stated deep p-primary order condition by construction. This proves the quantitative dichotomy.

## 4. Consequence for arbitrary finite actual portfolios

No downgrade, no requirement p be the largest selected prime, no p-order-blocked direction: the price is deeper local unit modulus and taking H large compared with the (fixed or sufficiently moderate) frozen step D. In particular, under the hypothetical assumption that only finitely many unliftable actual native contact primes l of 2^m+3 exist in the entire sequence, EVERY actual finite exact-depth portfolio can be augmented by a new repeated prime while preserving EVERY old exact depth. Choose H sufficiently large so alternative B contradicts the finite bank count; use A and CRT. Repeating for successive finite portfolios yields arbitrarily many jointly repeated primes on actual +3 rows under precisely that finiteness hypothesis, no GRH. More generally, any globally bounded possible repeated-prime count forces the quantitative native unliftable alternative on the progression of a maximal actual portfolio, since A is then impossible.

This is not proof of either finiteness of the native unliftable bank or unrestricted square-owner exclusion. The all-frozen theorem only removes the blocked-by-original-p branch by increasing local precision and taking sufficiently long forward offsets; it does not control the first actual root of a new large square owner.
