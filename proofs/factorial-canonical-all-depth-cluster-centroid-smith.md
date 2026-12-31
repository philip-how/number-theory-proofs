# Exact all-depth simultaneous Smith exponents via Galois cluster centroids

Generalization beyond the depth-two Newton classification. This computes the canonical local log-lattice Smith list at arbitrary actual owner depth by finite root-cluster optimization, with no assumed cofactor profile. It is a structural theorem, not an owner exclusion.

## Setup

Retain canonical \(G_n(T)=\prod_{k=1}^n(T+k)+c\), large n, fixed signed c≠0, exterior \(p>n+1\) actual owner of depth \(e=v_p(G_n(0))>0\). Let F be the monic positive Hensel factor corresponding to T=0 modp, degree t≥1, \(F\bmod p=T^t\), \(v_p F(0)=e\). It is separable; all its roots \(\alpha_1,\ldots,\alpha_t\) in a finite splitting field L/Q_p have strictly positive valuation. As above put \(A=\mathbf Q_p[T]/F=\prod K_i\), α the class of T, \(R=\mathbf Z_p[\alpha]\), \(O=\prod O_{K_i}\), \(\mathfrak m=\prod\mathfrak m_{K_i}\). Since p>t, local fields tame and no cluster size divisible by p. The prior canonical full log-lattice theorem (also valid for this semisimple A) identifies the common integer-label log span with αR. We compute the full Smith list of αR inside \(\mathfrak m\).

## 1. Weighted valuation and monic optimum basis

For any polynomial h over Q_p of degree<t define
\[
 w(h)=\min_{1\le i\le t}\bigl(v_p(\alpha_i)+v_p(h(\alpha_i))\bigr)
     =v_{\min}(\alpha h(\alpha)\in A).
\]
Use v_p(p)=1 and v_p(0)=+∞. This weighted function is finite for nonzero h degree<t, because h cannot vanish at all roots. It obeys w(uh)=v_p(u)+w(h) for scalar u, and nonarchimedean triangle inequality w(h_1+h_2)≥min(w(h_1),w(h_2)), equality when the two differ.

For k=0,...,t−1 let
\[
 W_k=\max_{\substack{h\in \mathbf Q_p[T]\\h\ {\rm monic},\ \deg h=k}} w(h).
\tag{1}
\]
The maxima exist and can be attained by integral monic h_k, as proved via cluster centroids below; for now take such maximizers. Alternatively boundedness follows from interpolation at k+1 distinct roots (leading coefficient 1 cannot be arbitrarily p-divisible in Lagrange formula), and values form a discrete lattice because evaluations lie in fixed finite L. Integral maximizers from §3 are exact, not approximations.

The basis \(h_0,\ldots,h_{t-1}\) is **reduced** for w:
\[
 w\left(\sum_{k}u_k h_k\right)=\min_k(v_p(u_k)+W_k)
 \qquad (u_k\in \mathbf Q_p,\text{ not all zero}).
\tag{2}
\]
Proof by contradiction: if cancellation strictly raises the minimum M on the right, let j be the highest index attaining M. Every term at higher index has w>M; subtracting them leaves the truncation through j with w>M. Divide truncation by its nonzero leading coefficient u_j. This is monic degree j with w>M−v_p(u_j)=W_j, contradicting maximum. This works even for semisimple A and multiple equal valuations.

Monotonicity with a strict gap:
\[
 W_{k+1}\ge W_k+\min_i v_p(\alpha_i)
\]
because T h_k is monic degree k+1 and evaluated weighted valuation increases at least the minimum root valuation. Thus W_k strictly increasing, although their integer floors may repeat.

## 2. Exact Smith exponents from W_k

Let
\[
 s_k=\lceil W_k\rceil-1\quad (k=0,\ldots,t-1).
\tag{3}
\]
These are nonnegative and nondecreasing because W_k>0 (all α_i positive and at least T^k candidate). Since each h_k monic with integral coefficients, the elements α h_k(α) form a Z_p-basis of αR via unitriangular change from α,...,α^t. Normalize each by \(p^{s_k}\):
\[
 b_k=\alpha h_k(\alpha)/p^{s_k}.
\]
Its minimum p-valuation is \(W_k-s_k\in(0,1]\), so b_k lies in \(\mathfrak m\). Formula (2) says these elements are reduced for the minimum valuation on A itself. For arbitrary \(x=\sum u_k b_k\in A\), we have \(x\in\mathfrak m\) iff all \(v_p(u_k)+(W_k-s_k)>0\). Since \(v_p(u_k)\) integers (or ∞), and \(W_k-s_k\in(0,1]\), this is iff all \(u_k\in\mathbf Z_p\). Thus the b_k are exactly a Z_p-basis of \(\mathfrak m\), and (3) is the complete Smith list of αR⊂m.

Consequently the full common integer-label local Kummer image at cyclotomic lift level a≥1 has exactly
\[
 \boxed{\quad p^{\,\sum_{k=0}^{t-1}\max(0,a+1-\lceil W_k\rceil)}.\quad}
\tag{4}
\]
No separate local-rank multiplication: this is the diagonal localization size, by the simultaneous log-lattice theorem.

## 3. Finite exact computation using only cluster centroids

Let \(\mathcal C\) be the root-cluster tree: all nonempty subsets of \(\{\alpha_i\}\) obtained as intersection with a closed nonarchimedean disc containing a root. Equivalently clusters \(\{\alpha_i:v_p(\alpha_i-\alpha_j)\ge d\}\) for some root α_j and real threshold d, including singleton and whole set. Any two intersecting clusters nested by ultrametric, so this finite laminar tree has ≤2t−1 elements (every nonsingleton has at least two maximal proper subclusters). For cluster C define centroid
\[
 \bar C=|C|^{-1}\sum_{\alpha\in C}\alpha\in O_L.
\]
It is integral because p>t≥|C|, and it transforms equivariantly under Gal(L/Q_p).

Take any monic polynomial h∈Q_p[T] degree k<t and write its root multiset \(\{\beta_j\}\) in an algebraic closure (could be outside L, repeated, or nonintegral). For one β define \(M=\max_i v_p(\beta-\alpha_i)\), and its closest subset \(C_\beta=\{\alpha_i:v_p(\beta-\alpha_i)=M\}\). If M=∞, C is singleton β itself. Otherwise this is a cluster: choose α_0 attaining M; α_i∈C iff \(v_p(\alpha_i-\alpha_0)\ge M\), since α outside has distance to α_0 exactly its smaller distance to β. For every α_i∈C, centroid is at least as close to β and to α_i:
\[
 v_p(\bar C-\beta)\ge M,\qquad v_p(\bar C-\alpha_i)\ge M
\]
because average of differences of valuation≥M does not lower valuation when |C| p-unit. For α_i outside C, its difference from centroid has exactly the old smaller valuation by ultrametric. Thus **replacing β by \(\bar C_\beta\)** weakly increases \(v_p(\alpha_i-\beta)\) simultaneously at every root α_i.

Replace every β_j in h by its corresponding centroid, with multiplicity. The replacement is equivariant for absolute Galois group over Q_p (it preserves v_p and permutes α_i), so new monic polynomial h' has Galois-invariant roots, all in fixed L and integral; hence h'∈Z_p[T]. Its degree stays k and all valuations \(v_p(h'(\alpha_i))\ge v_p(h(\alpha_i))\), giving \(w(h')\ge w(h)\). There are finitely many centroid multisets of prescribed degree, so this proves existence and integrality of maxima in (1). Moreover the multiset of chosen **clusters themselves** is Galois-invariant by equivariance (even if centroids coincide across different clusters), so multiplicity is uniform on Galois cluster orbits.

Write \(\mathcal O_1,\ldots,\mathcal O_b\) for Gal(L/Q_p)-orbits of clusters, with sizes d_ν=|Oν| and valuation coefficients
\[
 C_{i,\nu}=\sum_{C\in\mathcal O_\nu}v_p(\alpha_i-\bar C)
\]
possibly +∞ (all values nonnegative; a zero multiplicity times ∞ interpreted as 0/omitted). Then the exact formula is
\[
 \boxed{\quad
 W_k=\max_{\substack{m_\nu\in\mathbf Z_{\ge0}\\
                    \sum_\nu d_\nu m_\nu=k}}
     \min_i\left( v_p(\alpha_i)+\sum_\nu m_\nu C_{i,\nu}\right).
 \quad}                                                    \tag{5}
\]
Indeed any h can be improved to such centroid-orbit product, as above, and every displayed nonnegative multiplicity vector gives an admissible rational integral monic polynomial by its invariant multiset. The degree condition always feasible (whole-root cluster orbit has size1, can repeat it). Values remain finite after min because degree k<t, even if some roots are centroids. Formula (5), followed by (3), gives a finite exact Smith computation from cluster geometry and centroid distances for every actual depth, not merely generic Newton residuals. It involves no optimization over arbitrary p-adic coefficient space.

The minimum over i can also be taken over one representative from each Galois leaf orbit (irreducible factor of F), because coefficients C_{i,ν} and vα_i are invariant under moving i within orbit.

## 4. Fixed-depth number of variables is logarithmic in t

Let l be number of Galois leaf orbits (irreducible local factors), so \(l\le e\) because each field K_i contributes positive integer \(f_i w_i\) to total depth e. Cluster-orbit count is much smaller than 2t−1 for fixed e:
\[
 b\ \le l(1+\lfloor\log_2 t\rfloor+(l-1))
       \ \le e(\lfloor\log_2 t\rfloor+e).
\tag{6}
\]
To see this, choose one representative leaf from each orbit. Every cluster orbit has a member containing one chosen representative (send any leaf in a cluster to its representative). Along the chain of clusters containing representative α from orbit L₀, each cluster C intersects L₀ in a nonempty block of the transitive permutation action on L₀: distinct translates of C are disjoint or equal because they are clusters of equal size, hence their intersections with L₀ are disjoint or equal. A nested proper shrink of intersection with L₀ therefore reduces its size by at least factor2 (sub-block sizes divide larger block size, via transitivity of stabilizer; or partition into translates). There are ≤floor(log₂t) such steps.

If consecutive proper clusters C'⊂C have SAME intersection with L₀, then C' is invariant under the stabilizer of C: any translate under that stabilizer still contains same full nonempty L₀ intersection, and is cluster of equal size so must coincide. The stabilizer of C acts transitively on each nonempty intersection of C with any Galois leaf orbit, because an automorphism sending two roots of that orbit in C to one another also sends C to an intersecting equal-size cluster and thus to itself. So invariant C' contains each such orbit intersection either entirely or not at all. The strict shrink must lose at least one entire other-orbit intersection, permanently. There can be ≤l−1 such unchanged-L₀ steps. Add initial cluster and sum over representatives to get (6).

Thus for fixed actual depth e, exact optimization (5) uses O_e(log t) cluster-orbit variables and ≤e target inequalities. Naive enumeration of m_ν≤t has \(t^{O_e(\log t)}\) possibilities over all degrees, a finite quasipolynomial combinatorial search after local cluster data supplied; this is not a claimed efficient arithmetic algorithm to obtain root data from n,p when depths huge. No bound on the numerical centroid valuations needed. The number of roots t may still grow with n, but orbit count exploits actual depth.

## 5. Exact aggregate check from ramification/discriminant

The fractional residual values \(r_k=W_k-s_k\in(0,1]\) have an exact known multiset: for each local field K_i of ramification index e_i,residue degree f_i, the values j/e_i, j=1,..,e_i each repeated f_i, combined over components. Indeed normalized reduced basis b_k gives on \(\mathfrak m/p\mathfrak m\) an F_p basis adapted to minimum-valuation filtration by (2): combinations of basis vectors with coefficients units have minimum equal to smallest r_k among them, so the dimension at each grade counts precisely that grade's basis elements. The product local algebra has the stated graded dimensions because \(\mathfrak m_{K_i}/p\mathfrak m_{K_i}\) has integral valuations 1,..,e_i each graded dimension f_i.

Thus \(\sum r_k=(t+\sum f_i)/2\). The prior elementary identity \(\sum s_k=v_p[O:R]+\sum_i f_i(w_i-1)\) equals \(v_p[O:R]+e-\sum f_i\). Since all local fields tame (p>t), field-algebra disc exponent is \(\sum_i f_i(e_i-1)=t-\sum f_i\). Discriminant-index relation gives \(v_p[O:R]=(v_p\operatorname{disc}F-t+\sum f_i)/2\). Combining yields exact aggregate identity
\[
 \boxed{\quad \sum_{k=0}^{t-1}W_k=e+\tfrac12 v_p(\operatorname{disc}F).\quad}      \tag{7}
\]
The fractional multiset and this sum independently check visual/algorithmic centroid optimization. Also rank at level1 equals number of W_k≤1, consistent with previous max_i floor(e_i/w_i) proof, and all exact depth-two Newton cases already explicitly evaluated (including repeated residual quadratic).

This theorem applies to every actual exterior owner p>n+1 and every positive depth. It gives a canonical finite cluster formula for all wild-lift images without assuming a cofactor polynomial representation or residual nonsingularity. It does not show which cluster profiles occur frequently or eliminate any arbitrary square owner; in particular simple root t=1 always gives W_0=e, Smith e−1 and the previously known depth detector.
