# Native wild primitive support across arbitrary odd mixed ranks

AI-assisted proof note, 28 December 2026. Independently internally checked. This is a necessary arithmetic restriction on actual native prime-square contacts; it does not prove fixed-shift squarefree infinitude or exclude the generic rank-two case.

Let r≥3 be odd, p prime with ord_p(2)=2r and p²|2^r+1. Let ζ be the Teichmueller root of order 2r reducing to 2 modulo p; since p is Wieferich, ζ≡2 mod p². For p-adic units write Q_p(u)=(u^(p−1)−1)/p mod p. Put W(x)=Q_p(1−4^x) for x≠0 mod r, and G={x mod r:gcd(1+2x,r)=1}. In the exact aligned conductor notation of the [native owner rank-one profile](fermat-actual-owner-p-primary-kummer-conductors.md), the nonaligned primitive conjugates are a=1+2x for x∈G\{0}, and their Fermat quotients equal W(x), since Q_p(2)=0. The rank-one branch requires every such quotient to vanish. We may equivalently phrase the hypotheses in these concrete quotient terms without invoking conductor theory.

Let δ=phi(r)/r and s be the number of nonzero W values among positions G\{0}. There are absolute constants c0,c1>0 such that for all sufficiently large r, s≤c0 phi(r) implies

    p ≥ c1 r³ δ^9/(log(2r))^(3/2)
      ≫ r³/[(log(2r))^(3/2)(loglog(3r))^9].

In particular, under the rank-one profile this nearly cubic cutoff holds uniformly for arbitrary mixed support of r. Conversely any actual native square owner below the displayed threshold requires a positive proportion of nonaligned primitive positions with nonzero Fermat quotient. These are necessary support constraints only.

## Inputs

For a subgroup H of F_p^× with |H|=r and a nonzero shift a, Macourt–Shkredov–Shparlinski, [Multiplicative energy of shifted subgroups and bounds on exponential sums with trinomials in finite fields, Corollary 4.1](https://doi.org/10.4153/CJM-2017-044-2), gives uniformly E×(H−a) ≪ r⁴/p+r²log(2r). Their two larger-subgroup error terms are dominated by r⁴/p; the smaller regime has error r²log r directly. Every ratio of actual Teich units whose complement is also Teich or zero is a root of L_p(X)=Σ_(j=1)^(p−1)X^j/j: expand 1−u^p−(1−u)^p modulo p². Heath-Brown–Konyagin, Q. J. Math. 51 (2000), Lemma 7, bounds this root set by O(p^(2/3)), also reproduced in [Bourgain–Ford–Konyagin–Shparlinski, Lemma 7](https://ford126.web.illinois.edu/wwwpapers/FermatQuot.pdf). Both inputs are unconditional.

## Rank-one case: exact CRT triangle count

Put δ=phi(r)/r. Under the rank-one primitive hypothesis above, one has uniformly
    p ≪ δ^(−18)   or   p ≫ r³ δ^9/(log(2r))^(3/2).          (2)
For all sufficiently large r the first alternative is impossible (degenerate pairs handled below), since δ≫1/loglog(3r) whereas p≥2r+1. Thus
    p ≫ r³ /[(log(2r))^(3/2)(loglog(3r))^9].


Proof: count a,b modulo r for which all three gcd(1+2a,r), gcd(1+2b,r), gcd(1+2(a−b),r) equal 1. For each odd prime q|r, the forbidden sets in F_q² are the three affine lines
    a=−1/2, b=−1/2, a−b=−1/2.
Their three pairwise intersections are distinct, and no triple intersection occurs since the first two imply a−b=0. Thus exactly q²−3q+3 residues survive, and this is ≥q²(1−1/q)^3. All q^a lifts are free for a fixed residue pair modulo q. CRT gives at least r²δ³ ordered pairs. Remove a=0, b=0 or a=b (at most 3r pairs). For sufficiently large r, rδ³≫1, so at least (1/2)r²δ³ remain. They have all three actual wild values W(a),W(b),W(a−b) zero by the assumed nonaligned primitive condition alone; no reflection or filling of missing residues is needed. Write H0=<4> of order r.

For every such pair the actual ratio u=(1−4^a)/(1−4^b) is a unit with Fermat quotient zero; its complement has quotient zero as well, because 4^a−4^b=4^b(4^(a−b)−1). Thus every associated residue is a zero of the finite logarithm. The two coordinates lie in S0=(H0−1)\{0}, where H0=<4> has size r. Multiplicative energy bounds the sum of squared multiplicities even when only the selected pairs are counted. By the uniform Macourt–Shkredov–Shparlinski shifted energy from the previous section and Cauchy–Schwarz, the number of distinct associated ratios is
    ≫ (r²δ³)^2/(r⁴/p+r² log(2r))
    ≫ δ^6 min(p, r²/log(2r)).
Combine with O(p^(2/3)) finite-log zeros (HBK Lemma 7) to obtain (2): either δ^6 p≪p^(2/3), giving p≪δ^(−18), or δ^6 r²/log r≪p^(2/3), giving the claimed cubic lower bound. The classical Euler product lower bound phi(r)/r≫1/loglog(3r) makes the first impossible as r→∞. For bounded r, absorb finitely many small ranks into constants or apply the exact count r²∏_(q|r)(1−3/q+3/q²)−3r when it is positive. No assertion that rank one is forced at any actual owner.

This direct triangle count uses no generic cross-ratio-size theorem.


## Arbitrary rank-two profile: positive proportion of primitive positions

We no longer assume every nonaligned primitive signature is zero. Let
    G={x mod r : gcd(1+2x,r)=1}, |G|=phi(r)=rδ,
and let s be the number of x∈G\{0} with W(x)=Q_p(1−4^x)≠0. This equals the number of nonaligned primitive indices a=1+2x with Q_p(2−ζ^a)≠0. There is an absolute constant c0>0 such that for sufficiently large r, if s≤c0 phi(r), the conclusion (2) and hence the near-cubic lower bound for p still hold. Equivalently, at any actual native square owner below a sufficiently small absolute constant times r³δ^9/(log(2r))^(3/2), at least c0 phi(r) nonaligned primitive positions must have nonzero wild quotient. This imposes a positive proportion of the primitive positions uniformly across arbitrary support.

To prove it, count the same ordered triples a,b,z=a−b all in G. The total ≥r²δ³, and degenerates a=0,b=0,z=0 cost at most3r. We require a bound for triangles lost when a specified coordinate lies in the bad subset of size s rather than merely using the crude bound r per value.

Define F(u)=∏_(q|r,q|u) (q−1)/(q−2). For fixed a∈G, the two restrictions on b forbid b=−1/2 and b=a+1/2 modulo q. These residues coincide exactly when a=−1 modq. Thus the number of admissible b is
    r ∏_(q|r)(q−2)/q · F(a+1) ≤ rδ² F(a+1).
For fixed b∈G, the two forbidden a residues coincide exactly when b=0 modq, giving ≤rδ² F(b). For fixed z=a−b∈G, the two forbidden b residues coincide exactly when z=0 modq, giving ≤rδ² F(z). These counts include any degenerate edges and so are valid upper bounds.

When x is uniform in G, residues modulo distinct primes are independent, and x is uniform among q−1 residues excluding −1/2 at each q. The exceptional values −1 and 0 are both allowed (q odd), hence for shift h=0 or1, probability q|(x+h) equals 1/(q−1). Consequently
    E_(x∈G) F(x+h)^2
     = ∏_(q|r) [1+(((q−1)/(q−2))²−1)/(q−1)] ≪ 1
uniformly, because q=3 contributes a fixed factor, and the logarithms of the other factors are O(1/q²). By Cauchy–Schwarz, summing F(x+h) over a bad subset of s elements of G gives O(sqrt(s phi(r))). The total triangles lost from any bad coordinate among the three is thus at most
    C rδ² sqrt(s phi(r)) = C r²δ³ sqrt(s/phi(r)).
Choose c0 sufficiently small that this is at most r²δ³/4. Since 3r=o(r²δ³) uniformly, at least (1/2)r²δ³ ordered nondegenerate zero triangles remain for all large r. Apply exactly the same energy and finite-log root proof of (2), with unchanged absolute constants. This gives the positive-proportion support assertion. For prime r the Pollard-based support refinement yields a stronger proportion 2/3−o(1); this separate prime-rank result is not needed here.


## Prime powers and the full rank-one profile

For r an odd prime power q^j, W(−x)=W(x) because 4^r≡1 mod p² and Q_p(4)=0. For every nonzero x modulo r, at least one of 1±2x is coprime to r, since q is odd and cannot divide both. Thus rank one implies W(x)=0 for *all* nonzero x modulo r, and Q_p(1+4^x)=0 follows by quotient (1−4^(2x))/(1−4^x), also at x=0 by Q_p(2)=0. Every nonzero binomial 1±2^m in the native period is therefore Teich when a unit. The product of 1−4^x over 1≤x<r equals r modulo p², so Q_p(r)=0. Writing p−1=2rt gives Q_p(t)=1 because Q_p(p−1)=1. Thus the prime-rank binomial-span restriction extends to every odd prime-power rank, and the full subgroup energy of size r gives p≫r³/(log(2r))^(3/2) without the totient loss. This is still a rank-one branch restriction, not a theorem of squarefree infinitude.
