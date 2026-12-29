# Arbitrary odd ordinary auxiliary prime-power banks of actual fixed-shift contacts

29 December 2026. AI-assisted research note, no priority claim. This is an unconditional fixed-target actual-prime and valuation statement via Hilbert reciprocity. It does NOT assert the source primes are non-Wieferich, or establish any fixed-shift squarefree-infinitude result.

## Theorem

Fix positive coprime odd integers u,v, b=u/v, and a sign ε∈{+1,−1}; the original family is 2^n v−εu for positive integers n. Fix any odd prime ℓ which is ordinary at base 2, i.e. v_ℓ(2^(ℓ−1)−1)=1, and every m=ℓ^j with j≥1.

For every finite exclusion set E of rational primes, there is a fixed positive integer L such that EVERY a=L t (t≥1) admits a prime p outside E, p≠2,ℓ, with

    p | Φ_m(u, ε 2^a v),
    p≡1 (mod m),
    m | ord_p(2),
    v_ℓ(ord_p(2))=v_ℓ(p−1),
    ℓ ∤ v_p(Φ_m(u, ε 2^a v)).

Here Φ_m(X,Y)=Y^φ(m) Φ_m(X/Y) is the homogeneous cyclotomic polynomial. Each such p is an actual contact prime of 2^n v−εu, i.e. it divides infinitely many rows, and its cyclotomic witness valuation is positive and not divisible by ℓ.

Thus for every single ordinary auxiliary ℓ there are infinitely many actual contact primes in the original fixed family with arbitrary prescribed ℓ-power dividing their true order of 2. Both signs are proved separately. No claim is made that any of these source primes is itself ordinary at base 2.

## 1. Local dyadic nonvanishing in the actual cyclotomic field

Let K=Q(ζ), ζ a primitive m-th root of unity, and β_a=u−ε2^a v ζ. The norm of β_a is the positive integer M_a=Φ_m(u,ε2^a v). None of these β is zero because m≥3 and ζ is nonreal. Use the ℓ-th Hilbert symbol (2,β)_w in the completions of K, with the arithmetic Artin convention whose tame formula for v_w(2)=α and v_w(β)=h is the unique root of unity of order dividing ℓ congruent to

    ((−1)^(α h) β^α/2^h)^((#k_w−1)/ℓ)

modulo w when w∤ℓ. (Either inverse convention gives the same nonvanishing statements.) The global product of these symbols is one by Hilbert reciprocity, and the symbol is equivariant under field automorphisms and multiplicative modulo ℓ-th powers. These are standard reciprocity and tame local symbol formulas; see e.g. [J. S. Milne, Class Field Theory, Hilbert symbols and global reciprocity](https://www.jmilne.org/math/CourseNotes/CFT.pdf), and [O. Venjakob, Explicit reciprocity laws in Iwasawa theory, tame symbol formula](https://www.mathi.uni-heidelberg.de/~venjakob/papervenjakob/explizitreciprocityLaw.pdf).

At every dyadic prime λ, K is unramified of residue degree f=ord_m(2), so v_λ(2)=1 and #k_λ=2^f; the number of dyadic primes is g=φ(m)/f. Both β_0 and β_a for a≥1 are dyadic units, since β_0 mod λ is 1−ζ, with reduction of ζ still of order m, whereas β_a mod λ is 1. Put

    S=∏_(λ|2)(2,β_0)_λ.

The tame formula evaluated on a unit shows the symbol of β_0 is the lift of (1−ζ)^((2^f−1)/ℓ). At every λ, complex conjugation gives barβ_0 ≡1−ζ^(−1)=−ζ^(−1)(1−ζ) modulo λ; the sign reduces to 1. Equivariance (including permutation of the dyadic primes) and multiplicativity therefore give

    S^(−1) = ∏_(λ|2) (2,barβ_0)_λ
            = ζ^(−g(2^f−1)/ℓ) S,
    S² = ζ^(g(2^f−1)/ℓ).                             (1)

The right side is a nontrivial ℓ-th root. Indeed ordinary ℓ and LTE give f=f_1 ℓ^(j−1), f_1=ord_ℓ(2), and v_ℓ(2^f−1)=j. Also g=(ℓ−1)/f_1 is prime to ℓ, so the exponent on ζ in (1) has exact ℓ-adic depth j−1. As ℓ is odd, S itself is nontrivial. In contrast, the product of dyadic Hilbert symbols at every a≥1 is one, since β_a≡1.

## 2. Freezing and forcing an actual rational prime

At the unique prime above ℓ, the normalized rational valuation v_ℓ(β_0) is at most 1/φ(m). Indeed if either u or v is divisible by ℓ then the other is a unit; otherwise u−εv is rational, and if divisible by ℓ its valuation is at least 1 whereas v_ℓ(1−ζ)=1/φ(m)<1. Thus if 2^a≡1 modulo ℓ³, then

    v_ℓ(β_a/β_0−1) ≥ 3−1/φ(m)>2.

Hensel's lemma applied to X^ℓ−β_a/β_0 at 1 shows that ratio is an ℓ-th power in K_w (strict inequality v_ℓ(error)>2v_ℓ(ℓ)). Hence the symbol at ℓ is unchanged.

Enlarge the finite exclusion E by all rational prime factors of M_0 other than 2,ℓ. For each p in this augmented set other than 2,ℓ put H_p=v_p(M_0)+1. Choose L a multiple of ord_{ℓ³}(2) and all ord_{p^H_p}(2). Such orders exist because all these primes are odd. At every unramified prime w over any such p, β_a≡β_0 modulo p^H_p for a=Lt; the valuation v_w(β_0)≤v_p(M_0)<H_p since the norm is a product of nonnegative prime-ideal valuations weighted by residue degrees. Thus v_w(β_a)=v_w(β_0) exactly, and the tame Hilbert symbol at w is unchanged, since 2 is a unit and the symbol depends only on v_w(β). Primes above 2,ℓ were handled separately. Complex infinite places have trivial symbols.

If every outside prime had trivial symbol for β_a (as for β_0, which has no factors outside the frozen anchor set), all non-dyadic symbols would be unchanged while the dyadic product changed from S≠1 to 1. This contradicts the global product formula. Hence there is an odd rational prime p outside the frozen set and ≠ℓ with some w|p satisfying (2,β_a)_w≠1. In particular β_a is divisible by w.

Now p∤uv since u,v coprime and 2 a unit. The reduction of ζ has exact order m at p≠ℓ (prime-to-p roots of unity reduce injectively). The congruence u≡ε2^avζ shows that this reduction belongs to the rational residue field F_p, so p≡1 mod m. Hence p splits completely in the cyclotomic field; precisely one prime w above p divides β_a since the m-th primitive roots are distinct modulo p and the rational value εu2^(−a)/v chooses a unique one. Its valuation h=v_w β_a equals v_p(M_a).

The tame symbol at this w is the lift of 2^(−h(p−1)/ℓ). Its nontriviality implies ℓ∤h AND 2^((p−1)/ℓ)≠1 modulo p. The latter says exactly that v_ℓ(d_p)=v_ℓ(p−1), where d_p=ord_p(2). Since m divides p−1 and is an ℓ-power, m|d_p and the subgroup <2> contains the unique subgroup of order m. Thus the root congruence εb≡2^aζ belongs to <2>, which proves actual contact membership for the prescribed sign ε. All allowed positive exponents in that tame residue class recur. This completes the finite-set deletion theorem.

## 3. Exact bounded depths under finite-unbounded-contact hypothesis

At an odd prime p∤2uv where εb belongs to <2> modulo p, put s_2=v_p(2^(p−1)−1) and s_b=v_p(b^(p−1)−1), permitting s_b=∞ if b=1. The standard cyclic group principal-unit criterion shows original contacts have unbounded valuations as n ranges over the contact class iff s_b≥s_2, and otherwise have constant valuation s_b. In that latter (bounded) case the source valuation h equals s_b: since p≠ℓ and m=ℓ^j, and (εb)2^(−a) has exact order m modulo p, only the homogeneous cyclotomic factor Φ_m contributes at p to (εu)^m−2^(am)v^m. Dividing out the other factors costs no valuation. Raising the congruent terms (εb)^m and 2^(am) to the (p−1)th power preserves their difference's valuation by the unit derivative. The first term minus one has depth s_b by LTE, while the second has depth s_2+v_p(am)>s_b if a>0 (or is zero if a=0). Their difference has exact depth s_b. Hence h=s_b, as claimed.

If the original signed family has finitely many unbounded contacts, freeze all of them in E. Every new source is then base-2 Wieferich with bounded depth s_b not divisible by the chosen auxiliary ℓ. In particular eventual squarefreeness forces these source primes to be actual exact-once Wieferich contacts. If only finite ordinary contacts are hypothesized, freeze them instead, giving no depth assertion but the same actual order bank. Unlike the earlier small dyadic colors, these are arbitrary odd ordinary auxiliary prime-power order conditions without an upper hypothesis on Wieferich counts.

## 4. Uniform first source height as m grows

A complementary bound does not require freezing any anchor rational prime. For j≥3 one can preserve the local symbol at ℓ by using the small positive exponent a=f_1=ord_ℓ(2)≤ℓ−1, independently of j. Indeed norm compatibility of Hilbert symbols to K_1=Q(ζ_ℓ), locally at ℓ, replaces β_a by

    N_(K/K1)(β_a)
       = u^(ℓ^(j−1)) − ε 2^(aℓ^(j−1)) v^(ℓ^(j−1)) ζ_ℓ.

The sign is unchanged because ℓ is odd. Since the ordinary LTE gives v_ℓ(2^(aℓ^(j−1))−1)=j, the ratio of this norm to the norm at a=0 has difference from 1 of rational valuation at least j−1/(ℓ−1)>2. The Hensel argument now in K1 proves the ratio is an ℓ-th power and local norm compatibility proves equality of the original symbols.

If the product of all non-2,ℓ local symbols at the anchor is not one, at least one nontrivial rational source p already divides M_0. If that product is one, the ℓ symbol at the anchor must equal S^(−1)≠1; by the small exponent preservation just proved and the disappearance of the dyadic symbol, the global product forces a nontrivial source symbol away from 2,ℓ for β_(f_1). Thus one of these two actual norms has a source with the same ord_p(2), sign contact and depth-mod-ℓ properties as in the theorem. Since

    max(M_0,M_(f_1)) ≤ (u+2^(f_1)v)^φ(m),

there is such p≤exp(C_(b,ℓ) m) with a constant independent of j (for j=1,2 use the larger exponent φ(ℓ³)). In particular as m→∞ every fixed finite rational-prime exclusion is automatically avoided because p≡1 modulo m.

Under finite ordinary contacts for the prescribed family, it follows that for every sufficiently large X and every FIXED ordinary auxiliary ℓ, there exists a base-2 Wieferich actual source p≤X for which the ℓ-power part of d_p (and of p−1) is at least c_(b,ℓ) log X. Indeed choose m=ℓ^j immediately below (log X)/C_(b,ℓ), for j≥3 and m larger than the largest fixed ordinary contact. This is unconditional as a necessary consequence of the finite-ordinary-contact hypothesis, and does not assume sparse Wieferich counts.

## 5. Explicit source counts through a collapsed tame phase

Suppose εb≠1 (so both signs for b≠1, and in particular the plus family when b=1). Enlarge the finite freeze set in §2 also by all odd prime factors of the nonzero integer (εu)^m−v^m. A source outside that set satisfies (εb)^m≡2^(am) but (εb)^m≢1 modulo p. Because d_p is a multiple of m, 2^m has order d_p/m, and the coarse equation on a=Lt is one nonzero residue class for t modulo

    (d_p/m)/gcd(d_p/m,L).

This class excludes 0 exactly because (εb)^m≢1. Although the actual primitive-root/valuation condition may hold only at some members, this larger class covers all actual witness rows for that prime. For t=1,..,N, collect distinct new source primes occurring to valuation not divisible by ℓ. Their coarse classes cover 1,..,N but not 0. As in the [actual colored cover lemma](dyadic-colored-contact-cover-count.md), expanding the product of one minus the corresponding roots of unity gives a nonzero exponential polynomial with at most 2^k terms, where k is the number of source primes. Vandermonde therefore requires k>log N/log2. As M_(Lt)≤exp(C_(u,v) m L N) for N≥1, we obtain at least

    (log log X)/log2 − O_(b,m,L)(1)

distinct actual source primes ≤X satisfying the ℓ-power/full-order properties. If ordinary contacts are finite, this lower bound applies to base-2 Wieferich contacts in each such prescribed ℓ^j order stratum, without any upper counting assumption.

For εb=1 the coarse collapse cannot be used: the forbidden coarse phase may contain zero. The actual primitive root phases are at most φ(m) distinct tame classes (the exponents a giving order exactly m in <2>); none contains zero since the anchor's rational ratio is one. The same covering polynomial argument therefore yields the weaker lower bound (log log X)/(φ(m) log2)−O(1); the other conclusions are unchanged.

There is also a dynamic version for εb≠1. Fix ℓ and E, and allow m=ℓ^j to grow. The H_p in the freezing prescription satisfy

    L ≤ exp(C_(b,ℓ,E) m).

Indeed all anchor rational-prime factors and collapsed-phase exclusions have product (with multiplicity) at most M_0 · |(εu)^m−v^m|≤exp(C_b m). For non-ℓ,2 thawed exponents H_p=v_p(M_0)+1, the product of p^H_p over the augmented exclusion set is at most M_0² · |(εu)^m−v^m| · ∏_(p∈E) p, and ord_{p^H_p}(2)≤p^H_p. The fixed ℓ³ period costs a constant. Thus log L=O(m) uniformly in j. If finite ordinary contacts are hypothesized, take E to contain all of them. Given any fixed 0<θ<1, for sufficiently large X choose m=ℓ^j immediately below δ log log X with δ>0 so small that C_(b,ℓ,E)δ<θ/2. Then log(C_b m L)≤θ log log X for all large X, and N=floor(log X/(C_b m L)) tends to infinity with log N≥(1−θ) log log X−O(1). The same finite cover holds for this chosen m and L. Consequently at least

    (1−θ)(log log X)/log2−O(1)

actual base-2 Wieferich source primes p≤X have ℓ^{v_ℓ(d_p)}≥m≫_(b,ℓ,E,θ) log log X. There is no upper-count assumption in this necessary growing-order concentration. Every ordinary auxiliary ℓ is admissible separately. This is stronger than the earlier conditional concentration in some small order prime.

No result above proves that the source p is ordinary, even though the auxiliary ℓ is. The infinitude of ordinary auxiliary primes may be supplied by the published result already cited in this repository or simply use any individual such ℓ (e.g. 3,5,7). The fixed-target conclusion is a necessary strong order distribution for any hypothetical finite set of ordinary contacts, not a resolution of isolated square divisibility or of squarefree infinitude.
