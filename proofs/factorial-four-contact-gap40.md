# Exact gap-40 obstruction to four equal factorial residues modulo a prime square

22 December 2026. **Theorem.** Let p be prime, and let positive physical indices n0<n1<n2<n3<p have all three adjacent gaps at most 40. Their factorials cannot all be equal modulo p². This is an unbounded-prime finite-pattern theorem: it is not a scan over primes up to a cutoff, or an exclusion of a single square owner. The finite arithmetic was independently checked by exact BigInt methods as described below; the [reproducible checker](../checks/factorial-four-contact-gap40.cjs) uses only integer polynomial arithmetic.

For gaps h,k,l, write s=h+k+l and
  f_{a,b}(T)=product_{j=1}^b(T+a+j)−1.
Four equal residues require all six polynomials indexed by (a,b)=(0,h),(h,k),(h+k,l),(0,h+k),(h,k+l),(0,s) to vanish at T=n0 modulo p²: the adjacent interval products are 1 modulo p² because n0! is a unit, and multiplying intervals gives the other three. A gap of 1 is impossible because it would require n+1≡1 modulo p² at a positive n<p−1. Thus only gaps 2 through 40 need checking.

Every interval polynomial is irreducible over Q by the classical Westlund–Flügel theorem for a product of distinct integral linear factors minus one (see the introduction to [Győry–Hajdu–Tijdeman](https://math.unideb.hu/sites/default/files/inline-files/ght20.pdf)). Different intervals give distinct monic polynomials, so each pair resultant is a nonzero integer. The Sylvester adjugate expresses that resultant as an integral polynomial combination of the two polynomials; a common root modulo p² implies p² divides every pair resultant. The span of physical indices is strictly less than p, so all prime factors at most s may be stripped from the gcd.

## Finite certificate

There are 39³=59,319 patterns of lengths 2 through 40. The gcd of the first two adjacent resultants, after stripping primes ≤s, is nontrivial for 641 patterns. Imposing the three additional resultants between intervals (0,h+k),(h+k,l); (0,h),(h,k+l); and (0,h),(h+k,l) leaves 115 patterns. Of these 113 have squarefree rough resultant gcds, which already exclude p². The only two squareful exceptions, even after using all fifteen pair resultants, are:
- (h,k,l)=(10,32,10), span 52: rough gcd 5041=71².
- (h,k,l)=(24,30,24), span 78: rough gcd 6889=83².

Direct modular evaluation through every residue r modulo the corresponding prime gives only the common ordinary root r=9 in the first pattern and none in the second. In the first pattern there is no simultaneous lift r+71t modulo 71² for any t; hence both exceptions are excluded, even allowing arbitrary p-adic lifts of the starting index rather than just physical indices.

A second algebraic way to check the exceptions is the following refinement. For two monic rationally coprime integer polynomials f,g, let d=deg gcd(f mod p,g mod p). The Sylvester cokernel has exactly d Smith invariant factors divisible by p (rank deficiency d). If k distinct simple-as-residue common starting points in F_p admit common lifts modulo p^e, their evaluation maps have a surjective combined quotient (Z/p^e)^k by Vandermonde interpolation. Hence at least k Smith factors are divisible by p^e and v_p Res(f,g)≥d+(e−1)k. For each exceptional pattern the common modular gcd of all six polynomials has degree 2 (at p=71 it is (T−9)^2, at p=83 it is T²+79T+2). Since the gcd of the fifteen resultants has exact valuation 2, some pair has valuation 2 while its modular gcd degree is at least 2. A common lift would force valuation at least 3. Thus these modular gcds also explain the obstruction without restricting to simple roots.

## Exact computation method

The checker forms product polynomials in BigInt and evaluates absolute resultants by exact primitive pseudo-remainder sequences. For degrees m≥n, b=lead(g), let R=b^(m−n+1) f−Qg=c r with positive integer content c, primitive polynomial r, degree k<n. Evaluating at roots of g gives
  |Res(f,g)|=|b|^(m−n(m−n+1)−k) c^n |Res(g,r)|.
The checker maintains and reduces the exact rational scalar; the constant-polynomial terminal value is integral. The implementation was cross-checked against independent Bareiss Sylvester determinants on 729 smaller cases. The final lift checks use exact first differences f(r+p)−f(r) modulo p², with direct reevaluation for any candidate lift. The two exceptional patterns were separately checked by exhaustive direct evaluation at every r+pt with 0≤r,t<p.

Since gap 2 also cannot occur at positive physical indices (a product of two consecutive integers in [1,p−1] lies strictly between 1 and p²), any interval of span at most 46 contains at most three equal unit factorial residues modulo p²: four contacts in such an interval would each have gaps ≥3 and thus each gap ≤40. The gap-40 theorem is stronger than this consequence. The claim intentionally excludes index 0, because 0!=1!=1.

## Stronger span-80 window certificate

The same exact method additionally checks all 25,308 triples h,k,l≥2 with h+k+l≤80 and at least one gap >40. Of these 205 have a nontrivial rough gcd after the first two adjacent resultants, and 57 remain after the five selected pair tests. All 57 remaining rough gcds are squarefree; there are no additional Hensel candidates. The [separate extension checker](../checks/factorial-four-contact-span80-extension.cjs) repeats this computation and checks the exact totals.

Thus **any interval of positive physical factorial indices having span at most 80 contains at most three equal residues modulo p²**, for every prime p for which the indices lie below p. Both the span-80 and gap-40 statements concern any common unit target; there is no fixed-prime cutoff.
