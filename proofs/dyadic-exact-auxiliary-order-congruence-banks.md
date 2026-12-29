# Exact auxiliary order powers from a cyclotomic norm congruence

29 December 2026. AI-assisted internally audited research note, no priority claim. An elementary fixed-shift actual-contact theorem, complementary to the [conductor-two auxiliary transfer](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-ordinary-auxiliary-prime-power-contact-banks.md). It strengthens that structural result by forcing **exact** ℓ-adic depth of the rational prime minus one (and of the base-two order), using no Hilbert reciprocity. It does not establish source ordinariness or fixed-shift squarefree infinitude.

## 1. Exact-depth elementary theorem

Fix positive coprime odd u,v, b=u/v, sign ε∈{+1,−1}, and an odd ordinary base-2 prime ℓ, i.e. v_ℓ(2^(ℓ−1)−1)=1. For every j≥1 and K≥0, there exists an actual contact prime p for 2^n v−εu, with

    v_ℓ(p−1)=v_ℓ(ord_p2)=K+j,

and

    p≤ exp(C_(b,ℓ) ℓ^(K+j+1)).

The source is a genuine cyclotomic prime with a corresponding valuation not divisible by ℓ. The constant may be taken independent of j,K, for fixed b and ℓ. More explicitly, if ℓ∤v, let t∈{1,2} be chosen with ℓ∤u−ε2^t v (possible since 2,4 distinct modulo odd ℓ if both u,v units, and automatic if ℓ|u). Put

    r=ℓ^(K+1), h=t ℓ^K, m=ℓ^j,
    U=u^r, V=ε 2^h v^r, M=Φ_m(U,V),

where Φ_m denotes the homogeneous cyclotomic polynomial. Then a source p|M has the stated exact order and ℓ∤v_p(M), and ord_p((εb)^r 2^(−h))=m. If ℓ|v, instead interchange u,v and use b^(-1); contact membership ε/b implies εb because a subgroup is inverse-closed and ε=ε^(-1).

Proof. Work in the denominator-ℓ-unit orientation above, and set

    R=U^(ℓ^(j−1))=u^(ℓ^(K+j)),
    S=V^(ℓ^(j−1))=ε 2^(tℓ^(K+j−1))v^(ℓ^(K+j)).

Reduction modulo ℓ gives R−S≡u−ε2^t v≠0, since Frobenius preserves each rational residue, and S is a unit. The sign is unchanged since ℓ is odd. Put T=K+j≥1. If u is an ℓ-unit, LTE gives v_ℓ(R^ℓ−R)≥T+1. This includes u=1, when the difference vanishes. If ℓ|u then v_ℓ(R^ℓ−R)=v_ℓ(R)≥ℓ^T≥T+1. In either case,

    v_ℓ(R^ℓ−R)≥T+1.

The ordinary auxiliary property and ℓ∤t give exact depth T for 2^((ℓ−1)tℓ^(T−1))−1; the contribution of v^((ℓ−1)ℓ^T)−1 has depth at least T+1. Hence LTE and the unequal-depth unit-product identity give

    v_ℓ(S^ℓ−S)=T.

Now use the exact cyclotomic identity

    M=(R^ℓ−S^ℓ)/(R−S)
     =1+[(R^ℓ−R)−(S^ℓ−S)]/(R−S).

The denominator is an ℓ-unit. Consequently

    v_ℓ(M−1)=T.                                      (1)

In particular ℓ∤M. Also M>0 (even cyclotomic degree and complex conjugate roots) and coprime to 2uv by the homogeneous form and coprimality of U,V.

For every p|M, p≠ℓ, the reduction of U/V has exact order m: the roots of Φ_{ℓ^j} mod p are the primitive ℓ^j-th roots, since p∤m. But that ratio equals

    U/V=(εb)^r 2^(−h)
         = [ (εb)^ℓ / 2^t ]^(ℓ^K).

An ℓ^K-th power of order ℓ^j can occur only when v_ℓ(p−1)≥K+j=T. Thus every prime factor p of M is 1 modulo ℓ^T. Expanding the integer factorization modulo ℓ^(T+1),

    (M−1)/ℓ^T ≡ Σ_(p|M) v_p(M)·((p−1)/ℓ^T) mod ℓ.

By (1) the sum is nonzero; at least one term is nonzero. Choose that actual source p, so v_ℓ(p−1)=T and ℓ∤v_p(M).

Let g be a primitive root modulo p, and write x,y for discrete logs of 2 and εb with respect to g. Then r y−h x=ℓ^K(ℓ y−t x) has ℓ-adic valuation exactly K modulo p−1 because the ratio has exact order ℓ^j and v_ℓ(p−1)=K+j. Since ℓ∤t, it follows x is an ℓ-unit. Equivalently v_ℓ(ord_p2)=v_ℓ(p−1)=K+j. In particular the subgroup H=<2 modulo p> contains the subgroup of order m, so (εb)^r∈H by the actual ratio equation. Its quotient in F_p^× has order prime to ℓ; since r is an ℓ-power, εb itself belongs to H. This is the required actual contact (with infinitely recurring positive exponent class). It says nothing about the principal p-adic depth of 2 at this source p.

Finally M≤(u^r+2^h v^r)^φ(m), and log(u^r+2^h v^r)≪_b ℓ^(K+1), so the displayed height follows from φ(m)≤ℓ^j. For fixed ℓ this is exp(O_(b,ℓ)(ℓ^T)) after absorbing a factor ℓ. No density theorem or global reciprocity was used.

## 2. Consequences for finite ordinary or unbounded actual contacts

If the fixed signed family has only finitely many ordinary contacts, every sufficiently large exact source type T=v_ℓ(p−1) above must be a base-2 Wieferich actual contact: no fixed finite prime can serve unbounded T. In particular for EVERY fixed ordinary auxiliary ℓ, EVERY sufficiently large integer T occurs EXACTLY as v_ℓ(p−1)=v_ℓ(ord_p2) at a genuine source W2 prime with p≤exp(C_(b,ℓ)ℓ^T). This exact-depth statement is stronger structurally than merely p≡1 mod ℓ^T. Choosing T between ceil(α loglog X/logℓ) and floor(log((log X)/C)/logℓ) gives at least

    (1−α)/logℓ · loglog X−O_(b,ℓ,α)(1)

DISTINCT such source primes p≤X with ℓ-adic order part at least (log X)^α, for any fixed 0<α<1, since exact T classes are disjoint.

If instead the original family has finitely many unbounded individual p-adic contacts, all sufficiently large exact source types are bounded contacts with s_b(p)<s_2(p) (notation s_b=v_p(b^(p−1)−1), s_2=v_p(2^(p−1)−1)), hence p is Wieferich. Here p≠ℓ, so r and m are prime to p. Comparing the (p−1)th powers of (εb)^r, 2^h gives exact valuation s_b, because first depth stays s_b and second is at least s_2. Their difference's valuation equals v_p(M) by the unit derivative and the primitive m root equation (all other cyclotomic factors of (εu)^(rm)−2^(hm)v^(rm) are units at p). Thus ℓ∤s_b. If the original family is eventually squarefree, the original exact depth is s_b=1. This is a necessary exact-order distribution under that hypothesis, not a contradiction.

## 3. Variable auxiliaries: collision control in a fixed prime band

For fixed j≥1 take K=0, r=ℓ, h=1, excluding the finite auxiliary divisors of uv(u−ε2v) so that the original numerator/denominator orientation and the same h work for all auxiliaries. For every ordinary ℓ in (Y,2Y] there is an actual source p with

    v_ℓ(p−1)=v_ℓ(ord_p2)=j,
    ord_p((εb)^ℓ / 2)=ℓ^j,
    log p ≤ C_b ℓ^(j+1),

with C_b independent of the auxiliary. A single source p can serve at most TWO different auxiliaries in that dyadic band. Indeed write d=ord_p2 and εb≡2^s modulo p. If p serves distinct ℓ_1,ℓ_2,ℓ_3, then each ℓ_i divides d. The first two order equations give ℓ_i s−1≡0 modulo ℓ_3 for i=1,2, because the corresponding ratio has order a power of ℓ_i≠ℓ_3. Hence s is a unit modulo ℓ_3 and ℓ_3 divides ℓ_1−ℓ_2. The nonzero difference has absolute value <Y<ℓ_3, contradiction.

Consequently the number of distinct actual sources p≤exp(C_b(2Y)^(j+1)) with an auxiliary in (Y,2Y] of the above exact type is at least half the number of ordinary primes in that band, minus O_(b,j)(1). If ordinary contacts are finite, those sources are all Wieferich for sufficiently large Y (their p−1 is divisible by an auxiliary >Y). The quantitative transfer itself uses no lower density of ordinary auxiliaries.

One may alternatively use a fixed ratio band [Y/R,Y] for fixed R≥2. Then a single source serves at most O_R(1) auxiliaries there: choose any third ℓ_3 of its serving set, all the other auxiliaries are congruent modulo ℓ_3 by the two equations above, and the interval has length Y with ℓ_3≥Y/R, so at most floor(R)+1 such auxiliaries; add the chosen third. Therefore a positive ordinary lower relative density (e.g. the named Bachmann determinant input described in the companion conductor transfer) supplies some sufficiently large fixed ratio R with ≫_R Y/log Y ordinary auxiliaries in this band. Under finite ordinary actual contacts, choosing Y proportional to (log X)^(1/(j+1)) then gives

    ≫_(b,j,R) (log X)^(1/(j+1))/loglog X

distinct actual Wieferich sources p≤X with v_ℓ(p−1)=v_ℓ(ord_p2)=j for at least one ordinary auxiliary ℓ≫_(b,j,R)(log X)^(1/(j+1)). The named density input is not an assumption on Wieferich source counts from above. This count is deliberately weaker than the unrestricted ordinary-auxiliary count of the conductor transfer; its new feature is the EXACT ℓ-adic order exponent at each chosen actual source.

## 4. Scope

The elementary exact congruence relies on ℓ being an ordinary auxiliary, not on any source p being ordinary. The K=0,j=1 instance is already an elementary exact-order construction of actual contact primes for arbitrary fixed signs, with source height exp(O_b(ℓ²)); the conductor-two method has better uniform height exp(O_b ℓ) but only the lower bound ℓ|ord_p2, not generally the exact exponent. Higher K can trade primitive reciprocal rank against the exact order depth, while maintaining the same fixed original target rather than changing it to a moving shift. No unrestricted squarefree-infinitude or ordinary-contact theorem is inferred.

## 5. Extension: arbitrary (including Wieferich) auxiliary primes and bounded-power targets

The ordinary condition on the auxiliary can be removed if one allows a precisely bounded power of the signed rational target. Let ℓ be any odd prime, and put

    w=v_ℓ(2^(ℓ-1)-1) >= 1.

Take u,v positive odd coprime, sign ε=±1, with ℓ not dividing v (otherwise invert the signed ratio and interchange u,v). Choose t=1 or 2 so that ℓ does not divide u-ε 2^t v. As before, this is possible: 2 and 4 are distinct modulo ℓ, and v is a unit. For integers K>=0, j>=1, use

    r=ℓ^(K+w), h=tℓ^K, m=ℓ^j,
    U=u^r, V=ε 2^h v^r,
    R=U^(ℓ^(j-1)), S=V^(ℓ^(j-1)).

The LTE proof now gives

    v_ℓ(R^ℓ-R) >= K+w+j,
    v_ℓ(S^ℓ-S) = K+w+j-1.

For the second equality, the base-2 factor contributes exact K+j-1+w and the v factor contributes at least one more (the sign contribution vanishes on taking the even power ℓ-1). For the first inequality, a nonunit u has valuation at least ℓ^(K+w+j-1), which is at least K+w+j. The denominator R-S remains a unit by Frobenius. Thus

    v_ℓ(Φ_m(U,V)-1)=K+w+j-1.

All rational prime factors p of this positive norm have p not dividing 2ℓuv, and the ratio ( εu/v )^r / 2^h modulo p has exact order ℓ^j. It is an ℓ^K-th power of a rational residue, so every p has e_p=v_ℓ(p-1)>=K+j. The nontrivial norm congruence and LTE applied to each p-power factor force some p for which

    e_p+v_ℓ(v_p(Φ_m(U,V))) <= K+w+j-1.

Write x and y for the discrete logs of 2 and εu/v in a generator of the cyclic group of order p-1. The order equation implies that the log ℓ^K(ℓ^w y-t x) has exact ℓ-adic depth e_p-j. Consequently the inner log has exact depth e_p-K-j in [0,w-1]; since t is an ℓ-unit, x has that same exact depth. Therefore

    v_ℓ(ord_p2)=K+j,
    K+j <= v_ℓ(p-1) <= K+j+w-1.

Furthermore (εu/v)^r lies in <2>: its quotient with 2^h has ℓ-power order, and the subgroup <2> has ℓ-primary order ℓ^(K+j), containing the unique subgroup of order ℓ^j. The original target's class in the quotient F_p^*/<2> therefore has ℓ-power order, and the ℓ-primary quotient has order ℓ^(e_p-K-j). It follows that

    (εu/v)^(ℓ^(e_p-K-j)) belongs to <2>,
    in particular (εu/v)^(ℓ^(w-1)) belongs to <2>.

If the ratio was inverted at the beginning, invert it back; membership in <2> and the order of 2 are unchanged. The source height is at most (u^r+2^h v^r)^{φ(m)}, so for fixed ℓ and fixed rational target its logarithm is O_(u,v,ℓ)(ℓ^(K+j)), with constants allowed to depend on w. In particular for any signed rational target which is already an ℓ^(w-1)-th power of a signed rational number with odd coprime numerator and denominator, even a WIEFERICH auxiliary supplies actual contact sources of arbitrarily large EXACT ℓ-order depth at logarithmically controlled heights. Distinct K+j give distinct sources. The ordinary auxiliary case w=1 recovers the theorem above with no bounded-power loss.

For general fixed targets and w>1, this proof only forces membership of a bounded power of the target; it does not force the original target itself into <2>. The bounded-power distinction cannot be dropped merely because the norm is nontrivial at its indicated ℓ-adic depth. The source p's own ordinary/Wieferich status remains undetermined.
