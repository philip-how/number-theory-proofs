# An effective prime-divisor bound when a neighboring integer is factored

*AI-assisted written proof. The effective Subspace Theorem input was checked independently; the application below is not a Lean formalization.*

This is a first-power upper height bound, hence excludes actual square owners in its range as well, but it does not exclude unrestricted singleton Wieferich witnesses.

## Main effective theorem

Fix a budget δ>0. Let p be an odd prime dividing 2^n+1 or 2^n−1, and suppose p−1 is not a power of 2. Write S_0 for the prime divisors of 2(p−1), and put
    W = ∏_(ell∈S_0)(1+log ell),  s=#S_0.
Assume W ≤ n^(1−δ) and s=o(log n) uniformly in the family (s fixed is enough; in fact W ≤ n^(1−δ) itself implies s=o(log n), by the lower bound from the first s primes or just ell_j≥j+1). Then
    log p ≪_δ n log_3 n/log_2 n
for large n, effectively. Iterated logs can be truncated harmlessly. The same holds replacing p−1 by p+1 if p+1 is not a power of two.

At fixed Fermat color n=2^s r (here s is the color, unrelated to #S_0), p of exact order 2^(s+1)r has p−1=2^(s+1)r k and an odd prime r in its support. In particular the result holds uniformly for arbitrary k supported on any fixed finite prime set. More generally k may have any prime support for which ∏_(ell|k)(1+log ell)≪n^(1−δ) on retaining a fixed smaller δ to absorb the rank prime. This excludes p above exp(C n log_3 n/log_2 n) even at first power without any bound on the mixed order of 2 and the rank prime. Compared with the checked effective abc square-owner cap exp(O(n/log_3 n)), the upper logarithmic range has improved by the unbounded factor log_2 n/(log_3 n)^2 on this structured cone only. For one huge odd factor ell|k it allows log ell ≤n^(1−δ), which is still broad and of course allows arbitrarily large powers of small primes as well.

The inputs are the independently checked [EffectiveSubspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) ([verification of the proof](https://math.mit.edu/~drew/alpoge-anon-claude/), target 18) and the [classical real Matveev logarithmic form bound](https://doi.org/10.1070/IM2000v064n06ABEH000314). The note's application is an ordinary written argument, not Lean formalized. Distinguish from the previous mixed-index theorem: here the auxiliary unit is (p−1)^2, independently in the kernel, and its height is almost exactly 2 log p regardless of the tame index.

## Asymmetric Subspace grid

Let g=log p, u=2^(2n), v=(p−1)^2, U=log u, V=log v. Both u,v are 1 modulo p and are multiplicatively independent by an odd factor of p−1. Take g≥C n log_3 n/log_2 n contrary to the conclusion, with large C fixed. Since p≤2^n+1, g=O(n). Take a large fixed C_0 and I=ceil(C_0 V/g), J=ceil(C_0 U/g), grid dimension R=(I+1)(J+1)−1. Here I is bounded above and below by positive absolute constants and J=O(1+n/g); I,J≥2. Set X_ij=u^i v^j−1 with 0≤i≤I,0≤j≤J, excluding (0,0). Take selected places S={∞}∪S_0. At each select a minimum-norm monomial anchor A and the R independent forms X_A and X_B−X_A for B≠A. The list takes at most R² forms of height zero.

At a finite selected place the difference norm is at most the larger of the two monomial norms. At infinity the same inequality holds (monomials are positive). Only the anchor can cost extra relative to the full product of monomial norms: the factor is ≤max(1,|u^a v^b|_w)/|u^a v^b|_w. Product formula for each monomial and the sum of finite penalties give the upper numerator exp(IU+JV). At p every X is divisible by p, and at all other unselected finite places it is integral. Thus the selected max norms have product at least p H(X). The normalized left side is ≤H(X)^(-R) exp(IU+JV−Rg); here IU+JV≤(2/C_0)Rg using R≥IJ and definitions. Also log H(X)≤IU+JV and log H(X)≥log(u+1) since X_20/X_10=u+1. For large fixed C_0 the left side is ≤H(X)^(-R−1/2).

With theorem parameter t=1, dimension R, list length O(R²), the checked threshold factor B_R is exp(exp(O(R log(R+1)))); the theorem asks B_R(1+sum_(ell∈S_0)log ell)<log H(X). Pick C large so R log(R+1)≤c log_2 n with small c, giving B_R=n^o(1). Since 1+sum log ell≤W≤n^(1−δ) and log H(X)≥U, the height condition holds. The resulting relation has logarithmic coefficient height ≤exp(O(R)), so after collecting constants one obtains a nonzero integer F(u,v)=0 of bidegree at most (I,J) and all nonzero coefficients in [−exp(T),exp(T)], T=exp(O(R))=n^o(1). It is nonzero because the nonconstant monomial coordinates are all distinct.

## Real Newton face and small-degree approximation

At least two terms in F have unweighted log monomial norms within O(T+log(R+1)) of the maximum: choose the weighted maximal term and a term at least 1/(R+1) of its magnitude to permit cancellation. Their exponent differences have opposite nonzero signs, since U,V≫T+log R. Reducing the ratio of these differences shows that there exist positive coprime a≤J,b≤I with |b U−a V|=O(T+log R). Let W_*=u/v^(a/b), positive real, with |log W_*|=O(T+log R). Each monomial has weight j+(a/b)i; its actual U,V log differs from V times this weight by at most I|log W_*|. Weight gaps are multiples of 1/b. Select the maximal rational weight face of F, whether or not it is the original pair. Its nonzero polynomial P(W_*) has degree ≤I and coefficient log height ≤T. Dividing by the maximal power of v bounds
    |P(W_*)| ≤ exp(O_I(T+log R)−V/b) ≤ exp(−c g).
If P is constant this contradicts integrality. Otherwise some root β satisfies |W_*−β|≤exp(−c' g), by the product over ≤I roots and leading coefficient of magnitude at least 1. Its degree is bounded, height O_I(T), and it is positive real: W_*≥exp(−O(T+log R)) and nonreal conjugate pairs have distance at least exp(−O_I(T)) by integer polynomial root separation. For the latter assertion one can take the squarefree part of P, whose degree stays bounded and coefficient log bounds follow from Mahler measure, and use its nonzero integer discriminant. Normalize, raise to power b, and obtain
    |(u^b/v^a) β^(−b)−1| ≤ exp(−c''g).
If expression vanishes, h(u^b/v^a)=b h(β)=n^o(1), impossible because this is a nonidentity rational p-kernel unit: for a reduced positive ratio c/d≠1 with p|c−d, max(c,d)≥p. Otherwise apply Matveev's real bound on the field Q(β), of bounded degree. Bases are β and distinct ell∈S_0, exponents ≤O(n) since a=O(n/g), v exponents ≤O(g), b=O(1), and u exponent O(n). The logarithmic inverse distance is at most
    exp(O(s+1)) (s+1)^O(1) (1+log n) (1+T) C^(s+1) W
with absolute constants depending on bounded I. Indeed choose height parameters O_I(1+log ell) for the prime bases and O_I(1+T+log R) for β, with constant field degree. Factors other than W are n^o(1). This is n^(1−δ+o(1))=o(g), contradiction. The lower bound s=o(log n) follows because even the first s positive integers ≥2 as candidate primes imply log W≥(s/2) log log(s/2) for s sufficiently large.

The p+1 proof sets v=(p+1)^2. The same argument also applies to a positive integer v≡1 mod p, multiplicatively independent of 2, of logarithmic height comparable to log p, with the corresponding support budget.

## Unrestricted limitation and a failed extension

The small prime-support product is needed both for the effective height threshold and the archimedean logarithm bound, and cannot be inferred just from a primitive Wieferich witness. It is tempting to select only ∞,2,p and use at p the binomial Taylor basis (u−1)^i(v−1)^j. This saves exactly the missing v-prime cancellation via v−1 divisible by p, but p now enters the threshold with cost B_R log p. In the required grid log H(X) is only polynomial in R times log p, so B_R log p overwhelms it; that does not remove the auxiliary support hypothesis. A generic congruence square owner can sit far below either structured cap, with unrelated p−1 and p+1. No fixed-shift squarefree-infinitude is established.

## Factor bases need not be prime; depth when both neighboring factors are supported

One can replace the prime-support product W by a product over arbitrary integer generators B_i≥2 in a chosen representation p−1=∏ B_i^(e_i) with nonnegative integral exponents. Require ∏(1+log B_i)≤n^(1−δ) and a nonpower-of-two neighbor. For the subspace threshold include all primes of the B_i, whose summed log norms are ≤∑log B_i≤∏(1+log B_i)−1; for Matveev use the B_i as bases and merge duplicates (and base 2), number of generators o(log n) provided duplicates have been removed and B_i distinct. This permits p−1=(smooth part)·C with an arbitrary composite cofactor C as large as exp(n^(1−δ')/W_smooth), including the rank prime therein; a factorization of C is not needed for the logarithm bound. It also permits large-power moving bases B_i, subject to the product of logs, rather than requiring their prime supports fixed.

For a true p^h|2^n±1 witness, whenever D is a positive integer congruent to 1 mod p^h, independent of 2, with log D asymptotic to a constant times h log p, and with the same generator budget, the proof bounds h log p≪ n log_3 n/log_2 n. Use v=D, replace g by h log p in the omitted-prime gain and the kernel-height bound. For example, take D=(p²−1)² when h=2; its log height is asymptotic to 4 log p. This controls the depth-weighted height when both p−1 and p+1 have a suitable joint generator budget, but does not improve depth from support of p−1 alone. In general v=(p^h−1)² is exactly 1 modulo p^h and fits if its generator support does.


## Rational kernel units: fixed and moving translates

The grid argument also works for \(b^n+c\), without replacing the translate by a Fermat sign. Fix \(b\ge2\), \(0<\rho<1\), and \(\delta>0\). Suppose \(0<|c|\le b^{(1-\rho)n}\), \(p\nmid bc\), and \(p^h\mid b^n+c\). Put \(g=h\log p\). Suppose there is a positive rational \(v>1\) with \(v\equiv1\bmod p^h\), \(\log v\asymp g\), and logarithmic height \(O(g)\), multiplicatively independent of \(u=(b^n/c)^2\). Assume that \(|c|\) and the reduced numerator and denominator of \(v\) are factored into a joint list of integer generators \(D_i\ge2\), with nonnegative integral exponents for each of these three factorizations, and
\[
 \prod_i(1+\log D_i)\le n^{1-\delta}.
\]
Then effectively
\[
 h\log p\ll n\,\frac{\log_3 n}{\log_2 n}.
\]
The constants can depend on \(b,\rho,\delta\) and the fixed comparisons for \(v\). In particular this extends the first-power neighboring-integer result to the actual independent shift \(+3\) with \(v=(p\pm1)^2\); the independence is automatic there, since \(u\) has a prime in its reduced denominator and is greater than 1, whereas \(v\) is an integer. At square depth one may take \(v=(p^2\pm1)^2\) if its prime-side neighbors have suitable factorizations. The budget can include a moving, unfactored \(|c|\) as one generator, when its logarithm fits the budget. Neither of these examples covers generic neighbors.

Here are the changes needed in the proof. Now both \(u,v\) can be rational, but are units outside the primes of the specified generators and of \(b\). We have \(\log u\asymp_\rho n\), \(h_{\mathrm{abs}}(u)=O_b(n)\), and \(g=O_b(n)\); here \(h_{\mathrm{abs}}\) denotes the logarithmic absolute height, not the square-divisor depth \(h\). Use \(I\asymp h_{\mathrm{abs}}(v)/g\), \(J\asymp h_{\mathrm{abs}}(u)/g\) with sufficiently large fixed proportionality constants. The anchor penalty in the grid is at most \(\exp(Ih_{\mathrm{abs}}(u)+Jh_{\mathrm{abs}}(v))\), by summing \(\log^+|\cdot|_w^{-1}\) over the selected places; the bound does not require integrality. At every omitted place the two input units have norm \(1\), so the grid coordinates have norm at most \(1\), and at \(p\) their norms are at most \(\exp(-g)\). The height lower bound follows as before from the coordinate ratio \(u+1\), whose height is at least \(\log u\) even for rational \(u>1\). The upper bound is \(Ih_{\mathrm{abs}}(u)+Jh_{\mathrm{abs}}(v)+O(1)\) by the local triangle inequalities. These are precisely the numerator, denominator and height bounds needed for the same effective Subspace threshold.

The real Newton argument again has bounded degree in the direction of \(u\), because \(\log v\asymp g\) and \(I\) is bounded. In its equality case the nonidentity rational \(u^B/v^A\) lies in the kernel modulo \(p^h\); its reduced numerator and denominator differ by a nonzero multiple of \(p^h\), so its height is at least \(g\), which contradicts the small height of the algebraic approximation. For the nonzero Matveev case, use \(b\), the distinct \(D_i\)'s and the bounded-degree algebraic approximant as bases, allowing signed exponents. The reduced numerator and denominator of \(v\) each have logarithm \(O(g)\), so multiplying their generator exponents by \(A=O(n/g)\) still gives \(O(n)\); the other exponents also have that bound. Repeated generators can be merged. The product of the generator-height parameters satisfies the same budget, and the selected-place sum of log norms is at most \(\log b+\sum_i\log D_i\). The Matveev upper bound for the negative log of the deviation is consequently \(n^{1-\delta+o(1)}\), again contradicting the Newton-face approximation in the range at issue.


## A finite-place Newton face for auxiliary ratios close to one

There is a variant in which \(v\) need not have large **real** logarithm. Keep the hypotheses of the preceding subsection except for the real size of \(v\), and fix the number of generators in its joint budget. Instead assume \(v>0\), \(h_{\mathrm{abs}}(v)=O(g)\), and for some fixed \(0\le\tau<\delta\) suppose a fixed prime \(\ell\ne p\) satisfies
\[
 \big|\log |v|_\ell\big|\gg g/n^\tau .
\]
No lower bound on \(\big|\log |u|_\ell\big|\) is needed.
Then the same \(h\log p\ll n\log_3 n/\log_2 n\) bound holds effectively. For example, one may take
\[
       v=\left(\frac{p^h-1}{p^h+1}\right)^2
\]
when the two neighbors have suitable bounded-generator factorizations, the indicated size condition holds at \(\ell=2\), and the inputs are independent. The archimedean logarithm of the displayed \(v\) is tiny, so the real-face argument is not applicable as written.

Indeed, the Subspace grid and its height threshold are unchanged by choosing the place of the later Newton argument: use absolute heights in the grid, and take the support to include \(\ell\). Write \(F(u,v)=0\) for its small-coefficient rational relation, of bounded degree \(I\) in \(u\) and degree \(J=O(n/g)\) in \(v\), with integer coefficients of log height \(T=n^{o(1)}\). Replace \(v\) by its inverse if needed and clear the corresponding monomial in \(F\), so \(V=\log|v|_\ell>0\). Put \(U=\log|u|_\ell\), of either sign. Two weighted monomials must attain the maximum \(\ell\)-adic size, so their unweighted log sizes differ by at most \(2T\). Thus \(|BU-AV|\ll T\) for signed \(A\) with \(|A|\le J\) and \(1\le B\le I\), after changing signs and reducing if necessary. The difference in the exponent of \(u\) cannot vanish because \(V\gg T\). The difference in the exponent of \(v\) is allowed to vanish; then \(A=0\).

In an algebraic closure of \(\mathbb Q_\ell\), take \(W=u/v^{A/B}\) using any \(B\)-th root. Its log norm is \(O(T)\). Divide \(F\) by \(v\) to the largest rational weight \(j+iA/B\). The top face is a nonzero polynomial \(P(W)\) of degree at most \(I\); all other terms have size at most \(\exp(O_I(T)-V/B)\). There is a root \(\beta\) of \(P\) at \(\ell\)-adic distance at most \(\exp(-c_1 V)\) from \(W\), since the leading coefficient of \(P\) has norm at least \(\exp(-T)\). A constant top face would already contradict this lower bound for its coefficient. The root is nonzero and has bounded absolute degree and logarithmic height \(O_I(T)\). Raising the near equality to power \(B\) gives
\[
       |u^Bv^{-A}\beta^{-B}-1|_\ell\le \exp(-c_2 g).
\]
The equality case is excluded by the same \(p^h\)-kernel height argument as before. For the nonzero case use [Yu's \(p\)-adic logarithmic-form bound](https://www.degruyterbrill.com/document/doi/10.1515/FORUM.2007.009/html), at the fixed place \(\ell\). With fixed number of generators and bounded absolute degree of \(\beta\), its bound for the valuation of this multiplicative deviation is at most a fixed constant times the product of the absolute log-height parameters (each truncated below at a fixed constant) times the log of the exponent bound. The generator budget, \(h_{\mathrm{abs}}(\beta)=O_I(T)\), and the exponent bound \(O(n)\) make this \(n^{1-\delta+o(1)}\), whereas \(V\gg g/n^\tau\) is larger in the range under consideration since \(\tau<\delta\). This contradicts the displayed proximity. The local bound applies to multiplicative deviations of nonzero algebraic numbers; if using a unit-normalized version, raise to the bounded ramification degree of \(\mathbb Q(\beta)\) at \(\ell\) and remove the individual powers of \(\ell\), whose total exponent is zero. This does not change the size estimates; equality after raising is also excluded by the kernel argument.
