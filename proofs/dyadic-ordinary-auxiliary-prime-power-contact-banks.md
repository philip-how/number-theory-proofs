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

No result above proves that the source p is ordinary, even though the auxiliary ℓ is. No infinitude theorem for ordinary auxiliary primes is invoked in §§1–5: any individual such prime ℓ (e.g. 3,5,7) suffices for every power ℓ^j. The fixed-target conclusion is a necessary strong order distribution for any hypothetical finite set of ordinary contacts, not a resolution of isolated square divisibility or of squarefree infinitude.

## 6. Exact conductor two at ordinary auxiliaries

There is a stronger transfer with a fixed tiny positive exponent independent of the auxiliary, eliminating the anchor and its possible repetitions. We first compute the relevant local conductor, using only an ordinary auxiliary ℓ.

Let F=Q_ℓ and K_1=F(ζ_ℓ). Write the rational ℓ-adic unit 2=ω U, where ω is its Teichmüller root of order dividing ℓ−1 and U∈1+ℓ Z_ℓ. The factor ω is an ℓ-th power already in F. Since ℓ is ordinary, v_ℓ(U−1)=1 (taking the (ℓ−1)st power is a unit derivative and 2^(ℓ−1)=U^(ℓ−1)). Let E=F(t), t^ℓ=U. The polynomial (1+Y)^ℓ−U for t−1 is Eisenstein: intermediate coefficients divisible by ℓ, constant 1−U of valuation exactly one. Thus E/F is totally ramified of degree ℓ and t−1 is a uniformizer; its ring of integers is generated by that uniformizer. The different exponent in E is therefore v_E(ℓt^(ℓ−1))=ℓ by the derivative formula.

Put L=EK_1. Both E and K_1 are totally ramified with coprime degrees, so L/F has degree and ramification index ℓ(ℓ−1). Over E it is tame of degree ℓ−1, hence different exponent ℓ−2. The extension L/K_1 is cyclic of degree ℓ since K_1 contains the ℓ-th roots of unity. Using that K_1/F is tame of degree ℓ−1 (different exponent ℓ−2), the tower formula for the different gives

    d(L/K_1)
       = [(ℓ−2)+(ℓ−1)ℓ] − ℓ(ℓ−2)
       = 2(ℓ−1).

Every nontrivial character of this cyclic prime-degree extension has the same conductor exponent, which is consequently two by the local conductor-discriminant formula. Equivalently its single upper ramification break is one, from the different exponent formula and the equality of lower and upper first breaks. Local Artin reciprocity identifies the norm-residue character attached to adjoining an ℓ-th root of 2 with a nontrivial character on U_1/U_2, trivial on U_2, where U_i=1+(ζ_ℓ−1)^i O_(K_1). Since U_1/U_2 has prime order ℓ, every exact first-layer unit gives a nontrivial symbol. For rational R∈F* the symbol (2,R) in K_1 is trivial: by Galois equivariance it is invariant under Gal(K_1/F), which acts faithfully and nontrivially on μ_ℓ, and the only invariant root is one. These local conductor and ramification facts are the standard local Artin reciprocity/conductor-discriminant relation, compatible with the same symbol convention as §1.

## 7. Fixed-exponent distinct auxiliary prime-power bank

Suppose now that ℓ is ordinary and ℓ∤uv. Choose a=1 if ℓ∤u−ε2v, otherwise choose a=2. One choice always has ℓ∤R=u−ε 2^a v, since 2 and 4 are distinct modulo any odd ℓ and u,v are units. Keep this same choice for EVERY j≥1.

For m=ℓ^j and β_a as above use local norm compatibility from K=Q(ζ_m) at ℓ down to K_1. With D=ℓ^(j−1),

    N_(K/K1) β_a
       = u^D−ε2^(a D)v^D ζ_ℓ
       = R_j[1− (ε2^(a D)v^D/R_j)(ζ_ℓ−1)],
    R_j=u^D−ε2^(a D)v^D.

By the Frobenius congruence R_j≡u−ε2^a v modulo ℓ, so R_j is an ℓ-unit and so is the displayed coefficient. The bracket has exact first unit layer in K_1, hence its symbol with 2 is nontrivial by §6. The rational scalar R_j has trivial symbol. By local norm compatibility the symbol (2,β_a) at the unique prime of K above ℓ is therefore nontrivial. At every dyadic prime β_a≡1 because a≥1 and u odd, so the dyadic symbols are trivial. Global Hilbert reciprocity now forces a nontrivial symbol at some rational source p≠2,ℓ. As in §2 this yields

    p≤(u+2^a v)^φ(m) ≤ (u+4v)^φ(m),
    ord_p(εb/2^a)=m,
    v_ℓ(ord_p(2))=v_ℓ(p−1),
    ℓ∤v_p(M_a),

and actual contact of the prescribed sign. This holds simultaneously for every ordinary auxiliary ℓ∤uv and every power m=ℓ^j; no finite freeze is needed. Each source p can serve at most TWO distinct auxiliary prime powers across all ℓ,j, because for each of the two possible a the rational residue εb/2^a has a unique order.

In fact all but finitely many auxiliary primes use exactly a=1: u−ε2v is a fixed nonzero integer because u and v are odd. Let G be the set of odd ordinary primes ℓ∤uv(u−ε2v), and set C=log(u+2v). For EVERY prime power m=ℓ^j with ℓ∈G, the source obtained at the single fixed exponent a=1 satisfies p≤exp(C φ(m)) and ord_p(εb/2)=m. Thus the source primes for all these distinct auxiliary prime powers are themselves DISTINCT; the fixed rational residue cannot have two different exact orders at one prime. Every source is an actual signed contact by full ℓ-primary membership.

Define ordinary-auxiliary prime-power counting function P_G(Y)=#{ℓ^j≤Y: ℓ∈G, j≥1}. If the fixed original family has only finitely many ordinary actual contacts, discard that finite set of sources (each can account for at most one m). The exact necessary lower bound is therefore

    W_actual(X) ≥ P_G((log X)/C) − O(1),                (2)

where W_actual(X) counts base-2 Wieferich primes ≤X which are actual contact primes of this SIGNED fixed family. In particular, just using j=1 and restoring the finitely many excluded auxiliary primes for this prime-only count gives

    W_actual(X) ≥ #{ℓ≤(log X)/C : ℓ odd ordinary} − O(1).

This prime-count transfer itself invokes no infinitude or density theorem for ordinary auxiliary primes. Any established ordinary-prime counting lower bound immediately transfers through (2); for example, a positive lower relative prime density would imply the much stronger W_actual(X)≫log X/log log X necessary growth, instead of only order log log X. This last implication is stated with its explicit ordinary-density premise, not as an unsupported estimate on the auxiliary set.

For both signs the constructions are distinct at their common fixed exponent a=1: if εb/2 modulo an odd p has odd prime-power order, its negative has twice that even order, so the opposite sign's selected prime-power orders do not occur at that p. Thus under finite ordinary contacts for BOTH signs, the two prime-power count lower bounds add for the union of the two constructed source banks (adjusting the finite exceptional auxiliary sets). This does not assert that each constructed source fails to be an ordinary tame contact of the other sign; it is distinctness of the selected primitive-order sources.

For any single fixed ℓ∤uv as above, its fixed choice a=1 or 2 works at every j, so its source primes are distinct as j varies. In particular under finite ordinary contacts, for every 0<α<1, at least

    (1−α)/logℓ · log log X − O_(b,ℓ,α)(1)

distinct actual Wieferich sources p≤X have ℓ-adic order part at least (log X)^α, simply choose j in [ceil(α log log X/logℓ), floor(log((log X)/log(u+2^av))/logℓ)] and discard the finite ordinary contacts. For auxiliary ℓ dividing uv, the earlier two-norm construction of §4 still gives at least half this lower bound: for each prime p and each of the fixed a∈{0,f_1}, its order of εb/2^a is unique, so it can witness at most two distinct j over the two norms, and the same height bound applies. This grows much faster in the actual ℓ-order part than the dynamic log log X threshold of §5, and requires no upper count on Wieferich primes.

The exact depth conclusion of §3 applies to these sources as well. Neither the conductor computation nor the injection across auxiliary ranks bounds the number of actual Wieferich sources from above, so no generic fixed-shift eventual-squarefree contradiction is claimed without a further upper count. In particular this is not a squarefree-infinitude theorem.

### Quantitative corollary using a named non-Wieferich density input

For completeness the transfer can be paired with the positive lower-density consequence of Lemmas 2–4 of Henrik Bachmann, [arXiv:2612.09531v1](https://arxiv.org/html/2612.09531v1), dated 6 December 2026. This paragraph uses those recent preprint lemmas as stated (the contact transfer proof itself does not depend on them). Here is the short extraction, also used in a preceding ordinary-bank note. Given Y, if every prime q≡1 mod24 in (Y/2,Y] is ordinary, the prime number theorem in that class gives ≫Y/log Y ordinary primes. Otherwise choose a Wieferich q=24n+1 in that interval. Bachmann's Wieferich matrix in Lemmas 2–4 has nonzero integer determinant (choice of q) and logarithmic size at most (13+o(1))n². If every prime p in (6n,24n) contributed the Wieferich rank lower bound, the weighted logarithmic divisibility would be (13.5+o(1))n² by the prime number theorem. Each omitted ordinary prime costs at most (2n+O(1)) log Y. Thus there must be ≫n/log Y≫Y/log Y ordinary primes below Y to remove the excess. This proves a positive lower relative density from the stated preprint lemmas, without an asserted upper count of Wieferich primes.

With this named input, finite ordinary source contacts imply W_actual(X)≫_(b) log X/log log X by the distinct prime-only transfer (2). Moreover a fixed sufficiently small δ>0 gives ≫Y/log Y ordinary auxiliary primes in [δY,Y] by deleting the at most π(δY)=(δ+o(1))Y/log Y primes below δY. Taking Y=(log X)/log(u+2v), the corresponding DISTINCT actual Wieferich source primes p≤X have a prime divisor ℓ≫_b log X of ord_p(2), with full ℓ-adic order. This is a necessary large-order-prime condition under finite ordinary contacts, not a direct contradiction; a sufficiently small global or localized Wieferich counting upper bound would supply the contradiction.

## 8. Arbitrary fixed exponent progressions

Fix any k≥1 and 0≤a<k and restrict the original fixed family to n=a+kt. The conductor-two source transfer works directly on this progression, rather than only finding unrestricted tame exponent classes. Put A=2^k and B=2^a v. For any odd base-2 ordinary auxiliary ℓ not dividing the fixed nonzero product

    k u v (u−ε A B),

and m=ℓ^j, take β=u−ε A B ζ_m in Q(ζ_m). The rational numerator u−εAB is nonzero since u is odd and AB even. At the unique prime over ℓ, norm down to Q_ℓ(ζ_ℓ) gives u^D−ε(AB)^D ζ_ℓ with D=ℓ^(j−1), and the same rational-unit plus exact first-layer decomposition from §7. Thus (2,β)_ℓ is nontrivial. Since ℓ∤k, (A,β)_ℓ=(2,β)_ℓ^k is likewise nontrivial. At every dyadic prime β≡1, and the tame symbol (A,β) is trivial even though the uniformizer valuation of A is k. Hence global reciprocity for the pair (A,β) forces an odd rational source p≠ℓ with

    p≤(u+AB)^φ(m),
    ord_p(εu/(AB))=m,
    A^((p−1)/ℓ)≠1 mod p.

Exactly as before p splits completely, p∤2uv, and the nontrivial symbol gives positive β-norm valuation not divisible by ℓ. Full ℓ-primary order of A means ζ_m belongs to <A>. Consequently εu/B belongs to <A>, precisely the condition for infinitely recurring tame contacts on the prescribed progression 2^(a+kt)v−εu. Distinct auxiliary prime powers because of the fixed residue εu/(AB) again give distinct sources, and full ℓ-primary order of A also implies full ℓ-primary order of 2.

If p is ordinary at base 2 and p∤k, then A is ordinary at p by LTE, so every such tame contact on the progression lifts to all prime-power depths. In particular eventual squarefreeness on the progression itself forces there to be only finitely many ordinary source primes (at most the fixed exceptional divisors of k; indeed none outside them). More generally under finite ordinary contacts on the progression, discarding the finite set leaves actual base-2 Wieferich contacts on that same progression, satisfying the exact rank transfer

    W_(actual,a mod k)(X)
       ≥ #{ℓ^j≤ log X/log(u+AB): ℓ base-2 ordinary,
                    ℓ odd, ℓ∤k u v (u−εAB)} − O(1).

The source set on the right is injective in m and all excluded auxiliary primes are fixed and finite. The prime-only version discards at most O_(u,v,a,k)(1) auxiliaries. The named ordinary-density input in §7, if used, again gives ≫ log X/log log X such actual Wieferich sources on EVERY fixed progression under its respective finite-ordinary-contact hypothesis. No guarantee of ordinariness of an individual source is inferred; this strengthens the necessary conditions for an eventually squarefree progression, rather than for unrestricted rows only.

## 9. Integer-base transfer

The conductor argument applies to an arbitrary integer base A≥2 and positive coprime integers u,v with the additional hypothesis gcd(u,A)=1. (No oddness of u,v is needed here.) Fix a sign ε and use original family A^n v−εu. Call an odd auxiliary ℓ ordinary at A if v_ℓ(A^(ℓ−1)−1)=1, with ℓ∤A. For all such ℓ excluding the finite divisors of

    A u v (u−ε A v)

and every m=ℓ^j, there exists an actual contact source p with

    p∤A u v ℓ,  p≤(u+Av)^φ(m),
    ord_p(εu/(Av))=m,
    v_ℓ(ord_p(A))=v_ℓ(p−1),
    ℓ ∤ v_p(Φ_m(u, ε A v)).

In particular εu/v lies in <A> modulo p. The excluded integer u−εAv is nonzero, since u=Av with A≥2 would contradict gcd(u,A)=1.

Proof. Use K=Q(ζ_m) and β=u−εAvζ_m. At ℓ the exact conductor-two argument of §6 applies to the Kummer character of A, because its Teichmüller-discarded principal unit has v_ℓ(U−1)=1 by the ordinary-at-A assumption. Norm β to Q(ζ_ℓ) is u^D−ε(Av)^Dζ_ℓ, D=ℓ^(j−1); its rational difference R=u^D−ε(Av)^D is an ℓ-unit by the exclusion and Frobenius, and the quotient by R has exact first principal layer. Consequently the local Hilbert symbol (A,β)_ℓ is nontrivial by norm compatibility and conductor two.

At any rational prime q|A, q≠ℓ, u is a unit and β/u≡1 at each completion over q. By the tame formula, (A,β)_w=(A,u)_w at every w|q. Since A,u are rational, the product of these symbols over all w|q is invariant under Gal(K/Q) (the action permutes the primes above q). Its values are in μℓ, on which this Galois group acts through the full nontrivial Gal(Qζ_ℓ/Q). Hence its invariant product is one. This replaces the dyadic product calculation. Complex places are trivial. Global reciprocity thus forces a nontrivial symbol at an outside prime p∤Aℓ. There β is divisible by some w, so p∤uv by coprimality and p∤A. The congruence εu/(Av)≡ζ_m shows p≡1 mod m and splits completely, with unique chosen w. The nontrivial tame symbol gives A not an ℓ-th residue and ℓ∤v_p(Norm β), proving the full ℓ-primary order and membership assertions just as in §2. The norm gives the height bound. Distinct m have distinct sources since the fixed rational residue εu/(Av) has unique order mod p.

Thus if this original fixed family has only finitely many actual ordinary-at-A contacts, its count of actual base-A Wieferich contacts through X is at least

    #{ℓ^j ≤ log X/log(u+Av):
         ℓ odd ordinary at A, ℓ∤Auv(u−εAv)} − O(1).

The same bound applies under eventual squarefreeness of the original family, since an ordinary-at-A tame contact lifts recurring prime squares. This statement deliberately uses the actual counting function of ordinary auxiliaries for the SAME base A; no uniform positive lower density of ordinary primes for every integer base is assumed. In particular §8 may be viewed as its special case A=2^k and target denominator 2^a v, using the base-2 valuation identity away from divisors of k. No general integer-base squarefree-infinitude theorem follows.
