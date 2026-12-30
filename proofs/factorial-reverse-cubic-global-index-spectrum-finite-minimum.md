# Effective global p-index-free bounds and exact finite minimization in the reverse factorial cubic

AI-assisted deduction, 30 December 2026. This strengthens the reverse cubic exact minimum-index theorem by giving a global, actual-owner-sensitive lower bound without a house hypothesis, and a finite exact procedure for the smallest index avoiding every specified repeated exterior prime. It does not exclude arbitrary singletons. The [earlier global principal-norm gap](factorial-cubic-global-principal-norm-gap.md), §§7–10, established the asymptotic lattice minimum, the coefficient spectrum up to F^(2/3−δ), the monogenic threshold F^(1/5−δ), and the explicit simultaneous exterior-free construction. The new points here are the second Padé comparison and global exponent-one spectrum, the interior R2 factor and sharpened repeated-part scale, and exact rather than asymptotic lexicographic minimization. We use the prior §10 integer search in Section 5.

## 1. Notation and statement

Retain the positive shifted factorial cubic from [the exact minimum-index note](factorial-reverse-cubic-exact-minimum-index.md). Fix c>0, let F=n!=R U³ with R cube-free, and put

 L=3c R U, M=2c² R, s=L/M=3U/(2c), H=M s³=27F/(4c).

For late n, s,H are positive integers and H is a fixed multiple of F. The cubic f(X)=X³+LX+M is irreducible with unique real root θ. Set K=Q(θ), J=[O_K:Z[θ]], and write an integral generator ψ=(W+Aθ+Bθ²)/J for integers W,A,B. Its index is

 I(ψ)=|Q(A,B)|/J²,   Q(A,B)=A³+L A B²+M B³.

For every good interior prime ℓ≤n, ℓ∤6c, with vℓ(R)=2, the local index exponent is 1 and θ has rationally normalized local valuation 2/3 at the unique prime. Let R2 be the product of these primes. In particular log R2≥(1/6+o(1))n by the interval (n/3,n/2].

At an actual repeated exterior p>n, put j_p=floor(v_p(F+c)/2)=v_p(J)≥1 and r_p=−c/U∈Z_p×. An integral generator is called p-free when p∤I(ψ). More generally for a nonempty bank E of actual repeated primes it is E-free when no p∈E divides its index. Use P=∏_(all actual repeated p>n)p^j_p; log J=log P+O_c(n).

For a single p define

 Λ_p = min { |A| B² : A,B∈Z\{0}, R2|A, p∤AB,
                                    A≡r_p B mod p^j_p }.

This finite positive minimum exists; with B=1 choose A as a nonzero least-absolute representative constrained to be divisible by R2. In particular R2≤Λ_p≤R2 p^j_p. For a bank use Λ_E with all these local conditions simultaneously, so Λ_E≤R2 ∏_(p∈E)p^j_p by CRT.

**Global lower bound.** For any fixed ε>0 and any sequence of such banks with ∏_(p∈E)p^j_p≤F^(1/3−ε), every E-free integral generator, of arbitrary house and regardless of the other actual owners, satisfies

                    I(ψ) ≥ (1−o(1)) L Λ_E/J².            (1)

The o(1) is uniform with fixed c,ε. In particular the elementary lower bound Λ_E≥R2 gives an exponential improvement over L/J², even without a favorable owner-residue lattice.

**Exact finite minimum.** Suppose log J=o(log F). For every specified nonempty bank E (including the full actual bank), the exact minimum of I(ψ) among E-free integral generators can be determined by the following finite lexicographic search. Retain all pairs of nonzero integers A,B with

                   |A| B² ≤ 6 J⁴                        (2)

for which some W∈Z makes ψ integral and E-free. This condition is finite and entirely local: test W modulo J for integrality, and the prime divisibility of the integer index value from Q(A,B), which is independent of W. Minimize the pair

       (V(A,B), C(A,B)) = (|A| B², |A|³+sgn(A) M B³)

lexicographically over the feasible list. If (V_*,C_*) is the minimum, then the exact E-free minimum index is

                         (L V_*+C_*)/J².                 (3)

Every E-free minimizer has a pair in this list attaining that minimum; conversely every feasible minimizing pair gives an actual minimizing integral generator. In particular V_*≥Λ_E≥R2.

**Full deficient-index spectrum and refined power-height consequence.** If v_p(I(ψ))<j_p at even one actual repeated exterior prime and G=J²I≤F^(1−ε) for fixed ε>0, then A,B and k=sA+B are nonzero,
 
 |B|²≤2G/M,    |A|≤|B|/s+G/(L B²),
 G=(1+o(1)) (|A|³+M B²|k|).                              (4a)

For G≤F^(2/3−ε) this in particular gives the earlier spectrum G=(1+o(1))|A|(A²+LB²). In this range put X=G/L. Then the full actual repeated part obeys

 P≤(1+o(1)) X³+O_c((R/R2^(3/2)) X^(3/2)).                (4b)

Thus if P/(R/R2^(3/2))²→∞, we have G≥(1−o(1))L P^(1/3), improving the earlier R-loss estimate of §9. In particular any monogenic row with nonempty actual repeated part P must satisfy

 P≥(1−o(1))(L/J0²)^(3/5)   ≍_c F^(1/5)(R1/R2)^(2/5),

where J0=J/P, and R1 is the product of good interior primes with vℓ(R)=1. Since log(R1/R2)≥(1/12+o(1))n, this implies P≥F^(1/5) exp((1/30+o(1))n). These implications still do not establish monogenicity for the actual fields.

## 2. A sharper global coefficient window from a second rational approximant

The exact equation for the unique real root is θ=−y/s with y+y³/H=1, 0<y<1. Its initial rational approximation w=−1/s obeys

 |θ−w|≤1/(s H),

since 1−y=y³/H. A stronger approximant is

             v=−(H+2)/(s(H+3)).                          (4)

Indeed y0=(H+2)/(H+3) satisfies y0³+H y0−H=(3H+8)/(H+3)³; the derivative of y³+H y−H is at least H, which proves |θ−v|≪1/(s H³). At the exact integer pair A0=−(H+2), B0=s(H+3), direct substitution gives

                    Q(A0,B0)=−3H−8.

Their gcd equals gcd(H+2,s)≤2, using H divisible by s and gcd(H+2,H+3)=1. Hence every nonzero integer pair representing v has absolute form value at least (3H+8)/8.

We also use Wakabayashi's classical effective irrationality estimate, from the same primary source as the previous minimum-index theorem: *On a family of cubic Thue inequalities*, RIMS Kokyuroku 1160 (2000), pp.80–85, Theorems 1–2, pages 81–83, https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1160-11.pdf. In the notation a=L,b=M, D=4L³+27M², the precise statements (checked by PDF screenshots) are that when

 L>2^(2/3) 3⁴ M^(8/3) (1+1/(390 M³))^(2/3),

one has, for all rational A/B with B≠0,

 |θ−A/B| > 1/(1.73·10⁶ L⁴ M⁴ |B|^λ),

 λ=1+log(4√D+12√6 M)/log(√D(1/(27 M²)−1/D))<3.

The paper states the root with negative constant, so replace the real root by −θ and rational numerator by −A. The derivative lower bound f'≥L, or its Theorem 2, consequently gives for G=|Q(A,B)|>0

            |B| < (1.73·10⁶ L³ M⁴ G)^(1/(3−λ)).        (5)

As log L=(1/3)log F+O_c(n), log M=O_c(n), the hypothesis holds and λ=2+o(1) as n→∞.

We claim for any fixed ε>0, every pair with B≠0, A/B≠w, and G≤F^(1−ε) satisfies

                     |B|² ≤ 2G/M.                       (6)

First (5) gives |B|≤F^(2−ε+o(1)); the exact ratio v is impossible under this G since its cost ≫H≍_c F. Compare distinct rationals A/B and v: the nonzero determinant numerator yields 1≤s(H+3)|B|·|A/B−v|. By f'≥L, |A/B−θ|≤G/(L|B|³). Using (4) gives

        1≤(H+3)G/(M B²)+O((H+3)|B|/H³).

If |B|≥H/2, first term is O(G/(M H))=o(1), and second O(B/H²)=o(1), contradiction. Thus |B|<H/2. Comparison to w gives, since A/B≠w,

  1≤|s A+B|≤ |B|/H+G/(M B²)<1/2+G/(M B²).

This proves (6). In particular if also A≠0 and G≤F^(2/3−ε), then |B|/s≤F^(−ε/2+o(1))=o(1), uniformly. Consequently A and sA+B have the same sign, and

   G=|A|³+M B² |sA+B| ≥ (1−|B|/s) L |A| B².            (7)

This is a global approximation bound, not a small-house or bounded-coefficient assertion.

## 3. Necessary local lattice constraints

At a good interior ℓ with vℓ(R)=2, choose the normalized integral valuation on the totally ramified cubic completion, so rational ℓ has valuation 3. Then θ has valuation 2 and θ² valuation 4. Since vℓ(J)=1, integrality of (W+Aθ+Bθ²)/J requires the numerator valuation at least 3. If W is a unit, its valuation zero is uniquely minimal; if W is divisible by ℓ but A is a unit, the term Aθ has valuation 2 uniquely minimal. Hence ℓ|W,A, proving R2|A.

At an exterior repeated p with h=v_p(F+c), j=floor(h/2)≥1, the reduced simple and double roots are −2r and r with r=−c/U. In fact both geometric double roots satisfy v_p(θ_i−r)=h/2, with v_p normalized by v_p(p)=1. To verify this, expand f at r: f(r)=−c²(F+c)/U³ and f'(r)=3c(F+c)/U² each have valuation h; f''(r)/2=3r is a unit; the cubic term is monic. The Newton polygon has a horizontal segment and a segment of slope −h/2 of length two, giving precisely that assertion. The simple root reduces to −2r and, since the sum of roots is zero, is congruent to −2r modulo p^j.

For ψ integral, comparison of simple/double conjugate differences gives v_p(A−Bθ_i)≥j for each of the double roots; thus A≡rB mod p^j. If ψ is p-free, the p-adic discriminant valuation must equal the maximal-field valuation h−2j, which is 0 for even h and 1 for odd h. The two simple/double differences are integral, and the double-double difference has valuation

   v_p(ψ_double1−ψ_double2)
     = v_p(A−Bθ_simple)−j+h/2
     = v_p(A−Bθ_simple)+(h−2j)/2.

Here the exact double-root difference valuation h/2 follows from the polynomial discriminant and the unit simple/double differences. If p|B, the congruence A≡rB and j≥1 imply p|A, making v_p(A−Bθ_simple)≥1. Then twice the displayed valuation alone exceeds h−2j, while the other two differences have nonnegative valuations, contradiction. Thus p∤B, and p∤A follows by congruence. In particular A,B≠0 and A/B≠w, since w=(2/3)r mod p whereas A/B≡r.

The local constraints in the definition of Λ_E are now established.

## 4. Uniform global lower bound

Let Q=∏_(p∈E)p^j_p≤F^(1/3−ε). By the CRT construction of Λ_E, Λ_E≤R2 Q, where log R2=O(n). For any E-free ψ, if G≥LΛ_E then (1) is automatic with no loss. Otherwise G<LΛ_E≤L R2 Q≤F^(2/3−ε+o(1)). Apply (6)–(7), with a smaller fixed ε in those estimates if needed, together with |A| B²≥Λ_E from Section 3. Thus G≥(1−o(1))LΛ_E, uniformly, proving (1). This argument does not impose any bound on the other actual exterior square factors or on the total order index J.

## 5. Explicit simultaneous E-free generator under a subexponential J

Use the earlier §10 integer-search construction in factorial-cubic-global-principal-norm-gap.md. It suffices to produce a generator free of every actual exterior repeated prime. Set J0=J/P and choose a centered integer r modulo P satisfying r≡−c/U mod p^j at each exterior p. Write k0=ω(P). By P²≤F+c and every factor prime >n, Stirling gives 2k0+1<n late. Let

 ψ_u = uθ + ((θ−r)(θ+2r))/P.

In J-denominator coordinates, B=J0, A=J0(Pu+r), W=−2J0 r². At every exterior p|P, θ_i≡r or −2r modulo p^j by Section 3, so the quadratic numerator is divisible by p^j at all conjugates, and ψ_u is integral. At every other prime ψ_u is immediately integral since the denominator P is a unit there.

At p, A/B=r+Pu. Choose its next digit so v_p(A/B−θ_i)=j for each double root. This forbids at most two residues of u mod p, since P/p^j is a p-unit. If h odd, it forbids just the zero next digit relative to the actual r_p; if h even, exclude the at most two double-root next digits when they lie in the rational residue field. The simple/double differences of ψ are then units, and the double-double difference has valuation (h−2j)/2 since A−Bθ_simple has the unit residue 3r_p B. Hence ψ is p-free. As the 2k0+1 integers 0,…,2k0 are distinct mod each p>n, the total forbidden residues across k0 primes eliminate at most 2k0 individual integers, and at least one u is allowed at every exterior prime simultaneously.

For this u, |A|≤(2k0+1)J≤J² (since J≥P>n), B≤J, A≠0, and hence

               G≤J⁶+L J⁴+M J³≤3L J⁴                  (8)

when log J=o(log F). This proves existence and a uniform bound for any E-free minimizing generator.

## 6. Exact finite optimization

For any E-free minimum-index generator, (8) yields G≤3L J⁴=F^(1/3+o(1)). The hypotheses in Sections 2–3 hold, and (7) gives G≥(L/2)|A|B² eventually. Thus every minimizer satisfies |A|B²≤6J⁴. All pairs with this bound have |A|≤6J⁴ and |B|≤√6 J², so |B|/s=o(1). In this entire finite list, whether or not feasible, A and sA+B have the same sign, and exact equality is

            |Q(A,B)|=L |A| B²+|A|³+sgn(A) M B³.

Moreover the absolute correction |A|³+M |B|³ is ≤216J¹²+6^(3/2) M J⁶=o(L), by the subexponential J and log M=O(n). Therefore for late n any difference of one or more in the integer V=|A|B² dominates every correction difference in this list; ties in V are settled by the integer correction C. Integrality depends on W only modulo J (changing W by J translates ψ by an integer), and exterior index divisibility is independent of W. This proves the lexicographic finite procedure (3) exactly and its all-minimizer assertion.

The output is an explicit necessary restriction on actual rows, not a proof that these feasible lattices are empty. The CRT construction in fact shows they are nonempty; the lower bound and exact minimization measure the cost of avoiding actual exterior index factors.


## 7. Spectrum extension and sharper monogenic threshold

The necessary local exclusion of A=0, B=0, A/B=w applies whenever v_p(I)<j_p, even without p-freeness: the simple/double unit-difference argument from the previous exact minimum-index note gives v_p(A),v_p(B)≥j_p in those ratios, hence v_p(I)≥j_p. For a deficient generator with G≤F^(1−ε), Section 2 therefore applies, giving (6), and f'≥L, |θ|≤1/s give |A|≤|B|/s+G/(L B²).

Set k=s A+B, a nonzero rational integer since s is integral and ratio w is excluded. The exact form is Q=A³+M B² k. If A and k have the same sign, its absolute value is exactly |A|³+M B²|k|. If their signs differ, |A|<|B|/s (since k=sA+B), and
 |A|³/(M B²|k|)≤|B|/(H|k|)≤|B|/H=o(1)
by (6) and the nonzero integer k. Thus in that case the dominant term is M B² |k| and (4a) still holds. For G≤F^(2/3−ε), B/s=o(1) by (6), so |k|=(1+o)s|A| and the stronger leading spectrum G=(1+o)|A|(A²+LB²) follows directly.

The local congruence A≡r_p B mod p^j from Section 3 holds for every actual repeated p by integrality, regardless of index deficiency there. Cubing and using R U³≡−c mod p^(2j) gives A³≡c²R B³ mod p^j; hence P|A³−c²R B³ (as previously observed in §9 of the cited prior note). This difference is nonzero because A,B≠0 and c²R is not a rational cube (a prime in (n/2,n] outside fixed c has valuation one in c²R). For G≤F^(2/3−ε), the spectrum gives |A| B²≤(1+o) X with X=G/L. Hence |A|≤(1+o)X and, using |A|≥R2 from Section 3, B²≤(1+o)X/R2. We conclude

 P≤|A³−c²R B³|≤(1+o)X³+O_c((R/R2^(3/2)) X^(3/2)),

which is (4b). If P≫(R/R2^(3/2))² in the sense of ratio tending to infinity, divide by P and put x=X/P^(1/3). This yields 1≤(1+o)x³+o(x^(3/2)), so x≥1−o(1).

Finally assume monogenicity and P>1. If P≥F^(1/4), the claimed threshold follows directly since L/J0²=F^(1/3+o(1)). Otherwise I=1 gives G=J²≤F^(1/2+o(1)), within the leading spectrum. Since |A|,|B|≥1 we have J²≥(1−o)L, so P≥F^(1/6−o(1)) (J0=exp(O(n))), ensuring P/(R/R2^(3/2))²→∞. Hence J0² P²=G≥(1−o)L P^(1/3), giving the asserted lower threshold on P. The identities L=3cRU, F=RU³, R≈_c R1R2² and J0≈_c R2 give (L/J0²)^(3/5)≈_c F^(1/5)(R1/R2)^(2/5). As in the previous exact-minimum note, the interval (n/2,n] contributes to R1, whereas (n/4,n/3] contributes to neither R2 nor its upper bound θ(n/2), proving log(R1/R2)≥(1/12+o)n. This proves the stated sharpened exponential factor.
