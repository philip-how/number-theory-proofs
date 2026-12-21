# Graded rational representations of actual shifted-factorial cofactors

*AI-assisted proof note. Uses the [weak fixed-length many-term radical bound](factorial-many-full-summands-vojta.md#1-a-weak-many-term-radical-bound), derived from the previously checked truncated Vojta theorem. The arguments below are not Lean-formalized. They restrict representations of the cofactor of a genuine isolated square divisor; they do not exclude an unrestricted cofactor.*

Write \(N=n!\), let \(c\ne0\) be a fixed integer, and let \(P>1\) divide \(N+c\) with all prime factors greater than \(n\). Assume
\[
 \log\operatorname{rad}(P)=o(\log N).
\]
In particular this holds for every powerful divisor of \(N+c\), including an actual prime-square divisor, by the [checked radical-deficit consequence of rational abc](factorial-radical-deficit-checked-abc.md). Put \(m=(N+c)/P\).

Consider a representation
\[
 m=F/G,\qquad F=\sum_{i=1}^{a}U_i,\quad G=\sum_{j=1}^{b}V_j\ne0, \tag{1}
\]
where \(a,b\) are fixed positive integers and the summands are nonzero rationals of arbitrary sizes and signs. Initially assume their joint prime-support weight
\[
 R_{UV}=\sum_{q\in\bigcup\operatorname{supp}(U_i,V_j)}\log q=o(\log N). \tag{2}
\]
All little-o hypotheses on a family of representations are used uniformly over that family. The support of a nonzero rational includes the primes in its reduced numerator or denominator. For example, (2) is satisfied by arbitrary products, ratios and integer powers of factorials of indices at most \(n\), with coefficients of subpower height; there is no bound on the exponents or summand heights.

There is an exact grading of (1) by finitely many components and integer levels. Each component \(C\) has polynomials \(F_C(T),G_C(T)\in\mathbb Q[T]\), formed by attaching a single monomial \(T^\ell\) to each summand in the component, such that
\[
 F=\sum_C F_C(1),\qquad G=\sum_C G_C(1),\qquad
 P F_C(T)=(NT+c)G_C(T). \tag{3}
\]
For \(p\mid P\), write \(e=v_p(P)\). If \(F_C\ne0\), then
\[
 \min_\ell v_p([T^\ell]G_C)
   =e+\min_\ell v_p([T^\ell]F_C)
   \ \ge\ e+\min_{i:\,U_i\ {\rm in}\ C}v_p(U_i), \tag{4}
\]
where \(v_p(0)=+\infty\). In particular \(v_p(G)\ge e+\min_i v_p(U_i)\).

Consequences include:

* If the \(U_i\) are integral at every prime of \(P\), then every denominator level subtotal and \(G\) itself are divisible by \(P\) in the ring of rationals with denominator coprime to \(P\). In particular there is no representation (1) with a denominator not divisible by \(P\) in that ring, **even for arbitrary smooth rational summands, heights and cancellation**. If the \(V_j\) are individually \(P\)-units, every occupied denominator level contains at least two terms.
* There must be at least two numerator terms. Two actual numerator terms have an absolute size ratio at least \(N^{1-o(1)}\), independently of denominator valuations. A ratio with a single small-support numerator over any fixed-length small-support sum, or with numerator terms all comparable to within \(N^{o(1)}\), is impossible.
* If there are exactly two numerator terms, one component contains both, at levels \(L,L+d\), where \(1\le d\le b\). With the two terms named in level order,
\[
 \frac{U_{\rm hi}}{U_{\rm lo}}=(-1)^{d+1}(N/c)^d,\qquad
 G_C(T)=\frac{P U_{\rm lo}}{c}\,T^L
                 \sum_{j=0}^{d-1}(-N/c)^j T^j. \tag{5}
\]
Other components have \(F_C=G_C=0\). If the numerator terms are \(P\)-integral and every denominator term is a \(P\)-unit then \(d\le\lfloor b/2\rfloor\).

A quantitative denominator obstruction replaces (2) by \(R_{UV}\le\zeta_{a,b}\log N\) for a sufficiently small fixed positive constant. A denominator containing the owner is not excluded: \(F=N+c,\ G=P\) is the simplest example when the permitted small-support terms include \(P\).

## 1. A graph of minimal zero subsums

Expand (1) as the zero sum of the \(a+2b\) labelled rational terms
\[
 \{NV_j\}_{j=1}^b,\qquad \{cV_j\}_{j=1}^b,\qquad \{-PU_i\}_{i=1}^a.
\]
Partition into minimal nonempty zero-sum blocks, preserving labels even if numerical values coincide. No block has just one term. Let
\[
 R=\log\operatorname{rad}(PN|c|)+R_{UV}.
\]
For a block of length at least three the imported weak many-term bound gives projective logarithmic height at most \(AR+C_0\), with \(A\ge1,C_0\ge0\) fixed for lengths at most \(M=a+2b\). Its radical is at most \(R\). For a two-term block the projective height is zero. The height of the ratio of any two terms in a block is at most the projective tuple height, so their log absolute sizes differ by at most
\[
 H=AR+C_0=o(\log N). \tag{6}
\]
Here \(\log\operatorname{rad}(N)=O(n)\) by Chebyshev's bound. No bound on the height of the full zero sum is needed.

Make blocks the vertices of a directed multigraph, and for each \(j\) draw an edge from the block containing \(cV_j\) to the block containing \(NV_j\). The log-absolute-size increment between these two terms is exactly \(D=\log(N/|c|)>0\). Along a simple undirected cycle with a chosen direction of traversal, take the signed sum of increments (positive when following an edge forward). The gaps between consecutive edge terms within a vertex are bounded by (6); telescoping yields
\[
 D\,\left|\sum_{j\ {\rm in\ cycle}}\pm1\right|\le bH.
\]
This includes loops and cycles of parallel edges. For large \(n\), \(bH<D\); hence the integer signed sum is zero. In each connected component, choose an origin block and define the level of another block by the signed edge count of a path from the origin. The value is independent of the path because any closed walk decomposes into cycles. Every edge raises the level by one. Shift levels in each component so the minimum is zero.

Define
\[
 G_C(T)=\sum_{j:\,{\rm edge\ in}\ C}V_jT^{\ell({\rm tail}_j)},\qquad
 F_C(T)=\sum_{i:\,-PU_i\ {\rm in}\ C}U_iT^{\ell({\rm block}_i)}.
\]
Multiply each exact block identity by the level monomial \(T^\ell\) and sum within \(C\). The \(cV_j\) term has its tail level and the \(NV_j\) term has the next level, proving (3). Isolated vertices have \(G_C=0\), and \(F_C=0\) iff \(G_C=0\) as polynomials.

For a quantitative statement, grading works whenever \(b(AR+C_0)<D\). If all numerator terms are \(P\)-integral but \(G\) is not divisible by \(P\), this inequality must fail by (4). It follows that
\[
 R_{UV}\ge \frac{\log(N/|c|)}{bA}
       -\log\operatorname{rad}(PN|c|)-C_0/A
    =(1/(bA)-o(1))\log N.
\]
This proves the positive support threshold.

## 2. Local divisibility and numerator shape

For a component with nonzero polynomials, the minimum valuation of the coefficients of a product of rational polynomials is the sum of the two minimum coefficient valuations. Indeed scale each polynomial to have minimum valuation zero at the specified prime and reduce modulo that prime; the product of two nonzero polynomials over a field is nonzero. In (3), for any prime \(q\),
\[
 v_q(P)+\min_\ell v_q([T^\ell]F_C)
 =\min(v_q(N),v_q(c))+\min_\ell v_q([T^\ell]G_C).
\]
For \(p\mid P\), \(c,N\) are \(p\)-units for late rows. This gives the equality in (4), and its inequality follows by the triangle inequality for valuations of coefficient sums. Summing across components gives the assertion for \(G\).

Choose a component with \(G_C(1)\ne0\). Multiplication by \(NT+c\) leaves the smallest exponent of the nonzero polynomial \(G_C\) unchanged and raises the largest by one. Hence \(F_C\) has nonzero coefficients at two distinct endpoint levels. Choose one actual numerator term in each endpoint coefficient sum. A simple path between their blocks uses at most \(b\) edges. Comparing log absolute sizes along the path uses signed increments \(D\) on edges and errors at most \(H\) inside blocks. If the level difference is \(d\ge1\), this gives
\[
 \log|U_{\rm hi}/U_{\rm lo}|=dD+O((b+1)H)\ge(1-o(1))\log N.
\]
When there are exactly two numerator terms, the chosen component must own both. Write \(F_C(T)=U_{\rm lo}T^L+U_{\rm hi}T^{L+d}\). Evaluating (3) at \(T=-c/N\) forces the ratio in (5); polynomial division gives the displayed geometric formula for \(G_C\), with precisely \(d\) nonzero coefficients. All other component polynomials vanish. At least \(d\) denominator terms are necessary, or at least \(2d\) when each denominator term is a \(P\)-unit and each numerator term is \(P\)-integral. This proves the three consequences.

## 3. No support assumption for sufficiently deep rational powers

There is a separate way to obtain (6), **without (2) and without any height cap on the individual rational inputs**. Suppose every \(U_i,V_j\) is a signed rational \(K\)-th power times a fixed nonzero rational coefficient; coefficients may come from any fixed finite set. It suffices that the valuations of the underlying summands are multiples of \(K\) outside the fixed coefficient support. For the fixed term counts choose \(K\ge2AM\).

In a nondegenerate block, clear denominators and divide out the integer gcd to give primitive nonzero integer coordinates \(A_1,\ldots,A_t\), \(t\le M\), of projective height \(h=\log\max_i|A_i|\). Outside the prime supports of \(N,c,P\) and the fixed coefficient set, all differences of valuations of the rational block terms are multiples of \(K\). In the primitive coordinates the minimum valuation is zero, so each good prime in the block radical divides some coordinate to order at least \(K\). Thus the block radical is at most
\[
 R_{\rm bad}+\frac1K\sum_{i=1}^{t}\log|A_i|
 \le R_{\rm bad}+(M/K)h,\qquad
 R_{\rm bad}=\log\operatorname{rad}(PN|c|)+O(1)=o(\log N).
\]
The weak radical bound gives \(h\le A(R_{\rm bad}+(M/K)h)+C_0\), and absorption yields \(h\le2A R_{\rm bad}+2C_0=o(\log N)\). Two-term blocks again have zero height. The graph proof therefore applies with this uniform upper bound in place of (6). All the preceding exact identities and shape conclusions hold. Under this hypothesis the denominator need not be a sum of \(P\)-units unless additionally prescribed.

In particular if there are exactly two numerator terms \(U_i=a_i x_i^K\) with fixed nonzero \(a_i\), arbitrary nonzero rational \(x_i\), and the denominator likewise satisfies the valuation-power condition, there is no representation for large \(n\) when \(K>b\) and the absorption condition holds. Indeed choose a prime \(q\in(n/2,n]\) outside the supports of \(a_1,a_2,c\). Its valuation in (5) forces \(K\mid d\), contrary to \(1\le d\le b<K\).

## 4. Pointwise exclusion of signed rational high-power sums at bounded-depth owners

For fixed \(a\), fixed nonzero rational coefficients \(\alpha_1,\ldots,\alpha_a\), and a fixed positive integer \(E\), suppose \(1\le v_p(P)\le E\) for all \(p\mid P\). For every sufficiently large integer \(K\) (depending on \(a,E\) and the weak radical bound), there is **no** identity
\[
 \frac{N+c}{P}=\sum_{i=1}^a\alpha_i x_i^K,\qquad x_i\in\mathbb Q^\times
 \tag{8}
\]
on late rows. In particular this works with \(P=p^2\) at any actual repeated prime \(p>n\), whether or not its valuation in \(N+c\) exceeds two. The signs, rational denominators, and heights of the \(x_i\) are unrestricted. A single denominator term equal to a fixed nonzero coefficient times a rational \(K\)-th power can also be allowed by dividing all numerator terms by it.

For the proof take \(G=1\). Section 3 supplies the grading; the sole denominator edge belongs to a component with \(G_C(T)=1\) after shifting its lowest level to zero. Indeed the component contains just that edge and its two endpoint blocks. By (3), a subset of the signed numerator terms has sum \(c/P\). Choose a minimal zero subsum containing \(-c/P\) from this relation. Its other terms are signed coefficient times \(K\)-th powers, and the block is nondegenerate. The same primitive-coordinate absorption as in Section 3 now uses no support from \(N\), since the relation involves only \(c/P\) and the powers. With \(A\) chosen for all lengths at most \(a+2\), take \(K\ge2A(a+2)\). We obtain
\[
 h\le2A\big(\log\operatorname{rad}(P)+O_{c,\alpha_1,\ldots,\alpha_a}(1)\big)+2C_0.
 \tag{9}
\]
For every \(p\mid P\), late rows give \(p\nmid c\) and \(p\) outside the fixed coefficient support. The valuation of \(-c/P\) is \(-e_p\) with \(1\le e_p\le E<K\); the other valuations are multiples of \(K\). A vanishing rational sum cannot have a unique term of minimum valuation. Thus the minimum is strictly below \(-e_p\) and at most \(-K\). After normalization to primitive integer coordinates, the coordinate for \(-c/P\) has valuation at least \(K-e_p\). Its absolute value gives
\[
 h\ge\sum_{p\mid P}(K-e_p)\log p\ge(K-E)\log\operatorname{rad}(P).
\]
Taking \(K-E>2A\) contradicts (9), since \(\log\operatorname{rad}(P)\to\infty\) for a rough \(P>1\). For arbitrary depths the same argument, including zero contribution when \(K\mid e_p\), gives the necessary inequality
\[
 \sum_{p\mid P}\big(K\lceil e_p/K\rceil-e_p\big)\log p
 \le 2A\big(\log\operatorname{rad}(P)+O(1)\big)+2C_0.
\]
In that statement the radical hypothesis on \(P\) is still required for the initial grading.

For a related two-term denominator version assume \(P=p^2\), \(p\equiv3\bmod4\), \(K\) even and sufficiently large for Section 3 with \(M=a+4\), and the at most two denominator terms are positive rational \(K\)-th powers (or have fixed positive square coefficients); signed numerator coefficients and rational \(K\)-th powers remain arbitrary. Choose a component with a nonzero denominator polynomial and its lowest occupied denominator level. Its denominator coefficient is nonzero by positivity. The corresponding identity is \(c\sum V_j=P\sum U_i\), by (3). Partition this identity into minimal zero blocks and choose one containing a denominator term. It also contains a numerator term, by positivity of the denominator terms. At \(p\) the terms on the denominator side have valuations multiples of \(K\); among them the minimum cannot cancel: if two attain it, their normalized units are squares times the same \(c\) and \(-1\) is a nonsquare modulo \(p\); if one attains it, cancellation is impossible as well. The minimum of the whole block must therefore occur strictly below that minimum, on the numerator side, whose valuations are congruent to \(2\bmod K\). Every primitive denominator-side coordinate has valuation at least \(K-2\). Absorption for this relation again bounds \(h\) by \(2A\log p+O(1)\), contradicting \((K-2)\log p\) for sufficiently large \(K\). This is a shape restriction at the indicated prime class, not an exclusion of all such primes.

## 5. A density bound for positive power numerators

Let \(K=2^t\ge4\) be fixed, with \(a<4K\), and let \(U_i\) be positive rational \(K\)-th powers. The denominator terms may be arbitrary under (2), or signed rational \(K\)-th powers times fixed rational coefficients under the absorption condition in Section 3. In the latter case no support or height bound is required. Exponents of individual terms may differ provided they are multiples of \(K\).

Put \(B_0=\lfloor\log_2 a\rfloor\). In any nonzero component coefficient \(u_\ell=[T^\ell]F_C(T)\), let \(v\) be the minimum 2-adic valuation of the underlying \(K\)-th roots occurring in that sum, and let \(r\) count those attaining it. After division by \(2^{Kv}\), those \(r\) terms are odd rational units raised to the power \(K\), hence \(1\bmod 2^{t+2}\) by binomial expansion or the elementary 2-adic lifting identity. All larger-valuation terms vanish modulo \(2^{t+2}\) since \(K\ge t+2\). The normalized sum is \(r\bmod 2^{t+2}\); as \(1\le r\le a<2^{t+2}\), its exact valuation is \(v_2(r)\). In particular
\[
 v_2(u_\ell)\equiv\delta_\ell\pmod K,\qquad 0\le\delta_\ell\le B_0.
\]
Use the root identity \(F_C(-c/N)=0\) from (3) in a component with \(G_C(1)\ne0\). The span in levels is at most \(b\), since the component has at most \(b\) edges each raising level by one. If the residue \(w=v_2(N/c)\bmod K\) avoids all congruences
\[
 d w\equiv u\pmod K,\qquad 1\le d\le b,\quad |u|\le B_0,
\]
then the valuations of its nonzero terms \(u_\ell(-c/N)^\ell\) are pairwise distinct modulo \(K\). The minimum is attained uniquely, impossible in a vanishing rational sum. For each \(d\) the union of forbidden residues has size at most \(2B_0+\gcd(d,K)\): there are \(\gcd(d,K)\) solutions when that divisor divides \(u\), none otherwise. Thus at most
\[
 B_*=2bB_0+\sum_{d=1}^b\gcd(d,K)
       \ \le\ 2bB_0+b(b+1)/2
\]
residue classes are forbidden.

The sequence \(v_2(n!)\) is equidistributed modulo fixed \(K=2^t\). By Legendre's digit formula, for \(n=Kh+x,\ 0\le x<K\), one has \(v_2(n!)\equiv x-s_2(x)-s_2(h)\bmod K\), where \(s_2\) is binary digit sum. For \(h\) over a complete block of \(2^r\) consecutive integers starting at a multiple of \(2^r\), the normalized exponential sum of \(s_2(h)\) at a nontrivial frequency modulo \(K\) has absolute value \(|(1+\exp(2\pi i j/K))/2|^r\to0\). Decomposition of a general prefix into aligned dyadic blocks gives the same limit (discard bounded-length blocks, then let the lower size threshold grow). This proves uniformity, including for each fixed \(x\), and subtracting \(v_2(c)\) preserves it.

Consequently on a set of rows of natural density at least \(1-B_*/K\) (nontrivial when \(B_*<K\)), none of the stated representations is possible for any actual owner with the radical hypothesis. More precisely, under the explicit support condition the grading estimates must hold uniformly for the family of representations (or under the quantitative support threshold); under the absorbed high-power version they hold uniformly for arbitrary heights. In the latter version, for fixed term counts the density lower bound approaches one as the allowed common power \(K\) grows. This does not show that every actual cofactor has such a representation.


The positivity argument also permits fixed positive rational coefficients \(U_i=\alpha_i x_i^K\). Let \(L=\min_i v_2(\alpha_i)\), and let \(D'\) be the difference between the largest and smallest valuations of the finitely many nonempty subset sums of the \(\alpha_i\). For \(K=2^t\) sufficiently large, both \(K+L\) and \(t+2+L\) exceed the largest of those subset-sum valuations. After normalizing a level sum by \(2^{Kv}\), its lowest-root-valuation terms agree with the sum of their coefficients up to valuation at least \(t+2+L\); all other terms have valuation at least \(K+L\). Thus the exact coefficient valuation modulo \(K\) is the valuation of a nonempty subset sum of coefficients. The pairwise differences are bounded by \(D'\), and the same proof gives the lower density bound with \(D'\) in place of \(B_0\). For \(c<0\) these positive numerator versions are immediately impossible on every late row, since \(F_C(T)\) has positive nonzero coefficients but root \(-c/N>0\).

## 6. Polynomial version

The grading also applies to
\[
 P\sum_i U_i=Q_n(N)\sum_j V_j,\quad
 Q_n(X)=\sum_{r\in I}a_r X^r,\qquad 0\in I,
\]
for fixed bounded degree, integer nonzero coefficients on the support \(I\), and \(\max_r\log(2+|a_r|)=o(\log N)\). Assume \(P\mid Q_n(N)\), \(\gcd(P,N a_{\max I})=1\), and retain \(\log\operatorname{rad}(P)=o(\log N)\) explicitly: powerful divisors of a general polynomial value need not have this property. Suppose (2) holds or use the absorbed high-power hypothesis with the enlarged maximum block length \(a+b|I|\).

Expand into \(a_r N^r V_j\) and \(-PU_i\). Include the coefficient supports in the radical weight (at cost \(o(\log N)\)). For each \(j\) and \(r>0\) in \(I\), draw an edge from the block of \(a_0V_j\) to the block of \(a_rN^r V_j\), with integer weight \(r\). Its actual log increment is \(r\log N+\log|a_r/a_0|\). The bounded number of edges, within-block log differences \(o(\log N)\), and coefficient error \(o(\log N)\) force the integer signed weight of every undirected cycle to be zero. Grade blocks so each edge raises level by its weight. Multiplying block identities by the level monomials gives
\[
 Q_n(NT)G_C(T)=P F_C(T).
\]
The top coefficient of \(Q_n(NT)\) is a unit at every \(p\mid P\). Its minimum coefficient valuation at such a prime is therefore zero. Exactly the same content identity proves (4) and the denominator obstruction.

For example \(Q(X)=\prod_{i=1}^{k}(X+c_i)\), with fixed distinct positive integer shifts, allows \(P\) to be the product of powerful divisors of the actual shifted factorials: each divisor has subpower log height by checked abc. The roughness assumption ensures \(P\) is coprime to \(N\). A component with \(G_C(1)\ne0\) has \(F_C(T)\ne0\), and all the distinct roots \(-c_i/N\) of \(Q(NT)\) are roots of \(F_C\). Descartes' rule applied to \(F_C(-T)\) requires at least \(k+1\) nonzero coefficients. Thus at least \(k+1\) actual numerator terms are needed in that component, independently of denominator valuations and cancellation.

These results constrain bounded rational representations at actual factorial divisors, in particular at prime-square divisors. They do not prove an exclusion of unrestricted cofactors or squarefree infinitude.

## 7. Pointwise exclusion of all sufficiently deep rational-power numerators

The previous density bound can be strengthened to an all-row obstruction, without positivity, a bound on the owner depth, or a restriction to one or two denominator terms. The extra input is the mass of primes in the different valuation bands of the factorial.

**Theorem.** Fix positive integers \(a,b,d\) and a constant \(B\). Let \(Q_n(X)\in\mathbb Z[X]\) have degree between 1 and \(d\), nonzero constant coefficient, and \(\log(2+\max_r |a_r|)\le Bn\), where \(a_r\) are its coefficients. Let \(P\in\mathbb Q^\times\) have logarithmic prime-support weight \(o(\log(n!))\), uniformly in the family. In particular \(P=1\), or a positive integer divisor of \(Q_n(n!)\) with \(\log\operatorname{rad}(P)=o(\log(n!))\), is allowed. For all sufficiently large \(K\), uniformly over all integers \(K\) above a fixed threshold, and all sufficiently large \(n\), there is no representation
\[
 \frac{Q_n(n!)}{P}
   =\frac{\sum_{i=1}^{a}\alpha_i x_i^K}
          {\sum_{j=1}^{b}\beta_j y_j^K},
 \qquad x_i,y_j,\alpha_i,\beta_j\in\mathbb Q^\times,
 \qquad \sum_j\beta_j y_j^K\ne0,                                      \tag{10}
\]
where
\[
 \sum_i h(\alpha_i)\le Bn,\qquad
 \sum_{q\in\bigcup_j\operatorname{supp}(\beta_j)}\log q=o(\log(n!)).
\]
Here \(h(u/v)=\log\max(|u|,|v|)\) for reduced \(u/v\). In particular the denominator can consist of arbitrary fixed-length low-support rational terms (take \(y_j=1\)), signed rational \(K\)-th powers times fixed coefficients, or any mixture of these. Numerator and denominator heights, signs and cancellation are unrestricted apart from the stated coefficient conditions. The thresholds depend on the fixed term and degree bounds and on \(B\), not on the input heights, \(P\), or \(K\) beyond the stated lower threshold. The late-row cutoff for the little-\(o\) conditions is understood uniformly. The coprimality condition on \(P\) in Section 6 is not needed for this theorem, since we only use its polynomial grading, not its content identity.

For a single shifted factorial take \(Q_n(X)=X+c\), including a moving integer shift of logarithmic height \(O(n)\) provided the stated radical condition on \(P\) holds. For fixed \(c\ne0\), every actual prime-square divisor satisfies that radical condition by the checked abc bound. Products of finitely many fixed shifted factorials are covered by taking \(Q_n(X)=\prod_j(X+c_j)\) with the fixed nonzero shifts and \(P\) the product of actual powerful divisors as in Section 6. No assertion that a general cofactor admits representation (10) is made.

### 7.1. A rational factorial-root obstruction

Fix a number of terms \(s\), a level bound \(D\ge1\), and a coefficient-height allowance \(L\). Let \(0\le\ell_i\le D\) be integers, \(w_i,\gamma_i\in\mathbb Q^\times\), and \(\sum_i h(\gamma_i)\le Ln\). For sufficiently large \(K\), uniformly above a fixed threshold, and all late \(n\), a nonzero polynomial
\[
 H(T)=\sum_{i=1}^s \gamma_i w_i^K T^{\ell_i}
\]
cannot vanish at \(T=1/N\), where \(N=n!\).

Indeed expand the putative zero sum into its labelled terms \(\gamma_i w_i^K N^{-\ell_i}\), and partition minimally. At least one zero block contains a pair of distinct levels: otherwise every coefficient of \(H\) is separately zero. Retain such a block of at most \(s\) terms. Clear denominators and divide out the integer gcd, producing primitive nonzero integers \(A_i\) of projective log height \(h_0=\log\max|A_i|\). Choose \(A,C\) for the weak radical bound for every length from 3 through \(s\) (take \(A\ge1,C\ge0\)); a two-term block has height zero and satisfies the same estimate. The bad prime weight is at most \(\theta(n)+2Ln\), where \(\theta(n)=\sum_{q\le n}\log q\), since coefficient supports have weight at most twice their projective heights. At every other prime the differences of valuations are multiples of \(K\), and any prime in the primitive radical divides a coordinate to order at least \(K\). Thus for \(K\ge2As\) the weak radical inequality gives
\[
 h_0\le A\big(\theta(n)+2Ln+(s/K)h_0\big)+C
      \le \tfrac12 h_0+A(\theta(n)+2Ln)+C,
\quad
 h_0\le2A(\theta(n)+2Ln)+2C.                                          \tag{11}
\]

Select two terms in the block whose levels differ by \(e\in[1,D]\), retaining their indices \(i,j\). Fix an integer \(R\); later we take it large in terms of \(A,L\), but independent of \(n,K\). For \(K\ge2DR\), and a prime \(q\) in \(n/(r+1)<q\le n/r\) for \(1\le r\le R\), one has \(v_q(N)=r\) for all sufficiently large \(n\): the prime exceeds \(\sqrt n\). The valuation of the ratio of these coordinates is congruent modulo \(K\) to \(\pm er+v_q(\gamma_i/\gamma_j)\). As \(er\le K/2\), the distance of \(\pm er\) to \(K\mathbb Z\) is \(er\). Distance to a fixed lattice is 1-Lipschitz, so
\[
 |v_q(A_i/A_j)|\ge r-|v_q(\gamma_i/\gamma_j)|.
\]
The inequality still holds at primes in coefficient supports: we subtract the actual valuation error, rather than assuming those primes are absent. By the prime number theorem for each of the finitely many fixed bands, their sum of weighted \(r\)'s is
\[
 \sum_{r=1}^{R} r\big(\theta(n/r)-\theta(n/(r+1))\big)
   =n\sum_{r=1}^{R}\frac1{r+1}+o(n).
\]
The sum over all primes of \(|v_q(\gamma_i/\gamma_j)|\log q\) is at most \(2h(\gamma_i/\gamma_j)\le 2Ln\). On the other hand the corresponding sum for \(A_i/A_j\) is at most \(\log|A_i|+\log|A_j|\le2h_0\). Combining with (11) and \(\theta(n)\sim n\) yields
\[
 \sum_{r=1}^{R}\frac1{r+1}\le 4A(1+2L)+2L+o(1).
\]
The harmonic sum diverges. Choose a fixed \(R\) making this inequality impossible and then require \(K\ge\max(2As,2DR)\). This proves the claimed root obstruction, including arbitrary moving coefficients of logarithmic height at most \(Ln\). Importantly, the argument does not let \(R\) grow with \(n\), so no uniform prime number theorem in moving bands is required.

The same proof allows some \(w_i^K\) to be replaced by arbitrary nonzero rational factors with joint support weight \(o(n)\) and no height cap. Include their primes in the bad set in (11) at cost \(o(n)\); omit those primes from the fixed floor bands, losing at most \(R\,o(n)\) weight. This version requires support \(o(n)\), not merely \(O(n)\): the latter could contain the full factorial support and cancel the obstruction. Equivalently, in the main version one only needs the moving coefficient *height* bound, not a bound on the heights of the rational powers.

There is also a quantitative version that allows much larger moving exponents and coefficients. Write \(R_\gamma\) for the log weight of the joint coefficient support and \(V_\gamma=\max_{i,j}\sum_{q\le n}|v_q(\gamma_i/\gamma_j)|\log q\). Suppose the terms are powers with all exponent pairwise gcds at least \(K_0\) (for a common exponent take \(K_0=K\)), with the same absorption threshold as above. Let
\[
 R=\left\lfloor\min\left(\frac{K_0}{4D},\frac n2\right)\right\rfloor\ge1.
\]
For \(n/R<q\le n\), Legendre's formula gives \(\lfloor n/q\rfloor\le v_q(N)\le n/(q-1)\le2n/q<2R\). Hence \(D v_q(N)\le K_0/2\) and the valuation-difference argument still applies, with \(v_q(N)\) in place of the fixed band index. The standard Mertens estimate \(\sum_{q\le z}(\log q)/q=\log z+O(1)\) gives, uniformly in this range of \(R\),
\[
 \sum_{n/R<q\le n} v_q(N)\log q
 =n\log R+O(n).
\]
Indeed the lower bound replaces floors by their arguments at a loss at most \(\theta(n)=O(n)\), and the upper bound uses \(n/(q-1)\) in place of \(n/q\), at a cost \(O(n)\) from the convergent sum \(\sum_q\log q/(q(q-1))\). For completeness, the stated Mertens estimate follows by writing \(\log(\lfloor z\rfloor!)=\sum_{q^j\le z}\lfloor z/q^j\rfloor\log q\), dividing by \(z\), and using Chebyshev's bound \(\sum_{q^j\le z}\log q=O(z)\) to control floor errors. Terms with \(j\ge2\) contribute a bounded amount, and Stirling gives \(\log z+O(1)\). Combining with the absorbed bound \(h_0\le2A(\theta(n)+R_\gamma)+2C\) and the ratio-height bound yields the necessary inequality
\[
 n\log R\le 4A(\theta(n)+R_\gamma)+V_\gamma+O(n).                     \tag{12}
\]
Constants in the \(O(n)\) term are independent of \(K_0\), moving coefficient heights and \(R\). This also clarifies the role of coefficients of enormous height: only their joint prime support and the relative valuations at factorial primes appear in (12), not their heights at other primes. For example, coefficients can contain arbitrary powers of rough owner primes, provided the relevant joint support remains small and their other factors satisfy the relative-valuation bound.

For the fixed-threshold theorem, the coefficient-height bound can thus be replaced by \(R_\gamma+V_\gamma=O(n)\), with a fixed implied constant: choose a sufficiently large fixed threshold and let \(n\) grow. In the full theorem this permits numerator coefficients with joint support and pairwise relative factorial-prime valuation variation \(O(n)\); the bounded-height polynomial remainders add only \(O(n)\) to both costs. For instance arbitrary powers of a rough prime \(p\) with \(\log p=O(n)\) can occur in these coefficients, without an exponent cap.

In particular if \(K_0\ge n^\epsilon\) for a fixed \(\epsilon>0\), both \(R_\gamma=o(\log N)\) and \(V_\gamma=o(\log N)\) suffice for a contradiction. A sufficient condition for these is \(\sum_i h(\gamma_i)=o(\log N)\). By the same polynomial-remainder proof in Section 7.2, this gives the stronger moving-coefficient version of (10) in the polynomially growing exponent regime: replace the two \(O(n)\) height bounds on \(Q_n\) and the numerator coefficients by \(o(\log N)\), uniformly. The bounded number of rational remainder operations preserves the latter height bound, so (12) applies to the resulting root relation. More generally the displayed quantitative inequality applies to arbitrary growing \(K_0\) once the support and relative-valuation costs are compared to \(n\log R\). This version does not assert uniformity for unpowered exceptions of support \(o(n)\) at growing \(R\): the loss from omitting them can be as large as \(2R\) times their support. The exact omission weight \(\sum_{q\in S,\,n/R<q\le n}v_q(N)\log q\), for the unpowered support \(S\), may instead be added to the right side of (12).

### 7.2. Mixed absorption and the polynomial root

Expand (10) just as in Section 6 into the \(a+b|I|\) labelled terms. Outside the prime supports of \(N,P\), the coefficients \(a_r,\alpha_i,\beta_j\), all differences of valuations are multiples of \(K\). The union of these bad supports has logarithmic weight \(o(\log N)\): the two \(O(n)\) coefficient-height costs are \(o(n\log n)\), and the denominator and \(P\) supports satisfy the displayed assumptions. Applying the primitive-coordinate absorption to each minimal zero block, with the enlarged term bound \(a+b(d+1)\), shows that each within-block log-size difference is \(o(\log N)\), uniformly with \(K\) above the absorption threshold. The weighted graph argument now proves
\[
 P F_C(T)=Q_n(NT)G_C(T)
\]
exactly as in Section 6. The weighted levels have span bounded in terms of \(b,d\), for instance by \(bd^2\), since a simple path uses at most \(bd\) edges each of weight at most \(d\). Choose a component with \(G_C(1)\ne0\); its \(F_C\) is a nonzero polynomial and is a labelled sum of at most \(a\) monomials of the prescribed numerator type.

There is a rational reduction even when \(Q_n\) has no rational root. In the quotient algebra \(\mathbb Q[S]/(Q_n(S))\), each \(S^\ell\) is nonzero: \(S\) is invertible because \(Q_n(0)\ne0\). Let \(r_{\ell,k}\) be the coefficient of \(S^k\) in the standard remainder of \(S^\ell\), using \(0\le k<\deg Q_n\). The levels \(\ell\) are bounded, so computing their remainders takes a bounded number of rational polynomial operations on the coefficients \(a_r\). The elementary sum, product and quotient height inequalities give \(h(r_{\ell,k})=O_{b,d,B}(n)\) whenever a remainder coefficient is nonzero.

We have \(Q_n(S)\mid F_C(S/N)\) by the graded identity. Choose a level \(\ell_0\) with \([T^{\ell_0}]F_C\ne0\), and choose \(k\) with \(r_{\ell_0,k}\ne0\). Reducing \(F_C(S/N)\) modulo \(Q_n(S)\) and taking that basis coordinate gives
\[
 \sum_i r_{\ell_i,k}\alpha_i x_i^K N^{-\ell_i}=0.
\]
Discard labels with zero \(r_{\ell_i,k}\). The polynomial \(\sum_i r_{\ell_i,k}\alpha_i x_i^K T^{\ell_i}\) is not identically zero because its coefficient at \(\ell_0\) equals \(r_{\ell_0,k}[T^{\ell_0}]F_C\ne0\). It has bounded degree and term count and coefficient-height sum \(O_{a,b,d,B}(n)\). Section 7.1 therefore forbids its having root \(1/N\), proving the theorem.

### 7.3. Larger classes of exponents and rational expressions

A common exponent \(K\) can be replaced by separate positive integer exponents on the numerator and denominator powers, provided each exponent and each pairwise greatest common divisor of exponents exceed a sufficiently large fixed threshold. No lower bound on the greatest common divisor of *all* exponents is necessary. In fact the absorbed radical estimate only needs that each nonzero difference of valuations at a good prime is a multiple of some integer at least the threshold; for two powered terms this follows from their exponent gcd. A good-prime valuation of a low-support unpowered term is zero, so a difference involving such a term is either zero or a multiple of the powered term's exponent. For the cross-level pair in Section 7.1, use the gcd of its two exponents in place of \(K\); if only one term is powered use that exponent. When both terms are unpowered but have joint support \(o(n)\), omit that support from the fixed bins and the difference before the coefficient error is exactly \(\pm er\). The same estimates prove the assertion, including exponents varying with \(n\).

In particular there is no representation (10) with sufficiently deep common powers in which some numerator power factors are instead arbitrary rationals of joint support \(o(n)\), without height restrictions. Include their primes in the initial bad support and use the last paragraph of Section 7.1 after taking the remainder coordinate. The denominator unpowered factors still need only have support \(o(\log N)\).

For example, a fixed rational function of any fixed number of variables evaluated at rational \(K\)-th powers has precisely the numerator and denominator form in (10) after expanding its monomials. Thus no such rational-function image captures the shifted-factorial quotient for all late rows, with \(K\) sufficiently large in terms of the fixed expression. The assertions are **representation obstructions**. No argument makes unrestricted actual cofactors have bounded-complexity high-power representations, so none of these results rules out a generic singleton square owner.


### 7.4. Sharp leading coefficient cost for a factorial binomial

For a binomial \(Q_n(S)=S^d+c_n\) with fixed \(d\ge1\), nonzero integer \(c_n\) of height \(O(n)\), the quantitative obstruction has a sharp leading term. Retain the bounded numerator and denominator term counts and the denominator-support and multiplier hypotheses of (10). In place of a bound on numerator coefficient heights, assume only that their joint prime-support weight is \(O(n)\). Let
\[
 V_\alpha=\max_{i,j}\sum_{q\le n}|v_q(\alpha_i/\alpha_j)|\log q .
\]
For powered numerator and denominator terms with common exponent \(K\) (or exponents and pairwise gcds at least \(K_0\)), once the fixed absorption threshold is met, every such representation must satisfy
\[
 \boxed{\quad V_\alpha\ \ge\
 d\,n\log\min(K_0,n)-O(n).\quad}                                    \tag{13}
\]
For a common exponent use \(K_0=K\). Constants depend on the fixed counts, \(d\), and the allowed \(O(n)\) support and shift-height constants, not on the exponent or the individual coefficient heights. No such sharp claim is made here for unpowered numerator exceptions.

Indeed the mixed absorption and grading continue to hold with the support assumption. In the remainder argument the nonzero coefficient \(r_{\ell,k}\) is present only if \(\ell\equiv k\bmod d\); it is then \((-c_n)^{(\ell-k)/d}\). Thus any cross-level pair in the resulting root relation has gap at least \(d\), rather than one. In (12) the lower bound on its valuation difference becomes \(d\,v_q(N)\) minus the coefficient valuation error. The new coefficients have joint support \(O(n)\) and their pairwise relative factorial-prime valuation variation is at most \(V_\alpha+O(n)\), since the extra factors are bounded powers of \(c_n\). The absorbed height bound is \(O(n)\). The argument for (12) therefore gives \(V_\alpha\ge d\,n\log R-O(n)\); our choice of \(R\) has \(\log R=\log\min(K_0,n)-O_{b,d}(1)\), as required.

This leading coefficient cannot be improved merely by this representation obstruction, even at an actual prime-square divisor. For a common exponent \(K\), define
\[
 x=\prod_{q\le n}q^{\lfloor d\,v_q(N)/K\rfloor},\qquad
 C_{K,d}=\prod_{q\le n}q^{d\,v_q(N)\bmod K}.
\]
Then
\[
 \frac{N^d+c_n}{P}=\frac{C_{K,d}\,x^K+c_n\,1^K}{P\,1^K}.
\]
This is a qualifying two-numerator-term, one-denominator-term representation with coefficient support \(O(n)\), denominator support as assumed, and
\[
 V_\alpha=\log C_{K,d}+O(\log(2+|c_n|))
          =d\,n\log\min(K,n)+O_d(n)+O(\log(2+|c_n|)).
\]
To check the second equality uniformly for \(K\ge2\), take \(R'=\min(K/(2d),n/2)\). For \(K\) in a bounded range (depending on \(d\)), both sides are \(O_d(n)\) by the bound on each remainder exponent. Otherwise, for \(q>n/R'\) the strict inequality \(d\,v_q(N)<K\) follows from Legendre's upper bound as before, so these large primes contribute their full \(d\,v_q(N)\) to \(\log C_{K,d}\). This contribution equals \(d n\log R'+O_d(n)\) by the same uniform Mertens estimate. The omitted primes \(q\le n/R'\) contribute at most \(K\theta(n/R')=O_d(n)\) when \(R'=K/(2d)\). When \(R'=n/2\), only \(q=2\) can be omitted, with contribution at most \(d v_2(N)\log 2=O_d(n)\). This proves the claimed asymptotic and the sharpness of (13) in the class of representations with at least two numerator terms allowed. The construction explicitly contains the necessary large factorial-prime coefficient variation; it provides no bounded-complexity representation with all coefficients of subthreshold variation.


There is also an exact coefficient-class constraint behind (13). In the retained cross-level minimal block under the \(O(n)\) coefficient-support assumption, the rational ratio of two distinct-level terms has height \(O(n)\) by (11), independently of their power-root heights. Absorbing the bounded-height remainder coefficients into that ratio gives
\[
 \alpha_i/\alpha_j=N^{\ell_i-\ell_j}\,u\,z^g,\qquad
 h(u)=O(n),\quad z\in\mathbb Q^\times,
\]
for some distinct-level pair, where \(g\) is the gcd of its two exponents (the common exponent in the common-power case). This follows by dividing the exact two labelled terms in the block; their raw powered-factor ratio is a \(g\)-th power. For a binomial the level difference is a nonzero multiple of \(d\). In particular the centered residues modulo \(g\) of the difference between the coefficient-ratio valuations and the factorial-ratio valuations have total weighted absolute value \(O(n)\). The coefficient variation must match a factorial valuation profile up to this bounded error, not just be large in aggregate.

For any polynomial divisible by a fixed-degree nonconstant polynomial in \(S^e\) with nonzero constant term and coefficients of height \(O(n)\), one can reduce the graded numerator modulo that factor instead. Remainder coordinates then retain only levels in the same congruence class modulo \(e\), so the same proof gives the lower bound (13) with \(e\) in place of \(d\). The displayed matching upper bound is established for the binomial itself, not for general products.
