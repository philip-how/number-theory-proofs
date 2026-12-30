# Actual +3 real biquadratic S-unit saturation and fixed-field ray kernel

30 December 2026. This is an exact all-owner arithmetic restriction for the compositum of the two moving real quadratic mirror fields, with explicit simultaneous wild residue generators coming from a Pythagorean S-unit. It combines and extends the individual quadratic calculations in proofs/dyadic-plus3-all-owner-mirror-ray-profiles.md and proofs/dyadic-plus3-primitive-unit-saturated-torus-coset.md. In particular, at an exact ordinary square owner the entire extra p-primary S-split ray kernel of the compositum is isomorphic to the kernel of one fixed quadratic field, and both moving-character layers vanish. No generic singleton exclusion or fixed-shift squarefree infinitude follows.

## 1. Actual fields and a signed Pythagorean S-unit

Write a genuine row 2^n+3=T z², n≥3, T>0 squarefree, z>0. Then T≡3 mod8, T>1, gcd(Tz,6)=1. Let δ=1 for n=2m, δ=2 for n=2m+1, x=2^m or 2^(m+1), respectively, and d=3δ. Put
    A=z√(δT), B=√d,  A²=x²+d=x²+B²,
    K_a=Q(√(δT)), K_b=Q(√d), K_c=Q(√(3T)), F=K_a K_b .
These are the three distinct quadratic subfields of the real biquadratic F: T>1, gcd(T,6)=1 guarantees independence. Let σ_a flip A, fix B, σ_b flip B, fix A. Write S for all finite primes of F above rational 2,3, and S_i for the corresponding primes of a subfield. Norm and extension of S-units respect these choices.

The element
    w=(A+x+B)/2
is a genuine S-unit of F: it is integral away2 and its rational norm is
    N_F w=−d x²/4.
Indeed multiply its four real conjugates by 2 and pair the B signs; the product is 4x²(x²−A²)=−4d x². Its three quadratic relative norms are
    N_(F/K_a) w = x(A+x)/2,
    N_(F/K_b) w = xB/2,
    N_(F/K_c) w = −B(A+B)/2 .
These follow by direct pairing, using A²=x²+B². In particular the third is the same norm-three mirror generator used in the earlier companion note, with a sign. Also
    w²=(A+x)(A+B)/2
by the Pythagorean equation; thus this product itself is not a new independent Kummer squareclass.

Two consequences are purely global. Products of S-units of the three quadratic subfields have positive rational norm, since the subfield norm is squared. The class of w in the quotient of U_S(F) by those products has exact order two (nontrivial from its negative norm, and square in the product by the general identity u²=∏_i N_(F/K_i)u / N_(F/Q)u for a biquadratic u). We do not claim that the full quotient has order two. Also the S-unit signs realize all 16 sign patterns of the four real embeddings. The signs of −1, A+x, B give the constant sign pattern and the two independent coordinate-sign characters. The signs of w are positive at (++),(+−),(−+), negative at (−−), since A>x,B but A<x+B. An odd number of negative signs is outside the span of the first three even-sign patterns. Hence ordinary and narrow S-class groups of F coincide (modulus one). At higher finite ray modulus only the odd p-primary assertions below are made; no global narrow-ray equality is needed.

## 2. Actual erased-owner residues and two independent moving wild directions

Let p>3 be any actual even-depth owner with v_p(2^n+3)=2e≥2, equivalently v_p(z)=e≥1 and p∤T. Thus p is unramified in F. All congruences are in O_F⊗Z_p, including every split or inert component simultaneously; at each place A has exact valuation e. Put
    R=x/B, U=A/B.
Then U has exact depth e and R²=U²−1≡−1 mod p^(e+1), so R, R±1 are units. In particular the denominator of every displayed conjugate ratio of w is a p-unit. Direct expansion, using U²≡0 modulo p^(e+1), gives
    w/σ_a w ≡ 1+(1−R)U,
    w/σ_b w ≡ −R(1+U),
    w/(σ_aσ_b w) ≡ −R(1−RU)                mod p^(e+1).  (1)
For the first, 2/(R+1)≡1−R. For the second write the quotient as (R+1+U)/(R−1+U), whose value at U=0 is −R and logarithmic first derivative is 1 modulo p; for the third replace the denominator by R−1−U, giving derivative −R. These identities can also be checked by cross multiplication in the local ring, so require no analytic limit.

The respective orders of these ratios modulo p^(e+1) are p,4p,4p exactly: tame residues are 1,−R,−R, with R²=−1 in every residue factor of odd characteristic, and the fourth powers of the latter two have first nonzero principal digits 4U and −4RU. No component can vanish since all factors are local units after removing p^e. These two digits are independent over F_p in the whole étale residue algebra O_F/pO_F, even if p splits: U/p^e is z/p^e times √(T/3) in the K_c sign character, while RU/p^e is x z/p^e times √(δT)/d in the K_a sign character. The constants are p-units, and the character eigenspaces are distinct one-dimensional lines under the commuting involutions. This explicitly realizes two simultaneous moving wild directions from one actual norm-negative S-unit. In particular it is not a statement about average distribution of cofactors.

For an exact singleton exponent e=1, both moving directions are saturated already in the first p-adic principal unit layer. If base 2 is ordinary, rational unit 2 adds the independent scalar direction. The remaining fourth direction has the fixed quadratic character of K_b; we determine it exactly below.

## 3. Full S-log lattice, using quadratic descent

Let O=O_F⊗Z_p and use the p-adic logarithm on O^× killing residue torsion. Every residue degree at p is one or two because F/Q is unramified biquadratic at p, so raising to p²−1 kills residue torsion and division by that p-unit defines the log without choices. The logarithm maps 1+pO isomorphically onto pO (p odd). Since p∤6T, the basis 1,√(δT),√d,√(3T) spans O over Z_p: the integral quadratic bases differ by powers of two (and fixed factors at 2,3), or directly their discriminant is a p-unit. The four Z_p rank-one summands O_1,O_a,O_b,O_c are the eigenspaces of Gal(F/Q); each projector has denominator four, a p-unit. Here index a,b,c denotes the nontrivial character of the corresponding quadratic subfield.

Let L_S be the closed Z_p-span of logs of all S-units of F. It is Gal-stable. Its scalar part is exactly the Z_p-span of log2 and log3, since the rational norm of any S-unit is a signed rational product of powers of 2 and 3, and averaging over Galois divides by four. Its quadratic character components are exactly the corresponding anti-invariant log lattices of S_i-units in K_i. Indeed for the nontrivial character χ_i, projection of log u onto χ_i equals one-half of the anti projection of log N_(F/K_i)u, because relative norm adds the two conjugate logs. Conversely all subfield S_i-units are S-units of F and their anti projections lie in L_S. This gives exact equality, not merely containment or a lower bound. The scalar Q-line is treated only once, common to all three.

Define
    s=min(v_p(log2),v_p(log3)),
    w_i=v_p(log ε_i)   (i=a,b,c),
where ε_i is a fundamental unit in K_i, and the local valuation on the anti line is normalized v_p(p)=1. The valuations w_i are well-defined independent of split choice since log ε_i is anti-invariant (its rational norm ±1 is log-zero); all are finite because a nontorsion algebraic unit cannot be local residue torsion. They are positive integers here because p unramified, with unit radical coefficients. Also s≤2e from the exact identity v_p(log3−n log2)=2e, since −3/2^n−1=−(2^n+3)/2^n has depth 2e.

The fixed field K_b has both 2 and 3 ramified. Thus the anti ratio u/bar u of any S_b-unit is a global unit; conversely fundamental ε_b lies among these S_b-units. Its anti log lattice is exactly p^(w_b) O_b. Here d=3 or6, ε_b=2+√3 or 5+2√6 can be chosen as the ordinary positive fundamental unit (norm−1 impossible modulo3 and these are the smallest positive Pell units). In particular
    w_b=v_p(ε_b^(p−χ)−1),
where χ=(d/p) and the valuation is at either completion; this uses norm-one residue order dividing p−χ and exponent a p-unit. The notation is interpreted in the local field, or either split component. It is exactly the fixed real-quadratic Pell-Wieferich depth. No moving T occurs in it.

For K_a, the old all-owner mirror argument can be seen directly. The primes above 2 ramify, and 3 splits since δT≡1 mod3. The element x+A has norm −d, with 3-valuation one at one split prime and zero at the other, and 2-valuation zero (even n) or one (odd n) at the ramified prime. The valuations of 2,3,x+A on those three primes span an index-two sublattice of Z³. Thus their logs together with fundamental ε_a span the local S_a-unit logs over Z_p. The anti ratio of x+A has exact depth e (numerator difference 2A, unit denominator). Hence its anti-log line has depth min(e,w_a).

For K_c put γ=(3+z√(3T))/2, norm −3·2^(n−2). The ratio η=γ/barγ has opposite valuations ±(n−2) at the two split dyadic primes and zero elsewhere (3 ramified cancels), and η−1 has exact depth e at p. The positive norm-one S-unit group supported anti at2 has a basis consisting of ξ (minimal positive anti valuation s_0) and global fundamental ε_c, modulo sign; a norm−1 generator impossible for an element unit at ramified3 whose local norm residue is a square. We have η=±ξ^k ε_c^j with k=(n−2)/s_0. If p>n, k is a p-unit, so the lattice spanned by log ξ and log ε_c equals that spanned by log η and log ε_c, giving exact depth min(e,w_c). All anti projections of S_c-unit logs lie in that lattice because the ratio u/bar u has norm one and support only the split dyadic primes; the generators themselves are S_c-units. At e=1 no p>n restriction is needed: the explicit η already has depth one, the maximal possible anti line, so it is saturated.

We conclude that for any unramified even-depth actual owner with e=1 (no condition on p relative to n), or any e≥1 with p>n, the full exact lattice is
    L_S = p^s O_1 ⊕ p^min(e,w_a) O_a ⊕ p^w_b O_b ⊕ p^min(e,w_c) O_c .   (2)
This is in particular an all-height statement for every true singleton. For e=1 with p ordinary to2, s=1 and the only possible local defect is the fixed K_b direction; without ordinarity, exact depth 2 implies s=2 if q_p(2)=0 (since then log3 cannot have depth1, and s≤2).

## 4. Exact finite ray kernels and fixed-field isomorphism at depth two

For j≥1 let Cl_(p^j,S)(F) be the ordinary ray class group modulo p^j O_F with all S-prime ideal classes killed (equivalently use S-integers and local modulus at p). The elementary ray sequence has local kernel (O_F/p^j)^× modulo the image of S-units, mapping onto Cl_S(F). Prime-to-p local residue torsion drops out of the p-primary quotient. The p-primary principal group corresponds via log to pO/p^jO, and the image of S-units is L_S reduced there (Teichmüller projection is valid even when the S-unit has nontrivial tame residue). Thus from (2), the p-primary kernel of Cl_(p^j,S)(F)→Cl_S(F) is the direct sum of four cyclic factors
    C_{p^[max(0,min(j,s)−1)]}
      ⊕ C_{p^[max(0,min(j,e,w_a)−1)]}
      ⊕ C_{p^[max(0,min(j,w_b)−1)]}
      ⊕ C_{p^[max(0,min(j,e,w_c)−1)]},                 (3)
in characters 1,a,b,c respectively; C_1 trivial. This exact all-j formula in moving F follows without any bound on class number.

At every exact depth-two owner e=1 both moving factors vanish; the entire local kernel is canonically isomorphic to that of the fixed K_b with its primes above 2,3 killed. Indeed inclusion of local units of K_b into F identifies its scalar and χ_b eigenspaces, with the same log depths s,w_b, and norm composed with inclusion is the squaring map (2 a p-unit). Thus the isomorphism is induced by extension of ray classes, inverse given by half the norm in p-primary notation. In particular an ordinary exact square owner leaves at most the fixed Pell-Wieferich cyclic factor C_{p^[max(0,min(j,w_b)−1)]}; if w_b=1, the entire p-primary S-split ray kernel vanishes at every j. This differs from the earlier individual quadratic mirror saturation and does not involve the other moving quadratic fundamental units in the singleton sector.

## 5. Global class-field decomposition at exact depth two

The same descent works on the whole p-primary ideal ray groups, not only the local kernel. For each quadratic subfield extension and ideal norm respect the S quotient and modulus p^j: a principal generator congruent to 1 modulo p^j has relative norm congruent to 1 modulo p^j, and extension preserves congruence. Norm after extension is squaring; extension after norm is the sum of identity and the order-two relative automorphism on ideal classes. Since p odd, extension gives an isomorphism from the quadratic field p-primary ray group to the corresponding relative-invariant part in F (injectivity by degree two, surjectivity by applying half the norm to invariant classes). Restrict to its nontrivial quadratic character to identify each of F's three anti-character components. The rational invariant component similarly descends to Q by degree four. The ordinary S-class groups of quadratic fields are inversion-character only: ideal times conjugate is rational principal. The class group of Q is trivial. These observations also justify the direct character decomposition without a splitting assumption on any individual anti ray sequence.

At e=1, the moving anti-local kernels vanish by (3); hence extension and character projections give the exact p-primary group isomorphism, at every j,
    Cl_(p^j,S)(F)(p)
      ≅ Cl_(S_a)(K_a)(p)  ⊕ Cl_(S_c)(K_c)(p)
          ⊕ Cl_(p^j,S_b)(K_b)(p).                        (4)
The final factor includes both rational and fixed anti characters, the first two only their own moving characters. This is equivalent by class field theory to the compositum of the two moving ordinary unramified S-split p-class fields (base changed to F) and the fixed-field S_b-split p-ray extension (base changed to F); the subextensions are disjoint in their distinct character spaces. There is no analogous claim of splitting an anti ray extension for general e>1 where its kernel need not vanish.

For p>n the moving S-class groups in (4) may be replaced by their ordinary class groups at p: in K_a each prime above2,3 has class order at most two from the explicit norm element x+A and ramified P2; in K_c the dyadic class order divides 2(n−2) from (γ)=P2^(n−2) P3, and ramified P3 order at most two. All these orders are prime to p>n. In the fixed K_b both class numbers equal one: quadratic Minkowski bound <2 for Q√3 and <3 for Q√6, where the prime over2 is generated by 2+√6 (norm−2). Thus at a high ordinary exact square owner (4) simplifies to
      Cl_(p^j,S)(F)(p) ≅ Cl(K_a)(p)⊕Cl(K_c)(p)
                         ⊕ C_{p^[max(0,min(j,w_b)−1)]}. (5)
In particular if w_b=1, every abelian p-extension of F unramified outside p and splitting S is unramified everywhere. Moving field class numbers can still be nontrivial at p.

A further exact high-owner corollary is available without assumptions on fundamental units: quadratic Minkowski count gives h(K_a),h(K_c)≪sqrt T log(2T)≪2^(n/2)n/p, since z≥p. If p²≫2^(n/2)n with a sufficiently large absolute prefactor, both class numbers are <p. At such an ordinary exact-depth-two owner p>n, (5) shows the maximal abelian pro-p extension unramified outside p and splitting S is a single finite cyclic group of order p^(w_b−1), coming entirely from the fixed quadratic field. Indeed the local kernel stabilizes and the fixed class number is one. Its maximal pro-p extension with the same ramification and splitting conditions is also that finite cyclic extension: any finite p-group quotient with cyclic abelianization is cyclic (Burnside basis theorem), hence factors through this maximal abelian quotient. For w_b=1 it is trivial. This is an actual owner class-field restriction, not an exclusion.

## Scope and overlap

The individual moving quadratic log depths and S-class restrictions are precisely those of the earlier all-owner mirror and saturated companion results; no priority claim for those ingredients. The additional content here is the simultaneous explicit Pythagorean S-unit (including its sign and wild residue spectrum), the exact character decomposition for the combined real biquadratic, and the isomorphism of its *entire* S-split p-ray conductor kernel with that of a single fixed quadratic field at exact depth two, with the global character formula (4). No independent nontrivial abelian p-extension of this real biquadratic with inertia in a moving character and split S is known to be forced by a square contact. In particular the earlier elliptic translation extension over the highly ramified p-torsion field does not directly descend to such an abelian extension of F: its Cartan characters have nonquadratic inertia and F-unit first logarithmic digits vanish at the higher ramified uniformizer filtration after base change. Thus the displayed actual constraints do not close the arbitrary singleton square-owner or fixed-shift squarefree-infinitude problem.
