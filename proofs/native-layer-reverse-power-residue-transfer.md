# Reverse power-residue transfer down actual native +1 layers

December 30, 2026. This is a complementary tame-character restriction to the [arbitrary native-rank anticyclotomic ray saturation](fermat-arbitrary-rank-anticyclotomic-ray-saturation.md). It uses the actual inherited-prime removal in those same layers, and global quadratic or quartic Hilbert reciprocity. It can force a genuine *odd-depth* primitive prime with a nontrivial reversed power-residue symbol on every deep layer and selected descendant, independently of the angular logarithmic witness. We do not assert that those two witnesses must be the same, or that the odd-depth prime is repeated.

## 1. Actual layer notation and the reciprocity identity

Keep the native anchor p of 2, with even order N=2^(s+1)d, d odd, h=v_p(2^N−1). In E=Q(i) if s≥1 or E=Q(√−2) if s=0, use z=i·2^(2^(s−1)) or z=√−2 respectively. Then bar z=−z and z²=−2^(2^s). Choose the split orientation of 𝔭 over p by z^d≡1 mod 𝔭, and fix a generator π_p of norm p in the class-number-one field. Denote by ν the power-residue order, taking ν=4 in E=Q(i), or ν=2 in E=Q(√−2) (one may also take ν=2 in the Gaussian field). For odd split rational primes q, the notation (a/𝔮)_ν means the unique root of unity in μ_ν reducing to a^((q−1)/ν) modulo 𝔮, for a unit there. The choice of μ_4 is the fixed abstract Gaussian one, not an independent choice at every prime.

At every sufficiently deep layer k, the rational norm of Φ_(d p^k)(z) is the actual integer Φ_(N p^k)(2). As established in the linked tower proof, p is inherited at exact exponent one and every other prime q is primitive of exact rank Np^k. In E there is one oriented prime ideal for each of these rational factors, since they divide z^(d p^k)−1, whose two conjugates have sum −2. Thus
    Φ_(d p^k)(z)=unit · π_p ∏_(q primitive) π_q^(e_q),
where e_q is the actual rational valuation of that factor in the layer. The conjugate of the layer satisfies Φ_(d p^k)(bar z)≡1 mod 𝔭, and in fact has the deeper congruence proved in the tower note. In particular it is a ν-th power unit in E_𝔭, since p odd and p∤ν.

At the dyadic places it is also a ν-th power for every k≥2 except possibly the quadratic case p=3,k=2, which we omit by taking k≥3 there. Indeed
    Φ_(d p^k)(T)=Φ_(dp)(T^(p^(k−1)))
because p∤d. The constant coefficient is 1 since dp>1. Normalize the valuation by v₂(2)=1. In the Gaussian case v₂(z)=2^(s−1)≥1 and p≥5 (p splits in Q(i)); hence for k≥2 the difference from 1 at T=bar z has valuation at least p^(k−1)≥5>2v₂(4)=4. In the Q(√−2) case v₂(z)=1/2, and this difference has valuation at least p^(k−1)/2>2v₂(2)=2 for p≥5,k≥2 or p=3,k≥3. Hensel applied to Y^ν−Φ_(d p^k)(bar z) at 1 gives the claimed power. No primary-generator normalization at a dyadic place is required.

Apply the global Hilbert product formula of order ν to
    (π_p, Φ_(d p^k)(bar z)).
At the selected 𝔭 and at dyadic places the second argument is a ν-th power, so all these symbols are one. At odd primes outside the conjugate layer factors both arguments are units and the tame symbol is trivial; at infinite places it is trivial since E imaginary. At bar𝔭 the first argument is a unit and the second has val 1. At bar𝔮 for a primitive q the valuations are 0 and e_q. By the tame Hilbert symbol and complex conjugation, the contributions at these places are, up to simultaneous inversion of every symbol by convention, (barπ_p/𝔭)_ν and (barπ_p/𝔮)_ν^(e_q), respectively. To see the conjugation explicitly, use the convention for unit a and valuation-e second argument giving the local residue symbol (a/bar𝔮)_ν^(−e). This equals the complex conjugate of (bar a/𝔮)_ν^(−e), hence equals (bar a/𝔮)_ν^e, because complex conjugation inverts μ_ν. The other Hilbert convention inverts every factor, with the identical final relation. These are the usual tame local and global Hilbert formulas (e.g. Milne, *Class Field Theory*, https://www.jmilne.org/math/CourseNotes/CFT.pdf).

It follows that the actual reversed product is exactly
    ∏_(q primitive in rank Np^k) (barπ_p/𝔮)_ν^(e_q)
                     = (barπ_p/𝔭)_ν^(−1).             (1)
This identity uses the actual inherited factor at exponent one. It is not the general own-row product at rank Np^k without removal of that factor.

## 2. Odd-depth maximal reverse symbols and persistence

Suppose the fixed diagonal symbol (barπ_p/𝔭)_ν has full order ν. Because ν=2 or4, (1) forces at least one genuine primitive prime q whose actual e_q is odd and whose reverse symbol (barπ_p/𝔮)_ν has order ν: otherwise the product would belong to the subgroup of order ν/2. Thus every indicated deep native layer contains an actual odd-depth primitive companion carrying a maximal reverse symbol of the anchor.

This property persists down the actual primitive descendant ranks of the linked tower construction. Fix a depth k as above and a current native prime q of exact order m=Np^k M, with M odd and (M,Np)=1, whose reverse symbol at the fixed owner has order ν. Write u=d p^k M. In the descendant layer Φ_(u q^j)(z), for all sufficiently large j the only nonnative rational prime factor is q at valuation one, and all other primes are primitive of exact rank mq^j, by the earlier norm argument. The orientation of inherited q is the same because z^u−1 divides z^(u q^j)−1. The original p does not divide this layer, since its rank is N, not of the form m q^j divided by a p-power. At the selected original 𝔭, the conjugate layer is ≡1 mod p: all unit Möbius ratios at bar z have depth at least h+2k−1 as in the tower proof. At dyadic places the same identity Φ_(u q^j)(T)=Φ_(u q)(T^(q^(j−1))) with constant coefficient one makes the conjugate layer a ν-th power for all sufficiently large j. In both cases formal Hensel is applied to the actual principal element, not to an approximate ideal factorization.

Repeat the product-formula calculation with π_p as the *fixed* first argument. At its own 𝔭 the symbol vanishes; now the inherited term is at bar𝔮 and has exponent one. Consequently the actual descendants satisfy
    ∏_(q' primitive in rank mq^j) (barπ_p/𝔮')_ν^(e_(q'))
                     = (barπ_p/𝔮)_ν^(−1).              (2)
All new factors are oriented relative to their actual row, at which q' splits as above. The right side again has order ν, giving a genuinely new primitive q' with odd depth and maximal reverse symbol. This constructs nested actual descendant rays carrying this reverse quadratic or quartic property, with fresh primes distinct because their orders strictly grow. Every sufficiently large child level contains a selectable witness; the first-level h=2 owner need not itself be primitive in the child.

The symbol is for a fixed choice of generator π_p and orientation, and the identities use these consistently. Replacing π_p by a Gaussian unit may change individual quartic characters; there is no claim of generator-independent quartic signs. No π_q generator choice affects (1) or (2), which involve only the fixed anchor generator and the uniquely oriented prime ideals. The quadratic case has the analogous harmless unit caveat if a unit fails to be square at a companion.

## 3. Actual repeated 1093 anchor

For the known actual p=1093 depth-two owner in 2^182+1, the rank is 364=4·91 and we take s=1, d=91. In the orientation i≡563 mod1093 choose π_p=−33+2i. Its conjugate reduces to 1027. Direct modular exponentiation gives
    1027^((1093−1)/4) ≡563 mod1093.
Hence the diagonal quartic symbol is i of exact order four. For every k≥2, (1) says the weighted reverse product over the actual primitive layer of rank 364·1093^k is −i. Thus each layer contains a genuine primitive prime at *odd* valuation with reverse symbol ±i. Equation (2) gives the corresponding nested descendant result for all sufficiently large child levels. The earlier angular log result for this anchor supplies complete anticyclotomic wild saturation on the same layers and selected angular-descendant rays; the present odd-depth quartic witness need not be the angular-selected prime. Even in a given layer with both kinds of constraints there is no assertion that either prime has valuation at least two.

The proof is a direct use of global reciprocity on actual layer elements. It forces no generic contradiction with a singleton repeated owner and does not prove squarefree infinitude for the fixed shift.
