# All-height pointwise exclusion of actual factorial square owners with near-cubic cofactors

07:30 pass. Fix a signed squarefree nonzero integer c. There exists κ>0 such that for all sufficiently large n there are no integers p>n and b with |b|≤n^κ satisfying
    n!+c=p²(p³+b).
Primality of p is not needed. This concerns genuine square owners with an odd-degree (cubic) cofactor tied to the owner base, rather than the previously studied near-square Pell profiles or a generic arbitrary cofactor.

Put G(T)=T⁵+bT²−c. The actual equation says G(p)=n!, so G has a root modulo every rational prime q≤n. We split by rational factorization.

## 1. Irreducible case

The splitting field L has degree at most 5!, and D_L≪_c(1+|b|)^B for an absolute B: the monic polynomial discriminant is polynomial in b, root field discriminant is bounded by its absolute value, and pass to the compositum of the five conjugate root fields by the standard compositum discriminant bound.

Every transitive permutation group of degree d≥2 contains a derangement. In fact its derangement fraction δ≥1/d: for a uniformly random element let F be its number of fixed points; Burnside gives E F=1 and E F(F−1)≥1 (there is at least one orbit on ordered distinct pairs). Thus E(F−1)_+=Pr(F=0)=δ and F(F−1)≤d(F−1)_+, proving the claim.

Choose a derangement conjugacy class of Gal(L/Q). Apply the primary [Thorner–Zaman effective Chebotarev lower bound (1.6), arXiv:1803.02823](https://arxiv.org/pdf/1803.02823), exactly as in the companion near-cubic owner note. With κ sufficiently small, at x=n there are ≫_c n^{1/2}/log n primes in this class, uniformly in b including possible exceptional zeros; bounded discriminant fields form a finite inventory and ordinary Chebotarev suffices there. The O_c(log n) primes dividing disc(G) are negligible. Thus a good q≤n has Frobenius a derangement and G has no root modulo q, contradiction.

## 2. Rational root: reduce to fixed coefficients and allocate factorial valuation mass

For a monic polynomial, a rational root r is an integer. The equation r²(r³+b)=c and squarefreeness of c imply r=±1. Consequently b=c−r³ is one of two fixed offsets; both roots cannot occur at once. The root is simple because G'(r)=5r⁴+2br=3+2cr≠0.

The remaining quartic factor H(T)=G(T)/(T−r) has no rational root. It is either irreducible, or factors as two irreducible quadratics, possibly equal. In the irreducible case, the derangement fraction in its transitive splitting field is at least 1/4 by the Burnside argument above. In the quadratic×quadratic case, let their quadratic splitting fields have nonprincipal quadratic characters. If the fields coincide, half the primes are inert in both; if they are distinct, their biquadratic compositum has an automorphism nontrivial on both and the corresponding simultaneous-inert density is 1/4. Thus in both cases there is a fixed Chebotarev set of rational primes of density ≥1/4 at which H has no root (outside finitely many bad discriminant primes).

At all these q≤n we have q∤H(p), so the relation G(p)=n! forces the full q^{v_q(n!)} into p−r. Their factorial log mass is at least (1/4+o(1)) n log n: Legendre's formula v_q(n!)=n/(q−1)+O(log n/log q) costs O(n) in total, and the fixed-field Chebotarev PNT with partial summation gives prime reciprocal log weight at least (1/4+o(1))log n. But G(p)=n!, fixed b, implies log|p−r|=(1/5+o(1)) n log n. Contradiction.

## 3. Reducible with no rational root: eliminate the possible intersective 2+3 mixture by discriminant signs

The only remaining factorization is an irreducible monic quadratic times an irreducible monic cubic. Comparing the vanishing T⁴,T³,T coefficients, write
    G(T)=(T²+uT+v)(T³−uT²+(u²−v)T+z),
with u,v,z integers and
    u z = v(v−u²),   v z = −c.
Here v,z are nonzero coprime integers, since c is squarefree. The first equation implies u≠0, v|u (by reducing modulo v and gcd(v,z)=1), and u|v². Put u=v k, k nonzero integer. Then k|v, write v=l k with nonzero integer l. The same identity gives z=l(1−l k³). Hence l divides both v and z and must be ±1. Replacing the variable T by −T and multiplying G by −1 preserves the monic shape, up to changing b,c signs; on the quadratic factor it sends u to −u, and so we may reduce to l=1 by this transformation (k changes to −k). Neither k=0 nor k=1 is allowed, because v or z would vanish.

We now have
    quadratic T²+k²T+k,
    cubic T³−k²T²+(k⁴−k)T+1−k³.
Put t=k³. Their ordinary discriminants, by direct expansion, equal
    Δ₂=k(k³−4),
    Δ₃=−(t−1)(3t³−21t²+49t−27).
For k≥2, t≥8, so Δ₂>0 and the cubic bracket is positive (3t²(t−7)+49t−27>0), giving Δ₃<0. For k≤−1, Δ₂>0, both t−1 and the cubic bracket are negative, and again Δ₃<0. Thus the irreducible quadratic field is real, whereas the irreducible cubic has nonsquare negative discriminant, S₃ Galois group and unique quadratic subfield imaginary. These two quadratic fields are distinct. The quadratic field therefore intersects the cubic splitting field trivially over Q, since any quadratic subfield of an S₃ extension is the unique sign subfield. Their compositum has product Galois group. Choose its element nontrivial on the real quadratic field and a 3-cycle on the cubic roots. It is a derangement on BOTH root sets, so the entire quintic has no root modulo every good prime with that Frobenius class.

Such a good prime ≤n exists for all sufficiently large n uniformly among these moving b. In fact v,z divide the fixed integer c and u is constrained by u|v², so the factor coefficient inventory, and hence b, is finite. Fixed-field Chebotarev suffices. Alternatively use the same uniform least-prime bound as §1. This contradicts the actual factorial relation.

The only potential intersective group in the 2+3 mixture would have arisen if the quadratic factor field were precisely the quadratic resolvent of the cubic; the explicit opposite discriminant signs exclude it here. This is the arithmetic feature special to the trinomial and squarefree c, not a statement that every reducible quintic has a no-root prime.

The theorem is pointwise over every sufficiently large n and all p heights, with κ chosen sufficiently small and no abc. It does not cover arbitrary degree-five polynomials, moving leading coefficient, or unrestricted cofactor U.
