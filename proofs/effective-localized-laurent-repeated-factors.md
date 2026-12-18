# An effective Laurent obstruction to sparse repeated factors in shifted products

*AI-assisted proof note; no priority claim. Uses the independently checked Effective Subspace Theorem through its finite-format all-ratio consequence. This excludes actual repeated divisors with sparse presentations, not arbitrary square witnesses.*

Let \(S\) be a finite set of rational primes, \(B_S=\sum_{\ell\in S}\log\ell\), and let \(u\in\mathbb Q^\times\) be a rational \(S\)-unit. Let \(F\in\mathbb Q[X]\) be nonconstant, with \(p\)-integral coefficients and at least one \(p\)-unit coefficient. Let \(m\) be its maximum multiplicity at any nonzero complex root (\(m=0\) if there is none), and \(H_F=\max h(f_i)\) its coefficient log height. Suppose
\[
                         H^e Q=F(u)\ne0,\qquad e\ge2,\quad e>m,\qquad v_p(H)>0,\quad p\notin S.
\]
Assume that \(H=A/B\) and \(Q=C/D\), where the four nonzero values \(A,B,C,D\) are signed sums of respectively \(a,b,c,d\ge1\) positive rational \(S\)-units, where the displayed cofactor denominator satisfies \(v_p(D)<(e-m)v_p(H)\). No \(p\)-unit restriction on the displayed divisor denominator \(B\) is needed. The variables \(A,B,C,D\) refer to these displayed sums (not necessarily reduced numerator–denominator pairs).

Write \(F=\sum_{i\in I} f_iX^i\), and use
\[
 M=a^ec+b^ed\,|I|,\qquad J=e+1+\deg F.
\]
There is an absolute effective \(C_*\) such that every such presentation satisfies
\[
 h(u)\le (1+B_S+H_F)(2J+2)^{C_*(M+1)}
                  \exp\!\bigl(\exp(C_*M\log(M+2))\bigr).                 \tag{1}
\]
One may also use the actual number of terms in the expansion and absorb log heights of any grouped combinatorial coefficients in \(H_F\). In particular for fixed presentation formats and fixed \(F,e\), no such repeatedly divisible values can occur along \(u=u_n\) with \(h(u_n)/(1+B_{S_n})\to\infty\), even if \(S_n\) moves. The conclusion is independent of the size of the square witness \(p\). For ordinary signed-sum presentations (no fractions), take \(B=D=1\).

## The effective input and the anchors

We use the [all-ratio effective \(S\)-unit bound](effective-gcd-many-generators.md#a-short-relation-forces-a-small-ratio), whose underlying [Effective Subspace Theorem was independently kernel checked](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html#effectivesubspaceproved). It says that, in a nondegenerate sum of \(m\) rational \(S\)-unit monomials with nonzero rational coefficients of log heights at most \(T\), every monomial ratio has log height at most \(\exp(\exp(O(m\log(m+2))))(1+B_S+T)\). In the rational specialization, the underlying [exact Lean statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) uses the coordinate forms and their sum (list height zero), the exponent \(m\) in dimension \(m-1\), and a height threshold linear in the total log prime support. Decreasing the relation dimension and then merging close pairs gives the all-ratio form used here.

Introduce one formal variable for every positive summand, and one for \(u\) (if \(u<0\), use \(|u|\) and move its sign into the polynomial coefficients). Expand
\[
                              A^e C-F(u)B^e D=0
\]
into at most \(M\) signed monomials, keeping the coefficients \(f_i\) separate. Partition the terms at the given rational solution into minimal nonempty zero-sum blocks. Each block is nondegenerate. In each, store the monomial ratios to its first term, ignoring the coefficients. They have log heights at most
\[
 L_0=\exp(\exp(O(M\log(M+2))))(1+B_S+H_F).
\]
All these ratios are \(S\)-units. Let \(\mathcal A\) be the integer matrix whose rows are the exponent differences defining the stored ratios. Its row Euclidean norms are at most \(2J\); the number \(N\) of variables is at most \(M+3\).

For each \(\ell\in S\), the actual valuation vector is an integer solution of \(\mathcal A x=b_\ell\), with right-hand coordinates the valuations of the stored ratios. Choose one maximal invertible minor, of size \(r\), and denote the absolute determinant by \(\Delta\). Starting from the actual solution, reduce every free coordinate into \([0,\Delta-1]\), then solve the pivot rows by the adjugate formula. The pivot coordinates are integers: the altered free contribution is a multiple of \(\Delta\), and the original pivot coordinates were integral. Other rows still hold by rational consistency. Hadamard and the adjugate give, for the resultant integer anchor \(x_\ell^0\),
\[
 \|x_\ell^0\|_\infty
 \le (2J+2)^{O(N)}\!\left(1+\max_{i\text{ pivot}}|b_{\ell,i}|\right).
\]
Rank zero uses anchor zero. The useful improvement is to sum **actual valuations**, not a common worst-case bound separately over all primes:
\[
 \sum_{\ell\in S}\max_{i\text{ pivot}}|b_{\ell,i}|\log\ell
 \le \sum_{i\text{ pivot}}\ \sum_{\ell\in S}|b_{\ell,i}|\log\ell
 \le 2r L_0 .
\]
Consequently every anchor rational \(S\)-unit has height at most \((2J+2)^{O(M+1)}(B_S+L_0)\). There is no additional multiplicative \(B_S\) loss.

## The Laurent identity and reduction modulo the actual prime

For each prime \(\ell\), express the difference of the true and anchor valuation vectors in a \(\mathbb Z\)-basis of \(\ker_{\mathbb Z}\mathcal A\). Give each basis vector its own independent Laurent variable, separately for each prime. Each original summand becomes its anchor times a Laurent monomial. Evaluating these new variables at the corresponding integer powers of \(\ell\) recovers the original rational solution, and all these specializations are \(p\)-adic units because \(p\notin S\). Within one minimal block the monomial ratios are unchanged: the homogeneous kernel makes all terms scale by the same Laurent monomial. Therefore every block vanishes identically and we get
\[
             \mathcal A_1^e\mathcal C_1
                    =F(u_0\mathbf T^{\mathbf m})\mathcal B_1^e\mathcal D_1.
\tag{2}
\]
Here \(\mathcal A_1,\mathcal B_1,\mathcal C_1,\mathcal D_1\) are the lifted sums (the subscript distinguishes the first from the matrix), and \(u_0\) is the signed anchor for \(u\). If \(\mathbf m=0\), this says that \(u\) itself equals its anchor, so the height bound above gives (1).

Suppose instead \(\mathbf m\ne0\). A unimodular lattice change sends the exponent to \((g,0,\dots,0)\), \(g\ge1\). Every irreducible Laurent factor of \(F(u_0T_1^g)\) over \(\mathbb Q\) has multiplicity at most \(m\): the power map has simple fibers at nonzero roots in characteristic zero, and a possible root at zero yields just a Laurent unit. The element \(F(u_0\mathbf T^{\mathbf m})\) is also not divisible by \(p\) in \(\mathbb Z_{(p)}[\mathbf T^{\pm1}]\): distinct powers are distinct Laurent monomials, and at least one coefficient is a \(p\)-unit. No assertion that the reduction is squarefree in characteristic \(p\) is needed, so one need not require \(p\nmid g\) or a discriminant.

Work in the UFD \(\mathcal R=\mathbb Z_{(p)}[\mathbf T^{\pm1}]\); all coefficients of (2) lie in it and evaluation \(*\) at the chosen specialization takes values in \(\mathbb Z_{(p)}\). For each irreducible \(f\) appearing in a factorization of one of its nonzero terms, write \(w_f=v_p(f^*)\ge0\). All these specializations are nonzero since the respective terms have nonzero values. Laurent units in \(\mathcal R\) specialize to \(p\)-units. Put \(a_f=\nu_f(\mathcal A_1)-\nu_f(\mathcal B_1)\); then
\[
                               v_p(H)=\sum_f a_f w_f.
\]
The preceding characteristic-zero factor bound gives \(\nu_f(F(u_0\mathbf T^{\mathbf m}))\le m\) for every \(f\); for \(f\) associated to \(p\) it is zero, and other irreducibles stay irreducible upon inverting \(p\). For each \(a_f>0\), equation (2) implies
\[
                 \nu_f(\mathcal D_1)\ \ge\ e a_f-m\ \ge\ (e-m)a_f.
\]
Summing with nonnegative weights \(w_f\) gives the necessary denominator burden
\[
                       v_p(D)\ge (e-m)\sum_{a_f>0}a_fw_f
                                  \ge (e-m)v_p(H).
\tag{3}
\]
That contradicts the stated hypothesis, proving (1). In the signed-sum squarefree case, a simpler argument is available: (2) forces \(\mathcal A_1\) to be a Laurent unit over \(\mathbb Q\) and its scalar to be \(p\)-divisible upon evaluation. Reduction then contradicts the nonzero right side. The valuation-sum formulation permits a \(p\)-divisible divisor denominator, and gives (3) quantitatively for any fixed root multiplicity below the repeated-factor depth.

## Growing formats and examples

For fixed \(e,F\), (1) implies
\[
 M\log(M+2)\gg_{e,F}
           \log_2\!\left(\frac{h(u)}{1+B_S+H_F}\right)
\]
when the ratio tends to infinity; the logarithms can be truncated at a fixed lower bound. For \(u=n!\), \(F=X+c_0\) and \(p\nmid c_0\), any actual \(p^e\mid n!+c_0\) has \(p>n\). Take \(S\) to contain all primes at most \(n\) and the support of the fixed shift, possibly also moving extras with total log mass \(o(n\log n)\), while excluding \(p\). Then \(h(u)\asymp n\log n\), so a fixed pair of sparse formats cannot occur once \(n\) is large, regardless of the square factor's height. With only the baseline support and fixed extras, if \(p\) and its cofactor are respectively sums of \(a,c\) signed \(n\)-smooth rational units, then
\[
                          a^e c\gg_{e,c_0}\frac{\log_3 n}{\log_4 n}.
\]
For fixed \(S\) and \(u=a_0^n\), the corresponding growing bound has \(\log_2 n/\log_3 n\) on the right. This strengthens a prior height cap on jointly sparse factors: reduction in the localized Laurent ring forces the original unit to have small height rather than merely bounding its divisor's height. It imposes no bound on the complexity of arbitrary \(p\) or \(Q\), so it does not settle fixed-shift squarefree infinitude.


## Multivariable extension

Let \(u_1,\dots,u_k\) be nonzero rational \(S\)-units and let \(F\in\mathbb Q[X_1,\dots,X_k]\) have \(p\)-integral coefficients and be primitive at \(p\). Measure maximum multiplicity \(m\) among its nonunit irreducible factors in the characteristic-zero Laurent ring; powers of the coordinates themselves are Laurent units. With \(e>m\), the identical sparse identity \(H^eQ=F(\mathbf u)\ne0\) and \(v_p(D)<(e-m)v_p(H)\) force a nonzero integer vector \(\mathbf a\) with
\[
 \max_i|a_i|\le (2J+2)^{O((M+k)k)}(k+1)^{O(k)},\qquad
 h\!\left(\prod_{i=1}^k u_i^{a_i}\right)
 \le (2J+2)^{O((M+k)(k+1))}(k+1)^{O(k)}
        \exp(\exp(O(M\log(M+2))))(1+B_S+H_F),                    \tag{4}
\]
where \(J=e+1+\deg F\) uses total degree and \(M=a^ec+b^ed\,|\operatorname{supp}F|\) as before. If all \(u_i\) are prescribed powers of distinct fixed rational primes, any nonzero product in (4) has height at least the smallest of the individual nonzero prime-power log heights. Thus for fixed sparse formats this excludes actual repeated factors in \(F(2^n,3^j)\) once \(\min(n,j)\) is large, with \(p\) outside the fixed presentation support. As always, no claim about arbitrary cofactors or repeated factors is made.

Here are the two additional arguments. Keep one input variable for each \(u_i\), so the dimension \(N\) is at most \(M+k+2\). For the maximal pivot minor used above, for each free coordinate choose the integral kernel vector whose free block is \(\Delta\) times that coordinate basis vector. Each pivot block is obtained by the adjugate and has entries bounded by \((2J+2)^{O(N)}\). These vectors span the kernel over \(\mathbb Q\) (they need not be an integral basis). Project them to the \(k\) input coordinates. If their span has rank \(s<k\), select \(s\) independent rows and columns in the projected matrix and add one more row; determinant elimination gives a nonzero vector \(\mathbf a\) annihilating every column, with coefficients bounded by minors of size \(s\). Hadamard bounds them by the first right-hand side in (4). Rank zero just takes a coordinate vector. These relations annihilate every kernel direction, including the independent Laurent variables assigned to different primes. Accordingly \(\prod_i u_i^{a_i}\) specializes to its **anchor** product, whose height is at most \(\sum_i |a_i| h(u_i^0)\), proving (4).

If the projected kernel has rank \(k\), then the exponent vectors of the \(k\) lifted input monomials are linearly independent. There are no distinct-term collisions in \(F\) after monomial substitution, so \(p\)-primitivity is preserved. Over \(\mathbb Q\), Smith normal form changes source and target Laurent variables by unimodular monomial maps and reduces the substitution to \(X_i\mapsto c_iT_i^{d_i}\) (\(d_i\ge1\), \(c_i\ne0\)); any extra Laurent variables do not affect factorization. To check that this substitution preserves multiplicities, the extension of the first \(k\) Laurent coordinates is finite integral. A height-one prime generated by an irreducible factor of a pullback contracts to a height-one prime (the quotients are finite integral domains of equal dimension, and both Laurent polynomial rings have \(k\) variables). Thus distinct irreducible factors downstairs cannot share a factor upstairs. If the pullback of an irreducible Laurent factor \(G\) had a repeated irreducible factor upstairs, that factor would also divide all of its logarithmic derivatives. Pick a coordinate in which a polynomial representative of \(G\), stripped of coordinate factors, has positive degree. The characteristic-zero lower-degree derivative is not divisible by \(G\), nor is its product with that coordinate. But the upstairs logarithmic derivative is the pullback of this downstairs logarithmic derivative times \(d_i\); contraction would imply \(G\) divides it, a contradiction. This proves preservation of every relevant maximum multiplicity, and the localized valuation-sum argument (3) gives the same contradictory denominator burden.

A factorial example with fixed format uses \(u_i=\lfloor\alpha_i X\rfloor!\) for fixed positive algebraic \(\alpha_i\) linearly independent over \(\mathbb Q\), with \(S\) all primes up to \(\max_i\lfloor\alpha_i X\rfloor\) and any fixed extras. For the finitely many nonzero bounded coefficient vectors in (4), \(\left|\sum a_i\alpha_i\right|\) has a positive effective minimum. Stirling gives
\[
 \log\left|\prod_i u_i^{a_i}\right|
     = X\log X\sum_i a_i\alpha_i+O_{\boldsymbol\alpha,\mathbf a}(X),
\]
so each such product has height \(\gg X\log X\). The right-hand side of (4) is only \(O(X)\) at fixed format; hence no such sparse repeated-factor presentation for any fixed \(F\) in these incommensurate factorial rows. For other moving inputs, (4) is the precise condition: genuine multiplicative independence alone is not enough without a height gap for the bounded product relations.

### Optional presentation and local multiplicity refinements

A straight-line circuit on rational \(S\)-unit inputs with \(s\) arithmetic gates expands into products of at most \(2^{2^s-1}\) S-unit summands per numerator or denominator (each gate takes at most \(2T^2\) new summands if both inputs have at most \(T\)). If all divisions in the cofactor subcircuit are by values that are \(p\)-adic units, the constructed cofactor denominator remains a \(p\)-unit; no such restriction is needed in the divisor subcircuit, provided all denominators are nonzero. At exact fixed repeated depth, this implies joint circuit length at least \((\log_5 n)/\log2+O(1)\) for the above single factorial row, and \((\log_4 n)/\log2+O(1)\) for the fixed-support dyadic row. For expression trees without reuse the term bound is \(2^s\), giving respectively \(\gg\log_4 n\) and \(\gg\log_3 n\).

In (3) one may use the maximum multiplicity only among irreducible factors \(F_i\) whose \(p\)-primitive \(p\)-integral representatives themselves give \(F_i(\mathbf u)\equiv0\bmod p\). Indeed a pullback irreducible \(f\ne p\) with \(w_f>0\) lies in at most one pullback \(F_i\), and its specialization forces \(F_i(\mathbf u)\) to vanish; constants and coordinate units contribute nothing. This improves over the global maximum whenever unrelated factors carry higher multiplicities.

### Binomial and simultaneous denominator variants

For \(F(U,V)=f_1U+f_2V\), with both coefficients nonzero, the full-rank requirement can be replaced by noncoincidence of the two input exponent vectors. If they coincide, the ratio \(U/V\) is its anchor ratio and has the smaller one-variable height bound in (1), up to an absolute format factor. Otherwise the substituted form is a Laurent monomial times a binomial in a nonzero monomial direction. It is squarefree over characteristic zero, because the one-variable power map has simple nonzero fibers, and is primitive at \(p\) when at least one coefficient is a \(p\)-unit. The same denominator argument then applies. This can be used without any independent height requirement on the two input units separately. For example, for \(U=n!\), \(V=m!\), \(m>n\asymp X\), the decisive height is \(\log(m!/n!)\); it dominates the \(O(X)\) usual factorial support when \((m-n)\log X/X\to\infty\).

The same Laurent identity serves all primes outside \(S\). In the rank-full case (or the corresponding nonconstant input case for one variable), the fixed displayed denominator \(D\) must satisfy
\[
 \sum_{\substack{p\notin S,\,v_p(H)>0\\F\ \mathrm{primitive\ and\ integral\ at}\ p,\ m_p<e}}
                (e-m_p)v_p(H)\log p\ \le\ h(D),
\]
where \(m_p\) is the active local multiplicity described above. This follows by adding (3) over primes and using the height bound for the positive valuations of \(D\). If \(v_p(Q)=0\) then the displayed cofactor numerator has the same forced valuation as its denominator at \(p\).
