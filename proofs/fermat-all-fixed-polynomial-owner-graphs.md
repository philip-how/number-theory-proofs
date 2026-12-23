# Summable exclusion of every fixed polynomial graph of genuine primitive square owners

*AI-assisted partial result, unconditional. This combines a constant-field reduction via Siegel's theorem, the new geometric rank-graph sieve, and actual square-divisibility. No fixed polynomial relation in rank, exponential input and owner can describe a cofinite family of primitive square owners. It does not show that such owners obey any fixed polynomial relation.*

Fix \(s\ge0\), \(d=2^s\), \(C=2d\), and \(F(X)=X^d+1\). Consider prime ranks \(r\) and genuine primitive square owners \(p\) with
\[
                     p^2\mid F(2^r),\qquad
                     \operatorname{ord}_p(2)=Cr.
\]
For a fixed nonzero polynomial \(P(T,X,Y)\in\mathbb Z[T,X,Y]\), let
\[
                     \mathcal R_P=
       \{r\text{ prime}:\ \exists p\text{ as above},\
                                      P(r,2^r,p)=0\}.
 \tag{1}
\]
**Theorem.** The rank reciprocal sum \(\sum_{r\in\mathcal R_P}1/r\) converges, and \(\mathcal R_P\) has relative density zero among primes. In particular, every fixed finite menu of polynomial descriptions fails to cover all sufficiently large prime ranks, even if every owner on an actual row could be assigned a different menu element. This is unconditional and allows arbitrary height and exact square depth of the chosen owner. If a fixed trivariate irreducible relation depends genuinely on \(X\) and its generic geometric \(Y\)-degree over the relative \(X\)-constant field is one, it actually admits only finitely many genuine primitive square-owner ranks.

We will use the [geometric rank-graph sieve](fermat-universal-geometric-rank-graph-sieve.md) including its fixed-power progression version, and the previously established [fixed rational prime-rank graph sieve](fermat-rational-prime-rank-graph-sieve.md) and [nonlinear rank graph sieve](fermat-nonlinear-algebraic-graph-sieve.md). The new step is that geometric reducibility over the \(T\)-field can always be reduced to ordinary geometric irreducibility or to a rational graph, at genuine integer solutions on powers of two.

It suffices to consider one irreducible factor of \(P\) over \(\mathbb Q[T,X,Y]\) at a time; clear scalar denominators. If it does not depend on \(Y\), it vanishes at \((r,2^r)\) for only finitely many ranks: its largest nonzero \(X\)-degree coefficient, a nonzero polynomial in \(T\), dominates all smaller \(X\)-degree terms as \(r\to\infty\). A factor depending only on \(T,Y\) is a rank-only graph, already covered by the cited unconditional fixed rank-only results: the nonlinear fixed bivariate irreducible case has \(O(R^{1/2})\) prime-rank exceptions per dyad, while the linear case gives a rational function of \(r\) and is summable by the genuine primitive divisor rank sieve. Constant or monomial cases are included there. Thus for the rest of the proof suppose \(P\) is irreducible of positive degrees in \(X,Y\).

## 1. Constant-field reduction at actual integer roots

Write \(K=\mathbb Q(X)\), and let
\[
      L=K(T)[Y]/(P(T,X,Y)).
\]
Irreducibility and positive \(Y\)-degree give a finite field extension of \(K(T)\) by Gauss's lemma. Denote by \(E\) the algebraic closure of \(K\) in \(L\), which is finite over \(K\) because \(L/K\) is finitely generated. The extension \(L/E\) is regular (characteristic zero and algebraic closedness of \(E\) inside \(L\)). Hence the residual extension \(L/E(T)\) has the property that the minimal polynomial of \(Y\) remains irreducible after extending \(E\) to an algebraic closure and adjoining the independent \(T\): this follows equivalently from the integral domain \(L\otimes_E\overline E\) and localization to \(\overline E(T)\).

Let \(B\) be the integral closure of \(\mathbb Q[X,X^{-1}]\) in \(E\); this finite normalization algebra defines an affine normal curve \(D^\circ\) with finite map \(x:D^\circ\to\mathbb G_m\). We now check carefully that actual roots \(P(r,2^r,p)=0\) give \(S\)-integral **rational** points of \(D^\circ\) outside finitely many ranks. This does not assume that generic rational functions on \(D^\circ\) can always be evaluated.

Choose finitely many generators \(b_1,\ldots,b_j\) of \(B\) over \(\mathbb Q[X,X^{-1}]\). Each lies in \(E\subset L\), and the power basis \(1,Y,\ldots,Y^{\deg_Y(P)-1}\) for \(L/K(T)\) writes it as a polynomial in \(Y\) with coefficients in \(\mathbb Q(T,X)\). Choose common nonzero denominator polynomials in \(T,X\). Also let \(P_{\rm lead}(T,X)\) be the nonzero leading coefficient of \(P\) as a polynomial in \(Y\), and invert it. All finitely many defining identities for \(B\) can be reduced in the power basis modulo the monic polynomial \(P/P_{\rm lead}\); their reductions hold identically. Choose a fixed common denominator sufficient for these finite expressions and reductions. At \(T=r,X=2^r,Y=p\), every such denominator is nonzero for all sufficiently large \(r\): as above, any nonzero polynomial in \(T,X\) is nonzero at \((r,2^r)\) for large \(r\) by its largest \(X\)-degree coefficient and exponential domination. Thus specialization gives a well-defined homomorphism from \(B\) to \(\mathbb Q\) at each actual root, with \(X\mapsto2^r\), by evaluation of the indicated polynomials in the integer \(p\).

Since each \(b_i\) is integral over \(\mathbb Q[X,X^{-1}]\), take a monic equation over that ring for it and choose a fixed finite set \(S\) of rational primes containing 2 and all scalar denominator primes in these equations. At \(X=2^r\), their coefficients lie in \(\mathbb Z[S^{-1}]\). Accordingly each rational number obtained by specializing \(b_i\) is integral over the integrally closed ring \(\mathbb Z[S^{-1}]\) and therefore belongs to that ring. The \(B\)-generators, together with \(X,X^{-1}\), give a fixed affine coordinate system in which these rational points are \(S\)-integral. Their \(X\)-values are distinct for distinct \(r\), so infinitely many genuine ranks imply infinitely many distinct \(S\)-integral points on \(D^\circ\).

If the constant field of \(E/\mathbb Q\) contains a nontrivial algebraic extension of \(\mathbb Q\), its constants are integral over \(\mathbb Q[X,X^{-1}]\), hence lie in \(B\). No map \(B\to\mathbb Q\) could then restrict to a \(\mathbb Q\)-embedding of that nontrivial field. Thus in the presence of infinitely many genuine ranks the constant field is exactly \(\mathbb Q\), and \(D^\circ\) is geometrically integral. It is smooth, since a normal curve in characteristic zero is smooth. Its smooth projective completion \(D\) has nonconstant function \(x=X\), extending the given map to \(\mathbb P^1\); the points removed from \(D\) are exactly the geometric points above 0 and infinity (normalization of \(\mathbb G_m\) in its function field).

By Siegel's theorem, infinitely many \(S\)-integral points on this smooth affine curve require genus zero and at most two geometric points at infinity; see the primary alternative proof by Corvaja and Zannier, [*A subspace theorem approach to integral points on curves*](https://doi.org/10.1016/S1631-073X(02)02240-9), and their statement of the \(S\)-integral form in [*On integral points on surfaces*, Annals 160 (2004)](https://annals.math.princeton.edu/2004/160-2/p09). Since there is at least one point above each of 0 and infinity, there are exactly two punctures, and each singleton fiber is a rational point (it is Galois-invariant). A smooth genus-zero curve with a rational point is \(\mathbb P^1_{\mathbb Q}\). Choose a rational coordinate \(z\) on it with its zero and pole at these two punctures, respectively. The function \(x\) has no other zeros or poles, so
\[
                   E=\mathbb Q(z),\qquad
                   x=a z^e,\qquad
                   a\in\mathbb Q^\times,\quad e=[E:\mathbb Q(X)]\ge1.
 \tag{2}
\]
If this situation does not hold, the actual ranks were finite. This argument is ineffective in general, as is Siegel's theorem, but suffices for the convergence claim.

## 2. Progressions and the geometrically irreducible residual polynomial

In case (2), \(z,z^{-1}\) are regular functions on \(D^\circ\) and hence belong to \(B\). Include them in the fixed generator list above, so the actual values \(z_r\) are rational nonzero and satisfy \(2^r=a z_r^e\). For a fixed progression \(r=en+t\), \(0\le t<e\), we obtain
\[
                    (z_r/2^n)^e=2^t/a.
\]
If the right-hand side has no rational \(e\)-th root then no such actual rank exists in the progression. Otherwise it has finitely many rational roots \(b\ne0\), and each actual value is in one of the finitely many branches
\[
                             z_r=b\,2^n. \tag{3}
\]
Nonreduced progressions contain only finitely many primes.

Since \(L=E(T,Y)\) and \(L/E\) is regular, the minimal polynomial of \(Y\) over \(E(T)=\mathbb Q(z,T)\) is geometrically irreducible over \(\overline{\mathbb Q(z)}(T)\). Clear denominators to obtain a polynomial \(Q(T,z,Y)\) over \(\mathbb Q\). Its specialization at \((r,z_r,p)\) vanishes outside finitely many ranks: the equality in \(L\) can be expressed using the fixed power-basis representations of \(z\) with coefficients rational in \((T,X)\) and reduced modulo \(P/P_{\rm lead}\). Its finite denominator polynomials in \(T,X\) are nonzero along large ranks as in §1. This gives the specialization after clearing the fixed denominators of \(Q\). Alternatively the denominators specific to (3), polynomials in \(T,z\), are also nonzero at \((r,b2^n)\) for large \(r\) by largest-power domination.

For each branch (3) the integer root \(p\) therefore satisfies
\[
                             Q(T,b U,Y)=0,\qquad T=r,\ U=2^n.
\]
The substitution \(z=bU\) preserves geometric irreducibility. If \(\deg_Y Q\ge2\), the universal geometric rank-graph sieve, including its progression form (input \(U=2^{(r-t)/e}\)), applies with no other assumption. It gives
\[
      O_P\left(\frac{R}{\log R}
                       \exp[-c_P(\log\log R)^{1/10}]\right)
\]
ranks per dyad, after a finite union of the progressions and rational branches. These ranks have convergent reciprocal sum. This proves the theorem in every nonlinear geometric residual degree.

## 3. Linear geometric residual degree and exact primitive square depth

It remains to handle \(\deg_Y Q=1\). In a fixed branch (3) the specialized actual owner takes the rational form
\[
                 p=\frac{A(r,u)}{B_1(r,u)},\qquad
                 u=2^{(r-t)/e},
 \tag{4}
\]
where \(A,B_1\in\mathbb Z[T,U]\) are nonzero and coprime over \(\mathbb Q(T)[U]\), and \(B_1(r,u)\ne0\) for all sufficiently large \(r\) by exponential domination. Cancelling any common factors and clearing integer coefficients is legitimate outside finitely many such denominator roots. On the same progression the genuine square target is the fixed squarefree polynomial
\[
                            G(U)=F(2^t U^e).
\]
It has nonzero constant term and is squarefree because \(F\) is and all roots of \(G\) are nonzero in characteristic zero. Factor \(G\) into fixed distinct primitive irreducible polynomials \(G_j\in\mathbb Z[U]\) times a scalar content. Exclude the finitely many primes dividing these pairwise resultants or the content; genuine primitive \(p>Cr\) ensures all sufficiently large ranks automatically do so. The fact that \(p^2\mid G(u)\) then forces \(p^2\mid G_j(u)\) for some \(j\).

If \(G_j\nmid A(T,U)\) over \(\mathbb Q(T)[U]\), then \(\operatorname{Res}_U(G_j,A)\) is a nonzero polynomial in \(T\) with integer coefficients. As \(p\) divides both \(A(r,u)=pB_1(r,u)\) and \(G_j(u)\), it divides this resultant at \(T=r\). The evaluation is nonzero and has polynomial magnitude in \(r\) at all sufficiently large ranks. Thus \(p\le r^{O_P(1)}\).

If \(G_j\mid A\), primitive Gauss divisibility over \(\mathbb Z[T]\) shows \(p^2\mid A(r,u)\), hence \(p\mid B_1(r,u)\) by (4). Coprimality gives \(G_j\nmid B_1\) over \(\mathbb Q(T)[U]\); the same resultant argument, with \(B_1\), gives \(p\le r^{O_P(1)}\). There are only finitely many \(G_j\), so this polynomial height bound holds for every large actual rank in the linear residual branch.

Return to the original irreducible polynomial \(P(T,X,Y)\) of positive \(X\)-degree. Write it as \(\sum_i A_i(T,Y)X^i\), with integer polynomial coefficients. At \((r,p)\) these coefficients are integers of polynomial magnitude in \(r\), by the just-established bound. Substituting \(X=2^r\), any largest nonzero evaluated coefficient would dominate all smaller terms at large \(r\). Thus the actual equation forces all \(A_i(r,p)=0\). The fixed list \(A_i(T,Y)\) has no common nonconstant factor over \(\mathbb Q[T,Y]\): such a factor would factor the irreducible \(P\), which genuinely depends on \(X\). Their common zero locus in the affine plane over \(\overline{\mathbb Q}\) is finite, because any positive-dimensional component would give a common irreducible polynomial factor (and the product of its distinct conjugate factors would yield a nonconstant common rational factor). Consequently there are only finitely many actual pairs \((r,p)\) in this branch. This is where genuine square depth, as opposed to a single prime divisor, is essential.

All cases in the proof are finite exceptions or summable-reciprocal prime-rank families. The rank-only cases treated at the start have the quantitative density-zero estimates of their cited sieves, and the nonlinear geometric cases have the displayed density-zero estimate. Accordingly the finite union also has relative density zero, proving the theorem.

## 4. Consequence and exact limitation

For any fixed polynomial description in rank, exponential input, owner **and true cofactor**, substitute \(q=F(2^r)/p^h\) for fixed \(h\ge2\), clear powers of \(p\) and scalar denominators (also for the primitive-layer cofactor if the fixed seed is removed). Unless the resulting polynomial is identically zero, the theorem applies; if it is zero, the relation is tautological on this exact surface and is no obstruction. This handles every **fixed** non-tautological polynomial owner–cofactor relation, including geometrically reducible cases. It does not assert a uniform estimate for growing degree/height menus. Nor does it force a completely unstructured primitive square owner to lie on any such fixed graph. It gives no closure of Erdős #1102 itself.
