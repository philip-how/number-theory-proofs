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
