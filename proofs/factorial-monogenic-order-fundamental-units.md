# Fundamental units in a growing-degree monogenic order of split-product type

*AI-assisted proof note, 22 December 2026. The theorem concerns the monogenic order, not the maximal order. It identifies a limitation of additional-unit arguments for actual factorial square owners; no singleton exclusion is asserted.*

Fix \(\varepsilon>0\). Let \(a_1<\cdots<a_n\) be distinct integers of diameter at most \(n^{2-\varepsilon}\), and let
\[
             f(X)=\prod_{i=1}^n(X-a_i)+s,\qquad s\in\{1,-1\}.
\]
For all sufficiently large \(n\) (uniformly in the labels), \(f\) is irreducible and totally real, and for any root \(\alpha\)
\[
 \boxed{\ \mathbb Z[\alpha]^\times
              =\langle -1,\alpha-a_1,\ldots,\alpha-a_n\rangle .\ }       \tag{1}
\]
Modulo torsion, the only relation is the product \(\prod_i(\alpha-a_i)=-s\). In particular any \(n-1\) of the displayed linear units are a full fundamental system for this **order**. The full-rank result alone would not suffice to establish (1).

## 1. Root location and independence of the explicit units

Put \(D_j=\prod_{i\ne j}|a_j-a_i|\) and \(D_*=\min_j D_j\). Distinct integer labels give \(D_j\ge(j-1)!(n-j)!\), so \(\log D_*\ge n\log n-O(n)\). At \(a_j\pm1/4\) the product has opposite signs and magnitudes at least \((1/4)(3/4)^{n-1}D_j>1\) for large \(n\). The \(n\) roots are distinct and real, \(\alpha_j=a_j+\delta_j\), and
\[
 \eta=\max_j|\delta_j|\le(4/3)^{n-1}/D_*=\exp(-n\log n+O(n)).
\]
Since \(\sum_{i\ne j}|a_i-a_j|^{-1}=O(\log n)\), all other factor distances at the root differ from their products at \(a_j\) by relative factor \(1+o(1)\). The defining equation therefore sharpens the location to \(|\delta_j|\le2/D_j\), and likewise \(|f'(\alpha_j)|\ge D_j/2\).

For irreducibility, suppose \(f=AB\) with monic positive-degree integer factors. At each label \(A(a_i),B(a_i)\) equal \(\pm1\). Thus \(A^2-1\) and \(B^2-1\) each have \(n\) roots, forcing both degrees at least \(n/2\), hence equality. If \(s=+1\) then \(A=B\) at every label, so identically, contradicting simple roots. If \(s=-1\) then \(A+B=0\) at every label, so identically, contradicting monicity. This proves irreducibility.

The \(u_i=\alpha-a_i\) are order units by their product \(-s\). The log-embedding matrix has row and column sums zero. Its negative differs from the weighted complete-graph Laplacian of edge weights \(\log|a_i-a_j|\) by operator norm \(O(\eta\log n)\): off-diagonal deviations are \(O(\eta/|a_i-a_j|)\) and diagonal ones follow from the zero sums. Apart from distance-one edges every weight is at least \(\log 2\). The omitted distance-one graph has maximum degree two, hence its quadratic form is at most \(4\|x\|^2\); the full complete-graph form on \(\mathbf1^\perp\) is \(n\|x\|^2\). Thus the model eigenvalues on that hyperplane are at least \((n-4)\log2\). The negligible perturbation establishes full log rank there, with only the constant-line relation. See also the [earlier explicit-unit regulator note](factorial-explicit-unit-regulator.md).

## 2. Height reduction by common fractional rotation

Let \(\beta\) be any order unit. Its log vector lies in \(\mathbf1^\perp\), so write
\[
             \log|\beta(\alpha_j)|=\sum_i b_i\log|\alpha_j-a_i|
\]
for real \(b_i\). Adding the same real \(t\) to every \(b_i\) leaves the equation unchanged. If \(t\) is uniform in \([0,1]\), the fractional parts \(\{b_i+t\}\) each have mean \(1/2\). Choose a common \(t\) for which their sum is at most \(n/2\). Multiplying \(\beta\) by the appropriate integral powers of the \(u_i\), we may therefore assume its log coordinates have coefficients \(t_i\in[0,1)\) summing to at most \(n/2\).

The resulting order unit has a unique representing polynomial \(B\in\mathbb Z[X]\) of degree less than \(n\). Set \(H=\operatorname{diam}\{a_i\}+2\). The reduced height bound gives, at all real embeddings,
\[
                           |B(\alpha_j)|\le H^{n/2}.                \tag{2}
\]
No assumption about the individual signs of the embeddings is made.

## 3. Local interpolation and removing known unit factors

Fix \(j\) and the complex circle \(|z-a_j|=1/2\). We have
\[
 \prod_{r\ne j}|z-\alpha_r|
 \le D_j\exp\!\left((1/2+\eta)\sum_{r\ne j}|a_j-a_r|^{-1}\right)
 \ll n^2D_j .
\]
If the omitted index is \(i\ne j\) instead, the extra \(r=j\) factor has modulus at most one, and the removed \(r=i\) factor has modulus at least \(1/3\), so the same bound holds with a fixed constant. Lagrange interpolation using (2) and \(|f'(\alpha_i)|\ge D_i/2\) yields uniformly on this circle
\[
                      |B(z)|\ll n^3H^{n/2}D_j/D_* .
\]
Factor all the integer-label roots out of \(B\):
\[
                    B(X)=g(X)\prod_i(X-a_i)^{e_i},\qquad e_i\ge0 .
\]
Then \(g\in\mathbb Z[X]\) has degree less than \(n\), \(g(a_i)\ne0\), and \(g(\alpha)\) remains an order unit because all the removed factors were units. The sum of the \(e_i\) is less than \(n\). On our circle every \(|z-a_i|\ge1/2\), so
\[
                      |g(z)|\ll 2^n n^3 H^{n/2}D_j/D_* .
\]
This bound holds inside the circle as well by the maximum modulus principle. Cauchy's derivative estimate on a fixed-radius circle about any point between \(a_j\) and \(\alpha_j\) multiplies the bound by only an absolute constant. Multiplying by the root displacement at most \(2/D_j\) cancels the local \(D_j\):
\[
 |g(\alpha_j)-g(a_j)|\ll 2^n n^3H^{n/2}/D_*=:E_n .
\]
Under the diameter assumption, \(\log E_n\le-(\varepsilon/2)n\log n+O(n)\), so \(nE_n\to0\). More generally, the argument applies whenever \(2^n n^4H^{n/2}/D_*\to0\).

## 4. Exact integer norm comparison

All \(|g(a_j)|\ge1\) since these are nonzero integers. Thus \(g(\alpha_j)=g(a_j)(1+O(E_n))\). Taking absolute products and using the unit norm gives
\[
                         1=\left|\prod_jg(a_j)\right|(1+O(nE_n)).
\]
The positive integer on the right, before its error factor, must be one for all large \(n\), so every \(g(a_j)=\pm1\). For labels at distance at least three, their values agree since their difference is divisible by the label difference and belongs to \(\{-2,0,2\}\). The graph with these edges is connected for \(n\ge6\): the extreme labels are joined, and every label has distance at least three from one extreme. All \(g(a_j)\) are therefore equal. Degree less than \(n\) gives \(g\equiv1\) or \(-1\). Retracing the removed units and the initial integral log rotation proves (1).

## 5. Actual factorial owner evaluation and regulator scope

With \(a_i=i\) and \(s=(-1)^n c,\ c=\pm1\), we have \(f(0)=(-1)^n(n!+c)\). For an exterior prime \(p>n\), the assignments \(\alpha-i\mapsto-i\bmod p^e\) respect the complete multiplicative relations of the order-unit group precisely when
\[
                              p^e\mid n!+c.
\]
Thus discovering additional units *in this order* cannot strengthen this multiplicative owner test, because there are no others beyond the explicit linear-unit subgroup. Additional units in the maximal order are not ruled out. The result also upgrades the already proved all-orders asymptotics and bounded-error integral formula in the [explicit subgroup regulator note](factorial-explicit-unit-regulator.md) to the precise regulator of \(\mathbb Z[\alpha]\) for \(c=\pm1\). It is not a maximal-order regulator claim.

Related classical work includes Bernstein–Hasse, *Einheitenberechnung mittels des Jacobi-Perronschen Algorithmus*, J. reine angew. Math. 218 (1965), 51–69; Halter-Koch, *Unabhängige Einheitensysteme für eine allgemeine Klasse algebraischer Zahlkörper*, Abh. Math. Sem. Univ. Hamburg 43 (1975), 85–91; and Stender, [*Einheiten für eine allgemeine Klasse total reeller algebraischer Zahlkörper*](https://www.degruyterbrill.com/document/doi/10.1515/crll.1972.257.151/html), J. reine angew. Math. 257 (1972), 151–178. Bernstein's [historical survey](https://doi.org/10.4153/CJM-1979-059-6), p. 577, records related independent-unit results for split-product families under separation conditions. We use none of these as an unverified full-order generation theorem; the elementary uniform interpolation argument is given above. No priority claim is made. The proof was independently AI-audited, and both fixed-shift Erdős #1102 questions remain unresolved.


## 6. Small rough norms and genuine simple-root owner ideals

For consecutive labels \(a_j=j\), write \(F=n!\), \(c=\pm1\), \(s=(-1)^nc\). For any fixed \(\delta>0\), every nonzero \(\beta\in\mathbb Z[\alpha]\) with absolute field norm \(m\) coprime to \(F\) and \(m\le F^{1/2-\delta}\) is a unit for sufficiently large \(n\).

Indeed, subtract \((\log m)/n\) from the log vector and perform the same common fractional reduction as in Section 2. The adjusted element then satisfies \(|B(\alpha_j)|\le m^{1/n}(n+1)^{n/2}\). On \(|z|=2n\), Lagrange interpolation with numerator bounded by \((3n+1)^{n-1}\) and denominator at least \(D_*/2\) gives
\[
                   \sup |B(z)|\le m^{1/n}n^{n/2}\exp(O(n)).
\]
Cauchy's coefficient estimate and integrality imply
\(\deg B\le n/2+O(n/\log n)+\log m/(n\log(2n))=(1/2+o(1))n\).
Remove all integer-label root factors as before to obtain \(g\in\mathbb Z[X]\) with nonzero values at the labels, the same absolute norm \(m\), and degree at most \(\deg B\). The previous local interpolation argument now gives
\[
          |g(\alpha_j)-g(j)|\le m^{1/n}\exp(-\tfrac12 n\log n+O(n))=:E.
\]
Since \(m n E=o(1)\), comparing the absolute norms and rounding the integer product proves \(|\prod_jg(j)|=m\) exactly. Every label with \(|g(j)|>1\) consumes at least one prime factor occurrence greater than \(n\), by \(\gcd(m,F)=1\). There are at most \(\log m/\log n\le(1/2-\delta+o(1))n\) such labels. More than \(\deg g\) labels have values \(\pm1\), all of the same sign by the distance-three connectivity argument (which works on any six or more distinct integer labels). Hence \(g\equiv\pm1\) and \(m=1\).

Now suppose \(p>n\) is any exterior prime with \(f(0)=0\bmod p\) and \(f'(0)\ne0\bmod p\). The prime ideal \(\mathfrak p=(p,\alpha)\) of the order is invertible: Hensel factorization supplies a unique linear factor over \(\mathbb Z_p\) reducing to \(X\), coprime to the other factor. The corresponding direct \(\mathbb Z_p\) quotient is locally maximal, and the ideal is generated by \(p\) there and is the unit ideal in all other local factors; at primes not above \(p\) it is also the unit ideal. Its \(k\)-th power has index \(p^k\). If this power is principal, its generator belongs to the order and has absolute norm \(p^k\) by the determinant of multiplication. The rough-norm theorem proves
\[
                    \operatorname{ord}_{\mathrm{Pic}(\mathbb Z[\alpha])}
                     [\mathfrak p]\ge(1/2-o(1))\log F/\log p
\]
uniformly over such primes. Here \(\mathrm{Pic}\) is the group of invertible ideal classes of the **degree-\(n\) order**.

For an actual exact owner of depth \(e=v_p(F+c)\ge2\), the same linear Hensel factor shows that \(\alpha\) has valuation exactly \(e\) there (the other factor at zero is a unit). Thus \((\alpha)=\mathfrak p^e\mathfrak b\) with integral invertible \(\mathfrak b=(\alpha)\mathfrak p^{-e}\) of norm \(|F+c|/p^e\), and \([\mathfrak b]=[\mathfrak p]^{-e}\). Its class order is at least the order of \([\mathfrak p]\) divided by \(e\). The [named checked rational abc bound](factorial-radical-deficit-checked-abc.md) implies \(e\log p=o(\log F)\) uniformly for actual repeated exterior primes; consequently this cofactor class order tends to infinity for simple-root owners. That last assertion uses the external abc input. The following all-height nonprincipality result does not.

## 7. Exact lifting of small polynomial factorizations and irreducibility of the actual owner element

For consecutive labels, let \(H\in\mathbb Z[X]\) be a nonzero polynomial of degree less than \(n\) with
\[
                  \log\bigl(\|H\|_1(2n)^{\deg H}\bigr)=o(n\log n).
\]
Every factorization \(\beta\gamma=H(\alpha)\ne0\) in the order lifts, after multiplying the factors by reciprocal explicit units, to an exact polynomial factorization \(B(X)C(X)=H(X)\) in \(\mathbb Z[X]\). In particular if \(H\) is an irreducible integer polynomial (including a constant rational prime) and \(H(\alpha)\) is a nonunit, it is irreducible as an element of the order.

To prove this, put \(m=|\operatorname{Norm}\beta|\le|\operatorname{Norm}H(\alpha)|\). The hypothesis and integral norms yield \(0\le(\log m)/n=o(n\log n)\). Subtract this average and reduce \(\beta\)'s logarithms by the explicit units, multiplying \(\gamma\) by the reciprocal factors. Choose the common fractional rotation so that at least \(n/2\) of the fractional coefficients \(t_i\in[0,1)\) lie in \([1/4,3/4]\): their expected count is \(n/2\). Put
\[
 d_i=t_i-\overline t,\quad a=\min_i d_i,\quad b=\max_i d_i,\qquad
                             b-a<1.
\]
Off-diagonal log embedding entries are \(\log n+\log(|i-j|/n)+O(\eta)\) with total absolute row error \(O(n)\), and diagonal entries follow from the zero sums. Hence, uniformly at every embedding,
\[
 \log|\beta_j|=-d_j n\log n+o(n\log n),
 \qquad \log|\gamma_j|\le d_j n\log n+o(n\log n).
\]
The second bound needs only the upper bound for \(H(\alpha_j)\); thus even integer-label zeros of \(H\) cause no problem.

Let \(B,C\) be the integral degree-\(<n\) polynomial representatives after the unit twist. Global interpolation on \(|z|=2n\) as in Section 6, then Cauchy and integrality, give
\[
             \deg B\le-an+o(n),\qquad \deg C\le bn+o(n).
\]
Since \(b-a<1\), the polynomial \((BC-H)/f\), integral by monicity and vanishing at \(\alpha\), has degree \(o(n)\) if it is nonzero. Local interpolation at radius \(1/2\) as before gives
\[
 \begin{split}
 |B(j)-\beta_j|&\le\exp(-(1+a)n\log n+o(n\log n)),\\
 |C(j)-\gamma_j|&\le\exp(-(1-b)n\log n+o(n\log n)).
 \end{split}
\]
The polynomial size hypothesis also gives \(|H(\alpha_j)-H(j)|\le\exp(-n\log n+o(n\log n))\).
For each of the at least \(n/2\) central labels the two single-error terms in \(B(j)C(j)-\beta_j\gamma_j\) have decaying coefficients \(1-b+d_j\ge t_j\ge1/4\) and \(1+a-d_j\ge1-t_j\ge1/4\) in the respective exponential bounds. The product of errors decays because \(2+a-b>1\). Thus \(B(j)C(j)-H(j)\) is an integer tending uniformly to zero there, so zero exactly. Since \(f(j)=s\ne0\), the polynomial quotient has at least \(n/2\) roots, forcing it to be zero. This proves \(BC=H\). No maximal-order claim is made.

Taking \(H=X\) proves **\(\alpha\) is irreducible in the order** for both unit signs and all large \(n\), unconditionally, even when its integer norm is composite. No proper nontrivial principal integral ideal can divide \((\alpha)\), since that would factor \(\alpha\) into two nonunits. In particular at any actual simple-root exterior square owner, if \(|F+c|/p^e>1\), both \(\mathfrak p^e\) and the residual ideal \(\mathfrak b\) of Section 6 are nonprincipal, without a height restriction or abc. The Picard order of \([\mathfrak p]\) does not divide \(e\). The pure-power norm case is expressly excluded from this proper-factor assertion.

This extends also to distinct integer labels of width \(n^{1+o(1)}\), after integral translation into \([1,H_0]\) with \(H_0=n^{1+o(1)}\): each off-diagonal log row differs from its constant-log-\(n\) model by total absolute \(o(n\log n)\), the global interpolation radius is \(2H_0\), and the size budget becomes \(\log(\|H\|_1(2H_0)^{\deg H})=o(n\log n)\). The wider diameter range in (1) is not asserted for this factorization-lifting statement.

The two extensions in Sections 6–7 were independently AI-checked. They reveal nonprincipal ideal factors, rather than eliminating the possible repeated rational prime, so neither proves fixed-shift squarefree infinitude.


## 8. A signed class-relation bound at full factorial scale

Let \(\mathfrak p_i=(p_i,\alpha)\) be distinct exterior simple-root prime ideals as in Section 6, with distinct rational primes. For any nonzero integral vector \(a_i\) giving a principal fractional ideal \(\prod_i\mathfrak p_i^{a_i}=\beta\mathbb Z[\alpha]\), put
\[
              D_+=\prod_{a_i>0}p_i^{a_i},\qquad
              D_-=\prod_{a_i<0}p_i^{-a_i}.
\]
If the positive part is nonempty, then
\[
        (n-1)\log D_+ +\log D_-
                    \ge (1/2-o(1))n\log(n!);                       \tag{3}
\]
if the negative part is nonempty, the symmetric inequality holds. In particular every **mixed-sign** weighted relation has \(\log D_++\log D_-\ge(1-o(1))\log(n!)\), and every one-sided relation has at least half that logarithmic weight. For bounded-total-scale mixed relations each part separately has weight at least \((1/2-o(1))\log(n!)\).

Define \(\gamma=D_-\beta\) and \(\delta=D_+/\beta\). They are integral order elements: their fractional ideals are products of integral powers of \(\mathfrak p_i\) and complementary integral ideals \((p_i)\mathfrak p_i^{-1}\), using invertibility. Their absolute norms are \(D_+D_-^{n-1}\) and \(D_-D_+^{n-1}\), respectively. If \(a_i>0\), the latter ideal at \(p_i\) is exactly \(((p_i)\mathfrak p_i^{-1})^{a_i}\). In the Hensel direct product decomposition of the order modulo \(p_i\),
\[
        \mathbb F_{p_i}\times\mathbb F_{p_i}[X]/G_i(X),
        \qquad G_i=f(X)/X\bmod p_i,\quad \deg G_i=n-1,
\]
this element is nonzero in the first factor and zero in the second. This property survives multiplication by every order unit. Consequently **every reduced integral polynomial representative of any unit twist of \(\delta\) has degree at least \(n-1\)**: its reduction is a nonzero multiple of \(G_i\). This only uses the simple linear factor; no maximality of the other local factors is needed. For negative \(a_i\), the same conclusion holds for \(\gamma\).

For a general nonzero order element of absolute norm \(m\), perform the common fractional unit reduction with sum at most \(n/2\), as in Section 6. This always produces a polynomial representative of degree at most
\[
                  n/2+O(n/\log n)+\frac{\log m}{n\log(2n)},
\]
with no height bound on \(m\). If all reduced unit twists necessarily have degree \(n-1\), it follows that \(\log m\ge (1/2-o(1))n\log(n!)\). Apply this to \(\delta\) for a positive sign and to \(\gamma\) for a negative sign. Their exact norm identities give (3) and its symmetric form. Adding the two inequalities proves the full-scale mixed-sign bound. All error terms are independent of the primes, their heights and their coefficients, because the log-vector normalization subtracts the exact average \((\log m)/n\).

Thus a collection of actual exterior square owners in a single row, when the indicated roots are simple, has a genuinely large weighted relation threshold among its prime-ideal classes. For instance their entire small-coefficient product box embeds in the order's class group whenever its maximum difference weight is below the one-sided bound. The statement is elementary and unconditional, and again is only about the canonical monogenic order and not an exclusion of isolated squares.
