# Sharp low-index divisibility and monogenicity of the actual +3 conductor cubic

AI-assisted partial theorem. This concerns the conductor cubic of [the fixed +3 conductor transfer](dyadic-plus3-cubic-conductor-owner-transfer.md), not the different [mirror cubic](dyadic-plus3-mirror-cubic-owner-index-gap.md). It gives a much larger elementary coefficient gap, a sharp logarithmic power-basis index threshold under the named checked rational abc theorem, an exact gcd of low indices, and a complete monogenicity criterion in these conductor fields under that same named input. The classical results in Sections 1–2, 6–7 with the stated size cutoffs, and the local construction of Section 5, require no abc input. Every unconditional-in-owner-height asymptotic claim using the named integer abc comparator is conditional on its ordinary rational abc interpretation, which has not been independently established as ordinary integer abc here. The converse on squarefree rows in two residue classes is classical. It does not show infinitely many of these fields are monogenic, and does not establish fixed-shift squarefree infinitude.

## 1. Exact normalization and local indices, arbitrary repeated part

Write
\[
 F=2^n,\quad n=3k+u,\quad u\in\{0,1,2\},\quad
 N=F+3=Tz^2,\quad T>0\text{ squarefree},\quad z>0,
\]
and set \(U=2^{k-1}\), \(c_0=18\cdot2^u\). Use the real root \(\theta\) of the monic polynomial
\[
 f(Z)=Z^3+c_0 U Z+c_0,\qquad K=\mathbb Q(\theta).
\]
For all sufficiently large \(n\) the root belongs to \((-1,0)\) and is unique real, by strict monotonicity of \(f\). Thus the rational root theorem makes \(f\) irreducible. The discriminant is \(-2916\cdot2^{2u}N\). Put also \(w=6/\theta\). Its monic polynomial is
\[
 g(Z)=Z^3+3\cdot2^k Z^2+3\cdot2^{2-u},
 \qquad \operatorname{disc}(g)=-81\cdot2^{4-2u}N.
\]
At 3 this polynomial is Eisenstein, and \(w\) is a uniformizer of a totally ramified cubic local field with unchanged residue field; its powers form an integral local basis. Since \(3\nmid N\), the field discriminant exponent at 3 is exactly 4.

For completeness the other local computations from the conductor note are short. At 2, for \(u=0,1\), the lower Newton polygon of \(f\) has one slope \(-(u+1)/3\), since the middle valuation \(k+u\) is strictly greater than \(2(u+1)/3\). Thus the local extension is totally ramified cubic and tame, with field discriminant exponent 2. For \(u=2\), the element \(\theta/2\) satisfies the monic integral polynomial \(Z^3+9\cdot2^k Z+9\), separable modulo 2 for \(k\ge1\), so the field discriminant exponent at 2 is zero.

At \(p>3\) dividing \(N\), the depressed cubic has one double and one distinct simple root modulo \(p\): its discriminant is zero modulo \(p\), whereas the nonzero linear coefficient precludes a triple root. The roots are rational in \(\mathbb F_p\), and Hensel factorization yields a linear and quadratic factor with unit resultant. The quadratic discriminant has squareclass of \(N\) times a \(p\)-unit, by that unit-square resultant; more precisely its valuation equals \(v_p(N)\). The maximal quadratic étale order over \(\mathbb Z_p\) has discriminant exponent \(v_p(N)\bmod2\), so the index exponent of \(\mathbb Z_p[\theta]\) is \(\lfloor v_p(N)/2\rfloor\). At other \(p>3\) the polynomial discriminant is a unit. Consequently, with \(J=[\mathcal O_K:\mathbb Z[\theta]]\),
\[
\begin{array}{c|ccc}
u&0&1&2\\\hline
\operatorname{disc}K&-324T&-324T&-81T\\
J&3z&6z&24z\\
[\mathcal O_K:\mathbb Z[w]]&2z&z&z
\end{array}                                                     \tag{1}
\]
using the two polynomial discriminants above. Thus the exact common divisibility already has the two explicit test indices \(J\) and \([\mathcal O_K:\mathbb Z[w]]\), whose gcd is \(z\) in every residue class.

## 2. Elementary index-form coefficient gap

Every nonrational integral \(\psi\in\mathcal O_K\) generates \(K\), since its degree is prime. Express it as
\[
 \psi=(C+A\theta+B\theta^2)/J,\qquad A,B,C\in\mathbb Z.
\]
Comparing conjugate differences using \(\operatorname{Tr}\theta=0\) gives the exact index formula
\[
 I= [\mathcal O_K:\mathbb Z[\psi]]
   =\frac{|A^3+c_0 U A B^2+c_0B^3|}{J^2}.                 \tag{2}
\]
Indeed each difference equals \((\theta_i-\theta_j)(A-B\theta_l)/J\) for the remaining index \(l\), and \(\prod_l(A-B\theta_l)=B^3f(A/B)\) interpreted homogeneously also at \(B=0\).

Let \(p>3\) be any actual repeated owner of \(N\), with \(e=v_p(J)=\lfloor v_p(N)/2\rfloor\ge1\). Assume \(v_p(I)<e\). Then \(B\ne0\), because otherwise the simple–double conjugate difference and its \(p\)-adic unit root difference force \(v_p(A)\ge e\), and (2) implies \(v_p(I)\ge e\). More generally if \(B\ne0\) but \(A/B\) is \(p\)-integral and \(f(A/B)\) a \(p\)-unit, the same conjugate difference forces \(v_p(B)\ge e\): the extra factor \(A/B-\theta_l\) is a unit because \(f(A/B)\) is one. Then \(v_p(A)\ge e\) as well, again giving \(v_p(I)\ge e\). In particular both ratios \(A/B=0\) and \(A/B=-1/U\) are impossible under \(v_p(I)<e\), since their polynomial values are respectively \(c_0\) and \(-U^{-3}\), \(p\)-units. Thus
\[
                         A B(UA+B)\ne0.                    \tag{3}
\]

In fact from (3) alone one has
\[
 J^2 I\le c_0 U/2
       \quad\Longrightarrow\quad
 |B|\gg U^3,\qquad
 \operatorname{house}(\psi)\gg U^4/J\asymp F^{4/3}/J.       \tag{4}
\]
All constants are absolute since \(c_0\) takes just three values. Put \(G=J^2 I\). By the mean-value theorem \(f'\ge c_0 U\), and \(f(-1/U)=-U^{-3}\), so
\[
 |\theta+1/U|\le (c_0 U^4)^{-1},\qquad
 |A/B-\theta|\le G/(c_0 U|B|^3).
\]
Hence \(|A|\le O(|B|/U)+G/(c_0U|B|^2)\), whose second term is at most \(1/2\). Nonzero integer \(A\) forces \(|B|\gg U\). The same bounds give
\[
 |UA+B|\le |B|/(c_0 U^3)+G/(c_0 |B|^2).
\]
The second term is \(O(U^{-1})\); a sufficiently small fixed upper bound on \(|B|/U^3\) would now make the nonzero integer on the left smaller than one. Thus \(|B|\gg U^3\). All three mutual root separations are comparable to \(\sqrt U\), by scaling \(f\) to a polynomial tending to \(Z^3+Z\) after the further fixed constant normalization \(\sqrt{c_0}\). Lagrange interpolation of the conjugates of \(\psi\) therefore bounds the coefficient \(|B|/J\ll \operatorname{house}(\psi)/U\), giving the asserted house lower bound. The proof of (4) is entirely elementary.

## 3. Named-input sharp lower exponent \(1/3\)

For this section and the sharpness assertion below we use the named independently checked rational abc input, in its ordinary integer interpretation, from [the radical-deficit note](factorial-radical-deficit-checked-abc.md). Namely for coprime positive integers \(a+b=c\) one uses \(c\ll_\eta\operatorname{rad}(abc)^{1+\eta}\) for each fixed \(\eta>0\). The verification report checks the formal comparator; identification of its formal height and radical definitions with the usual mathematical ones is a separate interpretation and is not newly formalized here.

By this input, \(F+3=N=Tz^2\) implies \(\log z=o(\log F)\): indeed \(\operatorname{rad} N\le N/z\), and applying abc to \(F+3\) then taking any arbitrarily small fixed exponent increment proves this assertion. Hence \(J=F^{o(1)}\) by (1).

We will also use the elementary consequence of that same named abc input that for every fixed \(\eta>0\), any cubic integer generator of negative polynomial discriminant \(-D_1\) can be translated by an integer to have house \(O_\eta(D_1^{1+\eta})\). To recall its proof, reduce its trace coefficient \(a\) in the monic cubic \(Z^3+aZ^2+bZ+d\) to \(|a|\le1\) by translation, put \(P=3b-a^2\), \(Q=27d-9ab+2a^3\), and use \(4P^3+Q^2=27D_1\). If \(P\ge0\), both terms are immediately bounded by \(27D_1\). Otherwise \(Y=Q^2=4|P|^3+27D_1\); with \(g_0\) the common gcd of this positive triple its primitive radical is \(O(Y^{5/6}D_1/g_0)\). Indeed the first and last perfect powers contribute at most \(2|P||Q|\) and the remaining term at most \(27D_1/g_0\). Applying abc with fixed arbitrarily small exponent increment \(\xi\in(0,1/5)\) yields \(Y^{(1-5\xi)/6}\ll_\xi D_1^{1+\xi}\). The roots of the depressed cubic have absolute values \(O(\max(1,|P|^{1/2},|Q|^{1/3}))=O(Y^{1/6})\) in the negative-\(P\) case, and the translation back is bounded. This proves the house bound with \(\xi\) sufficiently small.

**Theorem.** For every fixed \(0<\delta<1/3\), eventually every integral generator \(\psi\) with \(I\le F^{1/3-\delta}\) has \(z\mid I\).

Suppose some actual owner \(p\) has \(v_p(I)<e\). As above (3) holds. We may assume the generator has been translated by an integer to the house bound just proved, since translations do not affect \(I,A,B\). Its polynomial discriminant magnitude is \(|\operatorname{disc}K|I^2\ll F^{5/3}\); interpolation then bounds \(|B|\le F^C\) for a fixed \(C\) (e.g. choose a fixed small increment \(\eta\) in the house theorem). Meanwhile \(G=J^2 I\le U^{1-\epsilon}\) for some fixed \(\epsilon>0\) depending on \(\delta\), by \(F\asymp U^3\) and \(J=F^{o(1)}\).

Reduce \(g=\gcd(A,B)>0\), set \(a=A/g,b=B/g,v=Ua+b\), and let \(G'=a^3+c_0 b^2 v\), a nonzero integer of absolute value \(G/g^3\le G\). Here \(a,b,v\ne0\), \(\gcd(a,b)=\gcd(a,v)=1\). The elementary estimate in Section 2 applies just to these primitive integers too: \(|b|\gg U^3\). It also gives \(|a|\asymp|b|/U\), since \(a/b\) differs from \(-1/U\) by \(O(U^{-4}+G/(U|b|^3))\). The identity for \(G'\) then gives \(|v|\ll|b|/U^3\). In the signed additive triple \(a^3+c_0b^2v=G'\), the common gcd divides the fixed \(c_0\), since \(a,b\) and \(a,v\) are coprime. Upon division by that gcd and a sign rearrangement if necessary, the largest term is \(\gg |b|^3/U^3\) and the radical is at most
\[
 C |abvG'|\ll |b|^3|G'|/U^4 .
\]
The named abc inequality with arbitrary small fixed exponent increment \(\xi>0\) therefore implies
\[
 |b|^3/U^3
 \ll_\xi (|b|^3 |G'|/U^4)^{1+\xi},
 \qquad
 |G'|\gg_\xi U^{(1+4\xi)/(1+\xi)} |b|^{-3\xi/(1+\xi)}.      \tag{5}
\]
Since \(|b|\le|B|\le F^C\ll U^{3C}\) with fixed \(C\), choosing \(\xi>0\) sufficiently small in terms of \(\epsilon,C\) makes the lower bound in (5) at least a constant times \(U^{1-\epsilon/2}\), contradicting \(|G'|\le U^{1-\epsilon}\). Thus the deficit \(v_p(I)<e\) is impossible at each repeated \(p\), giving \(z\mid I\).

This proof also shows that, irrespective of any actual repeated prime, under the named input the low-index bound \(I\le F^{1/3-\delta}\) excludes every nondegenerate coefficient triple \(AB(UA+B)\ne0\) in (2). This latter observation is useful for monogenicity at \(u=0\).

## 4. Gcd of low power-basis indices and monogenicity

By \(J=F^{o(1)}\) and (1), both test generators \(\theta,w\) have index below \(F^{1/3-\delta}\) eventually. Thus the set of all positive integer indices \(I\) of integral generators satisfying that bound is nonempty and finite, and its gcd is exactly
\[
                     \boxed{z=\sqrt{N/T}}.
\]
The lower divisibility follows from Section 3, and the upper from the gcd of the two explicit test indices in (1). This recovers the entire repeated part, all depths included, not only whether the row is nonsquarefree.

In particular if \(z>1\) the cubic is nonmonogenic under the named input. Conversely if \(u=1\) or 2 and \(z=1\), the test generator \(w\) has index one, unconditionally. When \(u=0,z=1\), we have \(J=3,c_0=18\). Were \(I=1\), the integer binary form in (2) would have absolute value \(9\). Neither \(B=0\) nor \(UA+B=0\) is possible since either would force \(|A|^3=9\), and \(A=0\) would force \(18|B|^3=9\). The coefficient triple is therefore nondegenerate, contradicted by the proof of Section 3 for \(I=1\). Under the named abc input this gives the complete eventual criterion
\[
 K\text{ monogenic}\quad\Longleftrightarrow\quad
 \big(n\equiv1\text{ or }2\bmod3\big)\ \text{and }2^n+3\text{ squarefree}.
\]
In particular squarefree infinitude on either of these two fixed residue classes is equivalent to monogenicity infinitely often for the corresponding explicit family of conductor cubics. No theorem of such infinite monogenicity is claimed.

## 5. Constructive simultaneous exterior-free upper at scale \(F^{1/3}\)

The logarithmic index threshold is sharp (up to an arbitrarily small fixed exponent gap), not just a one-sided restriction. Here suppose \(z>1\). We construct an integral generator whose index is coprime to every prime dividing \(z\), and under the named input has index \(O(F^{1/3})\).

For each actual repeated prime \(p\mid z\), write \(e=v_p(z)\ge1\), and use the local linear/quadratic decomposition of Section 1. In a \(p\)-adic algebraic closure write the roots of the quadratic component as \(\theta_+,\theta_-\), its mean \(m=(\theta_++\theta_-)/2\in\mathbb Z_p\), and the simple root as \(\theta_s=-2m\) by trace zero. The quadratic discriminant valuation is \(h=v_p(N)\), hence both \(\theta_\pm-m\) have valuation \(h/2\ge e\). Choose an integer \(r\equiv m\bmod p^e\) simultaneously at all such primes via CRT, with \(|r|\le z\). Define
\[
                       \beta=(\theta-r)(\theta+2r)/z.
\]
At \(p\mid z\) the numerator is divisible by \(p^e\) in every local component: the first factor in the quadratic component, the second in the simple component. Elsewhere its denominator is a unit. Thus \(\beta\) is integral. The determinant of \(1,\theta,\beta\) relative to \(1,\theta,\theta^2\) is \(1/z\), so it is a full local integral basis at every \(p\mid z\), precisely because \(v_p(J)=e\).

For an integer \(t\), consider \(\psi=\beta+t\theta\). In the double-root quadratic component its two conjugate differences have \(p\)-adic valuation exactly \(h/2-e\) (zero for even \(h\), one half for odd \(h\)). Indeed
\[
 \psi_+-\psi_-=(\theta_+-\theta_-)
                  \left(\frac{r-\theta_s}{z}+t\right),
\]
where \(r-\theta_s\) is a \(p\)-unit because \(m\) reduces to the nonzero double root and \(p>3\). Thus the factor in parentheses has valuation \(-e\). If the quadratic algebra is split unramified, the two residues of \(\psi\) are distinct. If it is nonsplit unramified, they are distinct conjugates, making the residue nonrational. In either case the quadratic component is generated as a local order by \(\psi\). In the ramified quadratic case, writing relative to a uniformizer with square a unit times \(p\), the difference of conjugates has valuation one half, so its coefficient on that uniformizer is a unit, again making \(\psi\) a local generator.

The reductions of \(\theta\) in the simple and quadratic components are distinct rational scalars \(-2m,m\bmod p\). Consequently at most two values of \(t\bmod p\) make the simple residue of \(\psi\) coincide with a quadratic residue. (In the nonsplit unramified case there is no forbidden value, and in the ramified case at most one.) Avoid these values. Then the index of \(\psi\) is prime to \(p\): the component orders generated are full and their defining minimal polynomials have coprime reductions, hence unit resultant, so they generate the full product. As \(p>3\), the allowed \(t\) residues are nonempty. CRT chooses such a \(t\) simultaneously at all repeated primes with \(0\le t<\operatorname{rad}(z)\le z\).

In the basis \(1,\theta,\theta^2\), this \(\psi\) has denominator \(z\), linear numerator \(A=r+zt=O(z^2)\), quadratic numerator 1. Comparing conjugate differences as in (2) gives
\[
 I(\psi)=\frac{J}{z^3}|f(A)|\ll z^4+U.
\]
The last inequality uses \(J\asymp z\), \(|A|\ll z^2\) and \(f(A)=A^3+c_0UA+c_0\). Under the named abc input \(z=F^{o(1)}\), so this upper bound is \(O(U)=O(F^{1/3})\). This construction has no local restrictions on the number of repeated owners or their depths. Together with the lower bound of Section 3, it proves that, on any arbitrarily late nonsquarefree rows, the minimum index coprime to all actual repeated owners has logarithm \((1/3+o(1))\log F\) under the named input. It is a quantitative description of the actual cubic, not a proof that some row lacks repeated owners.


## 6. Classical sharp small-index classification via Wakabayashi

The elementary/NAMED comparison in Sections 2–3 has a stronger already-established classical alternative from a general parametric Thue inequality. This removes the named input completely from the nondegenerate small-index bound itself. It is important to distinguish that older general Diophantine theorem from the present actual conductor-cubic specialization.

In [I. Wakabayashi, *Cubic Thue inequalities with negative discriminant*, J. Number Theory 97 (2002), 222–251, Theorem 3](https://www.sciencedirect.com/science/article/pii/S0022314X02000100) (DOI [10.1016/S0022-314X(02)00010-0](https://doi.org/10.1016/S0022-314X(02)00010-0)), for positive integer coefficient \(a_0\ge360 b_0^4\), the primitive integer pairs \((x,y)\) with \(y\ge0\) satisfying
\[
 |x^3+a_0xy^2+b_0y^3|\le a_0+|b_0|+1
\]
belong to the explicitly given list: the zero pair, the two coordinate-axis types with unit nonzero coordinate, the two possibilities \(x=\pm1,y=1\), and the pair \((-b_0/d,a_0/d)\) where \(d=\gcd(a_0,b_0)\). We apply this theorem (Padé approximations, not abc) with \(a_0=c_0U,b_0=c_0,d=c_0\).

Take any integral generator \(\psi\) as in (2), of index \(I\). If
\[
                          J^2 I\le c_0 U/2,                \tag{6}
\]
then reduce \(A,B\) by their common gcd and change both signs if necessary to make the second coordinate nonnegative. The value of the homogeneous binary form on the resulting primitive pair has magnitude at most \(c_0 U/2\). For all sufficiently large \(U\) we have \(c_0 U\ge360c_0^4\), so Wakabayashi's theorem applies. The primitive axis pairs satisfy \(AB=0\), and the last pair becomes exactly \((-1,U)\), satisfying \(UA+B=0\). The two pairs with coordinates of unit magnitude and nonzero second coordinate have respective form values \(1+c_0 U+c_0\) and \(-1-c_0 U+c_0\), both of absolute value greater than \(c_0 U/2\) for sufficiently large \(U\). Thus
\[
       J^2 I\le c_0 U/2 \quad\Longrightarrow\quad AB(UA+B)=0
                                                               \tag{7}
\]
unconditionally at every sufficiently late actual row, with no restriction on \(z\) or other owner sizes. By the local argument of Section 2 the deficit \(v_p(I)<v_p(z)\) is therefore impossible for any actual repeated \(p\). In particular
\[
                    J^2 I\le c_0 U/2\quad\Longrightarrow\quad z\mid I
                                                               \tag{8}
\]
is entirely classical and is an exact size threshold, not merely an exponential-gap estimate.

The named abc statement \(\log z=o(\log F)\) now directly gives the exponent \(1/3\) conclusion of Section 3, as well as the gcd and monogenicity deductions of Section 4. No Hall-type consequence is needed when using this existing classical parametric Thue theorem; Section 3 was an alternative proof using only the named rational abc input rather than that older theorem. The same conclusion is unconditional for every row satisfying the actual explicit threshold (6), e.g. all sufficiently late singleton owners of polynomial height and, for monogenicity, all actual repeated parts \(z\le c_1 F^{1/6}\) for sufficiently small fixed \(c_1>0\).

## 7. Exact minimum index and absence of common index divisors

In fact the least index of any integral generator of \(K\) is exactly
\[
   \boxed{\ \iota(K):=\min_{\psi\in\mathcal O_K,\,\mathbb Q(\psi)=K}
       [\mathcal O_K:\mathbb Z[\psi]]
       =
       \begin{cases}
         2z,&u=0,\\
         z,&u=1,2,
       \end{cases}\ }
                                                              \tag{9}
\]
whenever \(n\) is sufficiently large and \(z^3\le c_2 U\) for sufficiently small absolute \(c_2>0\). This hypothesis holds on every sufficiently late row under the named abc input, but (9) with the given size cutoff is wholly classical.

The test generator \(w\) in (1) supplies the upper bound. If a smaller index were possible, then \(J^2 I\ll z^3\) and choice of \(c_2\) guarantees (6). Equation (8) already proves the assertion for \(u=1,2\). For \(u=0\), (7) guarantees one degenerate direction \(A=0,B=0\) or \(UA+B=0\). In each such case local simple–double integrality forces both \(A\) and \(B\) divisible by \(z\) (including \(B=0\)), by exactly the local \(p\)-unit arguments in Section 2. Write \(A=z a_1,B=z b_1\). If \(B=0\) or \(UA+B=0\), then (2) reads \(I=z|a_1|^3/9\), since \(J=3z\). As \(3\nmid z\) and \(I\) is a positive integer, \(3\mid a_1\), giving \(I\ge3z\). If \(A=0\), then \(I=2z|b_1|^3\ge2z\). Thus no smaller index exists, proving (9).

Notice the contrasting statement that the gcd of **all** power-basis indices of these conductor cubics is one, without any named input, repeated-part cutoff, or large-index bound. The test indices in (1) have gcd exactly \(z\). The simultaneous \(p\)-index-free generator of Section 5 was constructed by exact local CRT, and its index is coprime to \(z\) before any analytic estimate. Therefore the gcd over all indices is one (if \(z=1\), the two test indices alone suffice). This demonstrates an exact distinction between an arbitrarily large minimum index and the absence of common index divisors, rather than a local obstruction to monogenicity.

The minimum index formula strengthens the monogenicity characterization: for example on every sufficiently late squarefree \(u=0\) row the minimum index is exactly 2, unconditionally. On the other two residue classes a squarefree row has an explicit monogenic generator \(6/\theta\), while a nonsquarefree row of the indicated repeated-part size has minimum index exactly \(z>1\). This remains a structure theorem on actual rows and gives no infinite monogenicity or squarefree-infinitude result.


## 8. Classical half-exponent coefficient spectrum and stronger actual singleton cutoff

This is a transfer of the complex-unit phase descent developed in the companion positive factorial reverse cubic argument. Unlike the named-input conclusions, it requires only the classical complex linear-forms-in-logarithms theorem, and then uses the actual owner congruence in this particular dyadic family.

For every fixed \(\delta>0\), on all sufficiently late rows, suppose \(AB(UA+B)\ne0\) in (2) and
\[
                  G=J^2I\le F^{1/2-\delta}.
\]
Then
\[
 \boxed{\quad |B|\ll\sqrt{G/U},\qquad |A|\ll G/(U B^2),
 \qquad G=(1+o(1))c_0U|A|B^2.\quad}                         \tag{10}
\]
All errors are uniform in the actual owner heights, \(z\), and coefficient triples satisfying the displayed hypotheses.

For a self-contained transfer, write the real root as \(\theta_1\) and the complex roots as \(\theta_2=-\theta_1/2+i\ell\), \(\theta_3=\overline{\theta_2}\), where \(\ell^2=c_0 U+3\theta_1^2/4\). We have \(|\theta_1+1/U|\ll U^{-4}\), and for the real value of \(\alpha=A-B\theta\),
\[
 |\alpha_1|\le G/(c_0 U|B|^2).
\]
If the last bound is at least \(1/2\), then \(|B|\ll\sqrt{G/U}=o(U)\) and \(|A|\ll G/(UB^2)\). The \(A^3\) and \(c_0B^3\) terms of the binary form are respectively smaller by factors \(O(G^2/U^3)=o(1)\) and \(O(|B|/U)=o(1)\) than \(c_0U|A|B^2\). This proves (10) in that case. Otherwise \(|A|\ge1\) gives \(|B|\gg U\). The nonzero integer \(UA+B\) satisfies
\[
  0<|UA+B|\ll |B|/U^3+G/B^2.
\]
Here \(G/B^2=o(1)\) because \(G\le F^{1/2-\delta}\asymp U^{3/2-3\delta}\), so \(|B|\gg U^3\). We exclude this alternative.

The explicit unit \(\varepsilon=1+U\theta\) satisfies the monic polynomial \((X-1)^3+c_0 U^3X\), has norm one, and belongs together with its inverse to \(\mathbb Z[\theta]\). (Fundamentalness is unnecessary for the ensuing balancing.) Write \(E=1/\varepsilon_1\asymp F\), with \(0<\varepsilon_1<1\), so
\[
 \varepsilon_2=(3-\varepsilon_1)/2+iU\ell,\quad
 |\varepsilon_2|=E^{1/2},\quad
 \arg\varepsilon_2=\pi/2-\lambda,\quad
 \lambda=\arctan((3-\varepsilon_1)/(2U\ell))\asymp F^{-1/2}.
\]
Choose an integer \(j\) so that \(\alpha=\beta\varepsilon^j\), \(\beta\in\mathbb Z[\theta]\), and \(|\beta_1|\in[G^{1/3}E^{-2/3},G^{1/3}E^{1/3})\), by scaling the real absolute value by integral powers of \(E\). The norm identity gives
\[
 G^{1/3}E^{-1/6}<|\beta_2|\le G^{1/3}E^{1/3},\qquad
 \operatorname{house}(\beta)\ll F^{1/2-\delta/3}.
\]
In the putative large-\(B\) case, \(|\alpha_2|\asymp |B|\ell\gg F^{7/6}\), and therefore \(j\ge2\) and \(\log|B|=(j/2)\log E+O(\log F)\).

Put \(v=(\beta_2/\beta_3)/((\theta_1-\theta_2)/(\theta_1-\theta_3))\), \(w_0=\varepsilon_2/\varepsilon_3\). They have unit complex absolute values, degree at most six and logarithmic heights \(O(\log F)\) by the bounds just proved. The identity
\[
 0<|vw_0^j-1|
   =\left|\frac{(A/B-\theta_2)(\theta_1-\theta_3)}
                 {(A/B-\theta_3)(\theta_1-\theta_2)}-1\right|
   \ll |A/B-\theta_1|/\ell \ll F^{O(1)}|B|^{-3}
\]
follows by cross multiplication, with strict positivity since \(\theta_1\) is irrational. Choosing principal logarithms and subtracting the appropriate integral multiple of \(2\pi i\), the [classical complex Baker–Wüstholz theorem](https://doi.org/10.1515/crll.1993.442.19) on the resulting nonzero linear form in logs of \(v,w_0,-1\) gives a lower bound \(-C(\log F)^2\log(j+2)\) for its logarithmic absolute value, while the preceding upper bound gives \(-(3j/2)\log E+O(\log F)\). Thus
\[
                    j\ll \log F\log(2\log F).
\]
The coefficient of \(-1\) in that logarithmic form is \(O(j+1)\), since the principal arguments are bounded; zero logarithms, if any, can simply be omitted.

We have \(1+UA/B=\varepsilon_1+U(A/B-\theta_1)=O(F^{-1})\), because \(|B|\gg U^3\). Hence \(\alpha_2/(-B\varepsilon_2/U)=1+O(F^{-3/2})\), and
\[
         \arg\beta_2\equiv (1-j)(\pi/2-\lambda)+O(F^{-3/2})
                          \pmod\pi .                       \tag{11}
\]
Write \(\beta=a+b\theta+d\theta^2\) in \(\mathbb Z[\theta]\), with \(a,b,d\) rational integers. Interpolation using root separations comparable to \(\ell\asymp F^{1/6}\) yields \(|b|\ll F^{1/3-\delta/3}, |d|\ll F^{1/6-\delta/3}\). Exactly,
\[
 \operatorname{Re}\beta_2=a-c_0Ud-(b\theta_1+d\theta_1^2)/2,
 \qquad \operatorname{Im}\beta_2=\ell(b-d\theta_1).
\]
If \(j\) is even, (11) and the house bound give \(|\operatorname{Re}\beta_2|\ll F^{1/2-\delta/3}(j+1)\lambda=o(1)\). The residual bracket is \(o(1)\) too, so \(a=c_0Ud\), and \(\beta=b\theta-c_0d/\theta\). If \(b\ne0\), the factor \(1-c_0d/(b\theta_2^2)\) correcting \(b\theta_2\) has deviation from 1 of magnitude \(O(|d|/(U|b|))=o(1)\), and imaginary part \(O(|d|/(U|b|)\cdot|\theta_1|/\ell)=o(\lambda)\). Thus its argument is \(o(\lambda)\). But \(\arg\theta_2=\pi/2-\lambda/3+o(\lambda)\), using \(U|\theta_1|=1-\varepsilon_1\), so (11) would force \(j=2/3+o(1)\). If \(b=0\), then \(d\ne0\) and its reciprocal-root argument would force \(j=4/3+o(1)\). The comparisons are modulo \(\pi\), with \(j\lambda=o(1)\); the small errors do not create ambiguity. Both are impossible.

If \(j\) is odd, (11) gives \(|\operatorname{Im}\beta_2|=o(1)\), so \(b=0\). If \(d=0\), the real \(\beta_2\) would force \(j=1+o(1)\), impossible. Writing \(K_0=a-c_0Ud\), we also have \(K_0\ne0\): otherwise \(\beta=-c_0d/\theta\) has argument near \(\pi/2\) modulo \(\pi\), not zero. Then \(\operatorname{Re}\beta_2=K_0-d\theta_1^2/2\) has the sign of \(K_0\), and \(\operatorname{Im}\beta_2=-d\theta_1\ell\) has the sign of \(d\). Since odd \(j\ge3\), the tangent in (11) is positive and \(O((j+1)\lambda)\), forcing \(d\) and \(K_0\) to have the same sign and
\[
 |K_0|\gg |d|\,|\theta_1|\ell/((j+1)\lambda)
          \asymp U |d|/(j+1).
\]
In the real embedding this common sign implies
\(|\beta_1|=|K_0+c_0Ud+d\theta_1^2|\ge c_0 U |d|\); the complex absolute value is \(\gg |K_0|\). Hence \(G=|N\beta|\gg U^3 |d|^3/(j+1)^2\ge F^{1-o(1)}\), a contradiction. This finishes the classical proof of (10).

### Actual owner application: stronger height cutoffs

Let \(p\mid z\), \(e=v_p(z)\), \(h=v_p(N)\ge2e\). The local double-root center is the rational
\[
 r_0=-3/(2U),\qquad f(-2r_0)=9N/U^3,\qquad
 r_0^3=-27/(8U^3)\equiv c_0/2\pmod{p^h}.
\]
The congruence follows from \(8U^3(c_0/2)=4c_0U^3=9F\), so \(8U^3(r_0^3-c_0/2)=-9N\). The simple root \(\theta_s\) has \(p\)-unit derivative at \(-2r_0=3/U\), whence \(\theta_s\equiv3/U\bmod p^h\) by Hensel's lemma. Thus the quadratic mean is congruent to \(r_0\) modulo \(p^h\), and its two roots are congruent to that mean modulo \(p^e\) from their difference valuation \(h/2\ge e\).

For any integral \(\psi=(C+A\theta+B\theta^2)/J\), compare a simple-root and double-root conjugate as in Section 2. Integrality of the values and the unit first difference force \(A-B\theta_l\) divisible by \(p^e\), for the remaining double-root image \(\theta_l\). Hence \(A-Br_0\equiv0\bmod p^e\) and
\[
                         p^e\mid A^3-(c_0/2) B^3.           \tag{12}
\]
If \(v_p(I)<e\), Section 2 gives \(AB(UA+B)\ne0\). The integer in (12) is nonzero because \(c_0/2=9\cdot2^u\) is not a rational cube. Writing \(M=|A|B^2\ge1\), its magnitude is \(O(M^3)\), since \(|A|\le M\) and \(|B|\le\sqrt M\). Consequently \(M\gg p^{e/3}\). Combining with (10) proves the classical actual-deficit bound
\[
 v_p(I)<e,\quad J^2I\le F^{1/2-\delta}
 \quad\Longrightarrow\quad I\gg \frac{U p^{e/3}}{J^2}.      \tag{13}
\]
The implied positive constant is uniform (and all other repeated factors are allowed).

In a true singleton \(z=p\), this becomes \(I\gg F^{1/3}/p^{5/3}\) for every deficient \(p\)-index in the indicated half-exponent range. For any fixed \(\eta>0\), an actual singleton \(p\le F^{1/5-\eta}\) must therefore give a nonmonogenic conductor cubic, **unconditionally**, for all sufficiently late rows: a hypothetical \(I=1\) satisfies the half-exponent premise and violates the bound. For singleton \(p\le F^{1/8-\eta}\), even the exact minimum index in Section 7 is valid classically: a hypothetical smaller index (at most \(2p\)) would have \(G=O(p^3)<F^{1/2-\delta}\) for some fixed \(\delta>0\); if not divisible by \(p\) it contradicts (13), while if divisible by \(p\) and its index is smaller than \(2p\), it could only have index \(p\) in the \(u=0\) case. The latter \(u=0\) possible index \(p\) is ruled out as follows. If it is nondegenerate, (10) applies and (12) gives \(|A|B^2\gg p^{1/3}\), so (13)'s same lower estimate (irrespective of deficit when nondegenerate) makes its index greater than \(2p\). If degenerate, the argument of Section 7 gives index at least \(2p\). Thus \(\iota(K)=2p\) for \(u=0\), and \(\iota(K)=p\) for \(u=1,2\). This extends the classical singleton height cutoff in Section 7 from exponent \(1/9\) to \(1/8-\eta\).

No exclusion of a true singleton row itself has been established. This gives stronger necessary power-basis restrictions and relies only on the classical logarithmic-form theorem, not the named abc input.

### Simultaneous form of the cutoff for arbitrary repeated parts

In fact (12) follows from integrality separately at **every** \(p\mid z\), whether or not that particular prime has deficient index. Hence for any integral nondegenerate coefficient triple in the half-exponent range,
\[
 z\mid A^3-(c_0/2)B^3\ne0,\quad |A|B^2\gg z^{1/3},
 \qquad I\gg U z^{1/3}/J^2\asymp F^{1/3}/z^{5/3}.          \tag{14}
\]
The same argument as above therefore gives the stronger following statements for the entire repeated part \(z\), not merely singleton rows.

* For any fixed \(\eta>0\), every sufficiently late nonsquarefree row with \(z\le F^{1/5-\eta}\) has a nonmonogenic conductor cubic, unconditionally. Indeed \(I=1,z>1\) must be nondegenerate by the local deficit obstruction at any repeated prime, and then (14) applies.
* For every sufficiently late row with \(z\le F^{1/8-\eta}\), its minimum power-basis index is precisely \(2z\) for \(u=0\) and \(z\) for \(u=1,2\), unconditionally. A putative index less than the respective test index is \(I<2z\), so \(G=O(z^3)\) meets (10). If nondegenerate, (14) gives \(I\gg F^{1/3}/z^{5/3}>2z\) for sufficiently late rows in this range. If degenerate then the local argument of Sections 2 and 7 forces divisibility by the full \(z\) (or the stronger minimum \(2z\) for \(u=0\)). This is a contradiction in either case.

This strengthens the classical cutoff for (9) from \(z\ll F^{1/9}\) to \(z\le F^{1/8-\eta}\), without a singleton assumption. The named all-height abc implication remains as before.
