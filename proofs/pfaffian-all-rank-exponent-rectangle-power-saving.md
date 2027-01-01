# Power-saving common-divisor bound on an exponent rectangle (arbitrary fixed rank)

1 January 2027. This note strengthens [the earlier logarithmic rectangle bound](arbitrary-exponent-rectangle-shared-gcd.md) by combining an elementary determinant gap with the block form of the Pfaffian counting theorem. It does not resolve the squarefree-infinitude question in Erdős #1102. Fixed s≥2. Let a_1,...,a_s>1 be multiplicatively independent integers, and u_i,b_i nonzero fixed integers. For every ε>0 there exists κ=κ(s,ε)>0 such that for all large X one can delete O(X^ε) coordinate values from each [1,X]∩Z and then, simultaneously for every remaining tuple,
\[
 \log \gcd_i |u_i a_i^{n_i}-b_i| \ll X^{1-\kappa}.
\]
Constants may depend on the fixed integers, s and ε. The underlying polynomial fibre lemma applies with arbitrary real coefficients and its bound is independent of coefficient size.

## 1. Coefficient-independent polynomial fibre lemma in any fixed dimension

For fixed s there is C_s such that every nonzero real polynomial P(T_1,...,T_s) of individual degree ≤m has the property that all integer tuples n in [-X,X]^s satisfying P(a_1^{n_1},...,a_s^{n_s})=0 lie in a union of at most O_s((m+1)^{C_s}(1+\log X)^{C_s}) coordinate hyperplanes n_i=k. The hyperplanes and coordinate depend on P. A nonzero constant P is trivial.

Put F(x)=P(exp(x_1 log a_1),...,exp(x_s log a_s)). Its zero set inside the open box (-X-1,X+1)^s is restricted sub-Pfaffian of fixed format depending only on s, chain length s, chain differential degree 1, defining degree O_s(m+1). For example the chain functions exp(x_i log a_i) are analytic on all R^s and their derivatives are constants times themselves in their own coordinate and zero in others. Coefficients and box widths do not enter the format/degree bound. Apply G. Binyamini, D. Novikov and B. Zak, *Wilkie's conjecture for Pfaffian structures*, Annals of Mathematics 199 (2024), 795–821, DOI 10.4007/annals.2024.199.2.5, Theorem 2 (author PDF https://www.wisdom.weizmann.ac.il/~dnovikov/Papers/Pfaff_Wilkie.pdf; arXiv:2202.05305), with rational degree g=1 and height X+1. It covers the rational points of height ≤X+1 by poly_s(m+1,log(X+1)) basic blocks B contained in the zero set. Each B is connected C^1 regular and is contained in a connected regular semialgebraic set S of the same dimension, bounded semialgebraic format and degree poly_s(log(X+1)).

By invariance of domain for embedded manifolds of the same dimension, B is relatively open in S. A sign-invariant analytic cylindrical algebraic decomposition decomposes S into poly_s(log(X+1)) connected Nash cells of bounded ambient dimension. This uses the standard fixed-dimensional CAD complexity (number·degree)^{2^{O(s)}} and, if a bounded-format semialgebraic description involves projections, fixed-format quantifier elimination before CAD. A Nash cell is a connected real-analytic semialgebraic embedded manifold; see Michel Coste, Real Algebraic Sets, §1, https://perso.univ-rennes1.fr/michel.coste/polyens/RASroot.pdf, and S. Basu's Algorithms in real algebraic geometry survey, https://www.math.purdue.edu/~sbasu/raag_survey2011_final-sep4-2014.pdf. For every Nash cell U meeting B, B∩U is relatively open and nonempty in U. Real analytic continuation shows F=0 identically on U.

Write F as ∑_{j∈J} c_j exp(ℓ_j(x)), where ℓ_j(x)=∑_i j_i x_i log a_i, all c_j≠0 and distinct integer j. A zero-dimensional U contributes at most one grid point. On any positive-dimensional U on which F vanishes, at least one difference ℓ_j−ℓ_k must be constant. Here is a direct justification. If every such difference is nonconstant, each differential is nonzero on an open dense part of the connected analytic U. Pick a point in their common open dense part; choose a tangent vector avoiding each of the finitely many kernels. A local Nash coordinate chart and a straight line in the chart yield a Nash arc on which every difference remains nonconstant. The coordinate functions on this arc are algebraic over R(t). Pass to the smooth compact complex algebraic curve obtained from the normalization of their common finite function field over C(t); the functions ℓ_j restrict to meromorphic functions f_j, all pair differences nonconstant. Their exponential functions are linearly independent over the meromorphic function field: otherwise choose a relation with the fewest terms and normalize one term to 1. Differentiation gives a relation with fewer terms whose coefficients must all vanish, so each other normalized coefficient b_i satisfies db_i/b_i=−d(f_i−f_1). The left side has at most simple poles, whereas the differential of a nonconstant meromorphic function on a compact curve has a pole of order ≥2. Contradiction. The relation on a small complex arc follows from real analyticity, and all meromorphic identities then hold globally. This proves the assertion.

For a pair with constant difference, any two integer points n,n' on U satisfy ∏_i a_i^{(j_i−k_i)(n_i−n'_i)}=1. Multiplicative independence forces n_i=n_i' for every supported index. Choose one nonzero index j_i−k_i. If U contains an integer point, that coordinate is fixed at one integer value; otherwise U need not be counted. Multiplying the polynomial numbers of blocks and cells proves the fibre lemma.

## 2. One exceptional subspace per small exponent cell by an elementary determinant

First consider the comparable dyadic box; §4 extends this to the full rectangle.

Use the earlier proof's setup with C=∑log a_i. Let 0<τ<1, m=ceil((16C/τ)^{1/(s−1)})+1, R=(m+1)^s−1, so Rτ≥16mC. Consider tuples n_i∈[X,2X] and log G≥τX with G=gcd_i |u_i a_i^{n_i}−b_i|. Set v_j=∏(u_i a_i^{n_i}/b_i)^{j_i}, y_j=(v_j−1)/G, nonzero multiindices j∈{0,...,m}^s; set y_0=0. The integer vector with coordinates (∏ b_i^{j_i}) y_j is primitive since its unit-index coordinates have gcd one. Thus for the finite set S of infinity and all prime divisors of ∏a_i u_i b_i, y is S-integral and ∏_{q∈S finite} ||y||_q is between 1 and exp(O(m)). The lower bound follows from primitivity at each prime and |∏ b_i^{j_i}|_q≤1. The upper bound follows from integrality after multiplication by those denominators. Let H(y)=∏_v||y||_v. It equals the product over S. At q|a_i the q-valuation of G is bounded uniformly for large n_i, since v_q(u_i a_i^{n_i}−b_i)=v_q(b_i) eventually.

Partition (n_i/X) into cells of side δ=τ/(16mC), lower endpoints θ_i≥1. There are O_s((m/τ)^s) cells. In a given cell define M=m∑ θ_i log a_i ≤2mC. Let J_max=(m,...,m). Take real coordinate forms y_j, j≠0, and finite forms y_j−y_{J_max}, j≠J_max, including j=0. Form coefficient matrices are unimodular. Real and finite row weights are
\[
w_{j,\infty}=\sum_i(m-j_i)\theta_i\log a_i,\quad
w_{j,q}=\sum_i j_i\theta_i v_q(a_i)\log q.
\]
The real index excludes 0; the finite index excludes J_max. Their total W=(R−1)M. This follows by summing over the indices at infinity and over all q|a_i, using ∑_q v_q(a_i)log q=log a_i. Fixed denominators and coefficients contribute O(m) to the log ratios. For each actual exceptional column y in this cell, uniformly in row and place,
\[
 \log (|L_{j,v}(y)|_v/||y||_v)\le-Xw_{j,v}+O(m+1),
\quad
 \log H(y)\le X(M-\tau+\delta mC)+O(m+1).
\]
At infinity the largest-index monomial dominates every other in size for large X, and the dependence of the ratio is bounded by the coordinate difference times n_i. At finite q use the numerator v_j−v_{J_max}, the minimum valuation bounds of the two monomials, v_q(G)=O(1) if q divides a base, and ||y||_q≥1. At q dividing no base the weight is zero and ratio ≤1. All constants depend only on the fixed bases and coefficients. The height estimate follows from the largest real term divided by G, with finite product ≤exp(O(m)). No normalization by log H and no Subspace Theorem is needed.

Suppose there are R linearly independent rational columns y^{(1)},...,y^{(R)} in this same cell. Let Δ be their determinant. Apply the unimodular matrix of forms at each place and expand the determinant. The real triangle inequality introduces R! and each finite place uses ultrametric maximum. Thus
\[
 \prod_{v∈S}|\Delta|_v\le R!\left(\prod_{h=1}^R H(y^{(h)})\right)
             \exp(-XW+O(R(m+1))).
\]
The row weights do not depend on the column, so the exponent sum is exact. Substituting height bounds, the log right-hand side is at most
\[
 X[M-R\tau+R\delta mC]+O(R(m+1)+R\log R).
\]
Here M≤Rτ/8 and δmC=τ/16; so the main term is ≤−(13/16)RτX. If Xτ≫m+log R, with a sufficiently large fixed implied constant, the log bound is negative. On the other hand nonzero Δ is rational and S-integral, so at places outside S its absolute value is at most 1; the product formula implies ∏_{v∈S}|Δ|_v≥1. Contradiction. All exceptional columns in each cell therefore span a single proper rational subspace. A nonzero rational linear form on that subspace gives a nonzero polynomial relation in a_i^{n_i}, of individual degree ≤m, by multiplying through by G. Nonzero nonconstant-index coefficients cannot cancel since monomials distinct.

## 3. Power saving in the dyadic box

Apply the lemma of §1 to the polynomial for each cell, with 2X in the height parameter. The total count of excluded coordinate values is
\[
 \ll (m/\tau)^s (m+1)^{C_s}(1+\log X)^{C_s}.
\]
Choose τ=X^{−κ}; then m=O(X^{κ/(s−1)}), and this count is O(X^{ε}) for sufficiently small κ>0: it suffices that κ[s^2+C_s]/(s−1)<ε, and κ< (s−1)/s for the determinant size threshold Xτ≫m. For sufficiently large X all relevant thresholds hold uniformly. Collect coordinate hyperplanes separately as E_i(X); the remaining full product obeys the stated bound. Each prime exponent set also retains relative density one for ε<1.

For shifted powers take u_i=1 and b_i=−c_i. The result bounds the full common gcd and hence all repeated prime powers shared across independent bases, with arbitrary comparable exponents from the remaining separate density-one sets. This does not bound a prime that appears on just one sequence. In particular it does not close the isolated square-divisor owner obstruction in #1102.

## 4. Full rectangle, without comparability

First delete the finitely many exponent values for which u_i a_i^{n_i}=b_i, at most one in each coordinate. For the remaining n_i∈[1,X], an exceptional common divisor log G≥τX forces n_i log a_i≥τX−O(1), so uniformly n_i≥τX/(2C) for sufficiently large X. Restrict the exponent-ratio cells to [τ/(2C),1]^s; lower endpoints are at least τ/(2C) and M≤mC. The absolute row-weight determinant did not require a positive constant lower bound on each nonzero weight or a lower bound for log H. Its only needed estimates are top-monomial dominance, which is uniform as every n_i tends to infinity, the bounded finite valuations of G at the base primes (again n_i→∞), and the cell upper bound on the real height. All hold on this restricted box because Xτ≫m+log R. The identical determinant computation gives one proper subspace per cell. There are no more cells than before, and the polynomial fibre lemma applies as stated. Thus the same choice of κ proves the theorem for the whole independent rectangle [1,X]^s.

AI-assisted proof note; the arithmetic determinant, Pfaffian block invocation and polynomial fibre argument were separately checked internally. Further external review is welcome. No priority claim or assertion of publication-level novelty.
