# Prime-square exclusions at factorial cube-root scales

*AI-assisted proof note.* An unconditional pointwise exclusion of genuine singleton p² factors in a polynomial-width interval around each fixed rational cube-root scale, outside a clearly described constant fully split menu. This is a separate regime from near sqrt(n!) small-kernel bounds. The full fixed-shift squarefree-infinitude problem remains open.


## Stronger unconditional cube-root width: \(C n^{2/3}\)

The polynomial width in the cube-root theorem improves from \(C n^{1/3}\) to \(C n^{2/3}\), with the same reducible cases and the same fixed-parameter scope. The point is that the strong Hensel argument permits a ramified auxiliary prime.

For a cyclic cubic field \(K\), some finite prime ramifies by the discriminant bound of Minkowski. Its inertia is all of \(C_3\); hence the cubic has no root over \(\mathbb Q_\ell\). A tame such prime satisfies \(\ell^2\mid \Delta_K\), and the wild prime is at most 3. For an \(S_3\) cubic, let \(L\) be its splitting field and \(E\) its quadratic resolvent. If \(L/E\) ramifies at a finite prime above \(\ell\), rational inertia contains \(C_3\), so acts transitively on the three roots and again the cubic has no \(\mathbb Q_\ell\)-root. For \(\ell\ge5\) this inertia is tame cyclic of order 3 and gives \(\ell^2\mid\Delta_K\); smaller \(\ell\) cost only an absolute constant. If \(L/E\) is unramified, the Hilbert class character and Minkowski ideal argument below give an unramified rational 3-cycle prime of size \(O(\sqrt{|\Delta_E|})\). In every case the auxiliary prime is \(O(\sqrt{|\Delta_K|})\).

In the cube-root window of width \(C n^{2/3}\), the moving coefficient has \(B=O(1+C n^{2/3})\). Therefore \(|\Delta_B|<n^2\) and \(\ell\le n/8\) for sufficiently small fixed \(C\) and large \(n\). For \(\ell>\sqrt n\), \(v_\ell(\Delta_B)\le3\) while \(v_\ell(n!)\ge 8\). For \(\ell\le\sqrt n\), factorial valuations exceed \(2v_\ell(\Delta_B)\) as before. The same resultant identity and strong Hensel test therefore contradict the absence of a local root. The larger checked-ERH window below is unchanged.

## Earlier formulation and setup

Fix a nonzero integer c and coprime positive integers a,b. There is C>0 depending only on a,b,c such that all sufficiently large n satisfy the following. An actual prime p with p²|n!+c and
  |p−(a n!/b)^(1/3)|≤C n^(1/3)
is impossible unless it comes from one of finitely many fixed fully split polynomials explicitly described below. Thus the interval is entirely clear for all large n when 4∤a b² c; in particular for the unscaled (n!)^(1/3) centre and every squarefree c. For arbitrary a,b,c, the fixed fully split exceptions give at most O_{a,b,c}((log X)^3) rows n≤X unconditionally by the existing polynomial-factorial theorem, and none for all large n by the [checked abc theorem](effective-abc-high-square-witnesses.md). The argument actually works for integer p in this interval, not just primes. General exact sufficient condition for unconditional pointwise clearance is that |a b² c| is not of the form [uv(u+v)]² t³ for positive coprime u,v and integer t≥1.

Indeed let F=n!, and B=a(F+c)/p²−b p∈Z. The real function a(F+c)/x²−b x has derivative −2a(F+c)/x³−b, bounded in absolute value by O_b(1) near (aF/b)^(1/3); its central value is O(F^(-2/3)). Thus |B|≪_{a,b,c}1+C n^(1/3). Put x=b p, C0=a b² c. Then
   P_B(x)=x³+B x²−C0=a b² n!.
The polynomial discriminant is Δ_B=4 B³ C0−27 C0², so |Δ_B|≪(1+|B|)³.

## Small derangement prime for an irreducible cubic

Claim: every irreducible monic integral cubic some root of which generates a cubic number field K has a rational prime ℓ≪|Δ_K|, absolute constant, at which K has local degree 3 (an unramified 3-cycle prime). No effective Chebotarev or GRH is needed.

If K is cyclic, its nontrivial character has order 3, and conductor-discriminant gives conductors f with f²=|Δ_K|. Choose a positive integer ≤f in a unit residue class with nontrivial character, then one prime factor has nontrivial character and is a 3-cycle prime.

Otherwise take the S3 splitting field L and its quadratic resolvent E. Write Δ_K=Δ_E f² with f positive integral; this follows from the discriminant squareclass, since the field discriminant is 0 or 1 modulo 4 and Δ_E is its fundamental discriminant. The extension L/E is cyclic cubic and has a nontrivial Hecke character χ of exponent 3. At a rational prime ℓ≠2,3 that ramifies in L/E, tame rational inertia is cyclic with order divisible by 3, hence exactly C3. The quadratic field E is then unramified at ℓ, and vℓ(Δ_K)=3−1=2 by the tame discriminant-orbit formula in the cubic permutation action (equivalently K is totally tamely ramified there). Thus ℓ|f. These local cubic characters are tame with conductor exponent at most one. Above 2 the same conductor bound follows since the character order is coprime to residue characteristic. Above 3, if e≤2 is the absolute local ramification degree, the p-adic log on principal units U_r for r>e/2 proves U_{r+e} lies in the cubes; choose r=floor(e/2)+1 and obtain conductor exponent at most 4. Thus the relative conductor divides the rational integer modulus (M), where M=2·3⁴ times the product of all rational ℓ≠2,3 ramified in L/E. In particular M≪f and D_E M²≪|Δ_K|, where D_E=|Δ_E|. Infinite sign factors are absent since the order is odd.

If χ is ramified, its restriction to integral principal ideals coprime to (M) is nontrivial; otherwise it would be an ordinary class character, unramified. Choose a unit residue modulo M with nontrivial principal value and lift to a nonzero α∈O_E with the two coefficients, in a standard integral basis 1,ω, both O(M). Its embeddings are O(M√D_E), so |Nα|≪M²D_E≪|Δ_K|. Some prime ideal factor λ of (α) has nontrivial χ(λ), and its norm is at most |Nα|. If χ is unramified, instead use Minkowski's bound to choose an integral ideal of norm O(√D_E) in a nontrivial ordinary ideal class, and again one prime ideal factor is nontrivial.

Such a λ necessarily lies above an unramified split rational prime ℓ of E with 3-cycle Frobenius in L/Q. To see this, if rational inertia is nontrivial, its intersection with A3 is trivial because λ is unramified in L/E, so it is a transposition group. Rational decomposition normalizes inertia, and the normalizer of a transposition group in S3 is itself; hence the relative decomposition group is trivial, contradiction. If rational inertia is trivial and ℓ inert in E, its rational Frobenius is a transposition and the relative Frobenius is its square, again trivial. The remaining case has degree one and Frobenius a nonidentity element of A3, hence a 3-cycle. This proves the claim without needing to exclude polynomial index primes.

## Apply to the genuine cubic equation

If P_B is irreducible, |Δ_K|≤|Δ_B|. The preceding lemma gives ℓ≪(1+|B|)³ and P_B has no root in Q_ℓ. For a monic polynomial, a Bézout identity for its resultant with its derivative gives vℓ(P'_B(x))≤vℓ(Δ_B) whenever vℓ(P_B(x))>vℓ(Δ_B). Thus if vℓ(P_B(x))>2 vℓ(Δ_B), the standard strong Hensel test gives a Q_ℓ root, impossible. This works even if ℓ divides the index of Z[α] in O_K. Choose the width constant C small so that eventually |Δ_B|<n and ℓ≤n/4. If ℓ≤√n, vℓ(n!)≥floor(n/ℓ)≫log n≥vℓ(Δ_B). If ℓ>√n, then ℓ²>n>|Δ_B| gives vℓ(Δ_B)≤1, and vℓ(n!)≥4. In both cases vℓ(P_B(x))≥vℓ(n!)>2vℓ(Δ_B), contradiction. For an alternative using the [Lagarias–Montgomery–Odlyzko bound](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/46605/222_2005_Article_BF01390234.pdf?sequence=1), L=K(√Δ_B) has discriminant O((1+|B|)^15) by the compositum discriminant bound, so the same index-safe Hensel argument gives widths n^κ for κ<1/(15A_LMO).

In the reducible case a rational root r is a nonzero integer dividing C0, and B=C0/r²−r; hence only finitely many B can occur, regardless of the moving width. If P_B is a linear times an irreducible quadratic, for every inert prime in the fixed quadratic field, excluding the finite resultant/discriminant set, any root modulo ℓ of P_B is the linear root r, and the quadratic factor at x is an ℓ-unit. Hence vℓ(x−r)≥vℓ(n!). The standard prime number theorem in arithmetic progressions and partial summation give Σ_inert vℓ(n!)logℓ=(1/2+o(1)) n log n. But log|x−r|=(1/3+o(1)) n log n, contradiction. The same reasoning holds for negative C0. A repeated root occurs only when the nonzero critical value x=−2B/3 is itself a root; that is rational, and the remaining root is rational too, so this falls under fully split.

If all three roots are rational they are integers, all nonzero, with sum of pairwise products zero. Thus they cannot share one sign. Write the two same-sign magnitudes as d u,d v with u,v coprime positive. The other magnitude must be d uv/(u+v), so u+v divides d, and |C0|=[uv(u+v)]² t³ for t=d/(u+v) integer≥1. In particular uv(u+v) is even; 4 divides C0. This excludes the fully split menu in the stipulated cases. On every remaining fixed fully split polynomial, the existing [polynomial-factorial count](../source/factorial-polylog-bound.tex) gives O((log X)^3) indices for g n!=P(x) with fixed g and fixed P. With checked abc they are eventually all excluded: choose two distinct integer roots (triple repeated would give nonzero linear coefficient), then x−r1 and x−r2 both divide a b² n!, their difference is fixed and their gcd bounded. The radical of this reduced abc triple is exp(O(n)), whereas log height is (1/3+o(1)) n log n.

This is a fixed-centre, growing-width theorem about actual p² singleton witnesses at exponential heights. It does not exclude generic primes around F^(1/3) outside the specified rational cube-scale windows or close the fixed-shift problem.


## A wider interval using checked Dedekind ERH

Under Dedekind ERH the same conclusion holds for width \(\exp(c_1\sqrt n)\), for a sufficiently small \(c_1>0\) depending on the fixed parameters. Use the [12 December Dedekind ERH proof for all number fields](https://github.com/openai/math/blob/0a7d702ba75d/lean/docs/384.md) and its [independent verification](https://math.mit.edu/~drew/erh/); the deductions here are not Lean formalizations.

Only the moving irreducible case needs another argument. Form the compositum of the splitting field \(L\) of \(P_B\) with the quadratic field \(\mathbb Q(\sqrt{\operatorname{rad}|\Delta_B|})\), omitting the quadratic field if the radical is 1. Every prime divisor of the polynomial discriminant ramifies in the added field, including 2 if it divides the radicand. The compositum has degree at most 12 and logarithmic discriminant \(O(\log(2|\Delta_B|))\) by the standard fixed-degree compositum discriminant bound. A 3-cycle in \(\operatorname{Gal}(L/\mathbb Q)\) lifts to a conjugacy class in the compositum. By [Bach–Sorenson, Theorem 5.1](https://www.ams.org/mcom/1996-65-216/S0025-5718-96-00763-6/S0025-5718-96-00763-6.pdf), there is an unramified rational prime in that class of size \(O(\log^2(2|\Delta_B|))\). The width ensures this prime is at most \(n\) for small enough \(c_1\). It does not divide the polynomial discriminant, and therefore the 3-cycle means \(P_B\) has no root modulo that prime. The integer equation \(P_B(bp)=ab^2 n!\) contradicts this. The fixed reducible cases and the separate checked-abc elimination of the fully split menu are unchanged.


## Higher prime powers at the matching factorial root

Fix \(r\ge2\), \(c\ne0\), and positive coprime integers \(a,b\). There is an unconditional exponent \(\kappa_r>0\) such that the window of width \(n^{\kappa_r}\) about \((a n!/b)^{1/(r+1)}\) contains no \(p\) with \(p^r\mid n!+c\) outside \(O_{r,a,b,c}((\log X)^3)\) rows \(n\le X\). The checked abc input removes the exceptional rows for all sufficiently large \(n\). Separately, checked Dedekind ERH gives the same statement with width \(\exp(c_r\sqrt n)\), for a small parameter-dependent \(c_r>0\). For \(r=2\), the elementary cubic argument above gives the much stronger no-ERH polynomial exponent \(1/3\).

In fact this applies to integer \(p\) in the window. If there is a hit, set
\[
 B=a(n!+c)/p^r-bp,\qquad x=bp,\qquad C_0=ab^r c.
\]
Then \(B\) is an integer of size at most a constant times one plus the window width, by the mean value theorem, and
\[
 P_B(x)=x^{r+1}+Bx^r-C_0=ab^r n!.
\]
If \(|B|>1+|C_0|\), Rouché's theorem on the unit circle gives exactly \(r\) roots inside and one outside. A proper monic integer factor not containing the one outside would have nonzero integer constant term of absolute value strictly smaller than 1, impossible. Thus only finitely many \(B\) give reducible \(P_B\). These contribute \(O((\log X)^3)\) rows by the [fixed polynomial-factorial count](../source/factorial-polylog-bound.tex).

For irreducible \(P_B\), its transitive Galois group has a derangement: the average fixed-point count is 1 and the identity fixes more than one root. The splitting field has degree bounded in \(r\) and discriminant at most a fixed power of \(2+|B|\), by adjoining the conjugate root fields; its polynomial discriminant also has that bound by the resultant with its derivative. Adjoin the square root of the squarefree product of the polynomial discriminant primes as in the cubic proof. The same bounds, with changed constants, hold in this enlarged field. A lifted derangement at an unramified rational prime means no polynomial root modulo that prime. The [unconditional Lagarias–Montgomery–Odlyzko bound](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/46605/222_2005_Article_BF01390234.pdf?sequence=1) gives such a prime at most \(n\) for a small positive power width; the checked-ERH least-prime bound used above gives it for the stated exponential width. Either contradicts the displayed factorial equation.

For completeness, checked abc eliminates every fixed reducible case. If all irreducible factors are the same, \(P_B\) is a proper power and cannot have valuation 1 at a prime in \((n/2,n]\) away from the fixed multiplier. Otherwise write \(P_B=F_1F_2\) with coprime nonconstant integer polynomials, grouping copies of each irreducible factor on the same side. Choose a polynomial Bézout identity
\[
 U F_1+V F_2=R\in\mathbb Z\setminus\{0\},
 \qquad \deg U<\deg F_2,\quad\deg V<\deg F_1 .
\]
The two product terms have the same degree \(D<\deg P_B\), and \(\deg U+\deg V=2D-\deg P_B\le D-1\). At the integer \(x\), the radical of \(F_1(x)F_2(x)\) has log size \(O(n)\), since their product is a constant times \(n!\). The other factors contribute at most \((D-1)\log x+O(1)\) to the log radical. The gcd in the resulting signed abc triple divides the fixed \(R\), and its logarithmic height is \(D\log x+O(1)\). Since \(\log x\asymp n\log n\), checked abc with a fixed sufficiently small exponent increment rules it out.


### Explicit cube-root constant and an unconditional higher-power case

In the cubic proof one may use \(K_0=162^2=26244\) for the inert-prime bound \(\ell\le K_0|\Delta_K|\). In the ramified case \(M\le162f\) and an integral basis \(1,\omega\) has \(|\sigma\omega|\le\sqrt{|\Delta_E|}\); lifting each coefficient with absolute value at most \(M/2\) gives \(|N\alpha|\le M^2|\Delta_E|\). The cyclic and unramified cases fit the same constant. At scale \(a/b\), take the cube-root window coefficient
\[
 C=\frac1{5b}\,(32K_0|ab^2c|)^{-1/3}.
\]
The mean-value bound is \(|B|\le 5bC n^{1/3}\) for sufficiently large \(n\); hence \(|\Delta_B|\le n/(4K_0)\) eventually. The Hensel argument applies with the resulting \(\ell\le n/4\).

For the higher-power theorem, if \(C_0=ab^r c\) has a prime divisor \(\ell\) of valuation exactly one, the fixed reducible cases are eventually impossible even without abc. When \(\ell\mid B\), \(P_B\) is Eisenstein. Otherwise its Newton polygon at \(\ell\) has slopes \(-1/r\) with length \(r\) and \(0\) with length 1. The ramification index of a field containing a root of valuation \(1/r\) is divisible by \(r\). Thus the local degree-\(r\) block is irreducible and every globally reducible \(P_B\) factors as a linear polynomial times a degree-\(r\) irreducible polynomial. For a transitive permutation group of degree \(r\), if \(F\) counts fixed points of a uniform element, then \(\mathbb EF=1\), \(\mathbb E[F(F-1)]\ge1\) from the action on ordered distinct pairs, and \(F(F-1)\le r(F-1)_+\). Hence the derangement proportion is at least \(1/r\). Fixed-field Chebotarev at those derangement primes forces the linear factor at \(x\) to carry at least \((1/r+o(1))n\log n\) of the factorial's logarithmic valuation, whereas its own log size is \((1/(r+1)+o(1))n\log n\). This contradiction removes the fixed menu in this case.
