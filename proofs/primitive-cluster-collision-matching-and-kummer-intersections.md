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
