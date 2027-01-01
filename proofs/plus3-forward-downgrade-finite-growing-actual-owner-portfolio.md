# Forward downgrade of an actual square-owner portfolio; exact-depth augmentation or rotation

31 December 2026. Extension of the [three-forward owner-source trichotomy](plus3-forward-downgrade-actual-simultaneous-owner-source-trichotomy.md). This allows every other known square owner to be frozen while the largest ordinary p is downgraded, with genuine exact-depth augmentation or larger-owner replacement. No claim of existence of an unrestricted infinite compatible owner portfolio or fixed-shift squarefree infinitude.

Let actual N_n=2^n+3 have an ordinary prime p of exact depth h≥2 and a selected list of distinct repeated primes q_i<p, each with actual exact depth h_i≥2, ordinary or native. Allow fixed finite length and bounded h_i, or more generally

    sum_i (h_i+1)=o(loglog p)

as p→∞. No upper bound on h itself is needed. Let

    d_p=ord_p(2),
    D_i=ord_(q_i^(h_i+1))(2),
    D=lcm(d_p,D_1,...,D_s).

Then p∤D (each q_i<p and every prime factor of D_i divides q_i or q_i−1 and hence is less than p), 2^D≡1 mod p, and ordinary p ensures v_p(2^D−1)=1. In particular every q_i has exactly its original depth h_i on every exponent n+D k, while p has exact depth one on the three-forward sample n+D t,n+2D t,n+3D t with t∈R as before (H=floor(p/10), prime H<t≤2H, discard at most one t with n+D k≡0 modp). All identities of preceding §1 remain true with u=(2^D−1)/p and D replacing d_p in the stencil. For every selected q_i the three valuations are constant h_i, so E_(q_i)=0; all active sources are genuinely NEW relative to the selected portfolio.

We have

    log D ≤ [1+sum_i(h_i+1)]log p = L log p,

from D_i≤(q_i−1)q_i^h_i. Thus omega(D)=o(log p) under either fixed finite bounded-depth setup or the stated growing-portfolio condition L=o(loglog p). Indeed omega(D)≪log D/loglog(3D) by elementary distinct-factor product bound; the conclusion also follows directly if D bounded. The entropy-negligible group X of ordinary l|D with no repeated contact in the actual sampled rows is therefore unchanged (total entropy ≤3 log2 omega(D)=o(T)). The moving progression entropy proof uses only rho_l=ord_l(2^D)=d_l/gcd(d_l,D) and exact local orders, so all three preceding branch arguments transfer uniformly.

The resulting trichotomy is:

## A. True augmentation compatible with the whole original portfolio

If the p-unblocked square-capable source group C carries the large entropy share, ≥(1/3−o(1))M distinct offsets exhibit a qualifying NEW source l and there are ≫log p distinct such primes. Each can be made a genuinely repeated factor in some actual +3 rows simultaneously with all original prescribed exact depths h,h_i, separately for each new l.

Precisely, the original whole portfolio is preserved at exponents n modulo D p^h (p ordinary, d_p|D). For l with p∤d_l and repeated at displayed exponent m0=n+D k, preserve its exact displayed depth v≥2 by congruence m≡m0 modulo ord_(l^(v+1))(2). This latter period is p-free (l≠p and p∤d_l), so gcd with D p^h divides D; the congruence classes are compatible. For ordinary l∤D with some tame hit at m0, impose ANY chosen exact repeated depth e≥2 in class m_e≡m0 mod d_l, using modulus d_l l^e. Its gcd with D p^h equals gcd(d_l,D), and again classes are compatible. Thus infinitely many real +3 rows retain the original p and all q_i at their exact depths AND have this new l repeated. As before all already repeated eligible sources from a single displayed row can be preserved jointly; independent simple-source lifts need not be mutually compatible.

## B. Dual p-rank obstruction, with a genuine rotation option

The blocked group B still gives ≥(1/3−o(1))M distinct offsets, each with a genuinely new prime l carrying Q_p(l)≠0 and p|ord_l(2), p|ord_l(−3), all distinct and private throughout k∈(H,6H]. This is because p∤D, and the removed zero exponent ensures p∤m0. In particular l>p, and actually l∤D because ALL prime factors of D are ≤p−1.

When one of these blocked primes l is ordinary, it is square-capable and can be used as a larger ordinary replacement owner. Choose any exact e≥2 and a lift m_e≡m0 mod d_l of that displayed tame hit class, modulus d_l l^e. The whole other selected portfolio and p exact depth ONE are preserved by the class m0 modulo D p: indeed m0≡n mod D and p has already been downgraded exactly once there. Since l∤D p, gcd(D p,d_l l^e)=gcd(D p,d_l), which divides m_e−m0. CRT therefore gives infinitely many genuine +3 rows with
    v_p=1, v_(q_i)=h_i for all i, v_l=e,
where l>p is ordinary and Q_p(l)≠0, with both p-primary rank obstructions. Thus the largest ordinary repeated owner can be rotated to a larger ordinary repeated owner, without losing any of the other selected owners.

When l is nonordinary, if Q_l(3)=0 its displayed hit already has depth≥2, and can preserve its exact displayed repeat degree simultaneously with all other selected owners and p at depth one (all congruences hold at the same genuine displayed exponent). If Q_l(3)≠0, every actual hit is genuinely unliftable exact depth one. Sampling one blocked prime per active offset as before and splitting those distinct primes by these three kinds, at least one kind occurs on ≥(1/9−o(1))M actual offsets with equally many distinct primes. Thus branch B itself supplies either a large bank of actual larger ordinary owner-rotation choices, a large common-native repeated bank, or a large genuinely unliftable native exact-one bank; all carry the dual p-rank obstruction. The larger ordinary replacements need not all be simultaneously compatible with one another.

## C. Genuinely unliftable depth-one primes compatible with the original full portfolio

If the p-unblocked unliftable native group U carries the large entropy share, ≥(1/3−o(1))M offsets and ≫log p distinct NEW l satisfy Q_l(2)=0,Q_l(3)≠0 and Q_p(l)≠0. Every N_m contact of l is exactly depth one, no square possible. In this branch every individual such l can also retain its exact-one contact jointly with the whole original repeated portfolio: impose m≡m0 mod d_l for the actual displayed source exponent m0=n+D k and m≡n mod D p^h. Since p∤d_l, gcd(d_l,D p^h)|D, so generalized CRT works.

## Scope

Everything here starts from an actual selected repeated-owner portfolio (not an arbitrary hypothetical list), and each CRT conclusion describes actual positive integer exponent classes in the ORIGINAL +3 sequence. The portfolio bound is only to guarantee the entropy-negligible ordinary blocked-by-D prime factors; neither n nor D is required small relative to p in the stencil identities, and h itself is arbitrary. The growing-portfolio extension allows total other depth budget o(loglog p).

Augmentation preserves the entire original portfolio and increases its selected repeated-prime count by one, but it is only one of the alternatives. Rotation may maintain that count while increasing the largest ordinary owner and changing a formerly repeated p to exact one. Native repeated/unliftable escape may occur instead. No proof that augmentation must recur indefinitely, or any exclusion of the original isolated p², is claimed.
