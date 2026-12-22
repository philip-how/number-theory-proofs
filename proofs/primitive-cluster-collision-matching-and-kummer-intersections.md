# Collision matching and quadratic intersections in prime-rank cofactor clusters

AI-assisted proof note, 22 December 2026. **Conditional cofactor theorem.** This extends [the branch-ramification note](shifted-power-cofactor-branch-ramification-and-prime-clusters.md), which uses fixed-field abc for the private exact-once prime budget and bounded-degree Vojta for thin-set escape. It does not establish squarefreeness of infinitely many fixed-shift values.

## 1. Setting and contact classes

Fix a regular finite Galois extension of \(K_0(t)\) with group \(G\), where \(K_0\) is a number field. Let \(B\) be its finite geometric branch set, of cardinality \(b\), and \(e_\alpha\) its inertia orders. Work over a fixed finite extension \(K\) of \(K_0\) splitting \(B\), enlarged below. Consider distinct odd prime ranks \(r_i\in[X,X+H]\) and actual prime-square divisors \(p_i^2\mid 2^{r_i}+1\), with cofactors \(Q_i=(2^{r_i}+1)/p_i^2\).

For sufficiently large \(X\), the \(p_i\) are distinct, have order \(2r_i\) for base 2, and satisfy \(p_i\ge2r_i+1\). Indeed the only other possible odd order case is order 2, i.e. \(p_i=3\), with valuation one by LTE for \(r_i>3\). The cited conditional prime-budget lemma gives \(\log p_i=O(X/\log\log X)\) in the windows used below. It also shows that the algebraic integers after fixed denominator clearance
\[
 Z_{i,\alpha}=2^{r_i}+1-\alpha p_i^2
\]
have exact-valuation-one prime support of logarithmic norm weight \((1-o(1))r_i\log2\), with weights normalized by \([K:\mathbf Q]\). We use the same normalization throughout. Full specialization groups \(G\) over the fixed enlarged field \(K\) follow from the same note's bounded-degree thin-set escape. This applies to a fixed cover, not a cover whose coefficients or degree grow with \(X\).

Associate the label \(u_{i,\alpha}=(1-\alpha p_i^2)/2^{r_i}\) to each incidence. Equal labels define contact classes. For rows \(i<j\), sorted by rank, put \(h=r_j-r_i\). Any overlap of prime supports divides the fixed-denominator clearance of
\[
 1-\beta p_j^2-2^h(1-\alpha p_i^2).
\]
If nonzero, its normalized prime-support weight is \(O_B(1+H+\log p_i+\log p_j)\) by the height inequality. In a class the numerators \(Z_{i,\alpha}\) differ by powers of 2; at good primes their valuations coincide exactly. After removing all owner primes, the fixed bad primes and supports of all nonzero markers relative to a given class representative, its private exact-once prime mass is still \((1-o(1))r_i\log2\), provided \(H=O(\log X)\), \(m=o(\log\log X)\), where \(m\) is the number of rows. There are at most \(mb\) markers to remove for that representative. Private means no other class is contacted.

For equal labels at the same branch \(\alpha\), writing \(T=2^{h/2}\), we have \(\alpha(T^2p_i^2-p_j^2)=T^2-1\). This is impossible for \(\alpha=0\) or irrational \(\alpha\), and for rational nonzero \(\alpha\) it forces
\[
 |Tp_i-p_j|(Tp_i+p_j)=|T^2-1|/|\alpha|.
\]
The first factor is a nonzero integer, so \(p_i<T/|\alpha|\). Thus no same-branch collision is possible for \(H\le2\log_2 X-C_B\), taking \(C_B\) sufficiently large. Within one row branch labels are distinct. Each class consequently has at most \(b\) members. Any two distinct rows have at most one collided pair of labels for sufficiently large \(X\): two different equalities would yield two linear equations in \(T^2p_i^2,p_j^2\), both with nonzero right-hand side \(T^2-1\). Proportional coefficient rows would have to be identical; otherwise division of the first unknown by \(T^2\) gives \(p_i^2=(1-T^{-2})\) times a fixed constant from a finite menu, hence bounded.

The collision graph on rows has maximum degree at most \(b(b-1)\), since each row meets \(b\) classes and each class has at most \(b-1\) other members. An independent subset thus has size at least \(m/(1+b(b-1))\). All finite branch inertia normally generate \(G\): otherwise a nontrivial geometric quotient would be branched only at infinity, impossible by Riemann–Hurwitz. Private inertia on the independent subset supplies each full coordinate \(G\) inside the subdirect product, by conjugating the single-coordinate inertia by elements projecting onto \(G\). Hence those fields are jointly linearly disjoint. If \(G\) is nonabelian simple, all rows are jointly linearly disjoint. Indeed each pair has at most one collision, leaving a private branch for that pair if \(b\ge2\); for \(b=1\) there is no collision. Private inertia precludes a common simple quotient for that pair. Pairwise disjoint simple extensions are jointly disjoint, inductively because any surjection from a direct product of copies of a nonabelian simple group onto that group factors through one coordinate (the coordinate images are commuting normal subgroups).

## 2. Bounded-diameter collision matching (unconditional)

For a sharper result take a fixed diameter \(H\). The collision statement itself works more generally for fixed integers \(A>1,c\ne0\), rows \(n_i\) of distinct exponents in an interval of length \(H\), and distinct prime owners \(p_i\) with \(\min_i p_i\to\infty\), defining labels \(u_{i,\alpha}=(c-\alpha p_i^2)/A^{n_i}\).

An equality between rows \(i<j\) gives
\[
 A^h\alpha p_i^2-\beta p_j^2=c(A^h-1), \qquad h=n_j-n_i>0.
\]
For any fixed menu of branches and gaps, collisions with unbounded owners require both branches rational, nonzero and of the same sign. A zero branch gives an immediate bound on the other owner (or impossibility); one rational and one irrational is impossible. If both are irrational, either \(1,\alpha,\beta\) are independent over \(\mathbf Q\), impossible, or \(\beta=a\alpha+b\) for rational \(a,b\). Comparing rational parts gives \(-bp_j^2=c(A^h-1)\), bounding \(p_j\) if \(b\ne0\), impossible otherwise. Opposite signs bound both owners. Two collisions between the same pair of rows are impossible by the linear-equation argument above with fixed \(A^h\) and fixed right-hand side.

Suppose one row collides with two others. Rearranging the marker equations gives
\[
 y^2=a x^2+b,\qquad z^2=d x^2+e
\]
for distinct primes \(x,y,z\), fixed positive rationals \(a,d\) and fixed nonzero rationals \(b,e\). If \(b/a=e/d\), then \(y^2/z^2=a/d\) is fixed, impossible for distinct unbounded primes. Otherwise \((a x^2+b)(d x^2+e)\) has four distinct roots over \(\mathbf C\). The smooth projective model of its square-root curve has genus one, by the double-cover Riemann–Hurwitz formula. After multiplying both quadratics by a fixed common denominator \(L\), our primes give integral points \((x,Lyz)\) on the resulting affine curve. Siegel's integral-point theorem implies finitely many such points. Since all coefficients range over a finite menu, for sufficiently large minimum owner the collision graph is a matching. Each matched pair shares exactly one class of size two, all other classes being singletons. No abc or Vojta is needed in this paragraph.

## 3. Exact specialization degree in bounded clusters

Return to the conditional actual base-2 setting of Section 1 with fixed \(H\). For matched row \(i\), denote its shared branch by \(\alpha_i\) and let \(N_i\triangleleft G\) be the normal closure of all inertia at its other finite branches. For unmatched rows take \(N_i=G\). Write \(\ell_i=|G/N_i|\). The corresponding generic quotient is regular and branched only at \(\alpha_i,\infty\). Its group is cyclic: over the complex field the fundamental group of the two-punctured sphere is infinite cyclic, and the geometric group is all of \(G/N_i\). For nontrivial quotient the inertia at either of these two points generates it. After including roots of unity, Kummer theory expresses this fixed quotient as
\[
 K(t)\big((\kappa_i(t-\alpha_i))^{1/\ell_i}\big)
\]
for a constant \(\kappa_i\in K^\times\). Indeed every other finite place has valuation divisible by \(\ell_i\) in a Kummer radicand, so its factors can be removed modulo powers. The remaining exponent at \(\alpha_i\) is coprime to \(\ell_i\); raising to its modular inverse and removing powers gives the displayed form. All quotient covers occur in a fixed finite menu (one per possible omitted branch). Enlarge \(K\) once, before the estimates, to contain roots of unity of order \(|G|\), square roots of their constants \(\kappa_i\), and \(\sqrt2\). These generic Kummer forms persist under extension. For trivial quotient choose \(\kappa_i=1\).

Let \(F_i/K\) be the specialized Galois fields and \(M\) their compositum. The group \(J=\operatorname{Gal}(M/K)\subset G^m\) projects onto every \(G\). At private exact-once primes for each singleton class, specialization inertia is full in that branch and trivial in all other coordinates, by tame good specialization inertia. Conjugating these single-coordinate inertia subgroups by \(J\) supplies the single-coordinate \(N_i\). Hence \(\prod_iN_i\subset J\). The image of \(J\) in \(\prod_i G/N_i\) is the Galois group of the compositum \(M_0\) of specialized cyclic quotients. In particular
\[
 [M:K]=\Big(\prod_i |N_i|\Big)[M_0:K].
\]

Put \(D=\operatorname{lcm}_i\ell_i\). If \(D=1\), the result is immediate. Otherwise write \(a_i=\kappa_i(Q_i-\alpha_i)\) for matched rows (unmatched rows have trivial quotient). Kummer theory identifies the degree \([M_0:K]\) with the order of the subgroup of \(K^\times/K^{\times D}\) generated by the classes of \(a_i^{D/\ell_i}\). The generator orders are exactly \(\ell_i\): an exact-once prime private to the shared class has valuation one for \(a_i\). Relations are indexed by \(t_i\bmod \ell_i\), with exponents \(b_i=(D/\ell_i)t_i\bmod D\). A relation means \(\prod_i a_i^{b_i}\in K^{\times D}\).

For a matched pair \(i,j\), a private exact-once prime of their shared class, avoiding all owners and fixed bad primes, has valuation one on both radicands, and zero on every other nontrivial radicand. Consequently \(b_i+b_j\equiv0\pmod D\) for each pair, even if one quotient is trivial (its exponent is then zero). Modulo \(D\)-th powers the product thus reduces to pair ratios \((a_i/a_j)^{b_i}\), one ratio per pair. For \(i<j\) the exact label equality yields
\[
 a_i/a_j=(\kappa_i/\kappa_j)2^{-h}(p_j/p_i)^2.
\]
The owner primes are distinct, unbounded and unramified in the fixed \(K\) for large \(X\); none divides the constants or 2. At any prime of \(K\) above \(p_i\), this ratio has valuation \(-2\), all other ratios valuation zero. Hence \(2b_i\equiv0\pmod D\): either zero or \(D/2\), the latter allowed if and only if both pair quotient orders are even. Conversely, the displayed ratio is a square in the fixed enlarged \(K\), so the latter relation indeed holds. Thus there are exactly \(2^s\) relations, where \(s\) counts matched pairs with both quotient orders even. We obtain
\[
 \boxed{[M:K]=|G|^m/2^s.}
\]
There are no further relations, including across distinct matched pairs. The actual image in \(G^m\) is the fiber product obtained by equating the unique quadratic quotient characters of each of the \(s\) pairs: containment follows from the equal square classes of the radicands, and the index calculation proves equality. In particular, pair intersections are at most quadratic and different matching components are jointly disjoint. The same degree lower bound over the original base follows by base extension:
\[
 [M_{\rm original}:K_0]\ge |G|^m/2^{\lfloor m/2\rfloor}.
\]
If \(G\) has no nontrivial quadratic quotient, the entire fixed cluster is jointly linearly disjoint over \(K\).

## 4. Root-discriminant formula with collisions

For fixed \(H,m\) (and also the growing window and row counts of Section 1), the previous conditional private budget yields the exact first-order formula
\[
 \log\operatorname{rd}(M)
 =\sum_C \left(1-\frac{1}{\operatorname{lcm}_{(i,\alpha)\in C} e_\alpha}\right)
      r_{\operatorname{rep}(C)}\log2+o(mX).
\]
Here the sum is over label classes and \(\operatorname{rep}(C)\) is any representative row. At a good private valuation-one prime for \(C\), inertia of the compositum is cyclic (tame), of order the displayed least common multiple of its projection orders; the normalized discriminant contribution is \(1-1/e\) times the log norm. This proves the lower bound. For the upper bound, each class has total support weight at most \(r_{\operatorname{rep}(C)}\log2+o(X)\) by its numerator height, and every good-prime inertia order divides the lcm of the orders of all contacted classes. Use \(1-1/\operatorname{lcm}(a,b)\le(1-1/a)+(1-1/b)\) iteratively to charge it to the sum of class weights; higher multiplicities can only decrease projected inertia. Owner primes have total weight \(o(mX)\), are tame for large \(X\), and all remaining bad primes form a fixed finite set. The contribution of this set is \(O(m+1)\), by the local different bound \(d/e\le1-1/e+v(e)\) over the fixed local base, with \(e\mid |G|^m\). The absolute base-field root discriminant contributes \(O(1)\).

For bounded clusters the only mergers in the formula are pairs described above. The discriminant consequence and exact degree classification are conditional constraints on the actual prime-square owners. If a cofinite primitive Wieferich cover existed, bounded prime-cluster theorems would supply arbitrarily long fixed-size clusters to which these constraints apply. They do not contradict that cover.

**References.** The prior linked branch-ramification note states the precise abc/Vojta hypotheses and specialization inertia source. The sole additional Diophantine ingredient in Section 2 is Siegel's theorem; see [Lang, Integral points on curves](https://www.numdam.org/articles/10.1007/BF02698777/).


## 5. Effective growing-diameter collision matching

The bounded-diameter hypothesis in Sections 2–3 can be widened to logarithmic diameter. Fix \(A>1,c\ne0\) and the finite branch menu \(B\). Let \(P=\min_i p_i\) for distinct prime owners at distinct exponent rows in an interval of diameter \(H\). There exists an effective constant \(\kappa=\kappa_{A,c,B}>0\) such that
\[
 H\le\kappa\log P,\quad P\to\infty
 \quad\Longrightarrow\quad \text{the collision graph is a matching}.
\]
Only this combinatorial conclusion is unconditional. Specialization degree and discriminant consequences continue to use the named checked abc/Vojta inputs of the preceding sections.

To prove this, sort any two collided rows and write their gap \(h>0\). The equality is
\[
 A^h\alpha p_i^2-\beta p_j^2=c(A^h-1).
\]
As in Section 2, a zero branch or two irrational branches with a rational-affine dependence gives an owner bounded by \(O_{A,c,B}(A^{h/2})\). The other irrational cases are impossible by linear independence over \(\mathbf Q\). Opposite-sign rational branches bound the earlier owner absolutely. All these possibilities are excluded for \(H\le\kappa\log P\) with \(\kappa<2/\log A\). The linear-equation argument still shows at most one collision between a pair of rows: the ratio of the right-hand side to \(A^h\) stays bounded, irrespective of \(H\).

If a row collides with two others, rearrange both equations relative to that row, with signed gaps \(h_j,h_k\) of absolute value at most \(H\). Write \(\alpha,\alpha'\) for its branch coefficients in the two markers and \(\beta,\gamma\) for those of the other rows. We obtain
\[
 x^2-a y^2=b,\qquad x^2-d z^2=e,
\]
where \(x,y,z\) here denote distinct prime integers,
\[
 a=A^{-h_j}\beta/\alpha,\quad d=A^{-h_k}\gamma/\alpha',
 \quad b=(c/\alpha)(1-A^{-h_j}),\quad e=(c/\alpha')(1-A^{-h_k}).
\]
The slopes are positive rationals; all their square roots lie in one fixed number field \(L\), obtained by adjoining \(\sqrt A\) and square roots of the absolute values of the finitely many nonzero rational branches. The constants \(b,e\) are nonzero. If \(b=e\), then \(a y^2=d z^2\), impossible by the valuation at the large prime \(y\), since the numerator and denominator supports of both slopes lie in a fixed finite set and \(y\ne z\).

Apply [Bérczes–Evertse–Győry, *Effective results for hyper- and superelliptic equations over number fields*, Proposition 3.12](https://arxiv.org/abs/1301.7168), to \(\gamma_1=1,\gamma_2=a,\gamma_3=d,\beta_{12}=b,\beta_{13}=e\). Its hypotheses are nonzero coefficients, distinct right-hand sides, the two square-root ratios belonging to the coefficient field, and the unknowns being \(S\)-integers. Here \(S\) can consist of all archimedean places of the fixed \(L\), since the unknowns are rational integers; the coefficients themselves need not be \(S\)-integers. All four logarithmic coefficient heights are \(O_{A,c,B}(H+1)\). The proposition bounds the unknowns' logarithmic heights by a fixed constant times one plus the maximum coefficient and right-hand-side heights (the field, regulator, class number, and \(S\) factors are fixed). Consequently \(\log x=O_{A,c,B}(H+1)\). Shrinking \(\kappa\) proves the assertion.

There is also a sharper explicit asymptotic coefficient using the named fixed-field abc input. For this variant, within the same field \(L\) put \(Y=\sqrt a\,y,\ Z=\sqrt d\,z,\ u=x-Y,\ v=x-Z\). All are integral outside a fixed set of places (include the rational coefficient support and denominators of the square roots). The identities
\[
 u(x+Y)=b,\quad v(x+Z)=e,\quad (u-v)(Y+Z)=b-e
\]
hold up to an irrelevant sign in the last identity. Thus the zeros of \(u,v,u-v\) outside the fixed set are supported on \(b,e,b-e\). None is zero. Their normalized log-radical weight is at most
\[
 h(b)+h(e)+h(b-e)+O(1)\le 3H\log A+O(1).
\]
For the last inequality, take \(J_+=\max(0,h_j,h_k)\), \(J_-=\max(0,-h_j,-h_k)\); then \(J_++J_-\le H\). After clearing the fixed rational denominators, a common denominator for \(b,e\) is a fixed integer times \(A^{J_+}\), and both numerators are \(O(A^{J_++J_-})\). This gives \(h(1:b:e)\le H\log A+O(1)\), as well as the individual bounds just used.

Set \(\lambda=u/v\), neither zero nor one. Fixed-field abc applied to \(\lambda+(1-\lambda)=1\) gives
\[
 h(\lambda)\le(3+3\epsilon)H\log A+O_{\epsilon,A,c,B}(1)
\]
for every fixed \(\epsilon>0\). Eliminating \(v\) by \(b-e\lambda=\lambda(1-\lambda)v^2\) yields the exact identity
\[
 x^2=\frac{(b-e\lambda^2)^2}{4\lambda(1-\lambda)(b-e\lambda)}.
\]
The denominator is nonzero. In homogeneous coordinates for \(\lambda\), this quotient has degree four and coefficient height at most \(2h(1:b:e)+O(1)\): clear the common denominator for \(b,e\) and square it. The ordinary projective height estimate gives
\[
 h(x)\le2h(\lambda)+h(1:b:e)+O(1)
       \le (7+6\epsilon)H\log A+O_{\epsilon,A,c,B}(1).
\]
Therefore under the named abc input matching holds for every fixed \(\delta>0\) in
\[
 H\le(1/7-\delta)\log_A P .
\]
The first, unconditional conclusion requires no abc and follows directly from Proposition 3.12.

For actual primitive prime ranks in \([X,X+H]\), \(P\ge2X+1\). In particular the degree and root-discriminant theorem of Sections 3–4 now holds with \(m=o(\log\log X)\) and \(H\le(1/7-\delta)\log_2 X\), still for any fixed regular Galois cover and after one fixed base extension. All contact classes are singletons or disjoint matched pairs; the Kummer degree loss is exactly one factor of two for each pair with both residual cyclic quotients even. This remains a constraint on clusters of actual square owners, not an exclusion of an isolated primitive Wieferich owner.


## 6. Exact abelian incidence formula in the full logarithmic window

There is an exact replacement for the matching formula even for more complicated collision graphs when the residual quotients are abelian. Use the genuine prime-rank setting and full window of Section 1, with \(H\le2\log_2 X-C_B\), \(m=o(\log\log X)\). For each row let \(N_i\triangleleft G\) be the normal closure of its inertia at singleton contact classes, and suppose each \(G/N_i\) is abelian. This includes, in particular, every abelian \(G\), even without a matching condition. As before, private singleton inertia gives \(\prod_iN_i\subset\operatorname{Gal}(M/K)\).

Take \(D=|G|\). All quotient covers occur in a fixed finite menu (determined by subsets of \(B\)). After including \(\mu_D\) in the base, Kummer theory expresses each abelian quotient as generated by \(D\)-th roots of finitely many rational functions. Since every other finite place is geometrically unramified, its valuation on each radicand is divisible by \(D\). Factor over the fixed field splitting \(B\), remove \(D\)-th powers of factors away from \(B\), and choose the radicands at row \(i\) in the form
\[
 f_{ij}(t)=\kappa_{ij}\prod_{\alpha\in B}(t-\alpha)^{k_{ij\alpha}},
       \qquad 0\le k_{ij\alpha}<D,\quad 1\le j\le l_i .
\]
A root generator of smaller order than \(D\) is allowed; there is no assertion that this list is a free basis modulo \(D\). The constants and exponent vectors come from the finite menu. Enlarge the fixed base once to contain \(D\)-th roots of all the constants and of 2. Regularity preserves the generic quotient groups under this extension.

Form a matrix of congruences on vectors \((t_{ij})\in(\mathbf Z/D)^{L_*}\), \(L_*=\sum_i l_i\). There is one equation for each contact class \(C\),
\[
 \sum_{(i,\alpha)\in C}\sum_j k_{ij\alpha}t_{ij}=0\pmod D, \tag{C}
\]
and one for each owner,
\[
 2\sum_{\alpha,j} k_{ij\alpha}t_{ij}=0\pmod D. \tag{O}
\]
Let \(T\) be the joint kernel. Then the exact specialization degree, conditional on the preceding private ramification and full-group inputs, is
\[
 \boxed{\ [M:K]=\Big(\prod_i|N_i|\Big)\frac{D^{L_*}}{|T|}\ }. \tag{5}
\]

Indeed the degree of the compositum of the residual abelian quotients is the order of the subgroup generated by the classes of all \(f_{ij}(Q_i)\) in \(K^\times/K^{\times D}\). Every relation satisfies (C) by taking valuations at a private exact-once prime of the corresponding class, omitting all owner primes and the fixed bad set. Conversely, after imposing (C), rewrite all factors \(Q_i-\alpha=Z_{i,\alpha}/p_i^2\). Within a contact class the numerators are exact powers-of-2 multiples of one representative, and constants and powers of 2 are already \(D\)-th powers in the fixed \(K\). Each class then disappears modulo \(D\)-th powers, leaving precisely the class of
\[
 \prod_i p_i^{-2\sum_{\alpha,j} k_{ij\alpha}t_{ij}}.
\]
The owners are distinct and eventually unramified in \(K\); valuations at primes above each of them show that this product is a \(D\)-th power exactly when (O) holds. Thus \(T\) is the full relation kernel, with any redundancy of the chosen Kummer generators included automatically, and Kummer theory gives the quotient degree \(D^{L_*}/|T|\). The single-coordinate normal subgroup inclusion supplies the other factor in (5). The congruences can, for example, be solved by integer Smith normal form reduced modulo \(D\).

This establishes the exact abelian-quotient degree throughout the entire Section 1 window, not merely in the smaller matching window. It places no new exclusion on an individual primitive square owner.
