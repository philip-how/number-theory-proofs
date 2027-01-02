# Quantitative six exponentials: relative ray fibers become affine ideal lines

2 January 2027. This strengthens the [exact-silent ideal-ray theorem](fixed-cubic-exact-antiray-zero-single-ideal-ray.md) and the [logarithmic-depth determinant sieve](fixed-cubic-log-depth-erased-ray-sieve.md). It is a quantitative, elementary version of the relevant p-adic six exponentials argument, with a fixed cubic and two variable algebraic points. It covers *any* shallow dyadic ray target at precision O(log⁴ Z), and the deep complementary mismatch gives only O(loglog R) exceptional exponent positions for polynomial square parts, all in one short interval. No full unrestricted fixed-shift closure.

## 1. Setup and quantitative theorem

Let F be a fixed complex pure cubic of signature (1,1) as in the general construction in [the deep anti-ray determinant sieve](plus3-composite-cofactor-erased-part-deep-antiray-determinant.md), §6. Write A_2=F⊗Q_2, log on its local unit group U (defined componentwise, vanishing precisely on local torsion). Let ε be a positive fundamental unit of norm1. Fix the primitive anti-ray ℓ=L∘log: U→Z_2 where the nonzero Q_2-linear functional L kills rational1 and log ε. Let J be a fixed exponent annihilating the ideal class group. For an ideal I prime to2 let λ(I)=ℓ(γ) with (γ)=I^J, independent of generator.

An eligible integral ideal I is supported at rational primes q>3 unramified in F, with at most one selected degree-one prime above each q and at least one other prime above q. Actual selected I_z and subideals in the previous simple-root sectors satisfy this. Let γ be the chosen integral generator, and define its norm-one element δ(γ)=γ³/N_F/Q γ. Its finite ideal valuation vector contrast is
  c(I)=v((δ(γ))).
Thus at a rational prime q where I has exponent a at the selected degree-one prime, c(I)=(2Ja at selected; −Ja at every other prime above q), and zero at q absent. Norm-one contrast vectors are additive on fractional ideals, independent of generator. This holds because such q are unramified and the norm valuation is precisely Ja.

**Quantitative relative line theorem.** There is a constant C_F such that for any real Z≥2, and h≥C_F(1+log Z)^4, any set of eligible ideals of norm≤Z having the SAME λ residue modulo 2^h has contrast vectors contained in an affine rational line. If the target residue is zero this line may be taken through zero (include the identity ideal). In particular:
- At any single target residue, there are at most two distinct selected degree-one prime ideals of norm≤Z. At the zero residue there is at most one, as two nonzero prime contrasts at different supports/orientations are linearly independent.
- An arbitrary target fiber contains O_F(1+log Z) eligible ideals and is supported on the union of at most two of its eligible-ideal supports. At the zero residue its nonidentity ideals, if any, are powers of one fixed primitive eligible ideal for this finite Z,h range.
This is uniform in the target, including shallow nonzero residues.

We prove the quantitative statement by showing that for two fractional ideal ratios of bounded height and deep λ, independent contrast vectors are impossible. The proof adapts the classical Serre six exponentials argument (Dépendance d'exponentielles p-adiques, Séminaire Delange-Pisot-Poitou 7 (1965/66), exposé 15, §1.1; https://www.numdam.org/item/SDPP_1965-1966__7_2_A4_0/) using a height-weighted box and approximate-zero interpolation. No quantitative transcendence theorem is used.

## 2. Approximate log collinearity and algebraic characters

Suppose for contradiction there are two fractional ideal ratios I_1,I_2, each either an eligible ideal of norm≤Z or the quotient of two such ideals, with v2 λ(I_i)≥h and independent contrast vectors. Choose generators (γ_i)=I_i^J. For eligible ideals balance archimedean embeddings by global units; for ratios take ratios of balanced generators. Thus every γ_i, and δ_i=γ_i³/Nγ_i, has logarithmic algebraic height O_F(1+log Z). They are dyadic units in all local components, and δ_i rational norm1. Denominators of δ_i may be taken rational odd integers with logarithm O_F(1+log Z): for integral γ generators use inverse norm formula for quotient; their norms are odd, and δ_i normalization adds only rational odd factors. This also holds for all conjugates in the fixed normal closure K of F. Put t=ceil(1+log Z).

The three norm-one elements ε,δ_1,δ_2 are multiplicatively independent modulo torsion. Indeed a multiplicative relation modulo torsion gives a relation between the two independent ideal contrast vectors, then an exponent relation for ε. Choose two different embeddings indexed i=1,2 of F into a fixed local completion K_v over2 of its normal closure. For ANY nontrivial norm-one algebraic element w in F, its conjugate pair w_1,w_2 is multiplicatively independent modulo roots of unity. Proof: a relation between those two gives exponent tuple (a,b,0) among all three conjugates. In the sole real embedding |w_real|≠1 unless w is ±1 (and norm-one excludes −1); the two complex magnitudes are |w_real|^(−1/2). Apply the three permutations taking each conjugate to the real one and take absolute values, forcing all exponents equal and therefore zero. This argument applies to every nontrivial w=ε^m δ_1^a δ_2^b because of the independence just proved.

The trace-zero plane of A_2 has dimension two over Q_2, contains log ε, and L is nonzero on it (it kills 1 but is nonzero on the full algebra). Choose a fixed vector v0 in this plane with L(v0)=1. Since Norm δ_i=1,
  log δ_i = s_i log ε + ℓ(δ_i) v0, s_i∈Q_2,
  ℓ(δ_i)=3λ(I_i), so v2 ℓ(δ_i)≥h.                          (A)
The local logarithms of dyadic units form a compact lattice, so s_i lie in 2^(−C)Z_2 uniformly, by the fixed linear projection along v0. The conjugate log images of the error term ℓ(δ_i) v0 have valuations≥h−C in K_v.

Choose a fixed positive integer M0 large enough that M0th powers of every dyadic unit lie in the injective log/exp neighbourhood at all conjugate places, and such that the fixed numbers
  b_j=2^(−C) log(ε_j^M0), j=1,2
have v2≥3 (increase the fixed power of 2 if needed). Then exp(b_j x) is analytic on the closed disk |x|≤2 with Gauss norm 1. For integer triple (m,a,b) put
  x=2^C(m+a s_1+b s_2) ∈ Z_2,
  A_j(m,a,b)=ε_j^(M0 m) δ_(1,j)^(M0 a) δ_(2,j)^(M0 b).
All these algebraic values are dyadic units. Taking logs using (A) and exponentiating shows, uniformly in any integer triple,
  v2(A_j(m,a,b) − exp(b_j x)) ≥ h−C'.                      (B)
Integer multiplicities in the error do not cost dyadic precision, and deep exponential difference preserves valuation. All constants from now on fixed by F,J,L and the fixed height normalization, not Z or h.

Consider triples in the weighted box
  G_B={0≤m<t B, 0≤a,b<B}                                  (B integer).
Its size is t B³. Each coordinate of its algebraic points A=(A_1,A_2) has height O_F(Bt): the ε exponent costs O(m), the δ exponents O((a+b)log Z). Distinct triples give distinct algebraic points since ε,δ1,δ2 independent even in the first coordinate. A nonzero first-coordinate ratio minus1 for any two distinct triples has height O(Bt), hence v2≤C Bt (standard elementary algebraic norm bound, or clear the fixed odd rational denominator and bound its integer norm). By (B), provided h−C'>C Bt, the corresponding parameter difference of x's satisfies
  v2(x−x') ≤ C Bt,                                         (C)
and in particular they are distinct: otherwise exp(b1 x) agrees exactly, contradicting the ratio bound. More explicitly exp(b1(x−x'))−1 differs from the algebraic ratio minus1 by valuation ≥h−C', hence the former has its same finite valuation; exp is injective and v2(exp(y)−1)=v2(y) in this deep range. Subtract the fixed b1 valuation.

We also need the stronger AGGREGATE parameter separation. For fixed x_i from G_B and each fixed pair (a,b), the possible m producing v2(x_i−x(m,a,b))≥l lie in a single rational congruence class modulo 2^max(0,l−C), since differences of the parameters are 2^C times rational integer differences. There are O(tB/2^(l−C)+1) such m for l≥C, and at most tB for smaller fixed l. Summing over B² pairs and l≤C Bt (by (C)) gives
  ∑_(x_j≠x_i in G_B) v2(x_i−x_j) ≪ B³ t.                (D)
This remains true even when s1,s2 are not Q-linearly independent: high enough precision and algebraic independence gave distinct parameter points in this finite box. This weighted residue count is what achieves fourth-logarithmic precision instead of a much higher power.

## 3. Small auxiliary polynomial on the weighted algebraic box

Let N=ceil(C_N t), C_N a sufficiently large fixed constant chosen below, and L=ceil(C_K sqrt(t N³)) with fixed C_K large enough that (L+1)²≥2[K:Q]·t N³. Seek a nonzero integer polynomial P(X,Y), individual degrees ≤L, vanishing at all algebraic points A(m,a,b) of G_N.

This is a rational homogeneous system with at most [K:Q]·t N³ equations and (L+1)² unknown coefficients. To bound the integer matrix entries, choose one rational odd denominator Q clearing all δ_i conjugate M0th powers (ε powers already integral), with log Q≪t. A common denominator Q^(4 L N) clears all monomial evaluations on G_N. All resulting algebraic integers have archimedean embeddings of absolute magnitude ≤exp(C L N t), since ε exponents are O(L t N), and δ exponents O(LN) cost O(t) in logarithmic height; the denominator costs the same. In a fixed integral basis of K, coordinates have the same exponential bound. A short nonzero integer kernel vector exists by elementary pigeonhole: if a system has at most half as many rows as columns and entries bounded H0, map integer vectors of box side 4 times the column count times H0 into the row-output box and take a collision (same argument as determinant sieve). Thus P can be chosen with
  log(max(2,|P_coeff|)) ≤ C L N t.                         (E)
No analytic approximation enters these exact algebraic vanishing equations.

## 4. The algebraic zero grid cannot expand much: elementary torus Bézout

Let G be the rank-three multiplicative group of torus points generated by g0=(ε_1^M0,ε_2^M0), g1=(δ_(1,1)^M0,δ_(1,2)^M0), g2 similarly. All nonidentity g=(g_x,g_y) have their two coordinates multiplicatively independent modulo torsion, by the norm-one conjugate argument in §2. Hence no nonidentity g stabilizes a nonmonomial Laurent polynomial factor f up to multiplication by a Laurent unit: the finite monomial support must not shift by a nonzero exponent vector, and if f(g_x X,g_y Y) is a scalar multiple of f itself, comparing two distinct monomial coefficients gives a nontrivial multiplicative relation between g_x,g_y.

Remove any monomial factors from P (irrelevant in the torus), and factor over an algebraic closure. There are at most 2L distinct nonmonomial irreducible factors. For each ordered pair of factors there is AT MOST ONE g∈G that translates one to an associate of the other (two different translates would give a nonidentity stabilizer). Thus at most (2L)² group elements yield any common nonmonomial factor of P(X,Y) and P(g_x X,g_y Y).

Suppose P vanishes on the algebraic grid G_B with B≫N. The smaller translate box of exponent side floor(B/2) in a,b and m side t floor(B/2) has t floor(B/2)³≫L² elements, since L²≈t N³. Pick a good translate g from this box. Every point of the same smaller grid lies both in P's zero set and the translated P's zero set, as its exponent sum with the chosen shift is still inside G_B. There are >4L² such distinct torus points if the constant B/N is large enough. This contradicts Bézout: after monomial factors are removed, the two polynomial curves of degrees≤2L have no common component, and at most 4L² intersections (in particular in the torus). Thus P cannot vanish on G_B for B>C_1 N, with C_1 fixed independent Z.

Let M be the largest integer ≥N such that all algebraic points of G_M are zeros of P; then N≤M≤C_1 N and some point in G_(M+1) has P-value nonzero. At such a point, by (E), monomial heights O(L M t), and the fixed field norm denominator estimate,
  v2(P(A_1,A_2)) ≤ C L M t.                               (F)
For explicit verification choose odd common denominator Q^(4L(M+1)) as before; denominator is dyadically a unit, the nonzero algebraic integer numerator has all embeddings ≤exp(C L M t), and its norm is a nonzero rational integer, proving (F).

## 5. Interpolate away the approximation error, then Schwarz

Let f(x)=P(exp(b1 x),exp(b2 x)), analytic on the closed disk |x|≤2 with Gauss norm≤1 (integer P coefficients and exp norms≤1). At each of the K0=t M³ distinct parameters x_j associated with G_M, (B) and the exact algebraic zero give v2 f(x_j)≥h−C'. This uses only integral polynomial coefficients and unit evaluations: each monomial changes by a multiple of the indicated precision, and addition does not lose valuation.

Let Q(x) be the Lagrange interpolation polynomial of degree<K0 with Q(x_j)=f(x_j):
  Q(x)=∑_i f(x_i) ∏_(j≠i)(x−x_j)/(x_i−x_j).
All numerator coefficients integral, since x_j∈Z_2. By aggregate separation (D), with B=M, the denominator valuation in each summand is O(M³t). It follows every coefficient of Q has valuation≥h−C M³t. Choose h≥C_2 N³t sufficiently large, depending on the fixed constants in M≤C_1N, so this is at least 2K0 and also the parameter separation hypothesis h−C'>C (M+1)t holds. Then Q has Gauss norm≤1 on |x|≤2 (degree<K0), and norm≤2^(−2K0) on the unit disk. Consequently f−Q has Gauss norm≤1 on the radius-2 disk and K0 distinct zeros inside the unit disk.

The usual one-variable nonarchimedean Schwarz lemma gives norm of f−Q on the unit disk at most 2^(−K0); for completeness factor out the K0 linear factors from the restricted analytic series on radius2 (translation and division valid), and the polynomial product has Gauss norms 2^K0 and 1 on the two discs. Multiplicativity of Gauss norms gives the assertion; if the function is identically zero it is immediate. Thus for EVERY unit-disc x,
  v2 f(x) ≥ K0=t M³.
At the nonzero algebraic grid value in G_(M+1), (B) transfers this lower bound to P(A_1,A_2) because h−C'≥K0.

Combining with (F) gives t M³≤ C L M t, i.e. M²≤C L. But M≥N and
  N²/L ≍ sqrt(N/t)/C_K.
Choosing C_N=N/t sufficiently large defeats the last constant (all constants fixed; L definition and zero-grid C_1 constants fixed independently of C_N). Contradiction. The required precision h≥C_2 N³ t is O(t⁴). This proves that no two independent contrast vectors of ideals of the stated height can both have vanishing λ modulo 2^h for h≥C_F(1+log Z)^4.

## 6. Affine target fiber, primitive powers, and actual exceptional cluster

Take any set of eligible ideals of norm≤Z in one target residue modulo 2^h. If its contrast vectors do not lie in an affine line, pick three with two linearly independent differences from the first. Their ratios are precisely the bounded-height fractional ratios allowed in the proof, and both have λ depth≥h. This contradicts the quantitative result. Thus all contrast vectors are affine-collinear. If two distinct ideals in the fiber exist, take their contrast vectors as seed points; every other contrast is their affine linear combination, so outside the union of the two supports all coordinates vanish. Eligibility then forbids any support outside that union. The map from eligible ideals to contrast vectors is injective (at each q its one-positive rest-negative pattern recovers selected prime and exponent). On any nontrivial line choose an integral coordinate that varies; its values uniquely identify the other points and are integers bounded by O_F(log Z) since exponents of ideals of norm≤Z are at most log Z/log2. Thus the fiber contains O_F(1+log Z) eligible ideals. For individual selected degree-one prime ideals, any three distinct such vectors are affinely independent: at distinct rational primes they have disjoint supports, if two share a rational prime their contrast difference at that prime is nonzero, and if all three lie over one fully split prime they form the three distinct one-positive vertices of a triangle in the sum-zero plane. Thus there are at most two singleton prime ideals in every target fiber.

For the zero target include identity contrast zero; all nonzero eligible vectors lie on a common rational line through zero and are positive proportional with identical support and orientation, by the sign-pattern argument from the [exact six exponentials note](fixed-cubic-exact-antiray-zero-single-ideal-ray.md). Divide one vector's ideal exponents by their gcd to obtain primitive I_*; every eligible aligned ideal is a positive integer power I_*^m by Bezout. I_* itself need not meet the same precision threshold after taking the primitive root, but all the actual aligned ideals are still its powers.

In the actual n=3k+r family of the earlier construction, if the complementary high-ray profile holds then v2 λ(I_z)=e k+κ0−1 exactly (e=v2 b, κ0 fixed). Apply the zero-target theorem with h=eR+κ0−1 for k∈[R,2R], Z any square-part bound with h≥C_F(log Z)^4. If any exceptional rows exist, all I_z in them share the same primitive ideal I_* and satisfy λ(I_z)=m λ(I_*). The exact finite native valuation implies λ(I_*)≠0. Therefore
  e k+κ0−1 = v2 λ(I_*) + v2 m,
  1≤m≤log Z/log2.
All exceptional k lie in a single interval of length O_F(1+log log Z), and there are only that many of them (one row per k,r). In particular:
  Z≤R^A fixed A gives O(loglog R) rows in one O(loglog R)-length cluster;
  Z≤exp(c R^(1/4)) with c>0 sufficiently small field-dependent gives O(log R) rows in one O(log R)-length cluster.
The older determinant method reaches exp(R^(1/3)), so this is a stronger multiplicity/structure result in its smaller height range, not a replacement for the wider screen. If the common square-part support contains a rational prime p with ord_(p²)b larger than the maximal n-span of the cluster (three times its k length), there is at most ONE exceptional row: all rows would otherwise lie in one p²-contact class with two exponents too close. This applies to any ordinary owner p≫loglog R in the polynomial square-part range, even if z has many other factors. Wild owners with sufficiently long period obey the same.

For arbitrary shallow target residues (without the exact mismatch hypothesis) and polynomial square-part norm≤R^A, take h=C(log R)^4. Each fixed cofactor target residue mod2^(h+1) controls one erased λ residue mod2^h because the native value has depth ≍R. The affine-line theorem then gives at most O(logR) possible erased ideals in each target fiber, and at most two if all are singletons. If the actual periods are ≥R^κ, each fixed ideal has at most O(1+R^(1−κ)) exponent occurrences; this yields the corresponding per-target and bounded-menu shallow-label bounds without any determinant exponent loss. Such a fiber may have arbitrary shallow residue and still has affine structural rigidity.

Nothing here forces enough actual cofactor labels to belong to a single target fiber, or proves that the deep native mismatch profile holds on infinitely many rows. The unrestricted fixed-shift problem remains open. The contribution is the quantitative rank-line restriction at fourth-logarithmic precision, including actual composite square parts and arbitrary shallow target values, and its exact clustered cofactor consequence. No priority claim.
